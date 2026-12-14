"""Open-problems catalogue, credit ledger, leaderboard aggregation, and biased sampling.

Loads the formalized open-problems catalogue (``notes/open-problems-survey/catalogue.json``)
together with the verified resolutions directory (``data/open-problems/solutions/``) and
bibliographic metadata so both the static site generator and CLI tools (such as
``tools/pick_problem.py``) share a single source of truth.
"""

from __future__ import annotations

import collections
import json
import math
import random
import re
from dataclasses import dataclass, field, replace
from pathlib import Path
from typing import Any, Iterable, Mapping

from . import REPO_ROOT
from .yaml_load import safe_load_yaml

DEFAULT_CATALOGUE_PATH = REPO_ROOT / "notes" / "open-problems-survey" / "catalogue.json"
DEFAULT_SOLUTIONS_PATH = REPO_ROOT / "data" / "open-problems" / "solutions"
DEFAULT_SOURCES_INDEX = REPO_ROOT / "data" / "sources" / "index.yaml"
DEFAULT_SURVEY_DIR = REPO_ROOT / "notes" / "open-problems-survey"
DEFAULT_REF_INDEX_DIR = REPO_ROOT / "notes" / "reference-index" / "sources"

FRONTIER_NAMESPACE = "TopologyByExample.OpenProblems.FrontierMined"


def is_frontier_module(module: str) -> bool:
    """Recognize the modules containing mined frontier statements."""
    return module.startswith(FRONTIER_NAMESPACE + ".")


VALID_RESOLUTIONS = frozenset(
    {"proved", "disproved", "consistent", "independent", "literature_resolution"}
)

RESOLUTION_LABELS = {
    "proved": "Proved",
    "disproved": "Disproved",
    "consistent": "Consistency proved",
    "independent": "Independence proved",
    "literature_resolution": "Literature formalization",
}

TIER_ORDER = {"S": 0, "A": 1, "B": 2, "C": 3}

TIER_DESCRIPTIONS = {
    "S": "Flagship question with consequences across several areas.",
    "A": "Major question central to a subfield or classification programme.",
    "B": "Substantial question with consequences for a family of results.",
    "C": "Focused question about a particular example or boundary case.",
}
TIER_POINTS = {"S": 540, "A": 180, "B": 60, "C": 20}
DIFFICULTY_DESCRIPTIONS = {
    "D1": "Routine application of an identified result or example.",
    "D2": "A concrete route using established techniques, with substantial details to check.",
    "D3": "A plausible approach with a genuine mathematical gap.",
    "D4": "A specific obstruction defeats the natural approaches.",
    "D5": "Exceptional resistance despite substantial partial results or sustained attempts.",
    "unknown": "Insufficient evidence for an estimate.",
}
# Multipliers in quarters. An unassessed problem earns its base value.
DIFFICULTY_QUARTERS = {"D1": 1, "D2": 2, "D3": 4, "D4": 8, "D5": 16, "unknown": 4}
ACCESSIBLE_WEIGHTS = {"D1": 1000, "D2": 100, "D3": 10, "D4": 1, "D5": 0.1, "unknown": 1}


def problem_points(tier: str, difficulty: str) -> int:
    return TIER_POINTS[tier] * DIFFICULTY_QUARTERS[difficulty] // 4


def validate_difficulty(item: Mapping[str, Any]) -> None:
    level = item.get("difficulty", "unknown")
    reason = item.get("difficulty_reason", "")
    if not isinstance(level, str) or level not in DIFFICULTY_DESCRIPTIONS:
        raise ValueError(f"invalid difficulty {level!r}")
    if not isinstance(reason, str):
        raise ValueError("difficulty_reason must be text")
    if level != "unknown" and not (reason.strip() or str(item.get("status_notes") or "").strip()):
        raise ValueError("rated problems need a difficulty_reason or supporting status_notes")


TYPE_SLUGS = {
    "Type A (ZFC)": "zfc",
    "Type B (Conditional)": "conditional",
    "Type C (Consistency)": "consistency",
}

PROVENANCE_LABELS = {
    "literature": "Literature",
    "frontier-mined": "Automated frontier",
    "literature-and-frontier": "Literature & frontier",
}


@dataclass(frozen=True)
class SolutionRecord:
    """A verified resolution entry from ``data/open-problems/solutions/<ID>.yaml``."""

    problem_id: str
    resolution: str
    date: str
    contributor: str
    lean_declaration: str
    github: str = ""
    agent: str = ""
    model: str = ""
    forcing_declaration: str = ""
    pr_url: str = ""
    notes: str = ""
    # The problem counts as solved, but the resolution earns no leaderboard points.
    points_waived: bool = False
    # The award pinned when the problem was solved (``points`` in the YAML); ``None`` only for a
    # waived record or a problem whose award is frozen in the catalogue's ``legacy_points``.
    points: int | None = None

    @property
    def resolution_label(self) -> str:
        return RESOLUTION_LABELS.get(self.resolution, self.resolution)

    @property
    def agent_label(self) -> str:
        return self.model or self.agent or "Unspecified"


@dataclass(frozen=True)
class SourceCitation:
    """Human-readable bibliographic metadata for a ``source_id``."""

    source_id: str
    title: str
    authors: str = ""
    year: str = ""

    def formatted(self, locator: str = "") -> str:
        pieces = []
        if self.authors:
            pieces.append(self.authors)
        if self.year:
            pieces.append(f"({self.year})")
        if self.title:
            pieces.append(self.title)
        base = " ".join(pieces).strip() or self.source_id
        if locator:
            return f"{base}, {locator}"
        return base


@dataclass(frozen=True)
class OpenProblemEntry:
    """One problem from ``catalogue.json``, paired with optional verified solution."""

    id: str
    rank: int
    slug: str
    title: str
    domain: str
    domain_label: str
    wave: str
    provenance: str
    logical_type: str
    importance_score: int
    tier: str
    statement_prose: str
    standing_assumptions: tuple[str, ...]
    origin_authors: tuple[str, ...]
    source_id: str
    locator: str
    axioms_or_forcing_note: str
    status_notes: str
    lean_name: str
    lean_module: str
    lean_file: str
    lean_line: int
    follow_up_to: str = ""
    solution: SolutionRecord | None = None
    difficulty: str = "unknown"
    difficulty_reason: str = ""
    legacy_points: int | None = None

    @property
    def assessment(self) -> str:
        return self.difficulty_reason or (self.status_notes if self.difficulty != "unknown" else "")

    @property
    def points(self) -> int:
        """The award: pinned in the solution record once solved (0 when waived, the frozen
        ``legacy_points`` award for early solutions), otherwise the live catalogue rating."""
        if self.solution is None:
            return problem_points(self.tier, self.difficulty)
        if self.solution.points_waived:
            return 0
        if self.legacy_points is not None:
            return self.legacy_points
        assert self.solution.points is not None  # enforced by load_open_problems_catalogue
        return self.solution.points

    @property
    def points_waived(self) -> bool:
        return self.solution is not None and self.solution.points_waived

    @property
    def nominal_points(self) -> int:
        """The award the problem would carry if its points were not waived."""
        if self.solution is not None and self.legacy_points is not None:
            return self.legacy_points
        if self.solution is not None and self.solution.points is not None:
            return self.solution.points
        return problem_points(self.tier, self.difficulty)

    @property
    def is_solved(self) -> bool:
        return self.solution is not None

    @property
    def status(self) -> str:
        return "solved" if self.solution is not None else "open"

    @property
    def type_slug(self) -> str:
        return TYPE_SLUGS.get(self.logical_type, "zfc")

    @property
    def provenance_label(self) -> str:
        return PROVENANCE_LABELS.get(self.provenance, self.provenance)

    @property
    def page_path(self) -> str:
        return f"problems/{self.slug}.html"

    @property
    def short_lean_name(self) -> str:
        return self.lean_name.rsplit(".", 1)[-1]


@dataclass(frozen=True)
class LeaderboardRow:
    """Aggregated contributor standings for the open-problems leaderboard."""

    rank: int
    contributor: str
    github: str
    solved: int
    points: int
    tier_s: int
    tier_a: int
    tier_b: int
    tier_c: int
    agents: tuple[str, ...]
    latest_date: str


@dataclass(frozen=True)
class AgentLeaderboardRow:
    """Aggregated AI agent / model standings."""

    rank: int
    agent: str
    solved: int
    points: int
    tier_s: int
    contributors: int


@dataclass
class OpenProblemsCatalogue:
    """In-memory view of the open-problems catalogue, solutions ledger, and bibliographic titles."""

    problems: tuple[OpenProblemEntry, ...]
    by_id: dict[str, OpenProblemEntry]
    index_by_id: dict[str, int]
    by_slug: dict[str, OpenProblemEntry]
    by_domain: dict[str, tuple[OpenProblemEntry, ...]]
    domain_labels: dict[str, str]
    solutions: tuple[SolutionRecord, ...]
    sources: dict[str, SourceCitation]
    coverage_ledger: tuple[dict[str, Any], ...]
    total_new_definitions: int
    total_modules: int
    generated: str
    follow_ups_by_id: dict[str, tuple[OpenProblemEntry, ...]] = field(default_factory=dict)
    lean_snippet_lengths: dict[str, int] = field(default_factory=dict)

    def follow_ups(self, problem_id: str) -> tuple[OpenProblemEntry, ...]:
        """Return follow-up problems linked to ``problem_id`` via ``follow_up_to``."""
        return self.follow_ups_by_id.get(problem_id, ())

    def follow_up_parent(self, entry: OpenProblemEntry) -> OpenProblemEntry | None:
        """Return the parent problem for ``entry`` if ``entry.follow_up_to`` is set."""
        if not entry.follow_up_to:
            return None
        return self.by_id.get(entry.follow_up_to)

    @property
    def total(self) -> int:
        return len(self.problems)

    @property
    def solved_count(self) -> int:
        return sum(1 for p in self.problems if p.is_solved)

    @property
    def open_count(self) -> int:
        return len(self.problems) - self.solved_count

    def tier_counts(self, *, only_open: bool = False) -> dict[str, int]:
        counts = {"S": 0, "A": 0, "B": 0, "C": 0}
        for p in self.problems:
            if only_open and p.is_solved:
                continue
            counts[p.tier] = counts.get(p.tier, 0) + 1
        return counts

    def type_counts(self, *, only_open: bool = False) -> dict[str, int]:
        counts: dict[str, int] = {
            "Type A (ZFC)": 0,
            "Type B (Conditional)": 0,
            "Type C (Consistency)": 0,
        }
        for p in self.problems:
            if only_open and p.is_solved:
                continue
            counts[p.logical_type] = counts.get(p.logical_type, 0) + 1
        return counts

    def provenance_counts(self) -> dict[str, int]:
        c: collections.Counter[str] = collections.Counter(p.provenance for p in self.problems)
        return dict(c)

    def resolution_counts(self) -> dict[str, int]:
        c: collections.Counter[str] = collections.Counter(
            p.solution.resolution for p in self.problems if p.solution is not None
        )
        return dict(c)

    def source_citation(self, source_id: str) -> SourceCitation:
        return self.sources.get(source_id, SourceCitation(source_id=source_id, title=source_id))

    def contributor_leaderboard(self) -> list[LeaderboardRow]:
        grouped: dict[str, list[tuple[OpenProblemEntry, SolutionRecord]]] = collections.defaultdict(list)
        for p in self.problems:
            if p.solution is not None:
                grouped[p.solution.contributor].append((p, p.solution))
        raw_rows: list[LeaderboardRow] = []
        for contributor, items in grouped.items():
            points = sum(p.points for p, _ in items)
            tiers = collections.Counter(p.tier for p, _ in items)
            github = next((s.github for _, s in items if s.github), "")
            agents = tuple(
                sorted(
                    {
                        part.strip()
                        for _, s in items
                        if s.agent or s.model
                        for part in s.agent_label.split("/")
                        if part.strip()
                    }
                )
            )
            latest = max((s.date for _, s in items), default="")
            raw_rows.append(
                LeaderboardRow(
                    rank=0,
                    contributor=contributor,
                    github=github,
                    solved=len(items),
                    points=points,
                    tier_s=tiers.get("S", 0),
                    tier_a=tiers.get("A", 0),
                    tier_b=tiers.get("B", 0),
                    tier_c=tiers.get("C", 0),
                    agents=agents,
                    latest_date=latest,
                )
            )
        raw_rows.sort(key=lambda r: (-r.points, -r.solved, -r.tier_s, r.contributor.lower()))
        return [
            LeaderboardRow(
                rank=i,
                contributor=r.contributor,
                github=r.github,
                solved=r.solved,
                points=r.points,
                tier_s=r.tier_s,
                tier_a=r.tier_a,
                tier_b=r.tier_b,
                tier_c=r.tier_c,
                agents=r.agents,
                latest_date=r.latest_date,
            )
            for i, r in enumerate(raw_rows, 1)
        ]

    def agent_leaderboard(self) -> list[AgentLeaderboardRow]:
        grouped: dict[str, list[tuple[OpenProblemEntry, SolutionRecord]]] = collections.defaultdict(list)
        for p in self.problems:
            if p.solution is not None:
                grouped[p.solution.agent_label].append((p, p.solution))
        raw_rows: list[AgentLeaderboardRow] = []
        for agent, items in grouped.items():
            points = sum(p.points for p, _ in items)
            tier_s = sum(1 for p, _ in items if p.tier == "S")
            contributors = len({s.contributor for _, s in items})
            raw_rows.append(
                AgentLeaderboardRow(
                    rank=0,
                    agent=agent,
                    solved=len(items),
                    points=points,
                    tier_s=tier_s,
                    contributors=contributors,
                )
            )
        raw_rows.sort(key=lambda r: (-r.points, -r.solved, -r.tier_s, r.agent.lower()))
        return [
            AgentLeaderboardRow(
                rank=i,
                agent=r.agent,
                solved=r.solved,
                points=r.points,
                tier_s=r.tier_s,
                contributors=r.contributors,
            )
            for i, r in enumerate(raw_rows, 1)
        ]

    def solved_entries_chronological(self) -> list[OpenProblemEntry]:
        solved = [p for p in self.problems if p.solution is not None]
        solved.sort(key=lambda p: (p.solution.date if p.solution else "", -p.importance_score), reverse=True)
        return solved


def _load_source_citations(repo_root: Path) -> dict[str, SourceCitation]:
    citations: dict[str, SourceCitation] = {}

    # 1. notes/reference-index/sources/*.json (fallback)
    ref_dir = repo_root / "notes" / "reference-index" / "sources"
    if ref_dir.is_dir():
        for f in sorted(ref_dir.glob("*.json")):
            try:
                jd = json.loads(f.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError):
                continue
            sid = f.stem
            authors = jd.get("authors") or jd.get("author") or ""
            if isinstance(authors, list):
                authors = ", ".join(str(a) for a in authors)
            citations[sid] = SourceCitation(
                source_id=sid,
                title=str(jd.get("title") or sid),
                authors=str(authors),
                year=str(jd.get("year") or ""),
            )

    # 2. notes/open-problems-survey/{acquired-books,tier3-acquired-references}.json (fallback)
    survey_dir = repo_root / "notes" / "open-problems-survey"
    for fname in ("acquired-books.json", "tier3-acquired-references.json"):
        jf = survey_dir / fname
        if not jf.is_file():
            continue
        try:
            jd = json.loads(jf.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue
        for key in ("books", "sources", "references", "entries"):
            arr = jd.get(key)
            if not isinstance(arr, list):
                continue
            for item in arr:
                if not isinstance(item, dict):
                    continue
                sid = item.get("source_id") or item.get("id")
                if not sid:
                    continue
                authors = item.get("authors") or item.get("editors") or item.get("author") or ""
                if isinstance(authors, list):
                    authors = ", ".join(str(a) for a in authors)
                citations[str(sid)] = SourceCitation(
                    source_id=str(sid),
                    title=str(item.get("title") or sid),
                    authors=str(authors),
                    year=str(item.get("year") or ""),
                )

    # 3. data/sources/index.yaml (authoritative bibliography; list of mappings)
    idx_path = repo_root / "data" / "sources" / "index.yaml"
    if idx_path.is_file():
        raw = safe_load_yaml(idx_path.read_text(encoding="utf-8"))
        items: list[tuple[str, dict]] = []
        if isinstance(raw, list):
            for info in raw:
                if isinstance(info, dict) and info.get("id"):
                    items.append((str(info["id"]), info))
        elif isinstance(raw, dict):
            entries = raw.get("sources", raw)
            if isinstance(entries, dict):
                for sid, info in entries.items():
                    if isinstance(info, dict):
                        items.append((str(sid), info))
        for sid, info in items:
            authors = info.get("authors") or info.get("author") or info.get("editors") or ""
            if isinstance(authors, list):
                authors = ", ".join(str(a) for a in authors)
            title = str(info.get("title") or sid)
            year = str(info.get("year") or "")
            citations[sid] = SourceCitation(
                source_id=sid, title=title, authors=str(authors), year=year
            )

    return citations


def _parse_solution_entry(
    entry: Any,
    *,
    source: str,
    seen_ids: set[str],
    expected_pid: str | None = None,
) -> SolutionRecord:
    if not isinstance(entry, dict):
        raise ValueError(f"{source}: expected a YAML mapping")
    pid = str(entry.get("problem_id") or "").strip()
    res = str(entry.get("resolution") or "").strip()
    date = str(entry.get("date") or "").strip()
    contrib = str(entry.get("contributor") or "").strip()
    decl = str(entry.get("lean_declaration") or "").strip()
    if not pid:
        raise ValueError(f"{source}: missing problem_id")
    if expected_pid is not None and pid != expected_pid:
        raise ValueError(
            f"{source}: problem_id {pid!r} does not match filename stem {expected_pid!r}"
        )
    if pid in seen_ids:
        raise ValueError(f"{source}: duplicate solution for {pid}")
    seen_ids.add(pid)
    if res not in VALID_RESOLUTIONS:
        raise ValueError(
            f"{source} ({pid}): invalid resolution {res!r}; "
            f"expected one of {sorted(VALID_RESOLUTIONS)}"
        )
    if not contrib:
        raise ValueError(f"{source} ({pid}): missing contributor")
    if not decl:
        raise ValueError(f"{source} ({pid}): missing lean_declaration")
    waived = entry.get("points_waived", False)
    if not isinstance(waived, bool):
        raise ValueError(f"{source} ({pid}): points_waived must be true or false")
    pinned = entry.get("points")
    if pinned is not None and (type(pinned) is not int or pinned < 0):
        raise ValueError(f"{source} ({pid}): points must be a non-negative integer")
    if waived and pinned not in (None, 0):
        raise ValueError(f"{source} ({pid}): a record with points_waived pins 0 points")
    return SolutionRecord(
        problem_id=pid,
        resolution=res,
        date=date,
        contributor=contrib,
        lean_declaration=decl,
        github=str(entry.get("github") or "").strip(),
        agent=str(entry.get("agent") or "").strip(),
        model=str(entry.get("model") or "").strip(),
        forcing_declaration=str(entry.get("forcing_declaration") or "").strip(),
        pr_url=str(entry.get("pr_url") or "").strip(),
        notes=str(entry.get("notes") or "").strip(),
        points_waived=waived,
        points=pinned,
    )


def _resolve_contributor_names(records: list[SolutionRecord]) -> list[SolutionRecord]:
    """Expand handle-only credits when the same account has one unambiguous name."""
    names: dict[str, set[str]] = collections.defaultdict(set)
    for record in records:
        login = record.github.casefold()
        if login and record.contributor.casefold() != login:
            names[login].add(record.contributor)

    for i, record in enumerate(records):
        login = record.github.casefold()
        if record.contributor.casefold() == login and len(names[login]) == 1:
            (name,) = names[login]
            records[i] = replace(record, contributor=name)
    return records


def load_solutions(path: Path | None) -> list[SolutionRecord]:
    """Parse and validate verified resolutions from a per-problem directory
    (``data/open-problems/solutions/*.yaml``) or a legacy single ``solutions.yaml`` file."""
    if path is None or not path.exists():
        return []
    out: list[SolutionRecord] = []
    seen_ids: set[str] = set()
    if path.is_dir():
        yaml_files = sorted(
            p for p in path.iterdir() if p.is_file() and p.suffix in (".yaml", ".yml")
        )
        for f in yaml_files:
            raw = safe_load_yaml(f.read_text(encoding="utf-8"))
            if raw is None:
                raise ValueError(f"{f}: empty solution file")
            out.append(
                _parse_solution_entry(
                    raw,
                    source=str(f),
                    seen_ids=seen_ids,
                    expected_pid=f.stem,
                )
            )
        return _resolve_contributor_names(out)
    if not path.is_file():
        return []
    raw = safe_load_yaml(path.read_text(encoding="utf-8"))
    if raw is None:
        return []
    if not isinstance(raw, dict):
        raise ValueError(f"{path}: expected a YAML mapping with a 'solutions' list")
    items = raw.get("solutions")
    if items is None:
        return []
    if not isinstance(items, list):
        raise ValueError(f"{path}: 'solutions' must be a list")
    for idx, entry in enumerate(items, 1):
        out.append(_parse_solution_entry(entry, source=f"{path}: solutions[{idx}]", seen_ids=seen_ids))
    return _resolve_contributor_names(out)


def load_open_problems_catalogue(
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    solutions_path: Path | None = DEFAULT_SOLUTIONS_PATH,
    repo_root: Path = REPO_ROOT,
) -> OpenProblemsCatalogue:
    """Load the open-problems catalogue JSON and verified solutions YAML."""
    data = json.loads(catalogue_path.read_text(encoding="utf-8"))
    legacy = data.get("legacy_points", {})
    if not isinstance(legacy, dict) or any(type(n) is not int or not 55 <= n <= 99 for n in legacy.values()):
        raise ValueError("legacy_points must map problem IDs to original scores from 55 to 99")
    solutions_list = load_solutions(solutions_path)
    sol_by_id = {s.problem_id: s for s in solutions_list}
    sources = _load_source_citations(repo_root)

    entries: list[OpenProblemEntry] = []
    by_id: dict[str, OpenProblemEntry] = {}
    by_slug: dict[str, OpenProblemEntry] = {}
    domain_buckets: dict[str, list[OpenProblemEntry]] = collections.defaultdict(list)
    domain_labels: dict[str, str] = {}

    for raw in data.get("problems", []):
        pid = str(raw["id"]).strip()
        try:
            validate_difficulty(raw)
        except ValueError as exc:
            raise ValueError(f"{pid}: {exc}") from exc
        slug = pid.lower()
        dom = str(raw["domain"]).strip()
        dom_label = str(raw.get("domain_label") or dom).strip()
        domain_labels[dom] = dom_label
        entry = OpenProblemEntry(
            id=pid,
            rank=int(raw["rank"]),
            slug=slug,
            title=str(raw["title"]).strip(),
            domain=dom,
            domain_label=dom_label,
            wave=str(raw.get("wave") or "").strip(),
            provenance=str(raw.get("provenance") or "literature").strip(),
            logical_type=str(raw.get("logical_type") or "Type A (ZFC)").strip(),
            importance_score=int(raw["importance_score"]),
            tier=str(raw.get("tier") or "B").strip(),
            statement_prose=str(raw.get("statement_prose") or "").strip(),
            standing_assumptions=tuple(str(x) for x in (raw.get("standing_assumptions") or ())),
            origin_authors=tuple(str(x) for x in (raw.get("origin_authors") or ())),
            source_id=str(raw.get("source_id") or "").strip(),
            locator=str(raw.get("locator") or "").strip(),
            axioms_or_forcing_note=str(raw.get("axioms_or_forcing_note") or "").strip(),
            status_notes=str(raw.get("status_notes") or "").strip(),
            lean_name=str(raw["lean_name"]).strip(),
            lean_module=str(raw["lean_module"]).strip(),
            lean_file=str(raw["lean_file"]).strip(),
            lean_line=int(raw["lean_line"]),
            follow_up_to=str(raw.get("follow_up_to") or "").strip(),
            solution=sol_by_id.get(pid),
            difficulty=raw.get("difficulty", "unknown"),
            difficulty_reason=raw.get("difficulty_reason", "").strip(),
            legacy_points=legacy.get(pid),
        )
        entries.append(entry)
        by_id[pid] = entry
        by_slug[slug] = entry
        domain_buckets[dom].append(entry)

    if unknown_awards := sorted(set(legacy) - set(by_id)):
        raise ValueError(f"legacy_points references unknown problem IDs {unknown_awards}")
    for sol in solutions_list:
        frozen = legacy.get(sol.problem_id)
        if frozen is not None and sol.points is not None and not sol.points_waived and sol.points != frozen:
            raise ValueError(
                f"{sol.problem_id}: pinned points {sol.points} differ from the frozen legacy award {frozen}"
            )
        if frozen is None and sol.points is None and not sol.points_waived:
            raise ValueError(
                f"{sol.problem_id}: solution record must pin its award (`points: N`, the problem's "
                "rating when solved) or set `points_waived: true`"
            )
    unknown_sols = sorted(set(sol_by_id) - set(by_id))
    if unknown_sols:
        raise ValueError(f"solutions ledger references unknown problem_id(s): {', '.join(unknown_sols)}")

    follow_up_buckets: dict[str, list[OpenProblemEntry]] = collections.defaultdict(list)
    for entry in entries:
        if entry.follow_up_to:
            if entry.follow_up_to == entry.id:
                raise ValueError(f"problem {entry.id} cannot set follow_up_to to itself")
            if entry.follow_up_to not in by_id:
                raise ValueError(
                    f"problem {entry.id} references unknown follow_up_to problem_id {entry.follow_up_to!r}"
                )
            follow_up_buckets[entry.follow_up_to].append(entry)
    follow_ups_by_id = {
        pid: tuple(sorted(children, key=lambda e: (e.rank, e.id)))
        for pid, children in follow_up_buckets.items()
    }

    by_domain = {d: tuple(lst) for d, lst in domain_buckets.items()}
    return OpenProblemsCatalogue(
        problems=tuple(entries),
        by_id=by_id,
        index_by_id={e.id: i for i, e in enumerate(entries)},
        by_slug=by_slug,
        by_domain=by_domain,
        domain_labels=domain_labels,
        solutions=tuple(solutions_list),
        sources=sources,
        coverage_ledger=tuple(data.get("coverage_ledger") or ()),
        total_new_definitions=int(data.get("total_new_definitions") or 0),
        total_modules=int(data.get("total_modules") or 0),
        generated=str(data.get("generated") or ""),
        follow_ups_by_id=follow_ups_by_id,
    )


def describe_history_and_significance(
    entry: OpenProblemEntry,
    citation: SourceCitation,
) -> dict[str, str]:
    """Produce concise, faithful history and significance paragraphs for a problem page.

    For automated frontier-mined problems, explicitly explains the mining method that surfaced
    the question (minimal unresolved study tuple, conditional ZFC boundary, sharpness conjecture,
    or operator-transfer / cardinal-invariant frontier). For literature problems, summarizes the
    origin, bibliographic reference, and current status.
    """
    loc = entry.locator
    loc_low = loc.lower()
    title_low = entry.title.lower()
    notes = entry.status_notes

    if entry.provenance == "frontier-mined":
        if "compact hausdorff" in loc_low or "compact hausdorff" in title_low:
            method = (
                "Generated automatically by Topology by Example’s sparse-study frontier analyzer on "
                "the Compact Hausdorff monograph: this property combination is a minimal unresolved "
                "witness candidate under the standing precondition of compact Hausdorff spaces."
            )
        elif "study" in loc_low or "boundary" in loc_low or "tuple" in loc_low or "frontier" in loc_low:
            precond = (
                f" under the standing precondition ({'; '.join(entry.standing_assumptions)})"
                if entry.standing_assumptions
                else ""
            )
            method = (
                "Generated automatically by Topology by Example’s systematic frontier enumeration: "
                f"this statement captures a minimal unresolved property combination{precond} "
                "that is neither realized by any verified example in our library nor ruled out by "
                "any verified implication theorem."
            )
        elif "sharpness" in loc_low or "redundant" in loc_low or "sharp" in title_low:
            method = (
                "Generated automatically by Topology by Example’s theorem-sharpness miner "
                "(tools/sharpness.py), which drops individual hypotheses from Lean-verified "
                "implication theorems and searches for minimal counterexamples or missing theorems."
            )
        elif "transfer" in loc_low or "operator" in loc_low or "conjecture" in loc_low:
            method = (
                "Generated automatically by Topology by Example’s conjecture miner "
                "(tools/mine_conjectures.py), which tests candidate operator-transfer and "
                "implication statements against all verified spaces in the repository."
            )
        else:
            method = (
                "Generated automatically by Topology by Example’s dataset frontier pipeline "
                "from minimal unresolved property combinations and conjecture mining over the "
                "Lean-verified space × property matrix."
            )
        significance = (
            "Resolving this problem directly narrows the classification frontier of Topology by "
            "Example: an example space realizes the minimal witness tuple (and closes every "
            "extension that inherits it), while a proof of impossibility yields a new general "
            "theorem eliminating an entire family of candidate rows."
        )
        origin_summary = method
    elif entry.provenance == "literature-and-frontier":
        origin_parts = []
        if entry.origin_authors:
            origin_parts.append(f"Originally posed or studied by {', '.join(entry.origin_authors)}.")
        origin_parts.append(f"Recorded in {citation.formatted(loc)}.")
        origin_parts.append(
            "This question also emerged directly on the Topology by Example research frontier "
            "(as a minimal unresolved witness boundary or monograph open question where conditional "
            "or partial examples are known, while the unconditional classification remains open)."
        )
        origin_summary = " ".join(origin_parts)
        significance = (
            f"Tier {entry.tier} "
            f"in {entry.domain_label}. Resolving it both settles a literature open question and "
            "directly completes part of Topology by Example’s formal classification."
        )
    else:
        origin_parts = []
        if entry.origin_authors:
            origin_parts.append(f"Attributed to {', '.join(entry.origin_authors)}.")
        origin_parts.append(f"Catalogued from {citation.formatted(loc)}.")
        origin_summary = " ".join(origin_parts)
        tier_note = TIER_DESCRIPTIONS.get(entry.tier, "")
        significance = (
            f"Tier {entry.tier} "
            f"in {entry.domain_label}. {tier_note}"
        )

    return {
        "origin_summary": origin_summary,
        "significance": significance,
        "status_notes": notes,
    }


def extract_lean_declaration_source(entry: OpenProblemEntry, repo_root: Path = REPO_ROOT) -> str:
    """Read the exact Lean 4 declaration (with its docstring) from the repository file."""
    path = repo_root / entry.lean_file
    if not path.is_file():
        return f"-- Could not locate {entry.lean_file}\ndef {entry.short_lean_name} : Prop := ..."
    lines = path.read_text(encoding="utf-8").splitlines()
    idx = max(0, entry.lean_line - 1)
    # Verify line matches `def <short_lean_name>`; fall back to searching if line shifted.
    target_re = re.compile(rf"^def\s+{re.escape(entry.short_lean_name)}\s*:\s*Prop\b")
    if idx >= len(lines) or not target_re.match(lines[idx]):
        for i, line in enumerate(lines):
            if target_re.match(line):
                idx = i
                break
        else:
            return f"-- Could not locate {entry.lean_name} in {entry.lean_file}"
    # Include immediately preceding /-- ... -/ docstring.
    start = idx
    j = idx - 1
    while j >= 0 and lines[j].strip() == "":
        j -= 1
    if j >= 0 and lines[j].rstrip().endswith("-/"):
        k = j
        while k >= 0 and not lines[k].lstrip().startswith("/--") and not lines[k].lstrip().startswith("/-!"):
            k -= 1
        if k >= 0 and lines[k].lstrip().startswith("/--"):
            start = k
    # Walk forward to end of def body.
    end = idx + 1
    while end < len(lines):
        s = lines[end]
        if (
            s.startswith("/--")
            or s.startswith("/-!")
            or s.startswith("def ")
            or s.startswith("abbrev ")
            or s.startswith("noncomputable ")
            or s.startswith("end ")
            or s.startswith("structure ")
            or s.startswith("instance ")
        ):
            break
        end += 1
    while end > idx + 1 and lines[end - 1].strip() == "":
        end -= 1
    return "\n".join(lines[start:end])


def _lean_body_length(entry: OpenProblemEntry, repo_root: Path) -> int:
    src = extract_lean_declaration_source(entry, repo_root)
    # Count non-docstring lines/chars for conciseness biasing.
    code_lines = []
    in_doc = False
    for line in src.splitlines():
        st = line.lstrip()
        if st.startswith("/--"):
            in_doc = True
        if not in_doc:
            code_lines.append(line)
        if in_doc and "-/" in line:
            in_doc = False
    return max(20, sum(len(x) for x in code_lines))


def filter_problems(
    catalogue: OpenProblemsCatalogue,
    *,
    tiers: Iterable[str] | None = None,
    difficulties: Iterable[str] | None = None,
    domains: Iterable[str] | None = None,
    logical_types: Iterable[str] | None = None,
    provenances: Iterable[str] | None = None,
    sources: Iterable[str] | None = None,
    modules: Iterable[str] | None = None,
    status: str = "open",
    min_score: int | None = None,
    max_score: int | None = None,
    search: str | None = None,
) -> list[OpenProblemEntry]:
    """Filter catalogue entries by tier, domain, logical type, provenance, source, status, etc."""
    tier_set = {t.strip().upper() for t in tiers if t.strip()} if tiers else None
    difficulty_set = {d.strip().lower() for d in difficulties or () if d.strip()}
    domain_set = {d.strip().lower() for d in domains if d.strip()} if domains else None
    type_set = {t.strip().lower() for t in logical_types if t.strip()} if logical_types else None
    prov_set = {p.strip().lower() for p in provenances if p.strip()} if provenances else None
    src_set = {s.strip().lower() for s in sources if s.strip()} if sources else None
    mod_set = {m.strip().lower() for m in modules if m.strip()} if modules else None
    q = search.strip().lower() if search else None

    out: list[OpenProblemEntry] = []
    for p in catalogue.problems:
        if status == "open" and p.is_solved:
            continue
        if status == "solved" and not p.is_solved:
            continue
        if tier_set and p.tier.upper() not in tier_set:
            continue
        if difficulty_set and p.difficulty.lower() not in difficulty_set:
            continue
        if domain_set and p.domain.lower() not in domain_set:
            continue
        if type_set and p.type_slug not in type_set and p.logical_type.lower() not in type_set:
            continue
        if prov_set and p.provenance.lower() not in prov_set:
            continue
        if src_set and p.source_id.lower() not in src_set:
            continue
        if mod_set:
            mod_short = p.lean_module.rsplit(".", 1)[-1].lower()
            if p.lean_module.lower() not in mod_set and mod_short not in mod_set:
                continue
        if min_score is not None and p.importance_score < min_score:
            continue
        if max_score is not None and p.importance_score > max_score:
            continue
        if q:
            hay = " ".join(
                (
                    p.id,
                    p.title,
                    p.statement_prose,
                    p.domain,
                    p.domain_label,
                    p.source_id,
                    p.locator,
                    p.lean_name,
                    " ".join(p.origin_authors),
                )
            ).lower()
            if q not in hay:
                continue
        out.append(p)
    return out


def compute_weights(
    entries: list[OpenProblemEntry],
    bias: str = "uniform",
    *,
    temperature: float = 1.0,
    repo_root: Path = REPO_ROOT,
) -> list[float]:
    """Compute positive sampling weights for ``entries`` under the chosen biasing strategy."""
    if not entries:
        return []
    temp = max(0.1, float(temperature))
    b = bias.strip().lower()
    weights: list[float] = []

    if b == "uniform":
        return [1.0] * len(entries)
    if b in ("flagship", "high", "importance"):
        return [TIER_POINTS[p.tier] ** (1 / temp) for p in entries]
    if b in ("accessible", "low", "easy"):
        return [ACCESSIBLE_WEIGHTS[p.difficulty] ** (1 / temp) for p in entries]
    if b == "frontier":
        for p in entries:
            if p.provenance == "frontier-mined":
                w = 12.0
            elif p.provenance == "literature-and-frontier":
                w = 6.0
            else:
                w = 1.0
            weights.append(w ** (1.0 / temp))
        return weights
    if b == "zfc":
        for p in entries:
            w = 5.0 if p.type_slug == "zfc" else 1.0
            weights.append(w ** (1.0 / temp))
        return weights
    if b == "short":
        for p in entries:
            length = _lean_body_length(p, repo_root)
            weights.append((300.0 / float(length)) ** (1.5 / temp))
        return weights

    raise ValueError(
        f"Unknown bias {bias!r}; choose from uniform, flagship, accessible, frontier, zfc, short"
    )


def sample_problems(
    entries: list[OpenProblemEntry],
    *,
    count: int = 1,
    bias: str = "uniform",
    temperature: float = 1.0,
    seed: int | None = None,
    repo_root: Path = REPO_ROOT,
) -> list[OpenProblemEntry]:
    """Sample ``count`` distinct problems without replacement using weighted sampling."""
    if count <= 0 or not entries:
        return []
    k = min(count, len(entries))
    rng = random.Random(seed)
    weights = compute_weights(entries, bias=bias, temperature=temperature, repo_root=repo_root)
    # Weighted sampling without replacement via Efraimidis-Spirakis keys: u^(1/w).
    keyed = []
    for p, w in zip(entries, weights):
        u = rng.random()
        # Guard against u == 0
        key = math.log(max(u, 1e-18)) / max(w, 1e-12)
        keyed.append((key, p))
    keyed.sort(key=lambda t: t[0], reverse=True)
    return [p for _, p in keyed[:k]]


def format_agent_prompt(
    entry: OpenProblemEntry,
    citation: SourceCitation,
    lean_source: str,
    *,
    follow_up_parent: OpenProblemEntry | None = None,
) -> str:
    """Format a copy-pasteable autonomous-agent prompt for attempting ``entry``."""
    follow_up_line = ""
    if entry.follow_up_to:
        if follow_up_parent is not None:
            follow_up_line = f"- **Follow-up to**: `{follow_up_parent.id}` ({follow_up_parent.title})\n"
        else:
            follow_up_line = f"- **Follow-up to**: `{entry.follow_up_to}`\n"
    forcing_line = ""
    if entry.type_slug in ("conditional", "consistency"):
        forcing_line = (
            "\n- **Non-ZFC / forcing policy**: This is a "
            f"`{entry.logical_type}` problem. If your resolution establishes consistency or "
            "independence beyond ZFC, pair it with a formalized forcing notion extending "
            "`lean/Textbooks/Halbeisen`.\n"
        )
    return (
        f"Work on open problem {entry.id}: {entry.title}\n\n"
        f"- **Importance**: {entry.tier} · **Difficulty**: {entry.difficulty} · {entry.points} points\n"
        f"{entry.assessment}\n"
        f"- **Domain**: {entry.domain_label} (`{entry.domain}`)\n"
        f"- **Logical type**: {entry.logical_type}\n"
        f"- **Origin**: {citation.formatted(entry.locator)}\n"
        f"{follow_up_line}"
        f"- **Lean declaration**: `{entry.lean_name}` (`{entry.lean_file}` line {entry.lean_line})\n"
        f"{forcing_line}\n"
        f"## Mathematical Statement\n\n{entry.statement_prose}\n\n"
        f"## Target Lean 4 Definition\n\n```lean\n{lean_source}\n```\n\n"
        "## Instructions\n\n"
        "1. First inspect the target definition and all referenced predicates in "
        "`lean/TopologyByExample/OpenProblems/Definitions.lean`, `DefinitionsExt.lean`, and "
        f"`{entry.lean_file}`. Do NOT edit or weaken the target statement (if you find a genuine "
        "formalization bug or vacuity, report it in an issue/PR instead of silently changing it; "
        "if the statement faithfully matches the printed source but is trivially settled because "
        "an apparently intended hypothesis was omitted, a verified resolution of the printed "
        "statement still earns full credit, and you should note the natural follow-up hypothesis "
        "in your PR so a follow-up problem can be added if it remains interesting).\n"
        "2. Determine whether the statement is provable (`P`), refutable (`¬ P`), or already "
        "settled in the literature, and construct a complete Lean 4 proof in a new file under "
        "`lean/TopologyByExample/OpenProblems/Solutions/` proving either:\n"
        f"   - `theorem proved : {entry.lean_name} := by ...` or\n"
        f"   - `theorem disproved : ¬ {entry.lean_name} := by ...`\n"
        "   Use **your own name** (not David R. MacIver) in `Copyright` and `Authors:`, and an "
        "honest AI disclosure in the module docstring naming the AI system and the human operator. "
        "Do NOT edit `lean/TopologyByExample.lean` or `lean/TopologyByExample/OpenProblems/Solutions.lean`; "
        "`lean/lakefile.toml` builds all modules under `OpenProblems/Solutions/` automatically.\n"
        "3. Verify locally with zero `sorry` and only standard axioms (`#print axioms`):\n"
        "   ```sh\n"
        "   cd lean && lake exe cache get   # never build Mathlib from source\n"
        "   lake build --wfail\n"
        "   lake lint -- --no-build TopologyByExample.OpenProblems.Solutions.<YourModule>\n"
        "   ```\n"
        f"4. Record your verified proof in a new file `data/open-problems/solutions/{entry.id}.yaml` "
        "(a single YAML mapping with `problem_id`, `resolution`, `date`, `contributor`, `github`, "
        "`agent`, `model`, `lean_declaration`, and `notes`; in `model`, list only the AI model name(s) "
        "with version if known, separated by ` / ` in alphabetical order, with no harness name, effort "
        "setting, or role parentheticals; mark known-literature proofs as `literature_resolution`) and "
        "open a pull request to claim credit on the leaderboard.\n"
    )

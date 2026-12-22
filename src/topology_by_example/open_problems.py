"""Open-problems catalogue, credit ledger, leaderboard aggregation, and biased sampling.

Loads the formalized open-problems catalogue (``notes/open-problems-survey/catalogue.json``)
together with the verified resolutions directory (``data/open-problems/solutions/``) and
bibliographic metadata so both the static site generator and CLI tools (such as
``tools/pick_problem.py``) share a single source of truth.
"""

from __future__ import annotations

import collections
import copy
import functools
import hashlib
import json
import math
import os
import random
import re
from dataclasses import dataclass, field, replace
from pathlib import Path
from typing import Any, Iterable, Mapping

from . import REPO_ROOT
from .yaml_load import safe_load_yaml

try:
    from ._query import load_solutions_dir as _LOAD_SOLUTIONS_DIR
    from ._query import parse_catalogue_json_bytes as _PARSE_CATALOGUE_JSON_BYTES
    from ._query import read_yaml_dir as _READ_YAML_DIR
    from ._query import stat_fingerprint as _NATIVE_STAT_FP
except ImportError:
    _LOAD_SOLUTIONS_DIR = None
    _PARSE_CATALOGUE_JSON_BYTES = None
    _READ_YAML_DIR = None
    _NATIVE_STAT_FP = None

try:
    from ._query import build_catalogue_entries as _BUILD_CATALOGUE_ENTRIES
except ImportError:
    _BUILD_CATALOGUE_ENTRIES = None

_OPEN_PROBLEM_ENTRY_FIELDS: list[str] = [
    "id", "rank", "slug", "title", "domain", "domain_label", "wave", "provenance",
    "logical_type", "importance_score", "tier", "statement_prose", "standing_assumptions",
    "origin_authors", "source_id", "locator", "axioms_or_forcing_note", "status_notes",
    "lean_name", "lean_module", "lean_file", "lean_line", "follow_up_to", "literature_search",
    "awards", "difficulty", "difficulty_reason", "bounty_override", "legacy_points", "state",
    "model_question", "merged_into", "survivor", "merge_negated", "survivor_state",
    "survivor_sides",
]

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
    {"proved", "disproved", "consistent", "independent", "literature_resolution", "equivalent"}
)

RESOLUTION_LABELS = {
    "proved": "Proved",
    "disproved": "Disproved",
    "consistent": "Consistency proved",
    "independent": "Independence proved",
    "literature_resolution": "Literature formalization",
    "equivalent": "Equivalence to another problem",
}

# What an award establishes about the problem's statement ``P`` (its ``side``).
#   proved / disproved: ``P`` / ``¬ P`` in ZFC; independent: both directions consistent at once;
#   resolved: a full resolution of unrecorded direction (legacy ``literature_resolution`` records);
#   consistent / consistent_not: one direction consistent (a half award; the problem stays open);
#   equivalent: ``P ↔ Q`` (or ``P ↔ ¬ Q``) for another open problem ``Q``, which survives.
FULL_SIDES = frozenset({"proved", "disproved", "independent", "resolved"})
HALF_SIDES = frozenset({"consistent", "consistent_not"})
VALID_SIDES = FULL_SIDES | HALF_SIDES | {"equivalent"}
SIDE_LABELS = {
    "proved": "Proved in ZFC",
    "disproved": "Refuted in ZFC",
    "independent": "Independent of ZFC",
    "resolved": "Resolved",
    "consistent": "Consistent with ZFC",
    "consistent_not": "Negation consistent with ZFC",
    "equivalent": "Equivalent to another problem",
}
# The side each resolution implies when the record gives none (``None``: the record must say).
DEFAULT_SIDES = {
    "proved": "proved",
    "disproved": "disproved",
    "independent": "independent",
    "literature_resolution": "resolved",
    "consistent": None,
    "equivalent": "equivalent",
}
# The sides each resolution may record.
ALLOWED_SIDES = {
    "proved": {"proved"},
    "disproved": {"disproved"},
    "independent": {"independent"},
    "consistent": set(HALF_SIDES),
    "equivalent": {"equivalent"},
    "literature_resolution": FULL_SIDES | HALF_SIDES,
}
# Sides that contradict each other on one problem.
_CONTRADICTORY = (
    {"proved", "disproved"}, {"proved", "consistent_not"}, {"disproved", "consistent"},
)
NEGATED_SIDE = {"proved": "disproved", "disproved": "proved", "consistent": "consistent_not",
                "consistent_not": "consistent", "independent": "independent", "resolved": "resolved"}

# A model question names the one consistency side that answers it (``model_question`` in the
# catalogue): "does A imply Q?" is the statement ``A → Q`` with ``consistent_not`` (a certified
# countermodel), "is it consistent that X exists?" ``∃ X`` with ``consistent``. An award on the
# named side closes it in full; the opposite side is rejected, and so are equivalences.
MODEL_QUESTION_LABELS = {
    "consistent": "Answered by a model of the statement",
    "consistent_not": "Answered by a countermodel",
}

# Problem states derived from the set of awards.
STATE_LABELS = {"open": "Open", "half": "Half solved", "solved": "Solved", "merged": "Merged"}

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


def half_points(rating: int) -> int:
    """A half award: half the problem's rating, rounded down (the completing award gets the
    odd point, since it pays the rating minus what was already paid)."""
    return rating // 2


def completion_points(rating: int, paid: int) -> int:
    """The award that completes a problem: its current rating minus the total already paid."""
    return rating - paid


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
    "classification": "Classification study",
    "literature-and-frontier": "Literature & frontier",
}


@dataclass(frozen=True, slots=True)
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
    # What the award establishes (``VALID_SIDES``); derived from ``resolution`` when not given.
    side: str = ""
    # For ``side: equivalent``: the surviving problem, and whether the declaration is ``P ↔ ¬ Q``.
    equivalent_to: str = ""
    negated: bool = False

    def __post_init__(self) -> None:
        if not self.side:
            object.__setattr__(self, "side", DEFAULT_SIDES.get(self.resolution) or "resolved")

    @property
    def is_half(self) -> bool:
        return self.side in HALF_SIDES

    @property
    def is_equivalence(self) -> bool:
        return self.side == "equivalent"

    @property
    def side_label(self) -> str:
        if self.side == "resolved":
            return self.resolution_label
        return SIDE_LABELS.get(self.side, self.side)

    @property
    def resolution_label(self) -> str:
        return RESOLUTION_LABELS.get(self.resolution, self.resolution)

    @property
    def agent_label(self) -> str:
        return self.model or self.agent or "Unspecified"


@dataclass(frozen=True, slots=True)
class BonusEvent:
    """A discrete leaderboard bonus from ``data/open-problems/bonuses/<ID>.yaml``.

    Bonuses are issued by the owner. They count towards the contributor and model totals but are
    not part of any problem's award (so not "already paid" when a problem is completed)."""

    id: str
    contributor: str
    points: int
    date: str
    note: str
    problem_ids: tuple[str, ...] = ()
    github: str = ""
    agent: str = ""
    model: str = ""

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


@dataclass(frozen=True, slots=True)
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
    literature_search: str = ""
    # Every award on the problem, in the order recorded (see ``derive_state``).
    awards: tuple[SolutionRecord, ...] = ()
    difficulty: str = "unknown"
    difficulty_reason: str = ""
    bounty_override: int | None = None
    legacy_points: int | None = None
    # ``open`` | ``half`` | ``solved`` | ``merged``, derived from the awards (``derive_state``).
    state: str = "open"
    # For a model question: the consistency side that answers it (``MODEL_QUESTION_LABELS``).
    model_question: str = ""
    # For a merged problem: the problem it was merged into, the end of the chain of merges (the
    # survivor), whether an odd number of the equivalences on the way are negated, and the
    # survivor's state and sides as seen from this problem (flipped when negated).
    merged_into: str = ""
    survivor: str = ""
    merge_negated: bool = False
    survivor_state: str = ""
    survivor_sides: tuple[str, ...] = ()

    @property
    def assessment(self) -> str:
        return self.difficulty_reason or (self.status_notes if self.difficulty != "unknown" else "")

    @property
    def rating(self) -> int:
        """The fixed bounty for this problem (explicit ``bounty`` in catalogue.json when set,
        else calibrated from its historical tier/difficulty value)."""
        if self.bounty_override is not None:
            return self.bounty_override
        return problem_points(self.tier, self.difficulty)

    @property
    def bounty(self) -> int:
        """Alias for the problem's fixed bounty (:attr:`rating`)."""
        return self.rating

    def award_points(self, award: SolutionRecord) -> int:
        """The points ``award`` pays (0 when waived, the frozen ``legacy_points`` award for an
        early solution without a pin)."""
        if award.points_waived:
            return 0
        if award.points is not None:
            return award.points
        if self.legacy_points is not None:
            return self.legacy_points
        return self.rating  # an unpinned full award floats at the live rating until it is pinned

    @property
    def paid(self) -> int:
        """The total already paid on the problem by its awards (bonuses excluded)."""
        if not self.awards:
            return 0
        if len(self.awards) == 1:
            return self.award_points(self.awards[0])
        return sum(self.award_points(a) for a in self.awards)

    @property
    def remaining_points(self) -> int:
        """Points still on offer: the current rating minus what was paid (0 once closed)."""
        if self.is_solved:
            return 0
        if not self.awards:
            return self.rating
        return completion_points(self.rating, self.paid)

    @property
    def points(self) -> int:
        """Once closed, the total awarded on the problem (pins; 0 when waived; the frozen
        ``legacy_points`` award for early solutions); while open (or half solved), the points
        still on offer."""
        if self.is_solved:
            return self.paid
        return self.remaining_points

    @property
    def solution(self) -> SolutionRecord | None:
        """The award that closed the problem (resolved or merged), or ``None`` while open."""
        return self.awards[-1] if self.is_solved and self.awards else None

    @property
    def half_awards(self) -> tuple[SolutionRecord, ...]:
        """Awards for one consistent direction (none on a model question, which has no half state)."""
        if self.is_model_question:
            return ()
        return tuple(a for a in self.awards if a.is_half)

    @property
    def points_waived(self) -> bool:
        return self.solution is not None and self.solution.points_waived

    @property
    def nominal_points(self) -> int:
        """The award the problem would carry if its points were not waived."""
        if self.solution is not None and self.legacy_points is not None:
            return self.legacy_points
        if self.solution is not None and len(self.awards) == 1 and self.solution.points is not None:
            return self.solution.points
        if self.solution is not None and self.solution.points_waived:
            return self.rating
        return self.points

    @property
    def is_solved(self) -> bool:
        """Closed: resolved by its own awards, or merged into an equivalent problem."""
        return self.state in ("solved", "merged")

    @property
    def is_resolved(self) -> bool:
        return self.state == "solved"

    @property
    def is_half_solved(self) -> bool:
        return self.state == "half"

    @property
    def remaining_consistency_target(self) -> str:
        """The model still needed to complete a split consistency proof."""
        if not self.is_half_solved:
            return ""
        outcome = "fails" if "consistent" in self.known_sides else "holds"
        return f"a model in which the statement {outcome}"

    @property
    def is_merged(self) -> bool:
        return self.state == "merged"

    @property
    def is_model_question(self) -> bool:
        return bool(self.model_question)

    @property
    def known_sides(self) -> tuple[str, ...]:
        """The sides established by the problem's own non-equivalence awards."""
        return tuple(a.side for a in self.awards if not a.is_equivalence)

    @property
    def status(self) -> str:
        return self.state

    @property
    def status_label(self) -> str:
        return STATE_LABELS.get(self.state, self.state)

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
    # Half awards that did not complete a problem, and bonus points (included in ``points``).
    half: int = 0
    bonus: int = 0


@dataclass(frozen=True)
class AgentLeaderboardRow:
    """Aggregated AI agent / model standings."""

    rank: int
    agent: str
    solved: int
    points: int
    tier_s: int
    contributors: int
    half: int = 0
    bonus: int = 0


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
    bonuses: tuple[BonusEvent, ...] = ()

    def follow_ups(self, problem_id: str) -> tuple[OpenProblemEntry, ...]:
        """Return follow-up problems linked to ``problem_id`` via ``follow_up_to``."""
        return self.follow_ups_by_id.get(problem_id, ())

    def follow_up_parent(self, entry: OpenProblemEntry) -> OpenProblemEntry | None:
        """Return the parent problem for ``entry`` if ``entry.follow_up_to`` is set."""
        if not entry.follow_up_to:
            return None
        return self.by_id.get(entry.follow_up_to)

    def merged_from(self, problem_id: str) -> tuple[OpenProblemEntry, ...]:
        """Problems merged (directly) into ``problem_id`` by an equivalence award."""
        return self._merged_from.get(problem_id, ())

    @functools.cached_property
    def _merged_from(self) -> dict[str, tuple[OpenProblemEntry, ...]]:
        out: dict[str, list[OpenProblemEntry]] = {}
        for p in self.problems:
            if p.merged_into:
                out.setdefault(p.merged_into, []).append(p)
        return {k: tuple(v) for k, v in out.items()}

    def bonuses_for(self, problem_id: str) -> tuple[BonusEvent, ...]:
        return tuple(b for b in self.bonuses if problem_id in b.problem_ids)

    @property
    def total(self) -> int:
        return len(self.problems)

    @property
    def solved_count(self) -> int:
        """Closed problems: resolved, or merged into an equivalent problem."""
        return sum(1 for p in self.problems if p.is_solved)

    @property
    def half_count(self) -> int:
        return sum(1 for p in self.problems if p.is_half_solved)

    @property
    def merged_count(self) -> int:
        return sum(1 for p in self.problems if p.is_merged)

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
        """Closed problems by the resolution of the award that closed them."""
        c: collections.Counter[str] = collections.Counter(
            p.solution.resolution for p in self.problems if p.solution is not None
        )
        return dict(c)

    def source_citation(self, source_id: str) -> SourceCitation:
        return self.sources.get(source_id, SourceCitation(source_id=source_id, title=source_id))

    def credit_items(self) -> list[tuple[OpenProblemEntry | None, SolutionRecord | BonusEvent, int, str]]:
        """Every credited item: ``(problem, award, points, kind)`` with ``kind`` one of ``solve``
        (the award that closed the problem), ``half`` (a half award that did not), or ``bonus``
        (a bonus event, with problem ``None``)."""
        out: list[tuple[OpenProblemEntry | None, SolutionRecord | BonusEvent, int, str]] = []
        for p in self.problems:
            closing = p.solution
            for a in p.awards:
                out.append((p, a, p.award_points(a), "solve" if a is closing else "half"))
        for b in self.bonuses:
            out.append((None, b, b.points, "bonus"))
        return out

    def contributor_leaderboard(self) -> list[LeaderboardRow]:
        grouped: dict[str, list[tuple[OpenProblemEntry | None, Any, int, str]]] = collections.defaultdict(list)
        for item in self.credit_items():
            grouped[item[1].contributor].append(item)
        raw_rows: list[LeaderboardRow] = []
        for contributor, items in grouped.items():
            points = sum(pts for _, _, pts, _ in items)
            solves = [p for p, _, _, kind in items if kind == "solve"]
            tiers = collections.Counter(p.tier for p in solves if p is not None)
            github = next((s.github for _, s, _, _ in items if s.github), "")
            agents = tuple(
                sorted(
                    {
                        part.strip()
                        for _, s, _, _ in items
                        if s.agent or s.model
                        for part in s.agent_label.split("/")
                        if part.strip()
                    }
                )
            )
            latest = max((s.date for _, s, _, _ in items), default="")
            raw_rows.append(
                LeaderboardRow(
                    rank=0,
                    contributor=contributor,
                    github=github,
                    solved=len(solves),
                    points=points,
                    tier_s=tiers.get("S", 0),
                    tier_a=tiers.get("A", 0),
                    tier_b=tiers.get("B", 0),
                    tier_c=tiers.get("C", 0),
                    agents=agents,
                    latest_date=latest,
                    half=sum(1 for *_, kind in items if kind == "half"),
                    bonus=sum(pts for _, _, pts, kind in items if kind == "bonus"),
                )
            )
        raw_rows.sort(key=lambda r: (-r.points, -r.solved, -r.tier_s, r.contributor.lower()))
        return [replace(r, rank=i) for i, r in enumerate(raw_rows, 1)]

    def agent_leaderboard(self) -> list[AgentLeaderboardRow]:
        grouped: dict[str, list[tuple[OpenProblemEntry | None, Any, int, str]]] = collections.defaultdict(list)
        for item in self.credit_items():
            grouped[item[1].agent_label].append(item)
        raw_rows: list[AgentLeaderboardRow] = []
        for agent, items in grouped.items():
            solves = [p for p, _, _, kind in items if kind == "solve"]
            raw_rows.append(
                AgentLeaderboardRow(
                    rank=0,
                    agent=agent,
                    solved=len(solves),
                    points=sum(pts for _, _, pts, _ in items),
                    tier_s=sum(1 for p in solves if p is not None and p.tier == "S"),
                    contributors=len({s.contributor for _, s, _, _ in items}),
                    half=sum(1 for *_, kind in items if kind == "half"),
                    bonus=sum(pts for _, _, pts, kind in items if kind == "bonus"),
                )
            )
        raw_rows.sort(key=lambda r: (-r.points, -r.solved, -r.tier_s, r.agent.lower()))
        return [replace(r, rank=i) for i, r in enumerate(raw_rows, 1)]

    def solved_entries_chronological(self) -> list[OpenProblemEntry]:
        solved = [p for p in self.problems if p.solution is not None]
        solved.sort(key=lambda p: (p.solution.date if p.solution else "", -p.importance_score), reverse=True)
        return solved

    def half_solved_entries(self) -> list[OpenProblemEntry]:
        """Half-solved problems, most recent half award first."""
        half = [p for p in self.problems if p.is_half_solved]
        half.sort(key=lambda p: (max(a.date for a in p.awards), -p.importance_score), reverse=True)
        return half


def _stat_key(path: Path) -> tuple[str, int, int, int] | None:
    try:
        st = os.stat(path)
    except OSError:
        return None
    return (str(path), st.st_mtime_ns, st.st_size, st.st_ino)


#: The citations of a repository root, by the name, time, size and inode of every file they are
#: read from (``_citation_inputs``): the catalogue is loaded many times by one process, and these
#: bibliographic files do not change under it.
_CITATIONS: dict[str, tuple[tuple, dict[str, SourceCitation]]] = {}


def _citation_inputs(repo_root: Path) -> tuple:
    ref_dir = repo_root / "notes" / "reference-index" / "sources"
    listed: list = []
    if ref_dir.is_dir():
        listed = [_stat_key(f) for f in sorted(ref_dir.glob("*.json"))]
    survey_dir = repo_root / "notes" / "open-problems-survey"
    return (
        tuple(listed),
        _stat_key(survey_dir / "acquired-books.json"),
        _stat_key(survey_dir / "tier3-acquired-references.json"),
        _stat_key(repo_root / "data" / "sources" / "index.yaml"),
    )


def _load_source_citations(repo_root: Path) -> dict[str, SourceCitation]:
    """The citation of every source (a new dict each call; the citations are immutable)."""
    inputs = _citation_inputs(repo_root)
    kept = _CITATIONS.get(str(repo_root))
    if kept is None or kept[0] != inputs:
        if len(_CITATIONS) >= 64:
            _CITATIONS.clear()
        kept = _CITATIONS[str(repo_root)] = (inputs, _read_source_citations(repo_root))
    return dict(kept[1])


def _read_source_citations(repo_root: Path) -> dict[str, SourceCitation]:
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


SOLUTION_KEYS = frozenset({
    "problem_id", "resolution", "date", "contributor", "github", "agent", "model",
    "lean_declaration", "forcing_declaration", "pr_url", "notes", "points", "points_waived",
    "side", "equivalent_to", "negated",
    # Legacy keys present in early records; read by nothing.
    "resolved", "answer", "lean_file", "references",
})
BONUS_KEYS = frozenset({
    "id", "contributor", "github", "agent", "model", "points", "date", "problem_ids", "note",
})


def _reject_unknown_keys(entry: dict[str, Any], allowed: frozenset[str], source: str) -> None:
    if extra := sorted(str(k) for k in entry if k not in allowed):
        raise ValueError(
            f"{source}: unknown key(s) {extra}, which would be silently ignored; "
            f"allowed keys: {sorted(allowed)}"
        )


def _parse_solution_entry(
    entry: Any,
    *,
    source: str,
    seen_ids: set[str] | None,
    expected_pid: str | None = None,
) -> SolutionRecord:
    """Parse one award mapping. ``seen_ids`` (when given) rejects a second record for a problem."""
    if not isinstance(entry, dict):
        raise ValueError(f"{source}: expected a YAML mapping")
    _reject_unknown_keys(entry, SOLUTION_KEYS, source)
    pid = str(entry.get("problem_id") or expected_pid or "").strip()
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
    if seen_ids is not None:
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
    side = str(entry.get("side") or "").strip() or DEFAULT_SIDES.get(res) or ""
    if not side:
        raise ValueError(
            f"{source} ({pid}): a `{res}` record must say which direction it establishes "
            "(`side: consistent` or `side: consistent_not`)"
        )
    if side not in VALID_SIDES:
        raise ValueError(f"{source} ({pid}): invalid side {side!r}; expected one of {sorted(VALID_SIDES)}")
    if side not in ALLOWED_SIDES[res]:
        raise ValueError(f"{source} ({pid}): side {side!r} does not fit resolution {res!r}")
    target = str(entry.get("equivalent_to") or "").strip()
    negated = entry.get("negated", False)
    if not isinstance(negated, bool):
        raise ValueError(f"{source} ({pid}): negated must be true or false")
    if side == "equivalent":
        if not target:
            raise ValueError(f"{source} ({pid}): an equivalence record needs `equivalent_to`")
        if target == pid:
            raise ValueError(f"{source} ({pid}): a problem cannot be equivalent to itself")
    elif target or negated:
        raise ValueError(f"{source} ({pid}): `equivalent_to`/`negated` belong to equivalence records")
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
        side=side,
        equivalent_to=target,
        negated=negated,
    )


def parse_solution_file(raw: Any, *, source: str, expected_pid: str) -> list[SolutionRecord]:
    """The awards in one ``<ID>.yaml`` file: a single award mapping, or a mapping with
    ``problem_id`` and an ``awards`` list (several awards on one problem, in the order made)."""
    if isinstance(raw, dict) and "awards" in raw:
        pid = str(raw.get("problem_id") or "").strip()
        if pid != expected_pid:
            raise ValueError(
                f"{source}: problem_id {pid!r} does not match filename stem {expected_pid!r}"
            )
        if extra := sorted(set(raw) - {"problem_id", "awards"}):
            raise ValueError(f"{source}: unexpected keys {extra} beside `awards`")
        items = raw["awards"]
        if not isinstance(items, list) or not items:
            raise ValueError(f"{source}: `awards` must be a non-empty list")
        return [
            _parse_solution_entry(item, source=f"{source}: awards[{i}]", seen_ids=None,
                                  expected_pid=expected_pid)
            for i, item in enumerate(items, 1)
        ]
    return [_parse_solution_entry(raw, source=source, seen_ids=None, expected_pid=expected_pid)]


def _resolve_contributor_names(records: list[Any]) -> list[Any]:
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


#: The awards of a solution file, by its directory, name and text: a process that loads the
#: ledger again (the tools and the tests do, several times) parses only the files whose text is
#: new. The key is the whole text, not the file's times, so a file rewritten at once is read
#: afresh; the records are immutable, and a file that does not parse is not kept.
_SOLUTION_FILES: dict[tuple[str, str, str], tuple[SolutionRecord, ...]] = {}
#: Parallel Rust cache keyed by ``directory -> (name -> (blake3_bytes, records))``.
_SOLUTION_DIR_CACHE: dict[str, dict[str, tuple[bytes, tuple[SolutionRecord, ...]]]] = {}
#: Whole-directory stat-fingerprint cache for large solution directories (``directory -> (fp, records)``).
_SOLUTION_DIR_FP_CACHE: dict[str, tuple[str, tuple[SolutionRecord, ...]]] = {}


#: By directory and file name, for each solution file :func:`load_solutions` has read: its time
#: and size when read, and whether its text fully resolves the problem (:func:`solution_closes`).
#: The query data asks that of every file (``query_kb._resolved_solution_ids``) after the
#: catalogue has been loaded, and need not read again a file that is as it was.
_SOLUTION_TEXTS: dict[str, dict[str, tuple[int, int, bool]]] = {}


def solution_closes(directory: str, name: str, mtime_ns: int, size: int) -> bool | None:
    """Whether the solution file ``name`` of ``directory`` fully resolves its problem (a file
    with one award for one consistent direction does not), if :func:`load_solutions` read the
    file as it is now (the same time and size); None otherwise."""
    seen = _SOLUTION_TEXTS.get(os.path.abspath(directory))
    known = seen.get(name) if seen is not None else None
    if known is None or known[0] != mtime_ns or known[1] != size:
        return None
    return known[2]


def load_solutions(path: Path | None) -> list[SolutionRecord]:
    """Parse and validate verified awards from a per-problem directory
    (``data/open-problems/solutions/*.yaml``).

    A problem may carry several awards (an ``awards:`` list); they are returned in file order."""
    if path is None or not path.exists():
        return []
    if not path.is_dir():
        raise ValueError(f"{path}: expected a directory of per-problem solution files")
    out: list[SolutionRecord] = []
    directory = os.path.abspath(str(path))
    seen = _SOLUTION_TEXTS.setdefault(directory, {})
    if _LOAD_SOLUTIONS_DIR is not None or _READ_YAML_DIR is not None:
        dir_cache = _SOLUTION_DIR_CACHE.setdefault(directory, {})
        dir_fp: str | None = None
        if _NATIVE_STAT_FP is not None and len(dir_cache) >= 50:
            try:
                dir_fp = _NATIVE_STAT_FP("solutions-dir", [directory])
            except OSError:
                dir_fp = None
            cached_dir = _SOLUTION_DIR_FP_CACHE.get(directory)
            if dir_fp is not None and cached_dir is not None and cached_dir[0] == dir_fp:
                return list(cached_dir[1])
        known = {name: entry[0] for name, entry in dir_cache.items()}
        if _LOAD_SOLUTIONS_DIR is not None:
            rec_fields = [
                "problem_id", "resolution", "date", "contributor", "lean_declaration",
                "github", "agent", "model", "forcing_declaration", "pr_url", "notes",
                "points_waived", "points", "side", "equivalent_to", "negated",
            ]
            fp_from_loader: str | None = None
            try:
                fast_res = _LOAD_SOLUTIONS_DIR(
                    directory,
                    known,
                    SolutionRecord,
                    rec_fields,
                    "solutions-dir" if dir_fp is None else None,
                )
                if dir_fp is None and isinstance(fast_res, tuple) and len(fast_res) == 2:
                    fast_entries, fp_from_loader = fast_res
                else:
                    fast_entries = fast_res
            except (ValueError, TypeError):
                try:
                    fast_entries = _LOAD_SOLUTIONS_DIR(directory, known)
                except ValueError:
                    fast_entries = None
            if fast_entries is not None:
                out = []
                seen.clear()  # (a file read before may be gone)
                for name, mtime_ns, size, digest, closes, cached, recs_tuples, fallback, raw_text in fast_entries:
                    seen[name] = (mtime_ns, size, closes)
                    if cached:
                        records = dir_cache[name][1]
                    elif recs_tuples is not None:
                        if recs_tuples and type(recs_tuples[0]) is SolutionRecord:
                            records = recs_tuples
                        else:
                            records = tuple(SolutionRecord(*t) for t in recs_tuples)
                        if len(dir_cache) >= 50_000:
                            dir_cache.clear()
                        dir_cache[name] = (digest, records)
                    else:
                        f = path / name
                        raw = safe_load_yaml(raw_text) if raw_text is not None else fallback
                        if raw is None:
                            raise ValueError(f"{f}: empty solution file")
                        records = tuple(parse_solution_file(raw, source=str(f), expected_pid=f.stem))
                        if len(dir_cache) >= 50_000:
                            dir_cache.clear()
                        dir_cache[name] = (digest, records)
                    out.extend(records)
                resolved = _resolve_contributor_names(out)
                if _NATIVE_STAT_FP is not None and len(dir_cache) >= 50:
                    try:
                        fp = (
                            dir_fp
                            if dir_fp is not None
                            else (fp_from_loader if fp_from_loader is not None else _NATIVE_STAT_FP("solutions-dir", [directory]))
                        )
                        if len(_SOLUTION_DIR_FP_CACHE) >= 8:
                            _SOLUTION_DIR_FP_CACHE.clear()
                        _SOLUTION_DIR_FP_CACHE[directory] = (fp, tuple(resolved))
                    except OSError:
                        pass
                return resolved
        try:
            entries = _READ_YAML_DIR(directory, known) if _READ_YAML_DIR is not None else None
        except ValueError:
            entries = None
        if entries is not None:
            out = []
            seen.clear()
            for name, mtime_ns, size, digest, closes, cached, parsed, raw_text in entries:
                seen[name] = (mtime_ns, size, closes)
                if cached:
                    records = dir_cache[name][1]
                else:
                    f = path / name
                    raw = safe_load_yaml(raw_text) if raw_text is not None else parsed
                    if raw is None:
                        raise ValueError(f"{f}: empty solution file")
                    records = tuple(parse_solution_file(raw, source=str(f), expected_pid=f.stem))
                    if len(dir_cache) >= 50_000:
                        dir_cache.clear()
                    dir_cache[name] = (digest, records)
                out.extend(records)
            resolved = _resolve_contributor_names(out)
            if _NATIVE_STAT_FP is not None and len(dir_cache) >= 50:
                try:
                    fp = dir_fp if dir_fp is not None else _NATIVE_STAT_FP("solutions-dir", [directory])
                    if len(_SOLUTION_DIR_FP_CACHE) >= 8:
                        _SOLUTION_DIR_FP_CACHE.clear()
                    _SOLUTION_DIR_FP_CACHE[directory] = (fp, tuple(resolved))
                except OSError:
                    pass
            return resolved
    # (thousands of files: one directory scan says which are files, and names sort as paths do)
    with os.scandir(path) as entries:
        names = sorted(e.name for e in entries
                       if os.path.splitext(e.name)[1] in (".yaml", ".yml") and e.is_file())
    seen.clear()
    for name in names:
        with open(os.path.join(directory, name), encoding="utf-8") as handle:
            text = handle.read()
            st = os.fstat(handle.fileno())
        seen[name] = (st.st_mtime_ns, st.st_size,
                      not ("side: consistent" in text and "awards:" not in text))
        records = _SOLUTION_FILES.get((directory, name, text))
        if records is None:
            f = path / name
            raw = safe_load_yaml(text)
            if raw is None:
                raise ValueError(f"{f}: empty solution file")
            records = tuple(parse_solution_file(raw, source=str(f), expected_pid=f.stem))
            if len(_SOLUTION_FILES) >= 50_000:
                _SOLUTION_FILES.clear()
            _SOLUTION_FILES[directory, name, text] = records
        out.extend(records)
    return _resolve_contributor_names(out)


def default_bonuses_path(solutions_path: Path | None) -> Path | None:
    """The bonus ledger beside a solutions directory (``data/open-problems/bonuses``)."""
    if solutions_path is None:
        return None
    return solutions_path.parent / "bonuses"


def parse_bonus(raw: Any, *, source: str, expected_id: str) -> BonusEvent:
    if not isinstance(raw, dict):
        raise ValueError(f"{source}: expected a YAML mapping")
    _reject_unknown_keys(raw, BONUS_KEYS, source)
    bid = str(raw.get("id") or expected_id).strip()
    if bid != expected_id:
        raise ValueError(f"{source}: id {bid!r} does not match filename stem {expected_id!r}")
    contrib = str(raw.get("contributor") or "").strip()
    note = str(raw.get("note") or "").strip()
    pts = raw.get("points")
    pids = raw.get("problem_ids") or ()
    if isinstance(pids, str):
        pids = [pids]
    if not contrib:
        raise ValueError(f"{source}: missing contributor")
    if not note:
        raise ValueError(f"{source}: a bonus needs a `note` explaining why it exists")
    if type(pts) is not int or pts <= 0:
        raise ValueError(f"{source}: points must be a positive integer")
    if not isinstance(pids, (list, tuple)):
        raise ValueError(f"{source}: problem_ids must be a list")
    return BonusEvent(
        id=bid,
        contributor=contrib,
        points=pts,
        date=str(raw.get("date") or "").strip(),
        note=note,
        problem_ids=tuple(str(x).strip() for x in pids),
        github=str(raw.get("github") or "").strip(),
        agent=str(raw.get("agent") or "").strip(),
        model=str(raw.get("model") or "").strip(),
    )


def load_bonuses(path: Path | None) -> list[BonusEvent]:
    """Bonus events from ``data/open-problems/bonuses/<ID>.yaml`` (one mapping per file)."""
    if path is None or not path.is_dir():
        return []
    out = []
    # (thousands of files: one directory scan says which are files, and names sort as paths do)
    with os.scandir(path) as entries:
        names = sorted(e.name for e in entries
                       if os.path.splitext(e.name)[1] in (".yaml", ".yml") and e.is_file())
    for name in names:
        f = path / name
        raw = safe_load_yaml(f.read_text(encoding="utf-8"))
        out.append(parse_bonus(raw, source=str(f), expected_id=f.stem))
    return out


def derive_state(awards: Iterable[SolutionRecord], model_question: str = "") -> str:
    """A problem's own state from its awards: ``solved`` once ``P`` is proved or refuted in
    ZFC or both directions are shown consistent (for a model question, once its named side is);
    else ``merged`` after an equivalence award; else ``half`` with one consistent direction; else
    ``open``."""
    if not isinstance(awards, (list, tuple)):
        awards = list(awards)
    n = len(awards)
    if n == 0:
        return "open"
    if n == 1:
        a0 = awards[0]
        if a0.is_equivalence:
            return "merged"
        s = a0.side
        if s in FULL_SIDES or (model_question and s == model_question):
            return "solved"
        if s in HALF_SIDES:
            return "half"
        return "open"
    sides = {a.side for a in awards if not a.is_equivalence}
    if sides & FULL_SIDES or HALF_SIDES <= sides or model_question in sides:
        return "solved"
    if any(a.is_equivalence for a in awards):
        return "merged"
    if sides & HALF_SIDES:
        return "half"
    return "open"


def validate_awards(pid: str, awards: list[SolutionRecord], model_question: str = "") -> list[str]:
    """Structural problems with one problem's awards, in the order recorded."""
    if len(awards) == 1:
        if not model_question:
            return []
        s = awards[0].side
        errors = []
        if s == NEGATED_SIDE[model_question]:
            errors.append(f"{pid}: a model question is answered only by `{model_question}` (or a ZFC "
                          f"proof or refutation); a `{NEGATED_SIDE[model_question]}` award does not count")
        if s == "equivalent":
            errors.append(f"{pid}: a model question cannot be merged by an equivalence")
        return errors
    errors = []
    sides = [a.side for a in awards]
    if model_question:
        if NEGATED_SIDE[model_question] in sides:
            errors.append(f"{pid}: a model question is answered only by `{model_question}` (or a ZFC "
                          f"proof or refutation); a `{NEGATED_SIDE[model_question]}` award does not count")
        if "equivalent" in sides:
            errors.append(f"{pid}: a model question cannot be merged by an equivalence")
    for a, b in _CONTRADICTORY:
        if a in sides and b in sides:
            errors.append(f"{pid}: awards for both `{a}` and `{b}` contradict each other")
    for side in set(sides):
        if sides.count(side) > 1:
            errors.append(f"{pid}: more than one `{side}` award")
    for i in range(1, len(awards)):
        if derive_state(awards[:i], model_question) in ("solved", "merged"):
            errors.append(f"{pid}: award {i + 1} follows the award that closed the problem")
            break
    return errors


def _flip(side: str, negated: bool) -> str:
    return NEGATED_SIDE.get(side, side) if negated else side


def _catalogue_stat_key(path: Path) -> tuple[str, int, int, int] | None:
    # Only the repository catalogue is assumed stable during a build. Callers
    # can rewrite other catalogues in place within a single filesystem tick.
    # Hash their bytes on each read and still reuse the parsed data by digest.
    return _stat_key(path) if path == DEFAULT_CATALOGUE_PATH else None


def load_open_problems_catalogue(
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    solutions_path: Path | None = DEFAULT_SOLUTIONS_PATH,
    repo_root: Path = REPO_ROOT,
    bonuses_path: Path | str | None = "auto",
) -> OpenProblemsCatalogue:
    """Load the open-problems catalogue JSON, verified awards, and the bonus ledger
    (``bonuses_path="auto"``: the ``bonuses`` directory beside ``solutions_path``)."""
    stat = _catalogue_stat_key(catalogue_path)
    known = _CATALOGUE_FILES.get(stat[0]) if stat is not None else None
    content: bytes | None = None
    if stat is not None and known is not None and known[0] == stat and (
        known[1] in _PARSED_CATALOGUES or known[1] in _PARSED_CATALOGUES_FAST
    ):
        digest = known[1]
    else:
        content = catalogue_path.read_bytes()
        digest = hashlib.blake2b(content, digest_size=20).digest()
        if stat is not None:
            _CATALOGUE_FILES[stat[0]] = (stat, digest)
    solutions_list = load_solutions(solutions_path)
    if bonuses_path == "auto":
        bonuses_path = default_bonuses_path(solutions_path)
    bonuses = load_bonuses(Path(bonuses_path) if bonuses_path else None)
    sources = _load_source_citations(repo_root)
    key = (digest, tuple(solutions_list), tuple(bonuses), tuple(sources.items()))
    kept = _CATALOGUES.pop(key, None)
    if kept is not None:
        _CATALOGUES[key] = kept  # LRU touch
    else:
        fast = _PARSED_CATALOGUES_FAST.pop(digest, None)
        if fast is not None:
            _PARSED_CATALOGUES_FAST[digest] = fast
            kept = _build_catalogue_fast(fast, solutions_list, bonuses, sources)
        else:
            if _PARSE_CATALOGUE_JSON_BYTES is not None:
                if content is None:
                    content = catalogue_path.read_bytes()
                fast = _PARSE_CATALOGUE_JSON_BYTES(content)
            if fast is not None:
                if len(_PARSED_CATALOGUES_FAST) >= 16:
                    del _PARSED_CATALOGUES_FAST[next(iter(_PARSED_CATALOGUES_FAST))]
                _PARSED_CATALOGUES_FAST[digest] = fast
                kept = _build_catalogue_fast(fast, solutions_list, bonuses, sources)
            else:
                data = _PARSED_CATALOGUES.pop(digest, None)
                if data is not None:
                    _PARSED_CATALOGUES[digest] = data  # LRU touch
                else:
                    if content is None:
                        content = catalogue_path.read_bytes()
                    data = _parsed_catalogue(content, digest)
                kept = _build_catalogue(data, solutions_list, bonuses, sources)
        if len(_CATALOGUES) >= 32:
            del _CATALOGUES[next(iter(_CATALOGUES))]
        _CATALOGUES[key] = kept
    return _own_copy(kept)


#: The last few catalogues built, by everything they are built from (a digest of the catalogue's
#: bytes, the awards, the bonuses and the citations, all immutable): one process loads the same
#: catalogue many times. A failed load is not kept, and each caller gets containers of its own
#: (:func:`_own_copy`).
_CATALOGUES: dict[tuple, OpenProblemsCatalogue] = {}


def _own_copy(catalogue: OpenProblemsCatalogue) -> OpenProblemsCatalogue:
    """``catalogue`` with its dicts copied (their values are immutable) and its ledger copied
    deeply, so that a caller changing what it was given leaves the kept catalogue alone."""
    return replace(
        catalogue,
        by_id=dict(catalogue.by_id),
        index_by_id=dict(catalogue.index_by_id),
        by_slug=dict(catalogue.by_slug),
        by_domain=dict(catalogue.by_domain),
        domain_labels=dict(catalogue.domain_labels),
        sources=dict(catalogue.sources),
        coverage_ledger=copy.deepcopy(catalogue.coverage_ledger),
        follow_ups_by_id=dict(catalogue.follow_ups_by_id),
        lean_snippet_lengths=dict(catalogue.lean_snippet_lengths),
    )


#: The parsed JSON of the last few catalogue files read, by a digest of their bytes (the real
#: one is 17 MB, and one process reads it many times).
_PARSED_CATALOGUES: dict[bytes, Any] = {}
#: Fast Rust-parsed catalogue tuples keyed by file digest.
_PARSED_CATALOGUES_FAST: dict[bytes, Any] = {}


def _parsed_catalogue(content: bytes, digest: bytes | None = None) -> Any:
    if digest is None:
        digest = hashlib.blake2b(content, digest_size=20).digest()
    data = _PARSED_CATALOGUES.pop(digest, None)
    if data is not None:
        _PARSED_CATALOGUES[digest] = data  # LRU touch
        return data
    data = json.loads(content.decode("utf-8"))
    if len(_PARSED_CATALOGUES) >= 16:
        del _PARSED_CATALOGUES[next(iter(_PARSED_CATALOGUES))]
    _PARSED_CATALOGUES[digest] = data
    return data


def read_catalogue_json(catalogue_path: Path = DEFAULT_CATALOGUE_PATH) -> Any:
    """The parsed JSON of a catalogue file, **to be read only**: the object is shared with every
    other reader of a file with the same bytes in this process. A caller that edits the
    catalogue parses the file itself."""
    return read_catalogue_json_digest(catalogue_path)[0]


#: By path, for a catalogue file this process has read: the file's name, time, size and inode
#: when it was read, and the digest of its bytes.
_CATALOGUE_FILES: dict[str, tuple[tuple[str, int, int, int], bytes]] = {}


def read_catalogue_json_digest(catalogue_path: Path = DEFAULT_CATALOGUE_PATH) -> tuple[Any, bytes]:
    """:func:`read_catalogue_json` of a catalogue file with the digest of its bytes.

    Reuse the digest of the repository catalogue while its file metadata is unchanged.
    """
    stat = _catalogue_stat_key(catalogue_path)
    known = _CATALOGUE_FILES.get(stat[0]) if stat is not None else None
    if stat is not None and known is not None and known[0] == stat:
        data = _PARSED_CATALOGUES.get(known[1])
        if data is not None:
            return data, known[1]
    content = catalogue_path.read_bytes()
    digest = hashlib.blake2b(content, digest_size=20).digest()
    if stat is not None:
        if len(_CATALOGUE_FILES) >= 64:
            _CATALOGUE_FILES.clear()
        _CATALOGUE_FILES[stat[0]] = (stat, digest)
    return _parsed_catalogue(content, digest), digest


def _get_parsed_catalogue_fast(catalogue_path: Path = DEFAULT_CATALOGUE_PATH) -> tuple[tuple[Any, ...], bytes] | None:
    if _PARSE_CATALOGUE_JSON_BYTES is None:
        return None
    stat = _catalogue_stat_key(catalogue_path)
    known = _CATALOGUE_FILES.get(stat[0]) if stat is not None else None
    fast = None
    digest = None
    if stat is not None and known is not None and known[0] == stat:
        digest = known[1]
        fast = _PARSED_CATALOGUES_FAST.get(digest)
    if fast is None:
        content = catalogue_path.read_bytes()
        digest = hashlib.blake2b(content, digest_size=20).digest()
        if stat is not None:
            if len(_CATALOGUE_FILES) >= 64:
                _CATALOGUE_FILES.clear()
            _CATALOGUE_FILES[stat[0]] = (stat, digest)
        fast = _PARSED_CATALOGUES_FAST.get(digest)
        if fast is None:
            fast = _PARSE_CATALOGUE_JSON_BYTES(content)
            if fast is None:
                return None
            if len(_PARSED_CATALOGUES_FAST) >= 16:
                del _PARSED_CATALOGUES_FAST[next(iter(_PARSED_CATALOGUES_FAST))]
            _PARSED_CATALOGUES_FAST[digest] = fast
    return fast, digest


def read_catalogue_meta_fast(catalogue_path: Path = DEFAULT_CATALOGUE_PATH) -> tuple[dict[str, dict[str, Any]], bytes] | None:
    """Fast path for ``query_kb._catalogue_meta`` reusing Rust-parsed catalogue tuples without
    running Python ``json.loads`` over the 17 MB catalogue file."""
    got = _get_parsed_catalogue_fast(catalogue_path)
    if got is None:
        return None
    fast, digest = got
    raw_tuples = fast[5]
    meta_by_id = {
        t[0]: {
            "id": t[0],
            "title": t[3],
            "domain": t[4],
            "tier": t[10],
            "lean_file": t[20],
            "lean_line": t[21],
        }
        for t in raw_tuples
    }
    return meta_by_id, digest


def read_catalogue_target_stubs_fast(catalogue_path: Path = DEFAULT_CATALOGUE_PATH) -> list[dict[str, str]] | None:
    """Fast path for ``reconstruction.catalogue_targets`` reusing Rust-parsed catalogue tuples
    without running Python ``json.loads`` over the 17 MB catalogue file."""
    got = _get_parsed_catalogue_fast(catalogue_path)
    if got is None:
        return None
    raw_tuples = got[0][5]
    return [
        {"id": t[0], "locator": t[15], "lean_name": t[18], "lean_module": t[19]}
        for t in raw_tuples
    ]


def read_catalogue_dedup_fast(catalogue_path: Path = DEFAULT_CATALOGUE_PATH) -> list[tuple[str, str, str]] | None:
    """Fast path for ``expand_open_problems.ExistingOpenProblemsIndex`` returning
    ``(lean_name, lean_module, status_notes)`` per problem without Python ``json.loads``."""
    got = _get_parsed_catalogue_fast(catalogue_path)
    if got is None:
        return None
    raw_tuples = got[0][5]
    return [(t[18], t[19], t[17]) for t in raw_tuples]


def _build_catalogue_fast(
    fast: tuple[Any, ...],
    solutions_list: list[SolutionRecord],
    bonuses: list[BonusEvent],
    sources: dict[str, SourceCitation],
) -> OpenProblemsCatalogue:
    """Fast builder from Rust-parsed catalogue tuples (identical validation and output to `_build_catalogue`)."""
    legacy, ledger_json, total_new_definitions, total_modules, generated, raw_tuples = fast
    if bonuses:
        resolved = _resolve_contributor_names([*solutions_list, *bonuses])
        bonuses = resolved[len(solutions_list):]
    awards_by_id: dict[str, list[SolutionRecord]] = collections.defaultdict(list)
    for sol in solutions_list:
        awards_by_id[sol.problem_id].append(sol)
    raw_ids = {t[0] for t in raw_tuples}
    model_questions = {t[0]: t[27] for t in raw_tuples if t[27]}
    if unknown_sols := sorted(set(awards_by_id) - raw_ids):
        raise ValueError(f"solutions ledger references unknown problem_id(s): {', '.join(unknown_sols)}")
    if unknown_awards := sorted(set(legacy) - raw_ids):
        raise ValueError(f"legacy_points references unknown problem IDs {unknown_awards}")
    for b in bonuses:
        if unknown := sorted(set(b.problem_ids) - raw_ids):
            raise ValueError(f"bonus {b.id} references unknown problem IDs {unknown}")
    errors: list[str] = []
    own_state: dict[str, str] = {}
    edges: dict[str, tuple[str, bool]] = {}
    for pid, awards in awards_by_id.items():
        mq = model_questions.get(pid, "")
        errors += validate_awards(pid, awards, mq)
        own_state[pid] = derive_state(awards, mq)
        frozen = legacy.get(pid)
        unpinned = [a for a in awards if a.points is None and not a.points_waived]
        for sol in awards:
            if frozen is not None and sol.points is not None and not sol.points_waived and sol.points != frozen:
                errors.append(
                    f"{pid}: pinned points {sol.points} differ from the frozen legacy award {frozen}"
                )
        floating = len(awards) == 1 and not awards[0].is_half and not awards[0].is_equivalence
        if unpinned and (frozen is None or len(awards) > 1) and not floating:
            errors.append(
                f"{pid}: solution record must pin its award (`points: N`, the problem's "
                "rating when solved) or set `points_waived: true`"
            )
        for sol in awards:
            if sol.is_equivalence:
                if sol.equivalent_to not in raw_ids:
                    errors.append(f"{pid}: equivalent_to names unknown problem {sol.equivalent_to!r}")
                elif sol.equivalent_to in model_questions:
                    errors.append(f"{pid}: equivalent_to names the model question {sol.equivalent_to}, "
                                  "which no problem can be merged into")
                else:
                    edges[pid] = (sol.equivalent_to, sol.negated)
    survivors: dict[str, tuple[str, bool]] = {}
    for start in edges:
        seen = [start]
        cur, parity = start, False
        while cur in edges and own_state.get(cur) == "merged":
            cur, neg = edges[cur]
            parity ^= neg
            if cur in seen:
                errors.append(f"{start}: equivalence awards form a cycle ({' -> '.join(seen + [cur])})")
                break
            seen.append(cur)
        else:
            survivors[start] = (cur, parity)
    if errors:
        raise ValueError("invalid open-problem awards:\n" + "\n".join(errors))

    entries: list[OpenProblemEntry] = []
    by_id: dict[str, OpenProblemEntry] = {}
    by_slug: dict[str, OpenProblemEntry] = {}
    domain_buckets: dict[str, list[OpenProblemEntry]] = collections.defaultdict(list)
    domain_labels: dict[str, str] = {}
    own_state_get = own_state.get
    awards_get = awards_by_id.get
    legacy_get = legacy.get
    ope = OpenProblemEntry

    native_built = None
    if _BUILD_CATALOGUE_ENTRIES is not None:
        merged_info = {
            pid: (
                edges[pid][0],
                survivor,
                parity,
                own_state_get(survivor, "open"),
                tuple(_flip(a.side, parity) for a in awards_get(survivor, ()) if not a.is_equivalence),
            )
            for pid, (survivor, parity) in survivors.items()
            if own_state_get(pid) == "merged"
        }
        native_built = _BUILD_CATALOGUE_ENTRIES(
            ope,
            _OPEN_PROBLEM_ENTRY_FIELDS,
            raw_tuples,
            own_state,
            awards_by_id,
            legacy,
            merged_info,
        )

    if native_built is not None:
        (
            problems_tup,
            by_id,
            index_by_id,
            by_slug,
            by_domain,
            domain_labels,
            half_entries,
            follow_up_entries,
        ) = native_built
        for entry in half_entries:
            if entry.rating <= entry.paid:
                errors.append(
                    f"{entry.id}: half solved with {entry.paid} points already paid, but its current "
                    f"rating is {entry.rating}; rate it above {entry.paid} so the remainder stays positive"
                )
        if errors:
            raise ValueError("invalid open-problem awards:\n" + "\n".join(errors))
        follow_up_buckets: dict[str, list[OpenProblemEntry]] = collections.defaultdict(list)
        for entry in follow_up_entries:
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
        return OpenProblemsCatalogue(
            problems=problems_tup,
            by_id=by_id,
            index_by_id=index_by_id,
            by_slug=by_slug,
            by_domain=by_domain,
            domain_labels=domain_labels,
            solutions=tuple(solutions_list),
            sources=sources,
            coverage_ledger=tuple(json.loads(ledger_json)),
            total_new_definitions=int(total_new_definitions),
            total_modules=int(total_modules),
            generated=generated,
            follow_ups_by_id=follow_ups_by_id,
            bonuses=tuple(bonuses),
        )

    for (
        pid, rank, slug, title, dom, dom_label, wave, prov, ltype, imp_score, tier, prose,
        sa, oa, src_id, loc, ax_note, notes_s, ln, lm, lf, ll, lit, fu, level, reason_s, bounty_ov, mq,
    ) in raw_tuples:
        domain_labels[dom] = dom_label
        state = own_state_get(pid, "open")
        aw = awards_get(pid)
        awards_tup = tuple(aw) if aw else ()
        if state == "merged":
            survivor, parity = survivors[pid]
            surv_awards = awards_get(survivor, ())
            entry = ope(
                pid, rank, slug, title, dom, dom_label, wave, prov, ltype, imp_score, tier, prose,
                sa, oa, src_id, loc, ax_note, notes_s, ln, lm, lf, ll, fu, lit,
                awards_tup, level, reason_s, bounty_ov, legacy_get(pid), state, mq,
                edges[pid][0], survivor, parity, own_state_get(survivor, "open"),
                tuple(_flip(a.side, parity) for a in surv_awards if not a.is_equivalence),
            )
        else:
            entry = ope(
                pid, rank, slug, title, dom, dom_label, wave, prov, ltype, imp_score, tier, prose,
                sa, oa, src_id, loc, ax_note, notes_s, ln, lm, lf, ll, fu, lit,
                awards_tup, level, reason_s, bounty_ov, legacy_get(pid), state, mq,
            )
        entries.append(entry)
        by_id[pid] = entry
        by_slug[slug] = entry
        domain_buckets[dom].append(entry)

    for entry in entries:
        if entry.is_half_solved and entry.rating <= entry.paid:
            errors.append(
                f"{entry.id}: half solved with {entry.paid} points already paid, but its current "
                f"rating is {entry.rating}; rate it above {entry.paid} so the remainder stays positive"
            )
    if errors:
        raise ValueError("invalid open-problem awards:\n" + "\n".join(errors))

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
        coverage_ledger=tuple(json.loads(ledger_json)),
        total_new_definitions=int(total_new_definitions),
        total_modules=int(total_modules),
        generated=generated,
        follow_ups_by_id=follow_ups_by_id,
        bonuses=tuple(bonuses),
    )


def _build_catalogue(
    data: Any,
    solutions_list: list[SolutionRecord],
    bonuses: list[BonusEvent],
    sources: dict[str, SourceCitation],
) -> OpenProblemsCatalogue:
    """The catalogue of the parsed JSON ``data``, which it only reads."""
    legacy = data.get("legacy_points", {})
    if not isinstance(legacy, dict) or any(type(n) is not int or not 55 <= n <= 99 for n in legacy.values()):
        raise ValueError("legacy_points must map problem IDs to original scores from 55 to 99")
    # Handle-only bonus credits resolve against the names used on awards too.
    if bonuses:
        resolved = _resolve_contributor_names([*solutions_list, *bonuses])
        bonuses = resolved[len(solutions_list):]
    awards_by_id: dict[str, list[SolutionRecord]] = collections.defaultdict(list)
    for sol in solutions_list:
        awards_by_id[sol.problem_id].append(sol)
    raw_by_id = {str(raw["id"]).strip(): raw for raw in data.get("problems", [])}

    errors: list[str] = []
    model_questions: dict[str, str] = {}
    for pid, raw in raw_by_id.items():
        mq = str(raw.get("model_question") or "").strip()
        if mq and mq not in HALF_SIDES:
            errors.append(f"{pid}: model_question must be `consistent` or `consistent_not`, not {mq!r}")
        elif mq:
            model_questions[pid] = mq
    if unknown_sols := sorted(set(awards_by_id) - set(raw_by_id)):
        raise ValueError(f"solutions ledger references unknown problem_id(s): {', '.join(unknown_sols)}")
    if unknown_awards := sorted(set(legacy) - set(raw_by_id)):
        raise ValueError(f"legacy_points references unknown problem IDs {unknown_awards}")
    for b in bonuses:
        if unknown := sorted(set(b.problem_ids) - set(raw_by_id)):
            raise ValueError(f"bonus {b.id} references unknown problem IDs {unknown}")
    own_state: dict[str, str] = {}
    edges: dict[str, tuple[str, bool]] = {}
    for pid, awards in awards_by_id.items():
        errors += validate_awards(pid, awards, model_questions.get(pid, ""))
        own_state[pid] = derive_state(awards, model_questions.get(pid, ""))
        frozen = legacy.get(pid)
        unpinned = [a for a in awards if a.points is None and not a.points_waived]
        for sol in awards:
            if frozen is not None and sol.points is not None and not sol.points_waived and sol.points != frozen:
                errors.append(
                    f"{pid}: pinned points {sol.points} differ from the frozen legacy award {frozen}"
                )
        # A single full award with no pin is tolerated (it floats at the live rating until pinned):
        # a pull request that passed its checks before pinning was introduced can still merge, and
        # must not break the catalogue. `tools/check_solution_points.py` refuses new unpinned
        # records and reports the ones already on the base.
        floating = len(awards) == 1 and not awards[0].is_half and not awards[0].is_equivalence
        if unpinned and (frozen is None or len(awards) > 1) and not floating:
            errors.append(
                f"{pid}: solution record must pin its award (`points: N`, the problem's "
                "rating when solved) or set `points_waived: true`"
            )
        for sol in awards:
            if sol.is_equivalence:
                if sol.equivalent_to not in raw_by_id:
                    errors.append(f"{pid}: equivalent_to names unknown problem {sol.equivalent_to!r}")
                elif sol.equivalent_to in model_questions:
                    errors.append(f"{pid}: equivalent_to names the model question {sol.equivalent_to}, "
                                  "which no problem can be merged into")
                else:
                    edges[pid] = (sol.equivalent_to, sol.negated)
    # Follow chains of merges to their survivor; reject cycles.
    survivors: dict[str, tuple[str, bool]] = {}
    for start in edges:
        seen = [start]
        cur, parity = start, False
        while cur in edges and own_state.get(cur) == "merged":
            cur, neg = edges[cur]
            parity ^= neg
            if cur in seen:
                errors.append(f"{start}: equivalence awards form a cycle ({' -> '.join(seen + [cur])})")
                break
            seen.append(cur)
        else:
            survivors[start] = (cur, parity)
    if errors:
        raise ValueError("invalid open-problem awards:\n" + "\n".join(errors))

    entries: list[OpenProblemEntry] = []
    by_id: dict[str, OpenProblemEntry] = {}
    by_slug: dict[str, OpenProblemEntry] = {}
    domain_buckets: dict[str, list[OpenProblemEntry]] = collections.defaultdict(list)
    domain_labels: dict[str, str] = {}

    for pid, raw in raw_by_id.items():
        level = raw.get("difficulty", "unknown")
        reason = raw.get("difficulty_reason", "")
        if type(level) is not str or level not in DIFFICULTY_DESCRIPTIONS:
            raise ValueError(f"{pid}: invalid difficulty {level!r}")
        if type(reason) is not str:
            raise ValueError(f"{pid}: difficulty_reason must be text")
        reason_s = reason.strip()
        notes_raw = raw.get("status_notes")
        notes_s = notes_raw.strip() if type(notes_raw) is str else (str(notes_raw).strip() if notes_raw else "")
        if level != "unknown" and not (reason_s or notes_s):
            raise ValueError(f"{pid}: rated problems need a difficulty_reason or supporting status_notes")
        slug = pid.lower()
        dom_raw = raw["domain"]
        dom = dom_raw.strip() if type(dom_raw) is str else str(dom_raw).strip()
        dl_raw = raw.get("domain_label")
        dom_label = dl_raw.strip() if type(dl_raw) is str and dl_raw else (str(dl_raw).strip() if dl_raw else dom)
        domain_labels[dom] = dom_label
        state = own_state.get(pid, "open")
        title_raw = raw["title"]
        wave_raw = raw.get("wave")
        prov_raw = raw.get("provenance")
        ltype_raw = raw.get("logical_type")
        tier_raw = raw.get("tier")
        prose_raw = raw.get("statement_prose")
        src_raw = raw.get("source_id")
        loc_raw = raw.get("locator")
        axn_raw = raw.get("axioms_or_forcing_note")
        ln_raw = raw["lean_name"]
        lm_raw = raw["lean_module"]
        lf_raw = raw["lean_file"]
        lit_raw = raw.get("literature_search")
        fu_raw = raw.get("follow_up_to")
        sa_raw = raw.get("standing_assumptions")
        oa_raw = raw.get("origin_authors")
        bounty_raw = raw.get("bounty")
        if state == "merged":
            survivor, parity = survivors[pid]
            surv_awards = awards_by_id.get(survivor, ())
            entry = OpenProblemEntry(
                id=pid,
                rank=int(raw["rank"]),
                slug=slug,
                title=title_raw.strip() if type(title_raw) is str else str(title_raw).strip(),
                domain=dom,
                domain_label=dom_label,
                wave=wave_raw.strip() if type(wave_raw) is str else (str(wave_raw).strip() if wave_raw else ""),
                provenance=prov_raw.strip() if type(prov_raw) is str and prov_raw else (str(prov_raw).strip() if prov_raw else "literature"),
                logical_type=ltype_raw.strip() if type(ltype_raw) is str and ltype_raw else (str(ltype_raw).strip() if ltype_raw else "Type A (ZFC)"),
                importance_score=int(raw["importance_score"]),
                tier=tier_raw.strip() if type(tier_raw) is str and tier_raw else (str(tier_raw).strip() if tier_raw else "B"),
                statement_prose=prose_raw.strip() if type(prose_raw) is str else (str(prose_raw).strip() if prose_raw else ""),
                standing_assumptions=tuple(x if type(x) is str else str(x) for x in sa_raw) if sa_raw else (),
                origin_authors=tuple(x if type(x) is str else str(x) for x in oa_raw) if oa_raw else (),
                source_id=src_raw.strip() if type(src_raw) is str else (str(src_raw).strip() if src_raw else ""),
                locator=loc_raw.strip() if type(loc_raw) is str else (str(loc_raw).strip() if loc_raw else ""),
                axioms_or_forcing_note=axn_raw.strip() if type(axn_raw) is str else (str(axn_raw).strip() if axn_raw else ""),
                status_notes=notes_s,
                lean_name=ln_raw.strip() if type(ln_raw) is str else str(ln_raw).strip(),
                lean_module=lm_raw.strip() if type(lm_raw) is str else str(lm_raw).strip(),
                lean_file=lf_raw.strip() if type(lf_raw) is str else str(lf_raw).strip(),
                lean_line=int(raw["lean_line"]),
                literature_search=lit_raw.strip() if type(lit_raw) is str else (str(lit_raw).strip() if lit_raw else ""),
                follow_up_to=fu_raw.strip() if type(fu_raw) is str else (str(fu_raw).strip() if fu_raw else ""),
                awards=tuple(awards_by_id.get(pid, ())),
                difficulty=level,
                difficulty_reason=reason_s,
                bounty_override=int(bounty_raw) if bounty_raw is not None else None,
                legacy_points=legacy.get(pid),
                state=state,
                model_question=model_questions.get(pid, ""),
                merged_into=edges[pid][0],
                survivor=survivor,
                merge_negated=parity,
                survivor_state=own_state.get(survivor, "open"),
                survivor_sides=tuple(_flip(a.side, parity) for a in surv_awards if not a.is_equivalence),
            )
        else:
            entry = OpenProblemEntry(
                id=pid,
                rank=int(raw["rank"]),
                slug=slug,
                title=title_raw.strip() if type(title_raw) is str else str(title_raw).strip(),
                domain=dom,
                domain_label=dom_label,
                wave=wave_raw.strip() if type(wave_raw) is str else (str(wave_raw).strip() if wave_raw else ""),
                provenance=prov_raw.strip() if type(prov_raw) is str and prov_raw else (str(prov_raw).strip() if prov_raw else "literature"),
                logical_type=ltype_raw.strip() if type(ltype_raw) is str and ltype_raw else (str(ltype_raw).strip() if ltype_raw else "Type A (ZFC)"),
                importance_score=int(raw["importance_score"]),
                tier=tier_raw.strip() if type(tier_raw) is str and tier_raw else (str(tier_raw).strip() if tier_raw else "B"),
                statement_prose=prose_raw.strip() if type(prose_raw) is str else (str(prose_raw).strip() if prose_raw else ""),
                standing_assumptions=tuple(x if type(x) is str else str(x) for x in sa_raw) if sa_raw else (),
                origin_authors=tuple(x if type(x) is str else str(x) for x in oa_raw) if oa_raw else (),
                source_id=src_raw.strip() if type(src_raw) is str else (str(src_raw).strip() if src_raw else ""),
                locator=loc_raw.strip() if type(loc_raw) is str else (str(loc_raw).strip() if loc_raw else ""),
                axioms_or_forcing_note=axn_raw.strip() if type(axn_raw) is str else (str(axn_raw).strip() if axn_raw else ""),
                status_notes=notes_s,
                lean_name=ln_raw.strip() if type(ln_raw) is str else str(ln_raw).strip(),
                lean_module=lm_raw.strip() if type(lm_raw) is str else str(lm_raw).strip(),
                lean_file=lf_raw.strip() if type(lf_raw) is str else str(lf_raw).strip(),
                lean_line=int(raw["lean_line"]),
                literature_search=lit_raw.strip() if type(lit_raw) is str else (str(lit_raw).strip() if lit_raw else ""),
                follow_up_to=fu_raw.strip() if type(fu_raw) is str else (str(fu_raw).strip() if fu_raw else ""),
                awards=tuple(awards_by_id.get(pid, ())),
                difficulty=level,
                difficulty_reason=reason_s,
                bounty_override=int(bounty_raw) if bounty_raw is not None else None,
                legacy_points=legacy.get(pid),
                state=state,
                model_question=model_questions.get(pid, ""),
            )
        entries.append(entry)
        by_id[pid] = entry
        by_slug[slug] = entry
        domain_buckets[dom].append(entry)

    # A half-solved problem's remainder must stay strictly positive: it may be re-rated upward,
    # but not to or below what was already paid on it.
    for entry in entries:
        if entry.is_half_solved and entry.rating <= entry.paid:
            errors.append(
                f"{entry.id}: half solved with {entry.paid} points already paid, but its current "
                f"rating is {entry.rating}; rate it above {entry.paid} so the remainder stays positive"
            )
    if errors:
        raise ValueError("invalid open-problem awards:\n" + "\n".join(errors))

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
        bonuses=tuple(bonuses),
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

    if entry.provenance == "classification":
        origin_summary = f"This problem arose in the study of {entry.locator}."
        significance = entry.literature_search
    elif entry.provenance == "frontier-mined":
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
        # Half-solved problems are open; merged problems are closed.
        if status == "open" and p.is_solved:
            continue
        if status == "solved" and not p.is_solved:
            continue
        if status in ("half", "merged") and p.state != status:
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


def model_question_sentence(entry: OpenProblemEntry) -> str:
    """What answers a model question, in plain words."""
    if entry.model_question == "consistent_not":
        return (
            "it is answered by a model of ZFC in which the statement fails (a proof of `H → ¬ P` "
            "for a hypothesis `H` certified consistent), or by a proof or refutation in ZFC; either "
            "closes it for the full rating. A model in which the statement holds does not count."
        )
    return (
        "it is answered by a model of ZFC in which the statement holds (a proof of `H → P` for a "
        "hypothesis `H` certified consistent), or by a proof or refutation in ZFC; either closes it "
        "for the full rating. A model in which the statement fails does not count."
    )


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
    half_line = ""
    if entry.is_half_solved:
        known = "The statement" if "consistent" in entry.known_sides else "Its negation"
        half_line = (
            f"- **Half solved**. {known} is consistent with ZFC ({entry.paid} points paid). "
            f"Certify {entry.remaining_consistency_target}, or prove or refute the statement "
            f"in ZFC, for the remaining {entry.remaining_points} points.\n"
        )
    research = f"## Literature search\n\n{entry.literature_search}\n\n" if entry.literature_search else ""
    model_line = ""
    if entry.is_model_question:
        model_line = f"- **Model question**: {model_question_sentence(entry)}\n"
    forcing_line = ""
    if entry.type_slug in ("conditional", "consistency"):
        forcing_line = (
            "\n- **Non-ZFC / forcing policy**: This is a "
            f"`{entry.logical_type}` problem. If your resolution establishes consistency or "
            "independence beyond ZFC, pair it with a formalized forcing notion building on "
            "`lean/TopologyByExample/Forcing/` (and/or `lean/Textbooks/Halbeisen/`).\n"
        )
    bounty_pts = entry.remaining_points if entry.is_half_solved else entry.points
    bounty_desc = (
        f"{entry.remaining_points:,} points remaining (of {entry.rating:,} bounty)"
        if entry.is_half_solved
        else f"{entry.points:,} points"
    )
    if entry.is_half_solved:
        points_hint = (
            f"append an award under `awards:` pinning `{bounty_pts}` to complete this "
            "half-solved problem"
        )
    elif entry.is_model_question:
        points_hint = f"pin `{bounty_pts}` for a full resolution or named-side model answer"
    else:
        points_hint = (
            f"pin `{bounty_pts}` for a full resolution, or `{entry.rating // 2}` for a "
            "one-sided consistency half award"
        )
    from .scoring import POINTS_PER_BIT

    return (
        f"Work on open problem {entry.id}: {entry.title}\n\n"
        f"- **Bounty**: {bounty_desc} (Importance {entry.tier} · Difficulty {entry.difficulty})\n"
        f"{entry.assessment}\n"
        f"- **Domain**: {entry.domain_label} (`{entry.domain}`)\n"
        f"- **Logical type**: {entry.logical_type}\n"
        f"- **Origin**: {citation.formatted(entry.locator)}\n"
        f"{follow_up_line}"
        f"{half_line}"
        f"{model_line}"
        f"- **Lean declaration**: `{entry.lean_name}` (`{entry.lean_file}` line {entry.lean_line})\n"
        f"{forcing_line}\n"
        f"## Mathematical Statement\n\n{entry.statement_prose}\n\n"
        f"{research}"
        f"## Target Lean 4 Definition\n\n```lean\n{lean_source}\n```\n\n"
        "## Instructions\n\n"
        "1. First inspect the target definition and all referenced predicates in "
        "`lean/TopologyByExample/OpenProblems/Definitions.lean`, `DefinitionsExt.lean`, and "
        f"`{entry.lean_file}`. Do NOT edit or weaken the target statement. Verified full and "
        "half resolutions earn the usual credit even if the catalogue differs from the source. "
        "Explain any mismatch or vacuous premise in the award notes and identify any corrected "
        "question that needs a separate follow-up.\n"
        "2. Determine whether the statement is provable (`P`), refutable (`¬ P`), or already "
        "settled in the literature, and construct a complete Lean 4 proof in a new file under "
        "`lean/TopologyByExample/OpenProblems/Resolved/`. For a ZFC decision use one of these signatures.\n"
        f"   - `theorem proved : {entry.lean_name} := by ...` or\n"
        f"   - `theorem disproved : ¬ {entry.lean_name} := by ...`\n"
        "   Move any reusable mathematics (general theorems, spaces, or operator transfers) into "
        "its subject module under `lean/TopologyByExample/` and `content/` so the solution file "
        "applies it to the catalogue statement (any combinatorial bounds bits closed in `content/` "
        f"earn {POINTS_PER_BIT:,} pts/bit on top of this bounty via `data/row-awards/`). "
        "Use **your own name** (not David R. MacIver) in `Copyright` and `Authors:`, and an "
        "honest AI disclosure in the module docstring naming the AI system and the human operator. "
        "Do NOT edit `lean/TopologyByExample.lean` or `lean/TopologyByExample/OpenProblems/Solutions.lean`; "
        "`lean/lakefile.toml` builds all modules under `OpenProblems/` automatically.\n"
        "3. Verify locally with zero `sorry` and only standard axioms (`#print axioms`):\n"
        "   ```sh\n"
        "   cd lean && lake exe cache get   # never build Mathlib from source\n"
        "   lake build --wfail\n"
        "   lake lint -- --no-build TopologyByExample.OpenProblems.Resolved.<YourModule>\n"
        "   cd ..\n"
        f"   uv run tools/check_awards.py --only {entry.id}\n"
        "   uv run tools/check_solution_points.py --base origin/main\n"
        "   ```\n"
        f"4. Record your verified proof in `data/open-problems/solutions/{entry.id}.yaml` "
        "(with `problem_id`, `resolution`, `date`, `contributor`, `github`, "
        f"`agent`, `model`, `lean_declaration`, `points` ({points_hint}), and `notes`; in `model`, "
        "list only the AI model name(s) with version if known, separated by ` / ` in alphabetical "
        "order, with no harness name, effort setting, or role parentheticals; mark known-literature "
        "proofs as `literature_resolution`) and open a pull request to claim credit on the "
        "leaderboard.\n"
    )

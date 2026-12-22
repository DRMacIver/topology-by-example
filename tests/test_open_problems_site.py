"""Tests for the open-problems catalogue backend, random picker CLI, browser JS helpers,
and Left-to-Solve-style site pages (index, domain listings, per-problem pages, leaderboard, FAQ)."""

from __future__ import annotations

import dataclasses
import importlib.util
import hashlib
import json
import random
import re
import subprocess
import sys
from pathlib import Path

import pytest

from topology_by_example import open_problems
from topology_by_example.open_problems import (
    DEFAULT_CATALOGUE_PATH,
    DEFAULT_SOLUTIONS_PATH,
    compute_weights,
    problem_points,
    filter_problems,
    load_open_problems_catalogue,
    load_solutions,
    sample_problems,
)
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.site.render import notation_html, notation_text
from topology_by_example.site.jscheck import node

_PICK_SCRIPT = Path(__file__).parents[1] / "tools" / "pick_problem.py"
_pick_spec = importlib.util.spec_from_file_location("pick_problem", _PICK_SCRIPT)
pick_problem = importlib.util.module_from_spec(_pick_spec)
sys.modules["pick_problem"] = pick_problem
_pick_spec.loader.exec_module(pick_problem)


def _visible_text(page: str) -> str:
    """The text a reader sees as prose: no markup, attributes, scripts, or code/preformatted blocks
    (the Lean source and the agent prompt keep the catalogue's text verbatim)."""
    from html.parser import HTMLParser

    class P(HTMLParser):
        def __init__(self):
            super().__init__()
            self.skip = 0
            self.out: list[str] = []

        def handle_starttag(self, tag, attrs):
            if tag in ("script", "pre", "code", "style", "title", "option"):
                self.skip += 1

        def handle_endtag(self, tag):
            if tag in ("script", "pre", "code", "style", "title", "option"):
                self.skip -= 1

        def handle_data(self, data):
            if not self.skip:
                self.out.append(data)

    parser = P()
    parser.feed(page)
    return "".join(parser.out)


def test_notation_rendering():
    """The catalogue's informal notation (no math delimiters) is rendered; prose, identifiers and
    URLs are not touched; ``$...$`` is still typeset by MathJax."""
    s = "Can a product ∏_{i ∈ I} X_i admit two base points a, b such that the Σ-product around a is normal?"
    assert str(notation_html(s)) == (
        "Can a product ∏<sub>i ∈ I</sub> X<sub>i</sub> admit two base points a, b such that the Σ-product "
        "around a is normal?")
    assert str(notation_html("e(X^2) <= aleph_0 < 2^{omega_1}, G_delta-diagonal, Z(2)^(omega), pi-chi(X)")) == (
        "e(X<sup>2</sup>) ≤ ℵ<sub>0</sub> &lt; 2<sup>ω<sub>1</sub></sup>, G<sub>δ</sub>-diagonal, "
        "Z(2)<sup>(ω)</sup>, π-χ(X)")
    assert str(notation_html("Is `2^{ℵ₀} = 2^{ℵ₁}`?")) == "Is 2<sup>ℵ₀</sup> = 2<sup>ℵ₁</sup>?"
    for kept in ("short_lean_name", "TopologyByExample.OpenProblems.Foo_bar", "https://example.org/a_b^c",
                 "Theorem 2.1 of the paper", "the alphabet and Betamax"):
        assert str(notation_html(kept)) == kept
    assert str(notation_html("A < B & C")) == "A &lt; B &amp; C"
    assert '<span class="math">\\(\\omega_1\\)</span>' in str(notation_html("size $\\omega_1$"))
    assert notation_text("C_p^*(X) and 2^{aleph_0} and X_i") == "Cₚ*(X) and 2^(ℵ₀) and Xᵢ"


def _make_fixture_catalogue(tmp_path: Path) -> tuple[Path, Path]:
    cat_path = tmp_path / "catalogue.json"
    sol_dir = tmp_path / "solutions"
    sol_dir.mkdir(parents=True, exist_ok=True)
    cat_data = {
        "schema_version": "2.0",
        "generated": "2026-12-08",
        "total_problems": 4,
        "total_modules": 2,
        "total_new_definitions": 10,
        "coverage_ledger": [],
        "problems": [
            {
                "id": "TBE-OP-0001",
                "rank": 1,
                "domain": "set-theoretic-topology",
                "domain_label": "Set-Theoretic Topology",
                "wave": "Core",
                "provenance": "literature",
                "logical_type": "Type C (Consistency)",
                "importance_score": 99,
                "difficulty": "D5",
                "difficulty_reason": "The obstacle persists.",
                "tier": "S",
                # the catalogue's informal notation, with no math delimiters (rendered by render.notation_html)
                "title": "Efimov's problem on ∏_{i ∈ I} X_i and 2^{aleph_0}",
                "statement_prose": (
                    "Does every infinite compact Hausdorff space contain a convergent sequence or beta N, "
                    "given ∏_{i ∈ I} X_i with w(X) <= 2^{aleph_0} and `C_p^*(X)`?"
                ),
                "standing_assumptions": ["Infinite compact Hausdorff space"],
                "origin_authors": ["B. A. Efimov"],
                "source_id": "pearl-2007-open-problems-ii",
                "locator": "Ch. 10, Problem 1, p. 111",
                "axioms_or_forcing_note": "ZFC consistency/independence open.",
                "status_notes": "Flagship open problem.",
                "lean_name": "TopologyByExample.OpenProblems.SetTheoreticFlagship.EfimovProblem",
                "lean_module": "TopologyByExample.OpenProblems.SetTheoreticFlagship",
                "lean_file": "lean/TopologyByExample/OpenProblems/SetTheoreticFlagship.lean",
                "lean_line": 55,
            },
            {
                "id": "TBE-OP-0002",
                "rank": 2,
                "title": "Compact Hausdorff ZFC Boundary #1",
                "domain": "compacta-homogeneity",
                "domain_label": "Compacta, Homogeneity & Efimov/Corson Spaces",
                "wave": "Core",
                "provenance": "frontier-mined",
                "logical_type": "Type A (ZFC)",
                "importance_score": 78,
                "tier": "B",
                "statement_prose": "Does there exist in ZFC a compact Hausdorff space with property P and not Q?",
                "standing_assumptions": ["Compact Hausdorff space"],
                "origin_authors": [],
                "source_id": "pearl-2007-open-problems-ii",
                "locator": "Compact Hausdorff Study minimal ZFC boundary #1",
                "axioms_or_forcing_note": "",
                "status_notes": "Realized conditionally under diamond.",
                "lean_name": "TopologyByExample.OpenProblems.FrontierMined.ToyBoundary",
                "lean_module": "TopologyByExample.OpenProblems.FrontierMined.Admissions",
                "lean_file": "lean/TopologyByExample/OpenProblems/FrontierMined/Admissions.lean",
                "lean_line": 10,
            },
            {
                "id": "TBE-OP-0003",
                "rank": 3,
                "title": "Theorem sharpness conjecture on paracompactness",
                "domain": "frontier-mined",
                "domain_label": "Project Frontier & Dataset-Mined Conjectures",
                "wave": "Core",
                "provenance": "frontier-mined",
                "logical_type": "Type A (ZFC)",
                "importance_score": 70,
                "tier": "C",
                "statement_prose": "Can hypothesis H be dropped from theorem T?",
                "standing_assumptions": ["T1 space"],
                "origin_authors": [],
                "source_id": "steen-seebach-2e",
                "locator": "Sharpness miner candidate #3",
                "axioms_or_forcing_note": "",
                "status_notes": "Unresolved in initial sharpness scan.",
                "lean_name": "TopologyByExample.OpenProblems.FrontierMined.ToySharpness",
                "lean_module": "TopologyByExample.OpenProblems.FrontierMined.Admissions",
                "lean_file": "lean/TopologyByExample/OpenProblems/FrontierMined/Admissions.lean",
                "lean_line": 20,
            },
            {
                "id": "TBE-OP-0004",
                "rank": 4,
                "title": "Conditional CH separation question",
                "domain": "set-theoretic-topology",
                "domain_label": "Set-Theoretic Topology",
                "wave": "Core",
                "provenance": "literature-and-frontier",
                "logical_type": "Type B (Conditional)",
                "importance_score": 88,
                "tier": "A",
                "statement_prose": "Under CH, does every X have property Y?",
                "standing_assumptions": ["CH"],
                "origin_authors": ["F. D. Tall"],
                "source_id": "pearl-2007-open-problems-ii",
                "locator": "Ch. 11, Question 2",
                "axioms_or_forcing_note": "Assumes CH.",
                "status_notes": "",
                "lean_name": "TopologyByExample.OpenProblems.SetTheoreticFlagship.ToyConditional",
                "lean_module": "TopologyByExample.OpenProblems.SetTheoreticFlagship",
                "lean_file": "lean/TopologyByExample/OpenProblems/SetTheoreticFlagship.lean",
                "lean_line": 80,
            },
        ],
    }
    cat_path.write_text(json.dumps(cat_data, indent=2), encoding="utf-8")
    (sol_dir / "TBE-OP-0003.yaml").write_text(
        """problem_id: TBE-OP-0003
resolution: disproved
date: "2026-12-08"
contributor: "Ada Lovelace"
github: "ada"
agent: "Claude Code"
model: "Claude Opus"
lean_declaration: "TopologyByExample.OpenProblems.Solutions.toy_sharpness_disproved"
pr_url: "https://example.invalid/pr/1"
notes: "Constructed finite counterexample."
points: 20
""",
        encoding="utf-8",
    )
    (sol_dir / "TBE-OP-0004.yaml").write_text(
        """problem_id: TBE-OP-0004
resolution: literature_resolution
date: "2026-12-07"
contributor: "Ada Lovelace"
github: "ada"
agent: "Codex"
model: "GPT-5"
lean_declaration: "TopologyByExample.OpenProblems.Solutions.toy_conditional_lit"
notes: "Formalized known theorem."
points: 180
""",
        encoding="utf-8",
    )
    return cat_path, sol_dir


def _built(build, *args):
    """What a builder of the catalogue makes: every field and index, with the types, or its error."""
    try:
        cat = build(*args)
    except ValueError as exc:
        return str(exc)
    assert all(a is b is c for a, b, c in zip(cat.problems, cat.by_id.values(), cat.by_slug.values(), strict=True))
    assert all(e in cat.problems for lst in cat.by_domain.values() for e in lst[:1])
    entries = [[(f.name, type(v := getattr(e, f.name)).__name__, v) for f in dataclasses.fields(e)] for e in cat.problems]
    return entries, [(f.name, getattr(cat, f.name)) for f in dataclasses.fields(cat)
                     if f.name not in ("problems", "by_id", "by_slug", "by_domain", "follow_ups_by_id")], [
        [(k, [e.id for e in (v if isinstance(v, tuple) else (v,))]) for k, v in getattr(cat, name).items()]
        for name in ("by_id", "by_slug", "by_domain", "follow_ups_by_id")]


def _builders_agree(monkeypatch, content: bytes, solutions):
    """The kernel, the loop it replaces and the reference make the same catalogue (returned)."""
    fast = open_problems._PARSE_CATALOGUE_JSON_BYTES(content)
    native = _built(open_problems._build_catalogue_fast, fast, solutions, [], {})
    with monkeypatch.context() as m:
        m.setattr(open_problems, "_BUILD_CATALOGUE_ENTRIES", None)
        assert _built(open_problems._build_catalogue_fast, fast, solutions, [], {}) == native
    assert _built(open_problems._build_catalogue, json.loads(content), solutions, [], {}) == native
    return native


@pytest.mark.skipif(open_problems._BUILD_CATALOGUE_ENTRIES is None, reason="the extension is not built")
def test_native_catalogue_entries_are_the_references(tmp_path, monkeypatch):
    """With awards of every kind (halves, chains of merges, contradictions), follow-ups and frozen points."""
    assert open_problems._OPEN_PROBLEM_ENTRY_FIELDS == [
        f.name for f in dataclasses.fields(open_problems.OpenProblemEntry)]
    base = json.loads(_make_fixture_catalogue(tmp_path)[0].read_text(encoding="utf-8"))
    rng = random.Random(20261222)
    states, failures = set(), set()
    for _ in range(300):
        problems = []
        for i in range(rng.randint(0, 9)):
            raw = dict(rng.choice(base["problems"]), id=f"TBE-OP-{i:04}", rank=rng.randint(1, 5))
            if rng.random() < 0.2:
                raw["model_question"] = rng.choice(["consistent", "consistent_not"])
            if rng.random() < 0.2:
                raw["follow_up_to"] = f"TBE-OP-{rng.randint(0, 9):04}"
            if rng.random() < 0.2:
                raw["literature_search"] = "Nothing found — ¬ settled."
            if rng.random() < 0.1:
                raw["bounty_override"] = rng.randint(1, 500)
            problems.append(raw)
        ids = [raw["id"] for raw in problems]
        solutions = []
        for pid in ids:
            for side in rng.choice([[], [], ["proved"], ["consistent"], ["consistent_not"], ["equivalent"],
                                    ["equivalent"], ["consistent", "equivalent"], ["consistent", "consistent_not"]]):
                solutions.append(open_problems.SolutionRecord(
                    problem_id=pid, resolution="proved", date="2026-12-08", contributor="Ada", lean_declaration="x",
                    points=rng.choice([1, 1, 1, 60, None]), side=side, negated=rng.random() < 0.5,
                    equivalent_to=rng.choice(ids) if side == "equivalent" else ""))
        legacy = {pid: 60 for pid in ids if rng.random() < 0.05}
        got = _builders_agree(monkeypatch, json.dumps(dict(base, problems=problems, legacy_points=legacy)).encode(),
                              solutions)
        if isinstance(got, str):
            failures.add(got.split(":")[0])
        else:
            states |= {dict((n, v) for n, _, v in e)["state"] for e in got[0]}
    assert states == {"open", "solved", "half", "merged"} and len(failures) > 1


@pytest.mark.integration
@pytest.mark.skipif(open_problems._BUILD_CATALOGUE_ENTRIES is None, reason="the extension is not built")
def test_native_real_catalogue_entries_are_the_references(monkeypatch):
    solutions = list(load_open_problems_catalogue(DEFAULT_CATALOGUE_PATH, DEFAULT_SOLUTIONS_PATH).solutions)
    entries, _, _ = _builders_agree(monkeypatch, DEFAULT_CATALOGUE_PATH.read_bytes(), solutions)
    assert len(entries) > 10_000


@pytest.mark.integration
def test_real_catalogue_and_solutions_load():
    cat = load_open_problems_catalogue(DEFAULT_CATALOGUE_PATH, DEFAULT_SOLUTIONS_PATH)
    # Freeze every award at fd5a72a89, including the ID-to-points association.
    frozen = {p.id: p.points for p in cat.problems if p.legacy_points is not None}
    assert all(cat.by_id[pid].is_solved for pid in frozen)
    assert hashlib.sha256(json.dumps(frozen, sort_keys=True).encode()).hexdigest() == (
        "29b366915edacf6f45cc21f0d34a6ca6404a42145ce248f43b44ccaf1f549bd7"
    )
    solved_ids = {s.problem_id for s in cat.solutions}
    assert solved_ids <= set(cat.by_id)
    # A problem is half solved when its awards all show the same one direction consistent (both
    # directions together settle it as independent) and it is not a model question, which one
    # award on its named side closes in full.
    sides_by_problem: dict[str, set[str]] = {}
    for s in cat.solutions:
        sides_by_problem.setdefault(s.problem_id, set()).add(s.side)
    half = {pid for pid, sides in sides_by_problem.items()
            if len(sides) == 1 and sides <= {"consistent", "consistent_not"}
            and not cat.by_id[pid].is_model_question}
    assert half == {p.id for p in cat.problems if p.is_half_solved}
    # Four of the five questions reopened on 2026-12-14 now have ZFC answers.
    # The fifth merged into the Boolean group question. All five retain their
    # original consistency awards.
    for pid in ("TBE-OP-0012", "TBE-OP-0152", "TBE-OP-0269"):
        assert {"consistent_not", "disproved"} <= sides_by_problem[pid]
        assert cat.by_id[pid].is_solved
    assert {"consistent", "proved"} <= sides_by_problem["TBE-OP-0297"]
    assert cat.by_id["TBE-OP-0297"].is_solved
    assert sides_by_problem["TBE-OP-0555"] == {"consistent", "equivalent"}
    merged = cat.by_id["TBE-OP-0555"]
    assert merged.is_merged
    assert merged.solution.equivalent_to == "TBE-OP-0324"
    assert "TBE-OP-0324" in half
    assert cat.solved_count == len(solved_ids - half)
    assert cat.open_count == cat.total - cat.solved_count
    assert sum(r.solved for r in cat.contributor_leaderboard()) == cat.solved_count


def test_solutions_loader_checks_the_file_name(tmp_path):
    sol_dir = tmp_path / "solutions"
    sol_dir.mkdir()
    (sol_dir / "TBE-OP-0003.yaml").write_text(
        """problem_id: TBE-OP-9999
resolution: proved
date: "2026-12-08"
contributor: "Ada"
lean_declaration: "Foo.bar"
""",
        encoding="utf-8",
    )
    with pytest.raises(ValueError, match="does not match filename stem"):
        load_solutions(sol_dir)


def test_handle_only_credit_uses_unique_name_for_same_account(tmp_path):
    cat_path, sol_dir = _make_fixture_catalogue(tmp_path)
    path = sol_dir / "TBE-OP-0003.yaml"
    path.write_text(path.read_text().replace("Ada Lovelace", "Ada").replace('"ada"', '"ADA"'))
    cat = load_open_problems_catalogue(cat_path, sol_dir)
    assert [(r.contributor, r.solved) for r in cat.contributor_leaderboard()] == [
        ("Ada Lovelace", 2)
    ]
    assert cat.by_id["TBE-OP-0003"].solution.github == "ADA"

    # A second explicit name leaves the ambiguous handle alone.
    (sol_dir / "TBE-OP-0001.yaml").write_text(
        path.read_text().replace("0003", "0001").replace('"Ada"', '"A. Lovelace"')
    )
    cat = load_open_problems_catalogue(cat_path, sol_dir)
    assert cat.by_id["TBE-OP-0003"].solution.contributor == "Ada"


def test_leaderboard_aggregation_and_filtering(tmp_path):
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    cat = load_open_problems_catalogue(cat_path, sol_path)
    assert cat.solved_count == 2
    assert cat.open_count == 2

    board = cat.contributor_leaderboard()
    assert len(board) == 1
    assert board[0].contributor == "Ada Lovelace"
    assert board[0].solved == 2
    assert board[0].points == 20 + 180
    assert board[0].tier_a == 1 and board[0].tier_c == 1

    agents = cat.agent_leaderboard()
    assert len(agents) == 2
    assert {a.agent for a in agents} == {"Claude Opus", "GPT-5"}

    from topology_by_example.open_problems import SolutionRecord
    assert SolutionRecord("P1", "proved", "2026-12-08", "Ada", "Foo.bar", agent="Claude Code", model="Claude Opus").agent_label == "Claude Opus"
    assert SolutionRecord("P2", "proved", "2026-12-08", "Ada", "Foo.bar", agent="Human only", model="").agent_label == "Human only"
    assert SolutionRecord("P3", "proved", "2026-12-08", "Ada", "Foo.bar").agent_label == "Unspecified"

    # Contributor leaderboard splits slash-separated multi-model entries and deduplicates them.
    (sol_path / "TBE-OP-0001.yaml").write_text(
        """problem_id: TBE-OP-0001
resolution: proved
date: "2026-12-09"
contributor: "Ada Lovelace"
github: "ada"
agent: "Claude Code"
model: "Claude Fable 5.2 / Claude Opus / GPT-5"
lean_declaration: "TopologyByExample.OpenProblems.Solutions.toy_efimov"
points: 2160
""",
        encoding="utf-8",
    )
    cat2 = load_open_problems_catalogue(cat_path, sol_path)
    board2 = cat2.contributor_leaderboard()
    assert board2[0].points == 200 + 2160
    assert sum(a.points for a in cat2.agent_leaderboard()) == board2[0].points
    assert board2[0].agents == ("Claude Fable 5.2", "Claude Opus", "GPT-5")
    (sol_path / "TBE-OP-0001.yaml").unlink()

    open_pool = filter_problems(cat, status="open")
    assert [p.id for p in open_pool] == ["TBE-OP-0001", "TBE-OP-0002"]

    zfc_all = filter_problems(cat, logical_types=["zfc"], status="all")
    assert {p.id for p in zfc_all} == {"TBE-OP-0002", "TBE-OP-0003"}

    # Flagship bias strongly prefers Tier S to Tier B.
    picks = [sample_problems(open_pool, count=1, bias="flagship", seed=i)[0].id for i in range(40)]
    assert picks.count("TBE-OP-0001") > picks.count("TBE-OP-0002")

    # Frontier bias strongly prefers frontier-mined TBE-OP-0002 over literature TBE-OP-0001
    fpicks = [sample_problems(open_pool, count=1, bias="frontier", seed=i)[0].id for i in range(40)]
    assert fpicks.count("TBE-OP-0002") > fpicks.count("TBE-OP-0001")


def test_difficulty_and_points(tmp_path):
    from dataclasses import replace

    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    data = json.loads(cat_path.read_text())
    data["legacy_points"] = {"TBE-OP-0003": 70}
    cat_path.write_text(json.dumps(data))
    pinned = sol_path / "TBE-OP-0003.yaml"
    pinned.write_text(pinned.read_text().replace("points: 20\n", ""))
    cat = load_open_problems_catalogue(cat_path, sol_path)
    assert cat.contributor_leaderboard()[0].points == 70 + 180
    assert sorted(a.points for a in cat.agent_leaderboard()) == [70, 180]
    hard, unrated = cat.problems[:2]
    assert filter_problems(cat, difficulties=["d5"]) == [hard]
    assert filter_problems(cat, difficulties=["unknown"]) == [unrated]
    assert [problem_points("B", f"D{i}") for i in range(1, 6)] == [15, 30, 60, 120, 240]
    easy = replace(hard, difficulty="D1")
    weights = compute_weights([easy, replace(unrated, difficulty="D1"), hard, unrated], "accessible")
    assert weights[0] == weights[1] > weights[3] > weights[2]
    data["problems"][0]["difficulty"] = "D6"
    cat_path.write_text(json.dumps(data))
    with pytest.raises(ValueError, match="invalid difficulty"):
        load_open_problems_catalogue(cat_path, sol_path)


def test_points_waived_marks_solved_without_points(tmp_path):
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    data = json.loads(cat_path.read_text())
    # A frozen award on a waived problem is still waived; other frozen awards are untouched.
    data["legacy_points"] = {"TBE-OP-0003": 70, "TBE-OP-0004": 99}
    cat_path.write_text(json.dumps(data))
    pinned = sol_path / "TBE-OP-0003.yaml"
    pinned.write_text(pinned.read_text().replace("points: 20\n", ""))
    path = sol_path / "TBE-OP-0004.yaml"
    path.write_text(path.read_text().replace("points: 180\n", "points_waived: true\n"))
    cat = load_open_problems_catalogue(cat_path, sol_path)
    waived = cat.by_id["TBE-OP-0004"]
    assert waived.is_solved and waived.points_waived and waived.solution.points_waived
    assert waived.points == 0 and waived.nominal_points == 99
    assert cat.by_id["TBE-OP-0003"].points == 70 and not cat.by_id["TBE-OP-0003"].points_waived
    assert cat.solved_count == 2
    [row] = cat.contributor_leaderboard()
    assert (row.solved, row.points) == (2, 70)
    assert {(a.agent, a.solved, a.points) for a in cat.agent_leaderboard()} == {
        ("Claude Opus", 1, 70),
        ("GPT-5", 1, 0),
    }

    path.write_text(path.read_text().replace("points_waived: true", 'points_waived: "yes"'))
    with pytest.raises(ValueError, match="points_waived must be true or false"):
        load_solutions(sol_path)


def test_solved_awards_are_pinned_not_recomputed(tmp_path):
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    data = json.loads(cat_path.read_text())
    # Re-rating every problem changes only the points on offer for open problems.
    for raw in data["problems"]:
        raw["difficulty"] = "D1"
        raw["difficulty_reason"] = "Re-rated."
    cat_path.write_text(json.dumps(data))
    cat = load_open_problems_catalogue(cat_path, sol_path)
    assert (cat.by_id["TBE-OP-0003"].points, cat.by_id["TBE-OP-0004"].points) == (20, 180)
    assert cat.contributor_leaderboard()[0].points == 200
    assert cat.by_id["TBE-OP-0001"].points == problem_points("S", "D1")

    path = sol_path / "TBE-OP-0004.yaml"
    path.write_text(path.read_text().replace("points: 180\n", ""))
    # An unpinned full award (merged from a pull request that predates pinning) floats at the
    # live rating until it is pinned; the points guard reports it.
    floating = load_open_problems_catalogue(cat_path, sol_path).by_id["TBE-OP-0004"]
    assert floating.points == floating.rating
    # A frozen legacy award needs no pin, and a pin must agree with it.
    data["legacy_points"] = {"TBE-OP-0004": 70}
    cat_path.write_text(json.dumps(data))
    assert load_open_problems_catalogue(cat_path, sol_path).by_id["TBE-OP-0004"].points == 70
    path.write_text(path.read_text() + "points: 71\n")
    with pytest.raises(ValueError, match="frozen legacy award"):
        load_open_problems_catalogue(cat_path, sol_path)
    path.write_text(path.read_text().replace("points: 71", "points_waived: true\npoints: 5"))
    with pytest.raises(ValueError, match="pins 0 points"):
        load_solutions(sol_path)


def test_points_waived_site_rendering(tmp_path):
    import shutil

    from test_site import FIXTURE, leanify

    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content"))
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    path = sol_path / "TBE-OP-0004.yaml"
    path.write_text(path.read_text().replace("points: 180\n", "points_waived: true\n"))
    out_dir = tmp_path / "site"
    build_site(
        out_dir,
        content_dir,
        config=SiteConfig(
            lean_dir=None,
            open_problems_catalogue=cat_path,
            open_problems_solutions=sol_path,
        ),
        with_sources=False,
    )
    page = (out_dir / "problems" / "tbe-op-0004.html").read_text(encoding="utf-8")
    assert "Verified resolution:" in page
    assert "Points waived" in page and "its points were waived" in page
    assert "Points waived" not in (out_dir / "problems" / "tbe-op-0003.html").read_text(encoding="utf-8")
    lb = (out_dir / "problems" / "leaderboard.html").read_text(encoding="utf-8")
    assert "<strong>20</strong>" in lb


def test_pick_problem_cli_formats(tmp_path, capsys):
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    rc = pick_problem.main([
        "--catalogue", str(cat_path),
        "--solutions", str(sol_path),
        "--id", "TBE-OP-0001",
        "--format", "json",
    ])
    assert rc == 0
    out = json.loads(capsys.readouterr().out)
    assert out["problems"][0]["id"] == "TBE-OP-0001"
    assert "lean_source" in out["problems"][0]
    assert out["problems"][0]["points"] == 2160
    assert out["problems"][0]["difficulty"] == "D5"

    rc = pick_problem.main([
        "--catalogue", str(cat_path),
        "--solutions", str(sol_path),
        "--bias", "accessible",
        "--difficulty", "D5",
        "--seed", "1",
        "--format", "prompt",
    ])
    assert rc == 0
    prompt_out = capsys.readouterr().out
    assert "Work on open problem TBE-OP-0001" in prompt_out
    assert "lake build --wfail" in prompt_out


def test_bounds_tooltips_keep_every_digit_of_large_counts(tmp_path, monkeypatch):
    import shutil

    from test_site import FIXTURE, leanify
    from topology_by_example import scoring

    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content"))
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    upper, conditional = 2**62 + 17, 2**60 + 3
    scope = scoring.ScopeBounds(
        n_props=64, u_zfc=upper + 5, u_cons=conditional + 7, l_zfc_named=1,
        u_zfc_reduced=upper, u_cons_reduced=conditional, pending_rows=5,
    )
    snapshot = scoring.BoundsSnapshot(
        id="large", date="2026-12-20", commit="abc", label="Large", main=scope, all_props=scope,
        studies={"toy": scoring.ScopeBounds(3, 8, 8, 2, pending_rows=3)},
    )
    monkeypatch.setattr(scoring, "load_row_awards", lambda path: [])
    monkeypatch.setattr(scoring, "load_bounds_history", lambda path: [snapshot])
    out = tmp_path / "site"
    build_site(out, content_dir, config=SiteConfig(
        lean_dir=None, open_problems_catalogue=cat_path, open_problems_solutions=sol_path,
    ), with_sources=False)
    page = (out / "problems" / "bounds.html").read_text()
    assert f'title="{upper:,} combinations"' in page
    assert '<strong title="5 combinations">5</strong>' in page
    assert re.search(r'<td class="num">2</td>\s*<td class="num">3</td>', page)
    assert f"U_ZFC = {upper + 5:,} " in page
    assert f"U_eff = {upper:,} " in page
    assert f"U_cons,eff = {conditional:,} " in page


@pytest.mark.parametrize("shared", [False, True])
def test_leaderboard_explains_totals_and_links_to_awards(tmp_path, monkeypatch, shared):
    import shutil
    from dataclasses import replace

    from test_site import FIXTURE, leanify
    from topology_by_example import scoring

    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content"))
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    awards = [
        scoring.RowAward(id="curves", date="2026-12-18", contributor="Ada Lovelace", scope="all",
                         base_snapshot="a", head_snapshot="b", delta_bits_mature=0.125,
                         delta_bits_cooldown=0, points=375, model="Claude Opus / GPT-5"),
        scoring.RowAward(id="fans", date="2026-12-18", contributor="Grace Hopper", scope="all",
                         base_snapshot="b", head_snapshot="c", delta_bits_mature=0.25,
                         delta_bits_cooldown=0, points=750, model="GPT-5"),
    ]
    if shared:
        # Both credits link to the same ledger file.
        shares = tuple(replace(a, id="shared", prs=(n,)) for n, a in enumerate(awards, 71))
        awards = [replace(awards[0], id="shared", contributor="Shared", model=None, points=1125,
                          delta_bits_mature=0.375, head_snapshot="c", shares=shares)]
    monkeypatch.setattr(scoring, "load_row_awards", lambda path: awards)
    small = scoring.ScopeBounds(2, 4, 4, 1)
    snapshot = scoring.BoundsSnapshot(
        id="new", date="2026-12-18", commit="abc", label="Pending", main=small,
        all_props=scoring.ScopeBounds(3, 8, 8, 1), pending=("alpha",), scored=small,
    )
    monkeypatch.setattr(scoring, "load_bounds_history", lambda path: [snapshot])
    out = tmp_path / "site"
    build_site(out, content_dir, config=SiteConfig(
        lean_dir=None, open_problems_catalogue=cat_path, open_problems_solutions=sol_path,
        source_base_url="https://example.org/source",
    ), with_sources=False)
    page = (out / "problems" / "leaderboard.html").read_text()
    bounds = (out / "problems" / "bounds.html").read_text()
    assert "2 properties counted for awards" in bounds and "3 properties" in bounds
    assert "properties/alpha.html" in bounds
    assert "cooldown" not in bounds
    contributors, models = page.split('<h2 id="agents-h">')
    assert "Bounds bits" not in page and "Bounties</th>" not in page and "Bonuses</th>" not in page
    assert contributors.index("Grace Hopper") < contributors.index("Ada Lovelace")
    assert "<strong>750</strong>" in contributors and "<strong>575</strong>" in contributors
    assert "0.125000 bits" in contributors and "<dd>375</dd>" in contributors
    assert "resolved/index.html?contributor=Ada%20Lovelace" in contributors
    assert "resolved/index.html?agent=Claude%20Opus" in models
    assert "Claude Opus / GPT-5" in models and "Claude Opus / GPT-5" not in contributors
    for section in (contributors, models):
        if shared:
            assert section.count('href="https://example.org/source/data/row-awards/shared.yaml"') == 2
            assert section.count("· #71") == section.count("· #72") == 1
        else:
            assert section.count('href="https://example.org/source/data/row-awards/curves.yaml"') == 1
            assert section.count('href="https://example.org/source/data/row-awards/fans.yaml"') == 1


def test_open_problems_site_fixture_build(tmp_path):
    import shutil

    from test_site import FIXTURE, leanify

    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content"))
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    out_dir = tmp_path / "site"
    build_site(
        out_dir,
        content_dir,
        config=SiteConfig(
            lean_dir=None,
            open_problems_catalogue=cat_path,
            open_problems_solutions=sol_path,
        ),
        with_sources=False,
    )
    # Every page renders with valid HTML and zero broken internal links/anchors.

    # The sidebar puts Progress (Bounds & bounties, Leaderboard, Open problems, Resolved log, FAQ) top-level.
    home = (out_dir / "index.html").read_text(encoding="utf-8")
    assert '<p class="nav-heading" id="nav-progress">Progress</p>' in home
    assert 'Open problems <span class="nav-count">2</span>' in home
    assert 'href="problems/bounds.html"' in home
    assert 'href="problems/leaderboard.html"' in home

    # Solved problem page displays verified resolution banner, credit, and labels pre-resolution notes.
    p3 = (out_dir / "problems" / "tbe-op-0003.html").read_text(encoding="utf-8")
    assert "Verified resolution: Disproved" in p3
    assert "Pre-resolution catalogue note:" in p3
    assert "<strong>Status notes:</strong>" not in p3
    assert "Ada Lovelace" in p3
    assert "Claude Opus" in p3
    assert "Claude Code / Claude Opus" not in p3

    # Open Type C problem shows forcing policy, current Status notes label, and Lean statement block.
    p1 = (out_dir / "problems" / "tbe-op-0001.html").read_text(encoding="utf-8")
    assert "Difficulty D5" in p1 and "Bounty: 2,160 points" in p1
    assert "The obstacle persists." in p1
    assert "Forcing policy" in p1
    assert "<strong>Status notes:</strong>" in p1
    assert "TopologyByExample.OpenProblems.SetTheoreticFlagship.EfimovProblem" in p1

    # The catalogue's informal notation is rendered wherever problem text appears, never shown raw.
    assert "∏<sub>i ∈ I</sub> X<sub>i</sub>" in p1
    assert "w(X) ≤ 2<sup>ℵ<sub>0</sub></sup>" in p1
    assert "C<sub>p</sub><sup>*</sup>(X)" in p1
    assert "<title>TBE-OP-0001 · Efimov's problem on ∏_(i ∈ I) Xᵢ and 2^(ℵ₀)" in p1.replace("&#39;", "'")
    dom = (out_dir / "problems" / "domain" / "set-theoretic-topology.html").read_text(encoding="utf-8")
    index_js = (out_dir / "static" / "problems-index.js").read_text(encoding="utf-8")
    for page in (p1, dom):
        visible = _visible_text(page)
        for raw in ("_{", "^{", "X_i", "aleph", "<=", "`"):
            assert raw not in visible, raw
    assert "2<sup>ℵ<sub>0</sub></sup>" in dom
    assert "2<sup>ℵ<sub>0</sub></sup>" in json.loads(index_js.split("=", 1)[1].rstrip().rstrip(";"))[0]["th"]

    # Problems index includes both top and bottom numbered pagination containers.
    prob_idx = (out_dir / "problems" / "index.html").read_text(encoding="utf-8")
    for path in ("leaderboard.html", "resolved/index.html", "faq.html"):
        assert f'href="../problems/{path}"' in prob_idx
    assert 'id="op-difficulty"' in prob_idx
    assert 'id="op-pager"' in prob_idx
    faq = (out_dir / "problems" / "faq.html").read_text()
    assert 'id="ratings"' in faq and "fixed bounty" in faq and "Combinatorial bounds" in faq
    assert 'id="property-admission"' in faq and "cooldown" not in faq
    assert 'id="op-pager-bottom"' in prob_idx

    # Leaderboard renders contributor and agent standings, and links out to the resolved log
    # rather than inlining the full chronological table.
    lb = (out_dir / "problems" / "leaderboard.html").read_text(encoding="utf-8")
    assert "Ada Lovelace" in lb
    assert "<strong>200</strong>" in lb
    assert "Claude Opus" in lb
    assert "Claude Code / Claude Opus" not in lb
    assert 'href="../problems/resolved/index.html"' in lb
    assert "toy_sharpness_disproved" not in lb
    assert "TBE-OP-0003" not in lb

    # Dedicated verified resolutions log renders the chronological entries and client index.
    res_p1 = (out_dir / "problems" / "resolved" / "index.html").read_text(encoding="utf-8")
    assert "TBE-OP-0003" in res_p1
    assert "TBE-OP-0004" in res_p1
    assert "toy_sharpness_disproved" in res_p1
    assert "Showing 1–2 of 2 verified resolutions." in res_p1
    res_index_js = (out_dir / "static" / "resolved-index.js").read_text(encoding="utf-8")
    res_data = json.loads(res_index_js.split("=", 1)[1].rstrip().rstrip(";"))
    assert [row["i"] for row in res_data] == ["TBE-OP-0003", "TBE-OP-0004"]

    # FAQ covers quickstart, pick_problem.py, forcing policy, and follow-up policy.
    faq = (out_dir / "problems" / "faq.html").read_text(encoding="utf-8")
    assert "tools/pick_problem.py" in faq
    assert "follow-up" in faq.lower()


def test_follow_up_links_validation_cli_and_site(tmp_path, capsys):
    import shutil

    from test_site import FIXTURE, leanify

    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    raw = json.loads(cat_path.read_text(encoding="utf-8"))
    # Link TBE-OP-0002 as a follow-up to solved TBE-OP-0003, plus add a second follow-up TBE-OP-0005.
    raw["problems"][1]["follow_up_to"] = "TBE-OP-0003"
    raw["problems"].append(
        {
            "id": "TBE-OP-0005",
            "rank": 5,
            "title": "Second strengthened variant",
            "domain": "frontier-mined",
            "domain_label": "Project Frontier & Dataset-Mined Conjectures",
            "wave": "Core",
            "provenance": "literature",
            "logical_type": "Type A (ZFC)",
            "importance_score": 80,
            "tier": "B",
            "statement_prose": "Does the second strengthened variant hold?",
            "standing_assumptions": ["Tychonoff space"],
            "origin_authors": ["Example Author"],
            "source_id": "steen-seebach-2e",
            "locator": "Follow-up variant 2",
            "axioms_or_forcing_note": "",
            "status_notes": "Follow-up with extra hypothesis.",
            "lean_name": "TopologyByExample.OpenProblems.FrontierMined.SecondVariant",
            "lean_module": "TopologyByExample.OpenProblems.FrontierMined.Admissions",
            "lean_file": "lean/TopologyByExample/OpenProblems/FrontierMined/Admissions.lean",
            "lean_line": 40,
            "follow_up_to": "TBE-OP-0003",
        }
    )
    raw["total_problems"] = len(raw["problems"])
    cat_path.write_text(json.dumps(raw, indent=2), encoding="utf-8")

    cat = load_open_problems_catalogue(cat_path, sol_path)
    assert cat.follow_up_parent(cat.by_id["TBE-OP-0002"]).id == "TBE-OP-0003"
    assert [e.id for e in cat.follow_ups("TBE-OP-0003")] == ["TBE-OP-0002", "TBE-OP-0005"]
    assert cat.follow_ups("TBE-OP-0001") == ()

    # CLI JSON, text, and prompt formats surface follow-up relationships.
    rc = pick_problem.main([
        "--catalogue", str(cat_path),
        "--solutions", str(sol_path),
        "--id", "TBE-OP-0003",
        "--format", "json",
    ])
    assert rc == 0
    j_parent = json.loads(capsys.readouterr().out)["problems"][0]
    assert j_parent["follow_up_to"] is None
    assert j_parent["follow_ups"] == ["TBE-OP-0002", "TBE-OP-0005"]

    rc = pick_problem.main([
        "--catalogue", str(cat_path),
        "--solutions", str(sol_path),
        "--id", "TBE-OP-0002",
        "--format", "prompt",
    ])
    assert rc == 0
    prompt_child = capsys.readouterr().out
    assert "**Follow-up to**: `TBE-OP-0003`" in prompt_child

    # Site pages link parent <-> follow-up problems reciprocally.
    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content_fu"))
    out_dir = tmp_path / "site_fu"
    build_site(
        out_dir,
        content_dir,
        config=SiteConfig(
            lean_dir=None,
            open_problems_catalogue=cat_path,
            open_problems_solutions=sol_path,
        ),
        with_sources=False,
    )
    p3 = (out_dir / "problems" / "tbe-op-0003.html").read_text(encoding="utf-8")
    assert "Follow-up problems" in p3
    assert "TBE-OP-0002" in p3 and "TBE-OP-0005" in p3
    assert 'href="../problems/tbe-op-0002.html"' in p3

    p2 = (out_dir / "problems" / "tbe-op-0002.html").read_text(encoding="utf-8")
    assert "<dt>Follow-up to</dt>" in p2
    assert 'href="../problems/tbe-op-0003.html"' in p2

    # Unknown and self-referential follow_up_to are rejected.
    bad_unknown = tmp_path / "cat_unknown.json"
    raw_bad = json.loads(cat_path.read_text(encoding="utf-8"))
    raw_bad["problems"][0]["follow_up_to"] = "TBE-OP-9999"
    bad_unknown.write_text(json.dumps(raw_bad), encoding="utf-8")
    with pytest.raises(ValueError, match="unknown follow_up_to"):
        load_open_problems_catalogue(bad_unknown, sol_path)

    bad_self = tmp_path / "cat_self.json"
    raw_self = json.loads(cat_path.read_text(encoding="utf-8"))
    raw_self["problems"][0]["follow_up_to"] = "TBE-OP-0001"
    bad_self.write_text(json.dumps(raw_self), encoding="utf-8")
    with pytest.raises(ValueError, match="cannot set follow_up_to to itself"):
        load_open_problems_catalogue(bad_self, sol_path)


def test_resolved_log_pagination_and_empty_state(tmp_path):
    import shutil

    from test_site import FIXTURE, leanify
    from topology_by_example.site.build import Site

    assert Site.resolved_log_pagination(1, 1) == [1]
    assert Site.resolved_log_pagination(3, 5) == [1, 2, 3, 4, 5]
    assert Site.resolved_log_pagination(1, 12) == [1, 2, 3, None, 12]
    assert Site.resolved_log_pagination(5, 12) == [1, 2, 3, 4, 5, 6, 7, None, 12]
    assert Site.resolved_log_pagination(6, 12) == [1, None, 4, 5, 6, 7, 8, None, 12]

    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content"))
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)

    # With page size 1, the 2 solutions split across index.html and page-2.html.
    out_paged = tmp_path / "site_paged"
    build_site(
        out_paged,
        content_dir,
        config=SiteConfig(
            lean_dir=None,
            open_problems_catalogue=cat_path,
            open_problems_solutions=sol_path,
            resolved_log_page_size=1,
        ),
        with_sources=False,
    )
    p1 = (out_paged / "problems" / "resolved" / "index.html").read_text(encoding="utf-8")
    p2 = (out_paged / "problems" / "resolved" / "page-2.html").read_text(encoding="utf-8")
    assert not (out_paged / "problems" / "resolved" / "page-3.html").exists()

    assert "TBE-OP-0003" in p1 and "TBE-OP-0004" not in p1
    assert "Showing 1–1 of 2 verified resolutions (page 1 of 2)." in p1
    assert 'href="../../problems/resolved/page-2.html" rel="next"' in p1

    assert "TBE-OP-0004" in p2 and "TBE-OP-0003" not in p2
    assert "Showing 2–2 of 2 verified resolutions (page 2 of 2)." in p2
    assert 'href="../../problems/resolved/index.html" rel="prev"' in p2
    assert 'href="../../problems/resolved/index.html" aria-current="true"' in p2

    # Empty solutions directory still produces a valid resolved log page with empty state.
    empty_sol = tmp_path / "empty_solutions"
    empty_sol.mkdir()
    out_empty = tmp_path / "site_empty"
    build_site(
        out_empty,
        content_dir,
        config=SiteConfig(
            lean_dir=None,
            open_problems_catalogue=cat_path,
            open_problems_solutions=empty_sol,
        ),
        with_sources=False,
    )
    empty_page = (out_empty / "problems" / "resolved" / "index.html").read_text(encoding="utf-8")
    assert "No verified resolutions merged yet" in empty_page
    assert not (out_empty / "problems" / "resolved" / "page-2.html").exists()


def test_site_js_open_problems_helpers():
    node_bin = node()
    if node_bin is None:
        pytest.skip("node not available")
    js_path = Path(__file__).parents[1] / "src" / "topology_by_example" / "site" / "static" / "site.js"
    script = f"""
    const s = require({json.dumps(str(js_path))});
    const list = [
      {{i:"TBE-OP-0001", t:"Efimov", d:"set-theoretic-topology", dl:"Set", g:"S", difficulty:"D5", points:2160, accessible:0.1, flagship:540, ty:"consistency", p:"literature", st:"open", state:"half", au:"Efimov", src:"s", ln:"Efimov"}},
      {{i:"TBE-OP-0002", t:"Boundary", d:"compacta-homogeneity", dl:"Comp", g:"B", difficulty:"D2", points:60, accessible:100, flagship:60, ty:"zfc", p:"frontier-mined", st:"open", state:"open", au:"", src:"s", ln:"Bnd"}},
      {{i:"TBE-OP-0003", t:"Solved one", d:"frontier-mined", dl:"Front", g:"C", difficulty:"unknown", points:10, ty:"zfc", p:"frontier-mined", st:"solved", state:"solved", au:"", src:"s", ln:"Slv"}}
    ];
    const easy = s.filterOpenProblems(list, {{status:"all", order:"easy"}});
    const hard = s.filterOpenProblems(list, {{status:"all", order:"hard"}});
    if (easy[0] !== list[1] || hard[0] !== list[0] || hard[2] !== list[2]) throw new Error("difficulty order");
    const halfOnly = s.filterOpenProblems(list, {{status:"half"}});
    if (halfOnly.length !== 1 || halfOnly[0].i !== "TBE-OP-0001") throw new Error("half filter failed");
    const unsolvedOnly = s.filterOpenProblems(list, {{status:"unsolved"}});
    if (unsolvedOnly.length !== 1 || unsolvedOnly[0].i !== "TBE-OP-0002") throw new Error("unsolved filter failed");
    const rated = s.filterOpenProblems(list, {{difficulty:"D5"}});
    if (rated.length !== 1 || rated[0] !== list[0]) throw new Error("difficulty filter failed");
    if (s.pickWeightedProblem(list.slice(0, 2), "accessible", () => 0.01) !== list[1]) throw new Error("bias");
    const f1 = s.filterOpenProblems(list, {{status:"open", tier:"S"}});
    if (f1.length !== 1 || f1[0].i !== "TBE-OP-0001") throw new Error("tier filter failed");
    const f2 = s.filterOpenProblems(list, {{status:"all", prov:"frontier-mined"}});
    if (f2.length !== 2) throw new Error("prov filter failed");
    const picked = s.pickWeightedProblem(list.slice(0, 2), "flagship", () => 0.01);
    if (!picked || picked.i !== "TBE-OP-0001") throw new Error("weighted pick failed");
    const rlist = [
      {{i:"TBE-OP-0003", t:"Sharpness", dt:"2026-12-08", res:"disproved", rl:"Disproved", c:"Ada Lovelace", gh:"ada", a:"Claude Opus", ld:"Foo.disproved"}},
      {{i:"TBE-OP-0004", t:"Conditional", dt:"2026-12-07", res:"literature_resolution", rl:"Literature formalization", c:"Grace Hopper", gh:"grace", a:"GPT-5", ld:"Bar.proved"}}
    ];
    const rf1 = s.filterResolvedLog(rlist, {{contributor:"Ada Lovelace"}});
    if (rf1.length !== 1 || rf1[0].i !== "TBE-OP-0003") throw new Error("resolved contrib filter failed");
    const rf2 = s.filterResolvedLog(rlist, {{resolution:"literature_resolution"}});
    if (rf2.length !== 1 || rf2[0].i !== "TBE-OP-0004") throw new Error("resolved type filter failed");
    const rf3 = s.filterResolvedLog(rlist, {{agent:"GPT-5", q:"Bar.proved"}});
    if (rf3.length !== 1 || rf3[0].i !== "TBE-OP-0004") throw new Error("resolved agent/query filter failed");
    const p1 = JSON.stringify(s.paginationItems(1, 5));
    if (p1 !== "[1,2,3,4,5]") throw new Error("paginationItems small failed: " + p1);
    const p2 = JSON.stringify(s.paginationItems(1, 20));
    if (p2 !== "[1,2,3,null,20]") throw new Error("paginationItems start failed: " + p2);
    const p3 = JSON.stringify(s.paginationItems(10, 20));
    if (p3 !== "[1,null,8,9,10,11,12,null,20]") throw new Error("paginationItems mid failed: " + p3);
    const yt = s.boundsNiceTicks(23.6, 68.5, 6);
    if (yt.min !== 20 || yt.max !== 70 || yt.ticks.length < 4) throw new Error("boundsNiceTicks failed");
    const t0 = Date.parse("2026-12-17T00:00:00Z");
    const t1 = Date.parse("2026-12-17T18:30:00Z");
    const rng = s.boundsFormatUtcRange(t0, t1);
    if (!rng.includes("2026-12-17") || !rng.includes("UTC")) throw new Error("boundsFormatUtcRange failed: " + rng);
    const tks = s.boundsUtcTicks(t0, t1);
    if (tks.length < 3 || !tks[0].label.includes(":")) throw new Error("boundsUtcTicks intraday failed");
    console.log("OK");
    """
    res = subprocess.run([node_bin, "-e", script], check=True, capture_output=True, text=True)
    assert res.stdout.strip() == "OK"

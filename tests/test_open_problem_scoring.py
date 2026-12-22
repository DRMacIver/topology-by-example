"""Scoring rules for open-problem awards: half credit, completion payouts, the remainder lint,
equivalence merges (survivor choice, chains, cycles) and the bonus ledger."""

from __future__ import annotations

import json
import os
from pathlib import Path

import pytest
import yaml

from topology_by_example.open_problems import (
    completion_points,
    filter_problems,
    half_points,
    load_open_problems_catalogue,
    problem_points,
    read_catalogue_json_digest,
    read_catalogue_meta_fast,
)


def _problem(pid: str, tier: str = "B", difficulty: str = "unknown") -> dict:
    return {
        "id": pid, "rank": int(pid[-4:]), "title": f"Problem {pid}", "domain": "d", "domain_label": "D",
        "importance_score": 80, "tier": tier, "difficulty": difficulty,
        "difficulty_reason": "" if difficulty == "unknown" else "Rated.",
        "lean_name": f"Cat.P{pid[-4:]}", "lean_module": "Cat", "lean_file": "lean/Cat.lean", "lean_line": 1,
    }


class Fixture:
    """A catalogue of problems ``TBE-OP-0001..`` with solution and bonus directories."""

    def __init__(self, tmp_path: Path, problems: list[dict]):
        self.cat = tmp_path / "catalogue.json"
        self.sol = tmp_path / "solutions"
        self.bon = tmp_path / "bonuses"
        self.sol.mkdir()
        self.bon.mkdir()
        self.data = {"problems": problems}
        self.save()

    def save(self) -> None:
        self.cat.write_text(json.dumps(self.data), encoding="utf-8")

    def rate(self, pid: str, tier: str, difficulty: str) -> None:
        for p in self.data["problems"]:
            if p["id"] == pid:
                p.update(tier=tier, difficulty=difficulty, difficulty_reason="Re-rated.")
        self.save()

    def awards(self, pid: str, *awards: dict) -> None:
        full = [{"resolution": "literature_resolution", "date": "2026-12-14", "contributor": "Ada",
                 "lean_declaration": "Sol.x", **a} for a in awards]
        doc = {**full[0], "problem_id": pid} if len(full) == 1 else {"problem_id": pid, "awards": full}
        (self.sol / f"{pid}.yaml").write_text(yaml.safe_dump(doc, allow_unicode=True), encoding="utf-8")

    def bonus(self, bid: str, **kw) -> None:
        (self.bon / f"{bid}.yaml").write_text(yaml.safe_dump(kw, allow_unicode=True), encoding="utf-8")

    def load(self):
        return load_open_problems_catalogue(self.cat, self.sol)


def test_half_points_round_down_and_completion_pays_the_rest():
    ratings = {problem_points(t, d) for t in "SABC" for d in ("D1", "D2", "D3", "D4", "D5", "unknown")}
    assert all(r % 5 == 0 for r in ratings)
    odd = sorted(r for r in ratings if r % 2)
    assert odd == [5, 15, 45, 135]  # the D1 ratings: their halves round down
    for r in ratings:
        assert half_points(r) + completion_points(r, half_points(r)) == r
    assert (half_points(15), completion_points(15, 7)) == (7, 8)


def test_half_award_leaves_the_problem_open_and_pays_half(tmp_path):
    fx = Fixture(tmp_path, [_problem("TBE-OP-0001"), _problem("TBE-OP-0002")])
    fx.awards("TBE-OP-0001", {"side": "consistent_not", "points": 30, "model": "M1"})
    cat = fx.load()
    p = cat.by_id["TBE-OP-0001"]
    assert (p.state, p.is_solved, p.is_half_solved, p.paid, p.rating) == ("half", False, True, 30, 60)
    assert p.points == p.remaining_points == 30 and p.solution is None
    assert p.remaining_consistency_target == "a model in which the statement holds"
    assert (cat.solved_count, cat.half_count, cat.open_count) == (0, 1, 2)
    assert [x.id for x in filter_problems(cat, status="open")] == ["TBE-OP-0001", "TBE-OP-0002"]
    assert [x.id for x in filter_problems(cat, status="half")] == ["TBE-OP-0001"]
    [row] = cat.contributor_leaderboard()
    assert (row.solved, row.half, row.points) == (0, 1, 30)
    [agent] = cat.agent_leaderboard()
    assert (agent.agent, agent.half, agent.points) == ("M1", 1, 30)


def test_a_deleted_solution_no_longer_resolves_its_problem(tmp_path):
    from topology_by_example.query_kb import _resolved_solution_ids

    fx = Fixture(tmp_path, [_problem("TBE-OP-0001"), _problem("TBE-OP-0002")])
    for pid in ("TBE-OP-0001", "TBE-OP-0002"):
        fx.awards(pid, {"resolution": "proved", "points": 60})
    assert _resolved_solution_ids(fx.sol) == {"TBE-OP-0001", "TBE-OP-0002"}
    (fx.sol / "TBE-OP-0001.yaml").unlink()
    assert _resolved_solution_ids(fx.sol) == {"TBE-OP-0002"}


def test_catalogue_edit_with_unchanged_size_and_timestamp(tmp_path):
    pid = "TBE-OP-0001"
    fx = Fixture(tmp_path, [_problem(pid)])
    fx.rate(pid, "B", "D1")
    before = fx.cat.stat()
    assert fx.load().by_id[pid].rating == 15
    _, old_digest = read_catalogue_json_digest(fx.cat)

    fx.rate(pid, "B", "D2")
    os.utime(fx.cat, ns=(before.st_atime_ns, before.st_mtime_ns))
    assert fx.cat.stat().st_size == before.st_size
    assert fx.load().by_id[pid].rating == 30
    data, digest = read_catalogue_json_digest(fx.cat)
    assert digest != old_digest and data["problems"][0]["difficulty"] == "D2"
    fast = read_catalogue_meta_fast(fx.cat)
    if fast is not None:
        assert fast[1] == digest


def test_rerating_between_halves_and_the_remainder_lint(tmp_path):
    fx = Fixture(tmp_path, [_problem("TBE-OP-0001")])
    fx.awards("TBE-OP-0001", {"side": "consistent", "points": 30})
    # Re-rated upward after the first half: the completion pays the new rating minus what was paid.
    fx.rate("TBE-OP-0001", "B", "D4")
    p = fx.load().by_id["TBE-OP-0001"]
    assert (p.rating, p.paid, p.points) == (120, 30, 90)
    assert p.remaining_consistency_target == "a model in which the statement fails"
    fx.awards("TBE-OP-0001", {"side": "consistent", "points": 30},
              {"side": "consistent_not", "points": 90, "contributor": "Bob", "date": "2026-12-20"})
    cat = fx.load()
    p = cat.by_id["TBE-OP-0001"]
    assert (p.state, p.points, p.solution.contributor) == ("solved", 120, "Bob")
    board = {r.contributor: (r.solved, r.half, r.points) for r in cat.contributor_leaderboard()}
    assert board == {"Ada": (0, 1, 30), "Bob": (1, 0, 90)}
    assert cat.resolution_counts() == {"literature_resolution": 1}
    # While half solved, the rating may not fall to or below what was paid.
    fx.awards("TBE-OP-0001", {"side": "consistent", "points": 30})
    for difficulty in ("D1", "D2"):  # 15 and 30
        fx.rate("TBE-OP-0001", "B", difficulty)
        with pytest.raises(ValueError, match="rate it above 30"):
            fx.load()
    fx.rate("TBE-OP-0001", "B", "unknown")
    assert fx.load().by_id["TBE-OP-0001"].points == 30
    # A waived half pays nothing, so any rating leaves a positive remainder.
    fx.awards("TBE-OP-0001", {"side": "consistent", "points_waived": True})
    fx.rate("TBE-OP-0001", "C", "D1")
    assert fx.load().by_id["TBE-OP-0001"].points == 5


def test_full_resolution_after_a_half_and_structural_errors(tmp_path):
    fx = Fixture(tmp_path, [_problem("TBE-OP-0001")])
    fx.awards("TBE-OP-0001", {"side": "consistent", "points": 30},
              {"resolution": "proved", "points": 30, "contributor": "Bob"})
    p = fx.load().by_id["TBE-OP-0001"]
    assert (p.state, p.paid, p.solution.side) == ("solved", 60, "proved")
    bad = [
        ([{"side": "consistent", "points": 30}, {"resolution": "disproved", "points": 30}], "contradict"),
        ([{"side": "consistent", "points": 30}, {"side": "consistent", "points": 30}], "more than one"),
        ([{"resolution": "proved", "points": 60}, {"side": "consistent", "points": 0}], "follows the award"),
        ([{"resolution": "consistent", "points": 30}], "must say which direction"),
        ([{"resolution": "proved", "side": "consistent", "points": 30}], "does not fit"),
        ([{"side": "sideways", "points": 30}], "invalid side"),
        ([{"side": "consistent"}], "must pin its award"),
    ]
    for awards, message in bad:
        fx.awards("TBE-OP-0001", *awards)
        with pytest.raises(ValueError, match=message):
            fx.load()


def test_equivalence_merges_the_lower_problem_into_the_survivor(tmp_path):
    fx = Fixture(tmp_path, [_problem("TBE-OP-0001", "A"), _problem("TBE-OP-0002"), _problem("TBE-OP-0003")])
    eq = {"resolution": "equivalent", "equivalent_to": "TBE-OP-0001", "points": 60}
    fx.awards("TBE-OP-0002", eq)
    cat = fx.load()
    merged, survivor = cat.by_id["TBE-OP-0002"], cat.by_id["TBE-OP-0001"]
    assert (merged.state, merged.is_solved, merged.points, merged.survivor) == ("merged", True, 60, "TBE-OP-0001")
    assert (survivor.state, survivor.points) == ("open", 180)
    assert [p.id for p in cat.merged_from("TBE-OP-0001")] == ["TBE-OP-0002"]
    assert [p.id for p in filter_problems(cat, status="open")] == ["TBE-OP-0001", "TBE-OP-0003"]
    assert cat.contributor_leaderboard()[0].solved == 1
    # The merged problem inherits the survivor's answer, flipped through a negated equivalence.
    fx.awards("TBE-OP-0001", {"side": "consistent", "points": 90})
    fx.awards("TBE-OP-0002", {**eq, "negated": True})
    merged = fx.load().by_id["TBE-OP-0002"]
    assert (merged.survivor_state, merged.survivor_sides, merged.merge_negated) == ("half", ("consistent_not",), True)
    # A chain 0003 -> 0002 -> 0001 ends at one survivor; parities compose.
    fx.awards("TBE-OP-0003", {"resolution": "equivalent", "equivalent_to": "TBE-OP-0002", "negated": True,
                              "points": 60})
    chained = fx.load().by_id["TBE-OP-0003"]
    assert (chained.merged_into, chained.survivor, chained.merge_negated) == ("TBE-OP-0002", "TBE-OP-0001", False)
    assert chained.survivor_sides == ("consistent",)
    # A cycle has no survivor.
    fx.awards("TBE-OP-0001", {"resolution": "equivalent", "equivalent_to": "TBE-OP-0003", "points": 180})
    with pytest.raises(ValueError, match="cycle"):
        fx.load()
    fx.awards("TBE-OP-0001", {"resolution": "equivalent", "equivalent_to": "TBE-OP-0009", "points": 180})
    with pytest.raises(ValueError, match="unknown problem"):
        fx.load()
    fx.awards("TBE-OP-0001", {"resolution": "equivalent", "points": 180})
    with pytest.raises(ValueError, match="needs `equivalent_to`"):
        fx.load()


def test_a_model_question_is_closed_in_full_by_its_named_side(tmp_path):
    q = {**_problem("TBE-OP-0002"), "model_question": "consistent_not"}
    fx = Fixture(tmp_path, [_problem("TBE-OP-0001"), q])
    fx.awards("TBE-OP-0002", {"side": "consistent_not", "points": 60, "model": "M1"})
    cat = fx.load()
    p = cat.by_id["TBE-OP-0002"]
    assert (p.state, p.is_model_question, p.paid, p.points, p.half_awards) == ("solved", True, 60, 60, ())
    assert p.solution.side == "consistent_not"
    [row] = cat.contributor_leaderboard()
    assert (row.solved, row.half, row.points) == (1, 0, 60)
    # A ZFC resolution closes it as usual.
    fx.awards("TBE-OP-0002", {"resolution": "proved", "points": 60})
    assert fx.load().by_id["TBE-OP-0002"].state == "solved"
    # The opposite side does not count, and no equivalence may merge into or out of it.
    bad = [
        ("TBE-OP-0002", {"side": "consistent", "points": 30}, "answered only by `consistent_not`"),
        ("TBE-OP-0002", {"resolution": "equivalent", "equivalent_to": "TBE-OP-0001", "points": 60},
         "cannot be merged"),
        ("TBE-OP-0001", {"resolution": "equivalent", "equivalent_to": "TBE-OP-0002", "points": 60},
         "names the model question"),
    ]
    for pid, award, message in bad:
        for f in fx.sol.glob("*.yaml"):
            f.unlink()
        fx.awards(pid, award)
        with pytest.raises(ValueError, match=message):
            fx.load()
    for f in fx.sol.glob("*.yaml"):
        f.unlink()
    q["model_question"] = "sideways"
    fx.save()
    with pytest.raises(ValueError, match="model_question must be"):
        fx.load()


def test_bonuses_count_towards_totals_but_not_towards_what_was_paid(tmp_path):
    fx = Fixture(tmp_path, [_problem("TBE-OP-0001")])
    fx.awards("TBE-OP-0001", {"side": "consistent", "points": 30, "contributor": "Ada Lovelace", "github": "ada",
                              "model": "M1"})
    fx.bonus("TBE-OP-0001-reopened", contributor="ada", github="ada", model="M1", points=30,
             date="2026-12-14", problem_ids=["TBE-OP-0001"], note="The other half of an earlier award.")
    cat = fx.load()
    [row] = cat.contributor_leaderboard()
    # The handle-only bonus credit resolves to the name on the award.
    assert (row.contributor, row.points, row.bonus, row.half, row.solved) == ("Ada Lovelace", 60, 30, 1, 0)
    [agent] = cat.agent_leaderboard()
    assert (agent.points, agent.bonus) == (60, 30)
    p = cat.by_id["TBE-OP-0001"]
    assert (p.paid, p.points) == (30, 30)
    assert [b.id for b in cat.bonuses_for("TBE-OP-0001")] == ["TBE-OP-0001-reopened"]
    fx.bonus("TBE-OP-0001-reopened", contributor="Ada", points=30, problem_ids=["TBE-OP-0001"])
    with pytest.raises(ValueError, match="needs a `note`"):
        fx.load()
    fx.bonus("TBE-OP-0001-reopened", contributor="Ada", points=30, problem_ids=["TBE-OP-0009"], note="x")
    with pytest.raises(ValueError, match="unknown problem IDs"):
        fx.load()


def test_site_shows_half_solved_merged_and_bonus_items(tmp_path):
    import shutil

    from test_open_problems_site import _make_fixture_catalogue
    from test_site import FIXTURE, leanify
    from topology_by_example.site import SiteConfig, build_site

    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content"))
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    (sol_path / "TBE-OP-0001.yaml").write_text(yaml.safe_dump({
        "problem_id": "TBE-OP-0001", "resolution": "literature_resolution", "side": "consistent_not",
        "date": "2026-12-14", "contributor": "Ada Lovelace", "github": "ada", "model": "Claude Opus",
        "lean_declaration": "Sol.efimov_of_ch", "forcing_declaration": "Sol.chConsistent", "points": 1080}))
    (sol_path / "TBE-OP-0002.yaml").write_text(yaml.safe_dump({
        "problem_id": "TBE-OP-0002", "resolution": "equivalent", "equivalent_to": "TBE-OP-0001",
        "negated": True, "date": "2026-12-14", "contributor": "Bob", "lean_declaration": "Sol.iff",
        "points": 60}))
    (tmp_path / "bonuses").mkdir()
    (tmp_path / "bonuses" / "TBE-OP-0001-reopened.yaml").write_text(yaml.safe_dump({
        "contributor": "Ada Lovelace", "model": "Claude Opus", "points": 1080, "date": "2026-12-14",
        "problem_ids": ["TBE-OP-0001"], "note": "The other half of an earlier full award."}))
    out = tmp_path / "site"
    build_site(out, content_dir, config=SiteConfig(lean_dir=None, open_problems_catalogue=cat_path,
                                                   open_problems_solutions=sol_path), with_sources=False)
    half = (out / "problems" / "tbe-op-0001.html").read_text(encoding="utf-8")
    assert "Half solved" in half and "Negation consistent with ZFC" in half
    assert "certify a model in which the statement holds" in half
    assert "1,080 points remaining (bounty 2,160)" in half and "remaining <strong>1080</strong> points" in half
    assert "Consistency certificate" in half and "Bonus awards" in half
    assert "The other half of an earlier full award." in half
    assert "Equivalent problems merged into this one" in half and "tbe-op-0002.html" in half
    merged = (out / "problems" / "tbe-op-0002.html").read_text(encoding="utf-8")
    assert "Resolved by equivalence" in merged and "the negation of" in merged
    assert "Consistent with ZFC" in merged  # the survivor's known side, flipped
    lb = (out / "problems" / "leaderboard.html").read_text(encoding="utf-8")
    assert "Half-solved problems" in lb and "status=half" in lb and "2,360" in lb and "2,180" in lb
    assert "How scoring works" in lb
    assert "Bonus awards" not in lb and "incl. 1,080 bonus" not in lb
    assert "The other half of an earlier full award." not in lb
    dom = (out / "problems" / "domain" / "set-theoretic-topology.html").read_text(encoding="utf-8")
    assert "Half solved" in dom
    index = json.loads((out / "static" / "problems-index.js").read_text().split("=", 1)[1].rstrip().rstrip(";"))
    by_id = {x["i"]: x for x in index}
    assert (by_id["TBE-OP-0001"]["st"], by_id["TBE-OP-0001"]["state"], by_id["TBE-OP-0001"]["points"]) == (
        "open", "half", 1080)
    assert (by_id["TBE-OP-0002"]["st"], by_id["TBE-OP-0002"]["stl"]) == ("solved", "Merged")


def test_site_says_what_answers_a_model_question(tmp_path):
    import shutil

    from test_open_problems_site import _make_fixture_catalogue
    from test_site import FIXTURE, leanify
    from topology_by_example.site import SiteConfig, build_site

    content_dir = leanify(shutil.copytree(FIXTURE, tmp_path / "content"))
    cat_path, sol_path = _make_fixture_catalogue(tmp_path)
    data = json.loads(cat_path.read_text(encoding="utf-8"))
    for p in data["problems"]:
        if p["id"] in ("TBE-OP-0001", "TBE-OP-0002"):
            p["model_question"] = "consistent_not"
    cat_path.write_text(json.dumps(data), encoding="utf-8")
    (sol_path / "TBE-OP-0002.yaml").write_text(yaml.safe_dump({
        "problem_id": "TBE-OP-0002", "resolution": "literature_resolution", "side": "consistent_not",
        "date": "2026-12-14", "contributor": "Bob", "lean_declaration": "Sol.countermodel",
        "forcing_declaration": "Sol.cert", "points": 60}))
    out = tmp_path / "site"
    build_site(out, content_dir, config=SiteConfig(lean_dir=None, open_problems_catalogue=cat_path,
                                                   open_problems_solutions=sol_path), with_sources=False)
    open_page = (out / "problems" / "tbe-op-0001.html").read_text(encoding="utf-8")
    assert "What answers it:" in open_page and "a model of ZFC in which the statement fails" in open_page
    solved = (out / "problems" / "tbe-op-0002.html").read_text(encoding="utf-8")
    assert "Verified resolution: A model in which the statement fails" in solved
    assert "Half solved" not in solved and "Independent of ZFC" not in solved
    assert "model questions" in (out / "problems" / "faq.html").read_text(encoding="utf-8")

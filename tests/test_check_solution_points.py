"""Unit tests for tools/check_solution_points.py (pure logic; no git)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

from topology_by_example.open_problems import problem_points

_SCRIPT = Path(__file__).parents[1] / "tools" / "check_solution_points.py"
_spec = importlib.util.spec_from_file_location("check_solution_points", _SCRIPT)
tool = importlib.util.module_from_spec(_spec)
sys.modules["check_solution_points"] = tool
_spec.loader.exec_module(tool)


def _catalogue(difficulty: str = "D2", legacy: dict | None = None, extra: tuple[str, ...] = ()):
    problems = [{"id": pid, "tier": "B", "difficulty": difficulty} for pid in ("P1", "P2", "P3", *extra)]
    return {"problems": problems, "legacy_points": legacy or {}}


def _rec(pid: str, **kw):
    return {"problem_id": pid, **kw}


def test_shared_award_guards_the_interval_and_all_shares():
    from topology_by_example.scoring import BoundsSnapshot, ScopeBounds

    def snap(name, upper):
        b = ScopeBounds(8, upper, upper, 1)
        return BoundsSnapshot(name, "2026-12-19", name, name, b, all_props=b)

    snaps = {"base": snap("base", 128), "head": snap("head", 32)}
    data = dict(id="split", date="2026-12-19", scope="all", base_snapshot="base", head_snapshot="head",
                points=6000, delta_bits_mature=2, steps=[
                    dict(number=1, createdAt="2026-12-19T01:01:00Z", contributor="A", points=3000,
                         after=dict(commit="abc", n_props=8, u_zfc=64, u_cons=64, l_zfc=1, l_cons=1)),
                    dict(number=2, createdAt="2026-12-19T01:02:00Z", contributor="B", points=3000),
                ])

    def errors(records, base=None):
        return tool.check({}, _catalogue(), {}, _catalogue(), snapshots=snaps, row_awards=records,
                          base_row_awards=base, points_per_bit=3000)[0]

    old = {"split": data}
    assert not errors(old)
    assert errors({}, old)
    assert errors({"split": dict(data, steps=[dict(data["steps"][0], points=4000), data["steps"][1]])})
    assert errors({"split": dict(data, steps=[dict(data["steps"][0], contributor="B"), data["steps"][1]])}, old)
    extra = dict(data, id="duplicate")
    assert any("overlap" in e for e in errors({"duplicate": extra, **old}))


def test_existing_awards_must_not_change():
    base = {"P1": _rec("P1", points=30), "P2": _rec("P2"), "P3": _rec("P3")}
    cat = _catalogue(legacy={"P3": 70})
    rated = problem_points("B", "D2")
    ok = {"P1": _rec("P1", points=30), "P2": _rec("P2", points=rated), "P3": _rec("P3")}
    assert tool.check(base, cat, ok, cat) == ([], [])
    # Raising a pin, changing a legacy award, or waiving an existing award all change it.
    bad = {"P1": _rec("P1", points=31), "P2": _rec("P2", points_waived=True), "P3": _rec("P3")}
    errors, _ = tool.check(base, cat, bad, _catalogue(legacy={"P3": 71}))
    assert len(errors) == 3
    # A removed record is reported, not failed.
    errors, notes = tool.check(base, cat, {"P1": ok["P1"], "P3": ok["P3"]}, cat)
    assert errors == [] and notes == ["P2: solution record removed since the base"]


def test_new_records_pin_the_base_rating():
    base_cat = _catalogue("D2")
    rerated = _catalogue("D5", extra=("P4",))
    good = {"P1": _rec("P1", points=problem_points("B", "D2")), "P2": _rec("P2", points_waived=True)}
    assert tool.check({}, base_cat, good, rerated) == ([], [])
    # Re-rating in the same change gains nothing; nor can a newly admitted problem be solved.
    errors, _ = tool.check({}, base_cat, {"P1": _rec("P1", points=problem_points("B", "D5")),
                                         "P4": _rec("P4", points=5),
                                         "P3": _rec("P3", points_waived=True, points=9)}, rerated)
    assert [e.split(":")[0] for e in errors] == ["P1", "P3", "P4"]
    assert "not in the base catalogue" in errors[2]


def _cat(*rated: tuple[str, str, str]):
    return {"problems": [{"id": pid, "tier": t, "difficulty": d} for pid, t, d in rated], "legacy_points": {}}


def test_half_awards_pin_half_the_base_rating_rounded_down():
    base_cat = _cat(("P1", "B", "unknown"), ("P2", "C", "D1"))  # 60 and 5
    good = {"P1": _rec("P1", side="consistent", resolution="literature_resolution", points=30),
            "P2": _rec("P2", side="consistent_not", resolution="literature_resolution", points=2)}
    assert tool.check({}, base_cat, good, base_cat) == ([], [])
    bad = {"P1": _rec("P1", side="consistent", resolution="literature_resolution", points=60)}
    [error], _ = tool.check({}, base_cat, bad, base_cat)
    assert "as a half award" in error and error.endswith("rates it 30")


def test_completing_award_pays_base_rating_minus_paid():
    half = {"problem_id": "P1", "resolution": "literature_resolution", "side": "consistent", "points": 30}
    base = {"P1": half}
    # Re-rated (at the base) between the halves: the completion pays the new rating minus 30.
    base_cat = _cat(("P1", "B", "D4"))  # 120
    done = {"P1": {"problem_id": "P1", "awards": [
        half, {"resolution": "literature_resolution", "side": "consistent_not", "points": 90}]}}
    assert tool.check(base, base_cat, done, base_cat) == ([], [])
    # Re-rating in the same change gains nothing: the base rating decides.
    rerated = _cat(("P1", "B", "D5"))
    bigger = {"P1": {"problem_id": "P1", "awards": [
        half, {"resolution": "proved", "points": 210}]}}
    [error], _ = tool.check(base, base_cat, bigger, rerated)
    assert "P1 award 2" in error and "120 minus 30 paid" in error and error.endswith("rates it 90")
    # Nothing remains when the base rating does not exceed what was paid.
    [error], _ = tool.check(base, _cat(("P1", "B", "D2")), done, base_cat)
    assert "does not exceed the 30 already paid" in error
    # A waived completion is always allowed; a closed problem takes no further award.
    waived = {"P1": {"problem_id": "P1", "awards": [half, {"resolution": "proved", "points_waived": True}]}}
    assert tool.check(base, base_cat, waived, base_cat)[0] == []
    closed = {"P1": {"problem_id": "P1", "awards": [{"resolution": "proved", "points": 120},
                                                     {"resolution": "proved", "points_waived": True}]}}
    errors, _ = tool.check({"P1": closed["P1"]["awards"][0] | {"problem_id": "P1"}}, base_cat, closed, base_cat)
    assert any("already closed" in e for e in errors)


def test_equivalence_awards_merge_the_lower_problem():
    base_cat = _cat(("P1", "A", "unknown"), ("P2", "B", "unknown"), ("P3", "B", "unknown"))  # 180, 60, 60
    eq = lambda pid, target, pts: {pid: _rec(pid, resolution="equivalent", equivalent_to=target, points=pts)}
    assert tool.check({}, base_cat, eq("P2", "P1", 60), base_cat) == ([], [])
    errors, _ = tool.check({}, base_cat, eq("P1", "P2", 180), base_cat)
    assert any("record it on P2" in e for e in errors)
    # Tie: the later-numbered problem is the one merged.
    assert tool.check({}, base_cat, eq("P3", "P2", 60), base_cat) == ([], [])
    errors, _ = tool.check({}, base_cat, eq("P2", "P3", 60), base_cat)
    assert any("record it on P3" in e for e in errors)
    # The numeric order differs from alphabetical order across the 10,000 boundary.
    early, late = "TBE-OP-9999", "TBE-OP-10000"
    tied = _cat((early, "B", "unknown"), (late, "B", "unknown"))
    assert tool.check({}, tied, eq(late, early, 60), tied) == ([], [])
    errors, _ = tool.check({}, tied, eq(early, late, 60), tied)
    assert any(f"record it on {late}" in e for e in errors)
    # The pin is the merged problem's own base rating; the survivor must be open at the base.
    errors, _ = tool.check({}, base_cat, eq("P2", "P1", 180), base_cat)
    assert any("rates it 60" in e for e in errors)
    solved_target = {"P1": _rec("P1", resolution="proved", points=180)}
    errors, _ = tool.check(solved_target, base_cat, {**solved_target, **eq("P2", "P1", 60)}, base_cat)
    assert any("already closed at the base" in e for e in errors)


def test_bonuses_are_immutable_noted_and_cover_reductions():
    base_cat = _cat(("P1", "A", "unknown"))
    full = {"P1": _rec("P1", resolution="literature_resolution", contributor="Ada", model="M", points=180)}
    half = {"P1": _rec("P1", resolution="literature_resolution", side="consistent_not", contributor="Ada",
                       model="M", points=90)}
    bonus = {"B1": {"contributor": "Ada", "model": "M", "points": 90, "problem_ids": ["P1"], "note": "Reopened."}}
    errors, notes = tool.check(full, base_cat, half, base_cat, bonuses=bonus)
    assert errors == [] and any(n.startswith("NEW BONUS B1: 90 points to Ada") for n in notes)
    # Without the bonus, or with one crediting someone else, the reduction is an error.
    assert tool.check(full, base_cat, half, base_cat)[0]
    other = {"B1": {**bonus["B1"], "contributor": "Bob"}}
    assert tool.check(full, base_cat, half, base_cat, bonuses=other)[0]
    # A new bonus needs a note; an existing one may not change.
    errors, _ = tool.check({}, base_cat, {}, base_cat, bonuses={"B2": {"contributor": "Ada", "points": 5}})
    assert any("needs a note" in e for e in errors)
    errors, _ = tool.check({}, base_cat, {}, base_cat, base_bonuses=bonus,
                           bonuses={"B1": {**bonus["B1"], "points": 91}})
    assert errors == ["B1: bonus changed from 90 to 91"]


def test_new_pins_use_the_rating_formula_as_it_is_at_the_base():
    source = (Path(tool.__file__).parents[1] / "src" / "topology_by_example" / "open_problems.py").read_text()
    formula, origin = tool.base_formula(source)
    assert origin == "base" and formula("B", "D2") == problem_points("B", "D2")
    doubled, _ = tool.base_formula(source.replace('"B": 60,', '"B": 120,'))
    assert doubled("B", "D2") == 2 * problem_points("B", "D2")
    base_cat = _cat(("P1", "B", "D2"))
    new = {"P1": _rec("P1", resolution="proved", points=2 * problem_points("B", "D2"))}
    assert tool.check({}, base_cat, new, base_cat)[0]  # the working tree's weights do not count
    assert tool.check({}, base_cat, new, base_cat, formula=doubled) == ([], [])
    assert tool.base_formula(None)[1].startswith("working tree")


def test_a_model_question_pays_the_full_rating_on_its_named_side_only():
    base_cat = _cat(("P1", "B", "unknown"), ("P2", "B", "unknown"))  # 60 each
    base_cat["problems"][0]["model_question"] = "consistent_not"
    lit = {"resolution": "literature_resolution"}
    good = {"P1": _rec("P1", side="consistent_not", points=60, **lit)}
    assert tool.check({}, base_cat, good, base_cat) == ([], [])
    [error], _ = tool.check({}, base_cat, {"P1": _rec("P1", side="consistent_not", points=30, **lit)}, base_cat)
    assert "as a full award" in error
    for rec in (_rec("P1", side="consistent", points=30, **lit),
                _rec("P1", resolution="equivalent", equivalent_to="P2", points=60)):
        [error], _ = tool.check({}, base_cat, {"P1": rec}, base_cat)
        assert "answered only by `consistent_not`" in error
    [error], _ = tool.check({}, base_cat, {"P2": _rec("P2", resolution="equivalent", equivalent_to="P1",
                                                       points=60)}, base_cat)
    assert "no problem can be merged into" in error
    # The base catalogue decides: making a problem a model question in the change that pays it fails.
    plain = _cat(("P1", "B", "unknown"), ("P2", "B", "unknown"))
    errors, _ = tool.check({}, plain, good, base_cat)
    assert any("model_question changed" in e for e in errors)
    assert tool.check({}, plain, {"P1": _rec("P1", side="consistent_not", points_waived=True, **lit)},
                      base_cat) == ([], [])


def test_a_credit_change_at_the_same_value_is_reported_not_failed():
    cat = _catalogue()
    base = {"P1": _rec("P1", points=30, contributor="A", model="M")}
    now = {"P1": _rec("P1", points=30, contributor="B", model="N")}
    errors, notes = tool.check(base, cat, now, cat)
    assert errors == [] and notes == ["P1: credit changed from A (M) to B (N) at 30 points"]


def test_a_record_merged_unpinned_is_noted_but_a_new_one_must_pin():
    cat = _catalogue()
    rated = problem_points("B", "D2")
    # Unpinned on the base and unchanged (its pull request predates pinning): a note, not an error.
    errors, notes = tool.check({"P1": _rec("P1")}, cat, {"P1": _rec("P1")}, cat)
    assert errors == [] and any("unpinned" in n and str(rated) in n for n in notes)
    # A record new in this change must pin its award.
    errors, _ = tool.check({}, cat, {"P1": _rec("P1")}, cat)
    assert len(errors) == 1


def test_row_awards_are_immutable_and_new_ones_validated():
    cat = _catalogue()
    snaps = {"s0", "s1", "s2"}
    ra0 = {
        "id": "baseline-0",
        "contributor": "Ada",
        "model": "M",
        "base_snapshot": "s0",
        "head_snapshot": "s1",
        "delta_bits_mature": 0.5,
        "delta_bits_cooldown": 0.0,
        "points": 0,
        "waived": True,
    }
    ra1 = {
        "id": "pr-42",
        "contributor": "Grace",
        "model": "M",
        "base_snapshot": "s1",
        "head_snapshot": "s2",
        "delta_bits_mature": 0.25,
        "delta_bits_cooldown": 0.0,
        "points": 750,
        "waived": False,
    }
    # Existing unchanged + valid new row award passes and reports the new row award prominently.
    errors, notes = tool.check(
        {}, cat, {}, cat,
        base_row_awards={"baseline-0": ra0},
        row_awards={"baseline-0": dict(ra0), "pr-42": ra1},
        snapshot_ids=snaps,
    )
    assert errors == []
    assert any(n.startswith("NEW ROW AWARD pr-42: 750 points to Grace") for n in notes)

    # Editing an existing row award's points or waived flag fails.
    errors, _ = tool.check(
        {}, cat, {}, cat,
        base_row_awards={"baseline-0": ra0},
        row_awards={"baseline-0": {**ra0, "points": 100, "waived": False}},
        snapshot_ids=snaps,
    )
    assert len(errors) == 2

    # Waived new row award with non-zero points, unknown snapshot, or identical snapshots fail.
    bad_new = {
        "bad-waived": {**ra0, "id": "bad-waived", "points": 10},
        "bad-snap": {**ra1, "id": "bad-snap", "head_snapshot": "missing"},
        "same-snap": {**ra1, "id": "same-snap", "head_snapshot": "s1"},
    }
    errors, _ = tool.check({}, cat, {}, cat, row_awards=bad_new, snapshot_ids=snaps)
    assert any("bad-waived" in e for e in errors)
    assert any("unknown head_snapshot" in e for e in errors)
    assert any("two distinct snapshots" in e for e in errors)


def test_row_awards_verified_against_snapshot_deltas():
    from topology_by_example.scoring import BoundsSnapshot, ScopeBounds

    cat = _catalogue()
    # s0: remaining = log2(1024/16) = 6.0 bits; s1: log2(512/16) = 5.0 bits -> +1.0 bit = 3,000 pts
    s0 = BoundsSnapshot(
        id="s0",
        date="2026-12-17",
        commit="aaa",
        label="base",
        main=ScopeBounds(n_props=10, u_zfc=1024, u_cons=1024, l_zfc_named=16, l_zfc_closure=16),
    )
    s1 = BoundsSnapshot(
        id="s1",
        date="2026-12-18",
        commit="bbb",
        label="head",
        main=ScopeBounds(n_props=10, u_zfc=512, u_cons=512, l_zfc_named=16, l_zfc_closure=16),
    )
    snaps = {"s0": s0, "s1": s1}

    good = {
        "id": "pr-good",
        "date": "2026-12-18",
        "contributor": "Grace",
        "model": "M",
        "scope": "all",
        "base_snapshot": "s0",
        "head_snapshot": "s1",
        "delta_bits_mature": 1.0,
        "delta_bits_cooldown": 0.0,
        "points": 3000,
        "waived": False,
    }
    errors, _ = tool.check({}, cat, {}, cat, row_awards={"pr-good": good}, snapshots=snaps, points_per_bit=3000)
    assert errors == []

    # Inflated points or mismatched delta_bits_mature fail.
    bad_pts = {**good, "id": "pr-bad-pts", "points": 9999}
    bad_bits = {**good, "id": "pr-bad-bits", "delta_bits_mature": 2.0}
    errors, _ = tool.check(
        {}, cat, {}, cat,
        row_awards={"pr-bad-pts": bad_pts, "pr-bad-bits": bad_bits},
        snapshots=snaps,
        points_per_bit=3000,
    )
    assert any("pr-bad-pts" in e and "3000 points" in e for e in errors)
    assert any("pr-bad-bits" in e and "delta_bits_mature" in e for e in errors)
    assert any("pr-bad-pts" in e and "overlaps that of pr-bad-bits" in e for e in errors)

    # No alternative scope or discretionary discount can bypass exact recomputation.
    for change in (dict(delta_bits_cooldown=0.5, points=2000), dict(scope="main"),
                   dict(delta_bits_mature=float("nan"))):
        errors, _ = tool.check({}, cat, {}, cat, row_awards={"pr-bad": {**good, **change}}, snapshots=snaps)
        assert any("pr-bad" in e for e in errors)

    assert tool.base_points_per_bit("POINTS_PER_BIT: int = 3_000\n") == 3000
    assert tool.base_points_per_bit("POINTS_PER_BIT = 5000\n") == 5000


def _snap(sid: str, u: int, n_props: int = 3):
    """A bounds snapshot whose 'all' scope has upper bound ``u`` and lower bound 1 (gap log2 u)."""
    from topology_by_example.scoring import BoundsSnapshot, ScopeBounds

    sb = ScopeBounds(n_props=n_props, u_zfc=u, u_cons=u, l_zfc_named=1)
    return BoundsSnapshot(id=sid, date="2026-12-18", commit="x", label=sid, main=sb, all_props=sb)


def _award(sid: str, base: str, head: str, bits: float, points: int) -> dict:
    return {
        "id": sid, "contributor": "Grace", "model": "M", "scope": "all",
        "base_snapshot": base, "head_snapshot": head,
        "delta_bits_mature": bits, "delta_bits_cooldown": 0.0, "points": points, "waived": False,
    }


def test_row_awards_pay_only_below_the_record_low():
    cat = _catalogue()
    # Gap 3 bits, content removed (4 bits), restored (3 bits): restoring earns nothing.
    snaps = {s.id: s for s in (_snap("s0", 8), _snap("s1", 16), _snap("s2", 8))}
    errors, _ = tool.check({}, cat, {}, cat, row_awards={"pr-1": _award("pr-1", "s1", "s2", 1.0, 3000)},
                           snapshots=snaps, points_per_bit=3000)
    assert any("yields 0 points" in e for e in errors)
    # An interval that changes the property set cannot be scored.
    snaps = {s.id: s for s in (_snap("s0", 8), _snap("s1", 8, n_props=4))}
    errors, _ = tool.check({}, cat, {}, cat, row_awards={"pr-1": _award("pr-1", "s0", "s1", 0.0, 0)},
                           snapshots=snaps, points_per_bit=3000)
    assert any("changes the tracked property set" in e for e in errors)


def test_row_awards_may_not_overlap_or_rewrite_history():
    cat = _catalogue()
    snaps = {s.id: s for s in (_snap("s0", 8), _snap("s1", 4), _snap("s2", 2))}
    a = _award("pr-1", "s0", "s2", 2.0, 6000)
    b = _award("pr-2", "s1", "s2", 1.0, 3000)
    errors, _ = tool.check({}, cat, {}, cat, base_row_awards={"pr-1": a}, row_awards={"pr-1": a, "pr-2": b},
                           snapshots=snaps, base_snapshots=snaps, points_per_bit=3000)
    assert any("overlaps that of pr-1" in e for e in errors)

    edited = {**snaps, "s0": _snap("s0", 16)}
    errors, _ = tool.check({}, cat, {}, cat, snapshots=edited, base_snapshots=snaps)
    assert any("bounds snapshot s0: changed since the base" in e for e in errors)
    errors, _ = tool.check({}, cat, {}, cat, snapshots={k: snaps[k] for k in ("s1", "s2")}, base_snapshots=snaps)
    assert any("removed or reordered" in e for e in errors)


def test_scoring_set_is_append_only():
    old = {"initial": ["a", "b"], "admissions": [{"property": "c"}]}
    notes = []
    new = {**old, "admissions": [*old["admissions"], {"property": "d"}]}
    assert not tool._check_property_history(old, new, notes)
    assert "NEW SCORING PROPERTY" in notes[0]
    assert tool._check_property_history(new, old, [])
    assert tool._check_property_history(old, {**old, "initial": ["a", "x"]}, [])


def test_one_off_rewrite_of_the_bounds_history():
    cat = _catalogue()
    old = {s.id: s for s in (_snap("s0", 16), _snap("s1", 4))}
    # Recomputed, the step is worth one bit rather than two, but it still pays the original two.
    new = {s.id: s for s in (_snap("s0", 4), _snap("s1", 2), _snap("s2", 1))}
    award = _award("pr-1", "s0", "s1", 2.0, 6000)

    def errors(snapshots, original, base_original=None, base=old, awards={"pr-1": award}):
        return tool.check({}, cat, {}, cat, row_awards=awards, snapshots=snapshots, base_snapshots=base,
                          original=original, base_original=base_original, points_per_bit=3000)[0]

    assert not errors(new, old)
    later = _award("pr-2", "s1", "s2", 1.0, 3000)
    assert not errors(new, old, awards={"pr-1": award, "pr-2": later})
    # It must keep the old measurements exactly, and everything but the global ones in the new.
    assert any("must hold exactly" in e for e in errors(new, {**old, "s1": _snap("s1", 8)}))
    assert any("must hold exactly" in e for e in errors(new, {"s0": old["s0"]}, awards={}))
    from dataclasses import replace
    moved = {**new, "s1": replace(new["s1"], date="2026-12-01")}
    assert any("may only change its global" in e for e in errors(moved, old))
    # That includes the measurement by the former method where a snapshot has one.
    recounted = {**old, "s1": replace(old["s1"], before_recount=_snap("x", 4).main)}
    again = {**new, "s1": replace(new["s1"], before_recount=_snap("x", 2).main)}
    assert not errors(again, recounted, base=recounted, awards={})
    assert any("may only change its global" in e for e in errors(new, recounted, base=recounted, awards={}))
    # Afterwards both files are immutable.
    assert not errors(new, old, base_original=old, base=new)
    assert any("immutable" in e for e in errors(new, {}, base_original=old, base=new, awards={}))
    assert any("s0: changed since the base" in e for e in errors({**new, "s0": _snap("s0", 8)}, old, old, new))
    flagged = replace(old["s1"], legacy_change=True)
    assert any("immutable" in e for e in errors(new, {**old, "s1": flagged}, old, new, awards={}))
    flagged = {**new, "s1": replace(new["s1"], legacy_change=True)}
    assert any("s1: changed since the base" in e for e in errors(flagged, old, old, new, awards={}))

    props, fewer = {"initial": ["a", "b", "c"], "admissions": []}, {"initial": ["a", "c"], "admissions": []}
    assert tool._check_property_history(props, fewer, [])
    assert not tool._check_property_history(props, fewer, [], rewriting=True)
    assert tool._check_property_history(fewer, props, [], rewriting=True)


def test_award_verification_uses_previous_projection():
    from dataclasses import replace
    snap = replace(_snap("s1", 8, 4), admitted=("new",), before_admission=_snap("old", 4).main)
    snaps = {"s0": _snap("s0", 8), "s1": snap}
    cat = _catalogue()
    good = _award("pr-1", "s0", "s1", 1.0, 3000)
    errors, _ = tool.check({}, cat, {}, cat, row_awards={"pr-1": good}, snapshots=snaps)
    assert not errors
    snaps["s1"] = replace(snap, before_admission=None)
    errors, _ = tool.check({}, cat, {}, cat, row_awards={"pr-1": good}, snapshots=snaps)
    assert any("projection" in e for e in errors)

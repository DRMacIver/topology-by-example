"""Unit and integration tests for logarithmic row-resolution scoring, admissions, and bounties."""

from __future__ import annotations

import importlib.util
import inspect
import json
import math
from dataclasses import replace
from pathlib import Path
from types import SimpleNamespace

import pytest
import yaml

from topology_by_example import scoring
from topology_by_example.content import load_content
from topology_by_example.open_problems import load_open_problems_catalogue
from topology_by_example.profile_dag import has_pyganak, extract_theory_cnf
from topology_by_example.scoring import (
    DEFAULT_BOUNTIES_REL,
    DEFAULT_CATALOGUE_BOUNTIES_REL,
    DEFAULT_ROW_AWARDS_REL,
    DEFAULT_SNAPSHOTS_REL,
    POINTS_PER_BIT_MAIN,
    BoundsSnapshot,
    BountyClaim,
    CatalogueBountyEntry,
    ObstructionBounty,
    RowAward,
    ScopeBounds,
    bounty_multiplier,
    compute_unified_leaderboard,
    load_bounties,
    load_bounds_history,
    load_catalogue_bounties,
    load_row_awards,
    parse_bounty,
    parse_row_award,
    render_bounds_svg,
    resolve_all_bounties,
    save_bounds_history,
    save_catalogue_bounties,
    score_award_interval,
    score_bounds_delta,
    unclaimed_bounds_steps,
    validate_bounties,
)


def test_telescoping_logarithmic_scoring_and_half_credit():
    """ZFC proofs/witnesses earn 100% credit, one-sided consistency earns 50%, and bits telescope."""
    b0 = ScopeBounds(n_props=68, u_zfc=1_000_000, u_cons=1_000_000, l_zfc_named=1_000, l_zfc_closure=1_000)
    # Step 1: ZFC impossibility theorem cuts both U_ZFC and U_cons in half -> +1.0 full bit
    b1 = ScopeBounds(n_props=68, u_zfc=500_000, u_cons=500_000, l_zfc_named=1_000, l_zfc_closure=1_000)
    d1 = score_bounds_delta(b0, b1, eval_date="2026-12-17", points_per_bit=POINTS_PER_BIT_MAIN)
    assert math.isclose(d1.effective_delta_bits, 1.0, rel_tol=1e-9)
    assert d1.points == POINTS_PER_BIT_MAIN

    # Step 2: One-sided consistency exclusion cuts ONLY U_cons in half -> +0.5 bit (exact half credit)
    b2 = ScopeBounds(n_props=68, u_zfc=500_000, u_cons=250_000, l_zfc_named=1_000, l_zfc_closure=1_000)
    d2 = score_bounds_delta(b1, b2, eval_date="2026-12-17", points_per_bit=POINTS_PER_BIT_MAIN)
    assert math.isclose(d2.effective_delta_bits, 0.5, rel_tol=1e-9)
    assert d2.points == POINTS_PER_BIT_MAIN // 2

    # Step 3: ZFC proof catches up U_ZFC to 250_000 -> remaining +0.5 bit
    b3 = ScopeBounds(n_props=68, u_zfc=250_000, u_cons=250_000, l_zfc_named=1_000, l_zfc_closure=1_000)
    d3 = score_bounds_delta(b2, b3, eval_date="2026-12-17", points_per_bit=POINTS_PER_BIT_MAIN)
    assert math.isclose(d3.effective_delta_bits, 0.5, rel_tol=1e-9)

    # Step 4: ZFC witness closure doubles L_ZFC -> +1.0 full bit
    b4 = ScopeBounds(n_props=68, u_zfc=250_000, u_cons=250_000, l_zfc_named=1_000, l_zfc_closure=2_000)
    d4 = score_bounds_delta(b3, b4, eval_date="2026-12-17", points_per_bit=POINTS_PER_BIT_MAIN)
    assert math.isclose(d4.effective_delta_bits, 1.0, rel_tol=1e-9)

    # Exact telescoping across all 4 steps: 1.0 + 0.5 + 0.5 + 1.0 = 3.0 bits
    d_total = score_bounds_delta(b0, b4, eval_date="2026-12-17", points_per_bit=POINTS_PER_BIT_MAIN)
    assert math.isclose(d_total.effective_delta_bits, 3.0, rel_tol=1e-9)
    assert d1.points + d2.points + d3.points + d4.points == d_total.points


def test_scc_and_one_way_dag_edge_partial_credit():
    """One-way DAG edges yield ~41.5% of an SCC collapse and telescope to 100% on cycle closure."""
    # 10 witnessed rows + 2 isolated unresolved rows -> effective_independent_rows = 2.0
    b_iso = ScopeBounds(
        n_props=10, u_zfc=12, u_cons=12, l_zfc_named=10, l_zfc_closure=10,
        scc_count=2, effective_independent_rows=2.0,
    )
    # 1-way edge A -> B: 3 upper sets -> log2(3) ≈ 1.5849625 effective rows
    b_one_way = ScopeBounds(
        n_props=10, u_zfc=12, u_cons=12, l_zfc_named=10, l_zfc_closure=10,
        scc_count=2, effective_independent_rows=math.log2(3),
    )
    # Reverse edge B -> A closes SCC: 1 SCC -> 1.0 effective row
    b_scc = ScopeBounds(
        n_props=10, u_zfc=12, u_cons=12, l_zfc_named=10, l_zfc_closure=10,
        scc_count=1, effective_independent_rows=1.0,
    )
    d_one = score_bounds_delta(b_iso, b_one_way, eval_date="2026-12-17")
    d_two = score_bounds_delta(b_one_way, b_scc, eval_date="2026-12-17")
    d_full = score_bounds_delta(b_iso, b_scc, eval_date="2026-12-17")
    assert 0.35 < d_one.effective_delta_bits / d_full.effective_delta_bits < 0.48
    assert math.isclose(d_one.effective_delta_bits + d_two.effective_delta_bits, d_full.effective_delta_bits, rel_tol=1e-9)


def _capture_whole_and_in_parts(c, labels, options):
    """A snapshot, after checking that measuring each part separately, as CI does, gives the same."""
    snap = scoring.capture_bounds_snapshot(c, **labels, **options)
    options = options | dict(include_closure=has_pyganak())
    parts = {}
    for name in scoring.SnapshotMeasurement(c, **options).part_names():
        with scoring.SnapshotMeasurement(c, **options) as measured:
            parts[name] = json.loads(json.dumps(measured.measure_part(name)))
    combined = scoring.capture_bounds_snapshot(c, **labels, **options, parts=parts)
    assert combined == (snap if has_pyganak() else scoring.capture_bounds_snapshot(c, **labels, **options))
    for name in parts:
        with pytest.raises(ValueError, match="snapshot parts"):
            scoring.capture_bounds_snapshot(
                c, **labels, **options, parts={k: v for k, v in parts.items() if k != name})
    return snap


@pytest.mark.parametrize("counted_before", [False, True])
@pytest.mark.parametrize("admit", [(), ("c",)])
def test_pending_rows_in_parts(tmp_path, admit, counted_before):
    """Every non-T0 row here is equivalent to a T0 one, whether or not that was counted before."""
    def write(folder, name, **meta):
        (tmp_path / folder).mkdir(exist_ok=True)
        (tmp_path / folder / f"{name}.md").write_text("---\n" + yaml.safe_dump(dict(name=name, **meta)) + "---\n")

    for pid in ("a", "b", "c", "d", "t0"):
        forms = dict(adjective=pid, predicate=pid, negation=pid, plural=pid, plural_negation=pid)
        write("properties", pid, lean=f"{pid.upper()} X", forms=forms, role="secondary" if pid == "d" else "main")
    for op, t0 in (("kolmogorov-quotient", "result.t0"), ("indiscrete-double", "~result.t0")):
        write("operators", op, arity=1, lean="Op {arg1}", notation="F({arg1})", phrase="the image of {arg1}")
        for pid in "abcd":
            write("theorems", f"{op}-{pid}", kind="transfer", operator=op, rule="iff-all", property=pid,
                  status="lean", lean="test")
        write("theorems", f"{op}-t0", kind="transfer", operator=op, clauses=[[t0]], status="lean", lean="test")
    write("theorems", "ab", kind="implication", hypotheses=["a"], conclusion="b", status="lean", lean="test")
    c = load_content(tmp_path)
    assert not c.problems
    old = ("a", "b", "t0")
    previous = BoundsSnapshot(
        id="old", date="2026-12-18", timestamp=None, commit="x", label="old",
        main=ScopeBounds(n_props=2, u_zfc=4, u_cons=4, l_zfc_named=0),
        all_props=ScopeBounds(n_props=3, u_zfc=8, u_cons=8, l_zfc_named=0,
                              pending_rows=0 if counted_before else None),
    )
    snap = _capture_whole_and_in_parts(
        c, dict(snapshot_id="new", date="2026-12-19", commit="y", label="new"),
        dict(previous=previous, tracked=old, admit=admit))
    # Three rows on a and b. The lower bound of 1 might be a pending row.
    def counts(b):
        return b and (b.u_zfc, b.pending_rows, b.u_zfc_reduced, b.u_cons_reduced)

    assert counts(snap.main) == (12, 5, 7, 7)
    assert counts(snap.all_props) == (24, 11, 13, 13)
    assert counts(snap.scored) == ((12, 5, 7, 7) if admit else (6, 2, 4, 4))
    plain, new = (6, None, 6, 6), (6, 2, 4, 4)
    assert counts(snap.before_admission) == ((new if counted_before else plain) if admit else None)
    assert counts(snap.before_recount) == (None if admit or counted_before else plain)
    award = score_award_interval([previous, snap], "old", "new", eval_date="2026-12-19")
    # The implication is progress. The change of method is not, but a new equivalence would be.
    assert math.isclose(award.effective_delta_bits, math.log2(8 / (4 if counted_before else 6)))


def _parts_directory(tmp_path, monkeypatch):
    """Run tools/scoring.py on a snapshot with two parts and no other data."""
    spec = importlib.util.spec_from_file_location("scoring_tool", Path(__file__).parents[1] / "tools/scoring.py")
    tool = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(tool)
    assert tool._measured_inputs() == tool._measured_inputs()
    history = [type("S", (), dict(id="old"))()]
    monkeypatch.setattr(tool, "_measured_inputs", lambda: "inputs")
    for part in ("main", "all-counts"):
        (tmp_path / f"{part}.json").write_text(json.dumps(
            tool._part_provenance("abc", history) | dict(part=part, result=part)))
    return tool, history


def test_parts_must_share_their_provenance(tmp_path, monkeypatch):
    tool, history = _parts_directory(tmp_path, monkeypatch)
    assert tool._load_parts(str(tmp_path), "abc", history) == {"main": "main", "all-counts": "all-counts"}
    with pytest.raises(ValueError, match="commit"):
        tool._load_parts(str(tmp_path), "abd", history)
    with pytest.raises(ValueError, match="previous"):
        tool._load_parts(str(tmp_path), "abc", [])
    monkeypatch.setattr(tool, "_measured_inputs", lambda: "changed")
    with pytest.raises(ValueError, match="inputs"):
        tool._load_parts(str(tmp_path), "abc", history)
    monkeypatch.setattr(tool, "_measured_inputs", lambda: "inputs")
    (tmp_path / "again").mkdir()
    (tmp_path / "again/main.json").write_text((tmp_path / "main.json").read_text())
    with pytest.raises(ValueError, match="measured twice"):
        tool._load_parts(str(tmp_path), "abc", history)
    (tmp_path / "again/main.json").write_text("{}")
    with pytest.raises(ValueError, match="not a measured part"):
        tool._load_parts(str(tmp_path), "abc", history)


def test_admission_and_spillover_end_to_end(tmp_path):
    """Measure real projected counts, including a definition supplied in a later PR."""
    props = tmp_path / "properties"
    props.mkdir()
    theorems = tmp_path / "theorems"
    theorems.mkdir()
    roster = tmp_path / "roster.yaml"

    def prop(pid):
        forms = dict(adjective=pid, predicate=pid, negation=pid, plural=pid, plural_negation=pid)
        meta = dict(name=pid, lean=f"{pid.upper()} X", forms=forms)
        (props / f"{pid}.md").write_text("---\n" + yaml.safe_dump(meta) + "---\n")

    def imply(a, b):
        meta = dict(name=a+b, kind="implication", hypotheses=[a], conclusion=b, status="lean", lean="test")
        (theorems / f"{a}{b}.md").write_text("---\n" + yaml.safe_dump(meta) + "---\n")

    def capture(name, history, entries=()):
        roster.write_text(yaml.safe_dump(dict(initial=list("abc"), admissions=list(entries))))
        c = load_content(tmp_path)
        assert not c.problems
        tracked, admit = scoring.scoring_properties(c, history, roster)
        labels = dict(snapshot_id=name, date="2026-12-18", commit="x", label=name)
        return _capture_whole_and_in_parts(c, labels, dict(
            previous=history[-1] if history else None, tracked=tracked, admit=admit, include_studies=False))

    for pid in "abc":
        prop(pid)
    start = capture("start", [])
    prop("d")
    pending = capture("pending", [start])
    assert pending.all_props.u_zfc == 16 and pending.scoring_bounds.u_zfc == 8
    assert pending.pending == ("d",)
    assert score_award_interval([start, pending], "start", "pending").points == 0

    review = dict(property="d", defined=True, theorems=["ad", "da"], review="Both directions of the definition.")
    with pytest.raises(ValueError, match="unconditional Lean"):
        capture("missing", [start], [review])
    imply("a", "d")
    with pytest.raises(ValueError, match="do not determine"):
        capture("one-way", [start], [{**review, "theorems": ["ad"]}])
    imply("d", "a")
    with pytest.raises(ValueError, match="review"):
        capture("missing", [start], [{**review, "review": ""}])
    defined = capture("defined", [start, pending], [review])
    assert defined.admitted == ("d",) and defined.before_admission.u_zfc == 8
    assert defined.scoring_bounds.u_zfc == 8
    for date in ("2026-12-18", "2027-12-18"):
        assert score_award_interval([start, pending, defined], "pending", "defined", eval_date=date).points == 0

    # a -> d -> b rules out two combinations on the original coordinates.
    imply("d", "b")
    combined = capture("combined", [start], [review])
    later = capture("later", [start, pending, defined], [review])
    assert combined.before_admission.u_zfc == 6
    expected = math.floor(3000 * math.log2(8 / 6))
    assert score_award_interval([start, combined], "start", "combined").points == expected
    history = [start, pending, defined, later]
    assert score_award_interval(history, "defined", "later").points == expected
    assert score_award_interval(history, "start", "later").points == expected
    path = tmp_path / "snapshots.yaml"
    save_bounds_history(history, path)
    assert load_bounds_history(path) == history
    assert scoring.scoring_properties(load_content(tmp_path), history, roster) == (tuple("abcd"), ())
    # A snapshot taken before proving the definition cannot be used for admission.
    invalid = replace(defined, all_props=pending.all_props)
    with pytest.raises(ValueError, match="profile count"):
        scoring.scoring_properties(load_content(tmp_path), [start, invalid], roster)
    # Other entries must cite a genuine link to previously admitted properties.
    imply("a", "b")
    with pytest.raises(ValueError, match="must link"):
        capture("unrelated", [start], [{**review, "defined": False, "theorems": ["ab"]}])


def test_uncounted_property_stays_in_the_theory(tmp_path):
    """The bounds ignore an uncounted coordinate but keep the implications that pass through it."""
    (tmp_path / "properties").mkdir()
    (tmp_path / "theorems").mkdir()
    for pid in "abc":
        forms = dict(adjective=pid, predicate=pid, negation=pid, plural=pid, plural_negation=pid)
        meta = dict(name=pid, lean=f"{pid.upper()} X", forms=forms)
        if pid == "c":
            meta |= dict(role="secondary", counted=False)
        (tmp_path / "properties" / f"{pid}.md").write_text("---\n" + yaml.safe_dump(meta) + "---\n")
    for a, b in ("ac", "cb"):
        meta = dict(name=a+b, kind="implication", hypotheses=[a], conclusion=b, status="lean", lean="test")
        (tmp_path / "theorems" / f"{a}{b}.md").write_text("---\n" + yaml.safe_dump(meta) + "---\n")
    c = load_content(tmp_path)
    assert not c.problems
    roster = tmp_path / "roster.yaml"
    roster.write_text(yaml.safe_dump(dict(initial=["a", "b"], admissions=[])))
    tracked, admit = scoring.scoring_properties(c, [], roster)
    snap = scoring.capture_bounds_snapshot(
        c, snapshot_id="s", date="2026-12-22", commit="x", label="s", tracked=tracked, admit=admit,
        include_studies=False,
    )
    # The implications a -> c -> b leave three of the four combinations of a and b.
    assert (snap.all_props.n_props, snap.all_props.u_zfc, snap.pending) == (2, 3, ())
    roster.write_text(yaml.safe_dump(dict(initial=["a", "b", "c"], admissions=[])))
    with pytest.raises(ValueError, match="counted: false"):
        scoring.scoring_properties(c, [], roster)


def test_bounty_and_row_award_validation_and_unified_leaderboard(tmp_path: Path):
    """Parsing, waived baseline row awards, and leaderboard aggregation."""
    b_raw = {
        "id": "TBE-OP-9999",
        "title": "Test obstruction",
        "status": "half_claimed",
        "literals": ["compact", "t2", "~sequentially-compact"],
        "study": "compact-hausdorff",
        "priority_study": True,
        "points": 10000,
        "blocked_rows_at_creation": 50,
        "created_date": "2026-12-17",
        "rationale": "Test rationale.",
        "claims": [
            {
                "contributor": "Alice Tester",
                "github": "alice",
                "date": "2026-12-18",
                "resolution": "consistent",
                "side": "consistent",
                "points": 5000,
                "lean_declaration": "TopologyByExample.Test.consistent",
                "model": "Claude Opus",
            }
        ],
    }
    bounty = parse_bounty(b_raw, source="test.yaml", expected_id="TBE-OP-9999")
    assert bounty.paid_points == 5000
    assert bounty.remaining_points == 5000

    # Over-paying claim is rejected
    b_raw_bad = dict(b_raw)
    b_raw_bad["claims"] = [dict(b_raw["claims"][0], points=12000)]
    with pytest.raises(ValueError, match="exceed bounty points"):
        parse_bounty(b_raw_bad, source="bad.yaml", expected_id="TBE-OP-9999")

    # Waived row award must have 0 points
    ra_ok = parse_row_award(
        {
            "id": "baseline-0",
            "date": "2026-12-17",
            "contributor": "Bob",
            "scope": "main",
            "base_snapshot": "s0",
            "head_snapshot": "s1",
            "delta_bits_mature": 0.4,
            "delta_bits_cooldown": 0.0,
            "points": 0,
            "waived": True,
        },
        source="ra.yaml",
        expected_id="baseline-0",
    )
    assert ra_ok.waived is True
    with pytest.raises(ValueError, match="waived row award must have points: 0"):
        parse_row_award(
            {
                "id": "baseline-bad",
                "date": "2026-12-17",
                "contributor": "Bob",
                "points": 100,
                "waived": True,
            },
            source="ra_bad.yaml",
            expected_id="baseline-bad",
        )

    ra_real = RowAward(
        id="pr-123",
        date="2026-12-19",
        contributor="Alice Tester",
        github="alice",
        scope="main",
        base_snapshot="s1",
        head_snapshot="s2",
        delta_bits_mature=0.5,
        delta_bits_cooldown=0.0,
        points=10_000,
        waived=False,
        model="Claude Opus",
    )
    rows = compute_unified_leaderboard(None, row_awards=[ra_ok, ra_real], bounties=[bounty])
    assert len(rows) == 1
    assert rows[0].contributor == "Alice Tester"
    assert rows[0].row_points == 10_000
    assert rows[0].bounty_points == 5_000
    assert rows[0].total_points == 15_000

    # Snapshot YAML round-trip + SVG rendering (both 1-point and 2-point)
    s1 = BoundsSnapshot(
        id="s1", date="2026-12-16", commit="abc", label="Start",
        main=ScopeBounds(n_props=68, u_zfc=13_000_000, u_zfc_reduced=13_000_000, u_cons=7_700_000, l_zfc_named=395, l_zfc_closure=117_000),
    )
    s2 = BoundsSnapshot(
        id="s2", date="2026-12-17", timestamp="2026-12-17T14:30:00Z", commit="def", label="After blowups",
        main=ScopeBounds(n_props=68, u_zfc=13_000_000, u_zfc_reduced=11_900_000, u_cons=7_700_000, l_zfc_named=395, l_zfc_closure=139_000),
    )
    snap_file = tmp_path / "snapshots.yaml"
    save_bounds_history([s1, s2], snap_file)
    reloaded = load_bounds_history(snap_file)
    assert len(reloaded) == 2
    assert reloaded[0].effective_timestamp == "2026-12-16T00:00:00Z"
    assert reloaded[1].timestamp == "2026-12-17T14:30:00Z"
    assert reloaded[1].effective_timestamp == "2026-12-17T14:30:00Z"
    assert reloaded[1].main.u_zfc_reduced == 11_900_000

    svg_1 = render_bounds_svg([(s1.date, s1.label, s1.main)], title="Single")
    svg_2 = render_bounds_svg([(s1.date, s1.label, s1.main), (s2.date, s2.label, s2.main)], title="Two")
    assert "<svg " in svg_1 and "<rect " in svg_1
    assert "<svg " in svg_2 and "<polyline " in svg_2 and "<polygon " in svg_2

    # Backpropagation of newly added properties as +1 bit of uncertainty on earlier points:
    # Adding 1 unconstrained property doubles U (1024 -> 2048, +1 bit), so both points plot at
    # the exact same upper y-coordinate (11.00 bits in 11p space) instead of jumping upward.
    p_old = ScopeBounds(n_props=10, u_zfc=1024, u_cons=1024, l_zfc_named=16, l_zfc_closure=16)
    p_new = ScopeBounds(n_props=11, u_zfc=2048, u_cons=2048, l_zfc_named=16, l_zfc_closure=16)
    svg_bp = render_bounds_svg([("2026-12-01", "old", p_old), ("2026-12-02", "new", p_new)], title="BP")
    assert "11.00b in 11p space (10.00b on 10p + 1 untracked)" in svg_bp


def test_catalogue_bounty_multiplier_and_no_double_counting(tmp_path: Path):
    """Multipliers scale cleanly and unified leaderboard adds only uplift on/after bounty_since."""
    assert bounty_multiplier("S", priority=False) == 5
    assert bounty_multiplier("A", priority=True) == 4
    assert bounty_multiplier("A", priority=False) == 3
    assert bounty_multiplier("B", priority=True) == 2
    assert bounty_multiplier("B", priority=False) == 1
    assert bounty_multiplier("C", priority=True) == 1

    # Round-trip catalogue-bounties.yaml
    entry = CatalogueBountyEntry(
        problem_id="TBE-OP-0001",
        literals=("~finite", "compact", "t2", "~has-nontrivial-convergent-sequence", "~contains-beta-nat"),
        universal=False,
        study="compact-hausdorff",
        in_main=False,
        priority_study=True,
        multiplier=5,
    )
    out_p = tmp_path / "catalogue-bounties.yaml"
    save_catalogue_bounties([entry], out_p, bounty_since="2026-12-17")
    since, loaded = load_catalogue_bounties(out_p)
    assert since == "2026-12-17"
    assert loaded == [entry]

    # Catalogue-linked bounty with an award BEFORE bounty_since gets 0 extra uplift;
    # award ON/AFTER bounty_since gets ONLY (mult - 1) * base_part uplift (no double-counting).
    b_old = ObstructionBounty(
        id="TBE-OP-9001",
        title="Old half claim",
        status="half_claimed",
        literals=("t2",),
        points=1000,
        created_date="2026-12-17",
        rationale="r",
        catalogue_problem_id="TBE-OP-9001",
        tier="S",
        multiplier=5,
        base_points=200,
        bounty_since="2026-12-17",
        claims=(
            BountyClaim(
                contributor="Early Solver",
                date="2026-12-10",
                resolution="consistent",
                points=100,
                lean_declaration="D1",
            ),
            BountyClaim(
                contributor="New Solver",
                date="2026-12-18",
                resolution="consistent_not",
                points=500,  # 100 base * 5x -> uplift = 400
                lean_declaration="D2",
            ),
        ),
    )
    rows = compute_unified_leaderboard(None, bounties=[b_old])
    by_name = {r.contributor: r for r in rows}
    assert by_name["Early Solver"].bounty_points == 0
    assert by_name["New Solver"].bounty_points == 400


def test_unified_model_leaderboard_aggregates_row_awards():
    from topology_by_example.scoring import RowAward, compute_unified_model_leaderboard

    ra1 = RowAward(
        id="2026-12-18-m1",
        date="2026-12-18",
        contributor="Alice",
        model="Model Alpha",
        scope="all",
        base_snapshot="s0",
        head_snapshot="s1",
        delta_bits_mature=1.5,
        delta_bits_cooldown=0.0,
        points=4500,
    )
    ra2 = RowAward(
        id="2026-12-18-m2",
        date="2026-12-18",
        contributor="Bob",
        model="Model Alpha",
        scope="all",
        base_snapshot="s1",
        head_snapshot="s2",
        delta_bits_mature=0.5,
        delta_bits_cooldown=0.0,
        points=1500,
    )
    ra_waived = RowAward(
        id="2026-12-18-waived",
        date="2026-12-18",
        contributor="Carol",
        model="Model Beta",
        scope="all",
        base_snapshot="s0",
        head_snapshot="s1",
        delta_bits_mature=0.0,
        delta_bits_cooldown=0.0,
        points=0,
        waived=True,
    )
    rows = compute_unified_model_leaderboard(None, row_awards=[ra1, ra2, ra_waived])
    assert len(rows) == 1
    assert rows[0].rank == 1
    assert rows[0].model == "Model Alpha"
    assert rows[0].total_points == 6000
    assert rows[0].row_points == 6000
    assert abs(rows[0].row_bits - 2.0) < 1e-9
    assert rows[0].contributors == 2


@pytest.mark.integration
def test_repository_scoring_data_integrity(real_content):
    """Validate tracked bounds snapshots, obstruction bounties, and row awards against content/."""
    c = real_content
    cat = load_open_problems_catalogue(
        Path("notes/open-problems-survey/catalogue.json"),
        Path("data/open-problems/solutions"),
    )
    snaps = load_bounds_history(DEFAULT_SNAPSHOTS_REL)
    assert len(snaps) >= 1
    snap_ids = {s.id for s in snaps}
    assert len(snap_ids) == len(snaps)

    standalone = load_bounties(DEFAULT_BOUNTIES_REL)
    since, cat_entries = load_catalogue_bounties(DEFAULT_CATALOGUE_BOUNTIES_REL)
    for ce in cat_entries:
        assert ce.problem_id in cat.by_id
    bounties = resolve_all_bounties(cat, standalone, cat_entries, bounty_since=since)
    errs = validate_bounties(bounties, c)
    assert errs == [], f"Bounty validation errors: {errs}"

    # Recomputing the history left every award to the measurements as first recorded.
    original = load_bounds_history(scoring.ORIGINAL_SNAPSHOTS_REL)
    assert [s.id for s in original] == [s.id for s in snaps[:len(original)]]
    row_awards = load_row_awards(DEFAULT_ROW_AWARDS_REL)
    for ra in row_awards:
        if ra.base_snapshot:
            assert ra.base_snapshot in snap_ids
        if ra.head_snapshot:
            assert ra.head_snapshot in snap_ids
        if not ra.waived:
            judged = scoring.award_history(snaps, original, ra.head_snapshot)
            rep = score_award_interval(judged, ra.base_snapshot, ra.head_snapshot)
            assert rep.points == ra.points
            assert rep.effective_delta_bits == pytest.approx(ra.delta_bits_mature, abs=1e-6)
    scoring.scoring_properties(c, snaps)


@pytest.mark.integration
def test_study_row_cap_exceeds_every_study_upper_bound(real_content):
    """A bounds snapshot enumerates each study's candidate rows up to ``STUDY_ROW_CAP``.

    If a study's U exceeded the cap, the enumeration would be truncated and the snapshot would
    undercount L: no witnessed complete rows to seed the partial-profile count and no meta-DAG
    reduction. Before the constant existed both call sites used the literal 2500, which is
    what this test measures against on such code (it then fails on the studies above 2500).
    """
    from concurrent.futures import ThreadPoolExecutor
    import os

    cap = getattr(scoring, "STUDY_ROW_CAP", 2500)
    c = real_content
    th = extract_theory_cnf(c)
    # Warm the shared native ModelCounter once before worker threads call count() (which releases the GIL).
    # Studies in progress are left out of the snapshot, so they may exceed the cap.
    studies = sorted((sid, s) for sid, s in c.slices.items() if not s.in_progress)
    if studies:
        th._get_native_zfc_counter()
    n_workers = min(4, len(studies), os.process_cpu_count() or 1)
    if n_workers > 1 and not os.environ.get("PYTEST_XDIST_WORKER"):
        def _count_one(item):
            sid, s = item
            u, _backend = th.count_zfc(s.properties, ambient=s.ambient)
            return sid, u

        with ThreadPoolExecutor(max_workers=n_workers) as pool:
            counts = list(pool.map(_count_one, studies))
        over = {sid: u for sid, u in counts if u > cap}
    else:
        over = {}
        for sid, s in studies:
            u, _backend = th.count_zfc(s.properties, ambient=s.ambient)
            if u > cap:
                over[sid] = u
    assert over == {}, f"studies with U above the snapshot row cap {cap}: {over}"
    # Both enumerations in the snapshot must use the cap, not a literal.
    src = inspect.getsource(scoring.SnapshotMeasurement)
    assert "max_rows=STUDY_ROW_CAP" in src and "limit=STUDY_ROW_CAP" in src


def test_snapshot_leaves_out_studies_in_progress():
    slices = {sid: SimpleNamespace(in_progress=draft) for sid, draft in [("b", False), ("draft", True), ("a", False)]}
    measurement = SimpleNamespace(content=SimpleNamespace(slices=slices))
    assert scoring.SnapshotMeasurement._study_ids(measurement) == ["a", "b"]


def _hist_snap(sid: str, u: int, n_props: int = 3) -> BoundsSnapshot:
    sb = ScopeBounds(n_props=n_props, u_zfc=u, u_cons=u, l_zfc_named=1)
    return BoundsSnapshot(id=sid, date="2026-12-18", commit="x", label=sid, main=sb, all_props=sb)


def test_award_interval_pays_only_below_the_record_low():
    # Gap 3 bits, then content removed (gap 4), then restored (gap 3), then improved (gap 2).
    hist = [_hist_snap("a", 8), _hist_snap("b", 16), _hist_snap("c", 8), _hist_snap("d", 4)]
    assert score_award_interval(hist, "b", "c").effective_delta_bits == pytest.approx(0.0)
    assert score_award_interval(hist, "c", "d").effective_delta_bits == pytest.approx(1.0)
    assert score_award_interval(hist, "a", "d").effective_delta_bits == pytest.approx(1.0)
    with pytest.raises(ValueError, match="must come before"):
        score_award_interval(hist, "d", "a")


def test_award_interval_refuses_a_change_of_property_set():
    hist = [_hist_snap("a", 8), _hist_snap("b", 16, n_props=4), _hist_snap("c", 8, n_props=4)]
    with pytest.raises(ValueError, match="changes the tracked property set"):
        score_award_interval(hist, "a", "c")
    with pytest.raises(ValueError, match="changes the tracked property set"):
        score_award_interval(hist, "b", "c")
    # Legacy awards wholly after a historical change keep their original baseline.
    hist[1] = replace(hist[1], legacy_change=True)
    assert score_award_interval(hist, "b", "c").points == 3000


def test_admission_keeps_record_and_credits_immediate_progress():
    # Old gap 3 -> 2. Admission itself adds a bit, then real progress closes one.
    entry = replace(_hist_snap("b", 8, 4), admitted=("new",), before_admission=_hist_snap("old", 4).main)
    hist = [_hist_snap("a", 8), entry, _hist_snap("c", 4, 4)]
    assert score_award_interval(hist, "a", "b").points == 3000
    assert score_award_interval(hist, "b", "c").points == 3000
    report = score_award_interval(hist, "a", "c")
    assert report.points == 6000 and report.added_properties_excluded == ("new",)

    # An intervening regression should neither reward a split nor pay twice.
    worse = _hist_snap("worse", 8, 4)
    steps = [*hist, worse, _hist_snap("restored", 4, 4)]
    together = score_award_interval(steps, "a", "restored")
    assert together.points == 6000
    for mid in ("b", "c", "worse"):
        parts = [score_award_interval(steps, "a", mid), score_award_interval(steps, mid, "restored")]
        assert sum(r.points for r in parts) <= together.points

    # Remove content across admission, then restore. Only a further record pays.
    hist.insert(0, _hist_snap("initial", 2))
    hist.append(_hist_snap("d", 2, 4))
    assert score_award_interval(hist, "b", "c").points == 0
    assert score_award_interval(hist, "b", "d").points == 3000
    assert score_award_interval(hist, "initial", "d").points == 3000


def test_unclaimed_bounds_steps():
    # A merged award spans two steps. A later award must not hide an earlier omission.
    history = [_hist_snap(sid, u) for sid, u in zip("abcdefghi", [128, 64, 32, 16, 8, 4, 8, 4, 2])]
    history.append(replace(_hist_snap("j", 2, n_props=4), admitted=("new",),
                           before_admission=_hist_snap("old", 1).main))

    def award(base, head, waived=False, scope="all"):
        return RowAward(id=head, date="2026-12-18", contributor="Ada", scope=scope,
                        base_snapshot=base, head_snapshot=head, delta_bits_mature=1,
                        delta_bits_cooldown=0, points=0 if waived else 3000, waived=waived)

    awards = [award("b", "d"), award("d", "e", scope="main"), award("e", "f", waived=True)]
    missing = unclaimed_bounds_steps(history, awards)
    assert [(a, b, r.points) for a, b, r in missing] == [("d", "e", 3000), ("h", "i", 3000), ("i", "j", 3000)]
    assert not unclaimed_bounds_steps(history, awards + [award("d", "e"), award("h", "j")])


def test_recomputed_history_leaves_earlier_awards_to_the_original():
    original = [_hist_snap("a", 16), _hist_snap("b", 4)]
    history = [_hist_snap("a", 4), _hist_snap("b", 4), _hist_snap("c", 2)]
    earlier = RowAward(id="0", date="2026-12-18", contributor="Ada", scope="all", base_snapshot="a",
                       head_snapshot="b", delta_bits_mature=2, delta_bits_cooldown=0, points=6000)
    waived = replace(earlier, id="1", points=0, waived=True)
    later = replace(earlier, id="2", base_snapshot="b", head_snapshot="c", points=3000)
    assert [(a, b, r.points) for a, b, r in unclaimed_bounds_steps(history, [earlier], original)] == [("b", "c", 3000)]
    assert not unclaimed_bounds_steps(history, [waived, later], original)
    # A step that added properties only in the original record is still not payable.
    expanded = [original[0], replace(original[1], legacy_change=True)]
    first = replace(waived, id="3", base_snapshot="z", head_snapshot="a", points=1, waived=False)
    before = _hist_snap("z", 32)
    assert not unclaimed_bounds_steps([before, *history[:2]], [first], [before, *expanded])
    assert scoring.award_history(history, original, "b") is original
    assert scoring.award_history(history, original, "c") is history

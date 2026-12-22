"""Rows resolved pending T0 rows: classification, graph contraction and scoring."""

from __future__ import annotations

from dataclasses import replace

import pytest

from topology_by_example.pending import BLOW_UPS, EXCLUDED, PENDING, QUOTIENT, T0Reduction, pending_cubes
from topology_by_example.profile_dag import (
    OperatorEngine, _contract_pending, build_profile_dag, decode_profile, extract_theory_cnf,
)
from topology_by_example.profile_clauses import quotient_inputs
from topology_by_example.scoring import BoundsSnapshot, ScopeBounds, score_award_interval

STUDY = "other-properties"


@pytest.fixture(scope="module")
def study(real_content):
    theory = extract_theory_cnf(real_content)
    s = real_content.slices[STUDY]
    with OperatorEngine(real_content, theory, only={QUOTIENT, *BLOW_UPS}) as engine:
        rows, truncated = theory.enumerate_models(s.properties, s.ambient)
        assert not truncated
        with T0Reduction.build(engine, s.properties, s.ambient) as reduction:
            kinds = {r: reduction.classify(reduction.literals(r)) for r in rows}
            yield engine, s, reduction, kinds


@pytest.mark.integration
def test_t0_rows_are_never_pending(study):
    _, s, _, kinds = study
    t0 = s.properties.index("t0")
    assert all(kind is None for r, kind in kinds.items() if r >> t0 & 1)
    assert sum(kind == PENDING for kind in kinds.values()) > 2_000


@pytest.mark.integration
def test_pending_rows_agree_with_the_operator_engine(study):
    """Recompute equivalences by applying each operator to a complete row on its own."""
    engine, s, reduction, kinds = study
    pending = [r for r, kind in kinds.items() if kind == PENDING]
    checked = 0
    for r in pending[::40]:
        targets, complete = reduction.targets(r)
        assert complete and targets
        assert all(kinds[q] is None for q in targets)
        if len(targets) != 1:
            continue
        (q,) = targets

        def image(op, row):
            return engine.evaluate_edge_on_slice(
                op, decode_profile(row, s.properties), s.properties, s.ambient, full_sat_backbone=True)

        assert image(QUOTIENT, r) == q
        assert r in {image(op, q) for op in BLOW_UPS}
        checked += 1
    assert checked > 30


@pytest.mark.integration
def test_excluded_rows_have_no_quotient(study):
    _, _, reduction, kinds = study
    excluded = [r for r, kind in kinds.items() if kind == EXCLUDED]
    assert all(reduction.targets(r) == ([], True) for r in excluded)


@pytest.mark.integration
def test_cubes_are_sound_and_reproducible(study):
    """A cube never covers a row that the exact classification leaves open."""
    engine, s, reduction, kinds = study
    cubes = pending_cubes(engine, s.properties, s.ambient, patience=200, max_cubes=60)
    assert cubes == pending_cubes(engine, s.properties, s.ambient, patience=200, max_cubes=60)
    covered = [r for r in kinds if cubes.blocks(set(reduction.literals(r)))]
    assert len(covered) > 1_000
    assert all(kinds[r] is not None for r in covered)
    only_excluded = replace(cubes, pending=())
    assert all(kinds[r] == EXCLUDED for r in kinds if only_excluded.blocks(set(reduction.literals(r))))


@pytest.mark.integration
def test_no_reduction_without_t0(real_content, study):
    engine, *_ = study
    assert T0Reduction.build(engine, ["compact", "connected"]) is None
    assert T0Reduction.build(engine, ["t0", "compact"], ["t0"]) is None


@pytest.mark.integration
def test_study_dag_removes_pending_rows(real_content):
    s = real_content.slices[STUDY]
    rep = build_profile_dag(real_content, s.properties, s.ambient, compute_meta_sat=False)
    t0 = s.properties.index("t0")
    open_rows = {rep.unresolved_zfc_rows[i] for scc in rep.sccs for i in scc}
    settled = set(rep.pending) | rep.excluded
    assert open_rows | settled == set(rep.unresolved_zfc_rows)
    assert not open_rows & settled
    # The owner's observation that prompted the count: every open row of this study is T0.
    assert all(r >> t0 & 1 for r in open_rows)


def test_contraction_keeps_implications_through_pending_rows():
    # Rows 0 and 1 are T0, 10 and 11 pending. 10 waits for 0, 11 for 0 or 1.
    idx = {0: 0, 1: 1, 10: 2, 11: 3}
    pending = {10: (0,), 11: (0, 1)}
    nodes, adj = _contract_pending(4, {2: {1}}, idx, pending, {2, 3})
    assert nodes == [0, 1]
    assert adj == {0: {1}, 1: set()}
    # Row 11 does not say which of its two targets exists, so it gives no implication back.
    nodes, adj = _contract_pending(4, {}, idx, pending, {2, 3})
    assert adj == {0: set(), 1: set()}


def bounds(upper: int, lower: int, *, pending: int | None = None, props: int = 3) -> ScopeBounds:
    reduced = upper - (pending or 0)
    return ScopeBounds(n_props=props, u_zfc=upper, u_cons=upper, l_zfc_named=lower,
                       u_zfc_reduced=reduced, u_cons_reduced=reduced, pending_rows=pending)


def snap(sid: str, scored: ScopeBounds, **kw) -> BoundsSnapshot:
    return BoundsSnapshot(id=sid, date="2026-12-22", commit="x", label=sid, main=scored,
                          all_props=scored, **kw)


def test_pending_row_closes_the_gap_like_an_exclusion():
    assert bounds(64, 16, pending=32).remaining_bits == bounds(32, 16, pending=0).remaining_bits
    assert bounds(64, 16, pending=48).remaining_bits == 0


def test_introducing_the_count_earns_nothing_and_later_equivalences_do():
    history = [
        snap("old", bounds(64, 16)),
        snap("recount", bounds(64, 16, pending=16), before_recount=bounds(64, 16)),
        snap("equivalence", bounds(64, 16, pending=32)),
    ]
    assert score_award_interval(history, "old", "recount").points == 0
    later = score_award_interval(history, "recount", "equivalence")
    assert later.effective_delta_bits == pytest.approx(0.5849625)
    assert score_award_interval(history, "old", "equivalence").points == later.points


def test_ordinary_progress_at_the_recount_still_counts():
    history = [
        snap("old", bounds(64, 16)),
        snap("recount", bounds(32, 16, pending=8), before_recount=bounds(32, 16)),
    ]
    assert score_award_interval(history, "old", "recount").effective_delta_bits == 1


def test_recount_requires_the_old_measurement():
    old, new = snap("old", bounds(64, 16)), snap("new", bounds(64, 16, pending=16))
    with pytest.raises(ValueError, match="pending rows"):
        score_award_interval([old, new], "old", "new")
    # The count cannot be dropped again, nor introduced twice.
    with pytest.raises(ValueError, match="pending rows"):
        score_award_interval([new, replace(old, before_recount=old.main)], "new", "old")
    again = snap("again", bounds(64, 16, pending=32), before_recount=bounds(64, 16))
    with pytest.raises(ValueError, match="pending rows"):
        score_award_interval([new, again], "new", "again")
    with pytest.raises(ValueError, match="pending rows"):
        score_award_interval([old, new], "old", "new", scope="main")


def test_recount_can_coincide_with_an_admission():
    head = snap("head", bounds(128, 16, pending=16, props=4), admitted=("p",),
                before_admission=bounds(64, 16))
    assert score_award_interval([snap("old", bounds(64, 16)), head], "old", "head").points == 0


def test_snapshot_round_trip():
    s = snap("s", bounds(64, 16, pending=0), before_recount=bounds(64, 16))
    assert BoundsSnapshot.from_dict(s.to_dict()) == s
    assert "pending_rows" not in bounds(64, 16).to_dict()


@pytest.mark.integration
def test_sampled_bounds_never_overstate_the_exact_count(real_content, study):
    """The bounds of a large scope, computed on a study whose rows can be listed."""
    from topology_by_example.scoring import _measure_pending, _settle_pending

    engine, s, _, kinds = study
    theory = engine.theory
    pending = [r for r, kind in kinds.items() if kind == PENDING]
    witnessed = pending[:500] + [r for r, kind in kinds.items() if kind is None][:300]
    u_cons, _ = theory.count_all_conditional_union(s.properties)
    plain = ScopeBounds(n_props=len(s.properties), u_zfc=len(kinds), u_cons=u_cons,
                        l_zfc_named=len(witnessed))
    # A cube found from a pending row can also cover excluded rows, which are resolved as well.
    exact = sum(kind is not None for kind in kinds.values()) - 500
    props = tuple(s.properties)
    got = _settle_pending(plain, _measure_pending(theory, engine, props, witnessed))
    assert 0.9 * exact < got.pending_rows <= exact
    assert got.u_zfc_eff == len(kinds) - got.pending_rows
    assert u_cons - exact <= got.u_cons_reduced < u_cons
    # Without the list, any witnessed row might be pending.
    unknown = _settle_pending(plain, _measure_pending(theory, engine, props))
    assert unknown.pending_rows == got.pending_rows - 300


def test_blow_ups_inherit_the_quotient_transfers(real_content):
    """A blow-up of X and X have the same quotient, which is X itself when X is T0."""
    theory = extract_theory_cnf(real_content)
    n, var = theory.nvars, theory.var
    with OperatorEngine(real_content, theory, only=set(BLOW_UPS)) as engine:
        for op in BLOW_UPS:
            solver = engine._solver(op)
            for p in ("menger", "alpha-1", "locally-contractible"):
                assert not solver.solve(assumptions=[var[p], -(var[p] + n)])
                assert not solver.solve(assumptions=[-var[p], var[p] + n])
            # Neither value of T0 is forced on X.
            assert solver.solve(assumptions=[-var["t0"]]) and solver.solve(assumptions=[var["t0"]])


def test_every_suggested_exclusion_is_verified(real_content):
    """Each line of the mined list is refuted by the current transfer theorems."""
    theory = extract_theory_cnf(real_content)
    lines = quotient_inputs(theory.var).splitlines()
    assert len(set(lines)) == len(lines) > 1_000
    with OperatorEngine(real_content, theory, only={QUOTIENT}) as engine:
        solver = engine._solver(QUOTIENT)
        bad = [line for line in lines if solver.solve(
            assumptions=[-theory.var[x[1:]] if x[0] == "~" else theory.var[x] for x in line.split()[1:]])]
    assert not bad


def test_false_and_stale_suggestions_have_no_effect(tmp_path, monkeypatch):
    """A line must be refuted by the transfer theorems, and an unknown property drops its line."""
    from topology_by_example import profile_clauses

    path = tmp_path / "exclusions.txt"
    path.write_text("compact normal\n~t0\nrenamed-property compact\nt1 ~t0\n")
    monkeypatch.setattr(profile_clauses, "QUOTIENT_INPUTS", path)
    inputs = quotient_inputs(["compact", "normal", "t0", "t1"])
    assert inputs.splitlines() == [
        "kolmogorov-quotient compact normal", "kolmogorov-quotient ~t0", "kolmogorov-quotient t1 ~t0"]


@pytest.mark.integration
def test_false_exclusions_are_not_yielded(real_content):
    from topology_by_example.profile_clauses import operator_exclusions

    theory = extract_theory_cnf(real_content)
    false = "kolmogorov-quotient compact normal\nkolmogorov-quotient ~t0 indiscrete"
    true = "kolmogorov-quotient t1 ~t0"
    assert list(operator_exclusions(real_content, theory, false)) == []
    assert list(operator_exclusions(real_content, theory, true)) == [(-theory.var["t1"], theory.var["t0"])]


def test_incomplete_targets_leave_a_row_unresolved(monkeypatch):
    """A list of T0 rows that was cut short does not state an equivalence."""
    from topology_by_example import pending, profile_dag, rows

    class Reduction:
        def __enter__(self):
            return self

        def __exit__(self, *_exc):
            pass

        def literals(self, bits):
            return bits

        def classify(self, bits):
            return {0: PENDING, 2: EXCLUDED, 4: PENDING}[bits]

        def targets(self, bits):
            return [1], bits == 0

    monkeypatch.setattr(pending.T0Reduction, "build", lambda *_: Reduction())
    monkeypatch.setattr(profile_dag, "OperatorEngine", lambda *_, **__: Reduction())
    monkeypatch.setattr(profile_dag, "extract_theory_cnf", lambda _: None)
    found = [dict(pattern=p, status=rows.STATUS_UNRESOLVED) for p in ("000", "010", "001", "100")]
    study = dict(properties=["t0", "a", "b"], ambient=[], rows=found)
    rows._mark_pending(type("C", (), dict(operators={QUOTIENT}))(), [study])
    assert [r["status"] for r in found] == [
        rows.STATUS_PENDING, rows.STATUS_PENDING, rows.STATUS_UNRESOLVED, rows.STATUS_UNRESOLVED]
    assert [r.get("pending_on") for r in found] == [["100"], None, None, None]


def test_row_cache_depends_on_the_exclusion_list(tmp_path, monkeypatch):
    from topology_by_example import profile_clauses, rows

    path = tmp_path / "exclusions.txt"
    path.write_text("")
    (tmp_path / "content").mkdir()
    monkeypatch.setattr(profile_clauses, "QUOTIENT_INPUTS", path)
    before = rows._fingerprint(tmp_path / "content")
    assert before == rows._fingerprint(tmp_path / "content")
    path.write_text("t1 ~t0\n")
    assert before != rows._fingerprint(tmp_path / "content")

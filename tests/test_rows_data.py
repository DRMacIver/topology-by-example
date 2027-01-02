"""Real-data integration and parity tests for the Rust-backed row query engine."""

from __future__ import annotations

import json
import time

import pytest

from topology_by_example.content import CONTENT_DIR, load_content
from topology_by_example.rows import RowEngine
from topology_by_example.slices import status_rollup

pytestmark = pytest.mark.integration


@pytest.fixture(scope="module")
def content():
    return load_content(CONTENT_DIR)


@pytest.fixture(scope="module")
def engine(content):
    return RowEngine.from_content(content)


def test_exact_parity_with_all_canonical_slices(content, engine):
    """Every canonical dense and sparse slice matches slices.status_rollup exactly."""
    assert set(engine.study_ids()) == set(content.slices.keys())

    for sid, s in content.slices.items():
        st = engine.study(sid)
        c_eng = st.counts()
        rollup = status_rollup(content, s)
        r = rollup["rows"]

        if s.sparse is not None:
            assert c_eng["total"] == r["candidates"], sid
            assert c_eng["zfc_witness"] == r["witness"], sid
            assert c_eng["independent"] == r["independent"], sid
            assert c_eng["cond_witness_only"] == r["conditional_only"], sid
            assert c_eng["cond_refuted_only"] == r["conditional_refuted_only"], sid
            assert c_eng["pending"] + c_eng["unresolved"] == r["without_checked_resolution"], sid
        else:
            consistent = r["total"] - r["refuted"]
            assert c_eng["total"] == consistent, sid
            assert c_eng["zfc_witness"] == r["witness"], sid
            assert c_eng["independent"] == r["independent"], sid
            # Every dense open row is tagged as open_problem.
            assert c_eng["open_problem"] == r["open"], sid

        # 6-way partition always sums to total candidates.
        assert (
            c_eng["zfc_witness"]
            + c_eng["independent"]
            + c_eng["cond_witness_only"]
            + c_eng["cond_refuted_only"]
            + c_eng["pending"]
            + c_eng["unresolved"]
            == c_eng["total"]
        ), sid


def test_single_choices_on_strategically_k_menger_k1_spaces(engine):
    """All admissible counterexamples are non-Hausdorff and have ZFC witnesses."""
    study = engine.study("compactness-selection-games")
    exceptions = study.where("k1-space & strategically-k-menger & ~k-rothberger")
    assert len(exceptions) == 144
    assert exceptions.counts()["zfc_witness"] == len(exceptions)
    assert not exceptions.where("t2")


def test_compact_hausdorff_independence_populated(engine):
    """Promoted Compact Hausdorff conditional exclusions yield substantial independence & refutations."""
    ch = engine.study("compact-hausdorff").counts()
    assert ch["total"] == 598
    assert ch["zfc_witness"] >= 179
    assert ch["independent"] >= 160
    assert ch["cond_refuted_only"] >= 130
    assert ch["unresolved"] <= 30


def test_first_countable_locally_compact_scott_dcpos_are_sober(engine):
    """Each hypothesis of the sobriety theorem is necessary."""
    study = engine.study("non-hausdorff-domain-theory")
    nonsober = study.where("d-space & scott & locally-compact & ~sober")
    assert len(nonsober) == 4
    assert not nonsober.where("first-countable")
    hypotheses = ("d-space", "scott", "locally-compact", "first-countable")
    for omitted in hypotheses:
        others = " & ".join(prop for prop in hypotheses if prop != omitted)
        assert study.where(f"~sober & {others}"), omitted


def test_domain_theory_convergent_play(engine):
    """Only compactness and coherence vary among the four independent profiles."""
    study = engine.study("non-hausdorff-domain-theory")
    assert len(study.candidates()) == 1973
    assert len(study.zfc_witnesses()) == 1969
    assert not study.zfc_open()
    exceptions = study.where(
        "first-countable & locally-compact & scott & d-space & ~convergently-strongly-choquet"
    )
    assert len(exceptions) == 4
    assert exceptions.patterns() == study.independent().patterns()
    varied = {study.properties.index(p) for p in ("compact", "coherent")}
    assert {i for i, col in enumerate(zip(*exceptions.patterns())) if len(set(col)) > 1} == varied


def test_adhoc_rust_projection_matches_dense_slice(engine):
    """Rust SAT projection over s1's 6 properties matches the canonical s1 slice exactly."""
    s1 = engine.study("s1")
    proj = engine.project(s1.properties)
    assert proj.num_rows == s1.num_rows == 20
    assert proj.counts()["zfc_witness"] == 20
    assert proj.counts()["unresolved"] == 0

    cnt = engine.count_projected(s1.properties)
    assert cnt["count"] == 20


def test_warm_cache_and_query_speed(tmp_path, engine):
    """Snapshot save/load round-trip + marginals/pairs on Polish spaces (2,660 rows x 31 props)."""
    from topology_by_example import _query as _rows_rs

    cache_file = tmp_path / "snapshot.bin"
    fp = _rows_rs.py_fingerprint_content(str(CONTENT_DIR))
    engine._rs.save_file(str(cache_file))
    loaded = _rows_rs.RsEngine.load_file(str(cache_file))
    assert loaded.content_fingerprint == engine.content_fingerprint

    t1 = time.perf_counter()
    u = engine.study("polish-spaces").unresolved()
    ms = u.marginals(sort="true_frac")
    ps = u.pairs(sort="impact", top=25)
    t_query = time.perf_counter() - t1
    assert len(ms) == 31
    assert len(ps) == 25
    assert t_query < 1.0, f"in-process marginals+pairs too slow: {t_query:.3f}s"
    assert fp


def test_real_data_ergonomic_queries(engine):
    """Spot-check new ergonomic queries on live studies."""
    # 1. Compact Hausdorff axioms breakdown has diamond witnesses and MA/PFA refutations.
    ch = engine.study("compact-hausdorff")
    ax = {tuple(a["axioms"]): a for a in ch.axioms()}
    assert ("diamond",) in ax and ax[("diamond",)]["witness_total"] >= 100
    assert ("martins-axiom-aleph-one",) in ax and ax[("martins-axiom-aleph-one",)]["refute_total"] >= 100

    # 2. Check across studies finds Compact Hausdorff with ZFC counterexamples and 100% unresolved hit,
    # and respects ambient properties (matching biconnected-polish-spaces and lipham-spaces too).
    chk = engine.check_all("completely-normal & ~hereditarily-paracompact")
    by_study = {r["study"]: r for r in chk}
    assert "compact-hausdorff" in by_study
    assert by_study["compact-hausdorff"]["zfc_safe"] is False
    assert by_study["compact-hausdorff"]["counts"]["unresolved"] == ch.counts()["unresolved"]

    chk_amb = {r["study"] for r in engine.check_all("biconnected & completely-metrizable & homogeneous")}
    assert {"polish-spaces", "biconnected-polish-spaces", "lipham-spaces"}.issubset(chk_amb)

    # 3. Polish spaces deduplicates equivalent minimal gaps cleanly and covers unresolved rows.
    ps_u = engine.study("polish-spaces").unresolved()
    raw_gaps = ps_u.minimal_gaps(max_size=3, dedup=False)
    dedup_gaps = ps_u.minimal_gaps(max_size=3, dedup=True)
    assert 0 < len(dedup_gaps) <= len(raw_gaps)

    # 4. Some unresolved Polish profiles have distance-1 neighbors among the ZFC witnesses.
    ps_nb = ps_u.neighbors()
    assert ps_nb["total_target"] == len(ps_u) > 0
    assert ps_nb["within_max_dist"] > 0

    # 5. Weak separation conditional-only rows decompose into a tiny set of AND-irreducible seeds.
    ws_gen = engine.study("weak-separation").rows("cond_witness_only").generators()
    assert ws_gen["total_target"] > 0
    assert ws_gen["irreducible_count"] <= ws_gen["total_target"]
    assert ws_gen["rows"][-1]["cumulative_unlock"] == ws_gen["total_target"]

    # 6. The nonsober locally compact Scott dcpos vary independently in compactness and
    #    category. Removing any one sign forces just its opposite on the remainder.
    nonsober = engine.study("non-hausdorff-domain-theory").where("d-space & scott & locally-compact & ~sober")
    nh_pks = nonsober.pockets(max_size=1, max_rows=10, sort="forced")
    assert {tuple(p["literals"]) for p in nh_pks} == {
        ((prop, sign),) for prop in ("compact", "baire") for sign in (False, True)
    }
    for p in nh_pks:
        [(prop, sign)] = p["literals"]
        assert p["target_count"] == 2
        assert p["new_forced"] == [(prop, not sign)]

    # Keep a test of several consequences from a single literal as well.
    op_u = engine.study("other-properties").unresolved()
    op_pks = op_u.pockets(max_size=1, max_rows=10, sort="forced")
    assert op_pks and len(op_pks[0]["new_forced"]) >= 3

    all_pks, _ = engine.pockets_all(exclude_open_problems=True, max_rows=10, top=15)
    assert all_pks and all(p["open_problem_count"] == 0 for p in all_pks)

    op_min = op_u.pairs(sort="min_cell", max_cell_count=10, top=10)
    assert op_min and all(0 < p["min_nonzero_count"] <= 10 for p in op_min)


def test_real_data_discover_near_misses_and_eval(engine):
    """Smoke-test timeout-bounded Rust discovery, near-misses, and recipe evaluation on live data."""
    from topology_by_example.rows import open_query_engine

    qe = open_query_engine(content_dir=CONTENT_DIR, use_cache=True)

    # eval_recipe on a known ZFC witness evaluates instantaneously and matches study status.
    s1 = engine.study("s1")
    ev = s1.eval_recipe(qe, "real-line", target=s1.candidates())
    assert ev["consistent"] is True and ev["complete"] is True
    assert ev["study_status"] == "zfc_witness" and ev["hits_selection"] is True

    # near_misses respects timeout and returns structured obligations.
    hg_nm = engine.study("homeomorphism-groups").unresolved().near_misses(
        qe, max_unknown=1, max_rows=40, timeout_ms=1500
    )
    assert hg_nm["study"] == "homeomorphism-groups"
    assert hg_nm["scanned"] > 0

    # A flip status is given only when the missing fact is the only unknown of its rows.
    two = engine.study("lipham-spaces").unresolved().near_misses(qe, max_unknown=2, max_rows=0, timeout_ms=30000)
    several = {(m["recipe"], *m["minimal_missing"]) for m in two["row_matches"] if len(m["unknown"]) > 1}
    assert several
    assert all(
        o["flip_status"] is None for o in two["obligations"] if (o["recipe"], *o["missing_facts"]) in several
    )

    # discover strictly honors timeout_ms without hanging.
    cc_disc = engine.study("compact-connected-cw-complexes").unresolved().discover(
        qe, rounds=1, backward_limit=0, timeout_ms=500
    )
    assert cc_disc["study"] == "compact-connected-cw-complexes"
    assert cc_disc["evaluated"] > 0
    assert cc_disc["elapsed_ms"] < 4000

    # Near-misses agree with a direct search for each row, up to the same number of matches per row.
    lipham = engine.study("lipham-spaces")
    near = lipham.unresolved().near_misses(qe, max_unknown=2, per_row_limit=3, timeout_ms=30000)
    assert near["timed_out"] is False
    found = {}
    for m in near["row_matches"]:
        found.setdefault(m["pattern"], []).append((m["recipe"], m["minimal_missing"]))
    assert found
    for pattern in sorted(found)[:10]:
        targets = [*lipham.ambient, *(p if b == "1" else f"~{p}" for p, b in zip(lipham.properties, pattern))]
        direct = json.loads(
            qe.partial_matches_json(targets, axioms=[], max_contradicted=0, max_unknown=2, limit=3)
        )["matches"]
        assert found[pattern] == [
            (m["recipe"], sorted(m["minimal_missing_facts"])) for m in direct if m["consistent_with_unknowns"]
        ]

    # The limit also holds when constructions take longer than it to try.
    built = engine.study("homeomorphism-groups").unresolved().near_misses(
        qe, max_unknown=1, max_rows=3, include_constructions=True, timeout_ms=10
    )
    assert built["timed_out"] is True
    assert built["elapsed_ms"] < 1500

    # A search that its limit cut short says so.
    cut = engine.study("homeomorphism-groups").unresolved().discover(qe, backward_limit=0, timeout_ms=500)
    assert cut["timed_out"] is True

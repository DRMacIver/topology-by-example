"""Real-data integration and parity tests for the Rust-backed row query engine."""

from __future__ import annotations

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
            assert c_eng["unresolved"] == r["without_checked_resolution"], sid
        else:
            consistent = r["total"] - r["refuted"]
            assert c_eng["total"] == consistent, sid
            assert c_eng["zfc_witness"] == r["witness"], sid
            assert c_eng["independent"] == r["independent"], sid
            # Every dense open row is tagged as open_problem.
            assert c_eng["open_problem"] == r["open"], sid

        # 5-way partition always sums to total candidates.
        assert (
            c_eng["zfc_witness"]
            + c_eng["independent"]
            + c_eng["cond_witness_only"]
            + c_eng["cond_refuted_only"]
            + c_eng["unresolved"]
            == c_eng["total"]
        ), sid


def test_compact_hausdorff_independence_populated(engine):
    """Promoted Compact Hausdorff conditional exclusions yield substantial independence & refutations."""
    ch = engine.study("compact-hausdorff").counts()
    assert ch["total"] == 598
    assert ch["zfc_witness"] == 179
    assert ch["independent"] >= 160
    assert ch["cond_refuted_only"] >= 130
    assert ch["unresolved"] <= 30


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
    from topology_by_example import _rows_rs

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

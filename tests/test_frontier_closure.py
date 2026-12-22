"""Tests for tools/frontier_closure.py and tools/frontier_closure_engine.c."""
from __future__ import annotations

import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys

import pytest

REPO_ROOT = Path(__file__).resolve().parents[1]
if str(REPO_ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(REPO_ROOT / "tools"))

import frontier_closure as fc  # noqa: E402
from topology_by_example.content import load_content  # noqa: E402


def test_reachable_conditions_are_closed_and_keep_legacy_codes() -> None:
    assert fc._condition_codes(fc._condition_table([], [], [])) == {frozenset(): 0}
    assert fc._condition_codes(fc._condition_table(["a"], [], [])) == {
        frozenset(): 0, frozenset("a"): 1}
    assert fc._condition_table(["a", "b"], [], []) == [
        frozenset(), frozenset("a"), frozenset("b"), frozenset("ab")]
    # The outputs include intermediates that no starting space has.
    masks = fc._condition_table(list("abcdef"), [frozenset("af"), frozenset("be")],
                                [(2, (("a", "any"), ("b", "any"), ("e", "all")))])
    assert set(masks) == {frozenset(s) for s in ("", "af", "be", "a", "b", "ab")}
    with pytest.raises(ValueError, match="256 reachable"):
        fc._condition_table(list("abcdefghij"), [frozenset(c) for c in "abcdefghij"],
                            [(2, tuple((c, "any") for c in "abcdefghij"))])


@pytest.fixture(scope="module")
def _compiled_engines(tmp_path_factory):
    """Compile both test C engines concurrently in background threads so the two cc invocations
    overlap instead of running serially across tests."""
    from concurrent.futures import ThreadPoolExecutor

    if shutil.which("cc") is None:
        yield None
        return
    cache_dir = tmp_path_factory.mktemp("frontier-c-engines")
    props_dir = REPO_ROOT / "content" / "properties"
    est_n_props = sum(1 for p in props_dir.glob("*.md") if p.name != "README.md")
    default_cw = 512
    pool = ThreadPoolExecutor(max_workers=2)
    fut_real = (
        pool.submit(
            fc.compile_engine,
            n_props=est_n_props,
            max_clause_words=default_cw,
            cache_dir=cache_dir,
            opt_level="-O0",
        )
        if est_n_props > 0
        else None
    )
    fut_small = pool.submit(fc.compile_engine, n_props=1, cache_dir=cache_dir, opt_level="-O0")
    try:
        yield (cache_dir, est_n_props, default_cw, fut_small, fut_real)
    finally:
        pool.shutdown(wait=True)


@pytest.mark.integration
@pytest.mark.skipif(shutil.which("cc") is None, reason="C compiler not available")
def test_c_engine_export_compile_and_verify(tmp_path: Path, real_content, _compiled_engines) -> None:
    content = real_content
    # A few operators of each arity exercise every code path of the engine; exporting all of
    # them writes several gigabytes.
    ops = sorted(o.id for o in content.operators.values() if not o.stub)
    unary = [o for o in ops if content.operators[o].arity == 1][:3]
    binary = [o for o in ops if content.operators[o].arity == 2][:2]
    data_path, meta_path = fc.export_closure_data(content, tmp_path, operators={*unary, *binary, "product"})
    meta = json.loads(meta_path.read_text(encoding="utf-8"))
    assert any("odd-class-sizes" in cs for cs in meta["condition_sets"])
    if (
        _compiled_engines is not None
        and _compiled_engines[4] is not None
        and int(meta["n_props"]) == _compiled_engines[1]
        and int(meta["max_cw"]) <= _compiled_engines[2]
    ):
        engine_path = _compiled_engines[4].result()
    else:
        engine_path = fc.compile_engine(
            n_props=int(meta["n_props"]),
            max_clause_words=int(meta["max_cw"]),
            cache_dir=tmp_path / "bin",
            opt_level="-O0",
        )
    n_verified = fc.verify_engine(engine_path, data_path, meta)
    assert n_verified == len(meta["samples"])
    assert n_verified > 0


def test_state_layout_reserves_condition_bits() -> None:
    for n_props in (1, 5, 28, 29, 30, 31, 32, 33, 64, 302, 350):
        *_, last_mask = fc.state_layout(n_props)
        # Bits 56..63 of the final word must never overlap with LAST_MASK.
        assert (last_mask & (fc.CM_MASK << fc.CM_SHIFT)) == 0


def test_tarjan_scc_and_condensation_impacts() -> None:
    # 0 <-> 1 (SCC of size 2) -> 2 -> 3 <-> 4 (SCC of size 2)
    # Plus isolated node 5 -> 2
    adj = [
        [1, 2],  # 0
        [0],     # 1
        [3],     # 2
        [4],     # 3
        [3],     # 4
        [2],     # 5
    ]
    num_sccs, comp_id, scc_members, _dag_out, _dag_in, down_nodes, up_nodes = fc.condensation_impacts(6, adj)
    assert num_sccs == 4
    assert comp_id[0] == comp_id[1]
    assert comp_id[3] == comp_id[4]
    assert len(scc_members[comp_id[0]]) == 2
    assert len(scc_members[comp_id[3]]) == 2

    # Existence (downstream) impact:
    # {0,1} reaches {0,1,2,3,4} = 5; {5} reaches {5,2,3,4} = 4; {2} reaches {2,3,4} = 3; {3,4} reaches {3,4} = 2
    assert down_nodes[comp_id[0]] == 5
    assert down_nodes[comp_id[5]] == 4
    assert down_nodes[comp_id[2]] == 3
    assert down_nodes[comp_id[3]] == 2

    # Refutation (upstream) impact:
    # {3,4} reached by all 6; {2} reached by {0,1,5,2} = 4; {0,1} reached by {0,1} = 2; {5} reached by {5} = 1
    assert up_nodes[comp_id[3]] == 6
    assert up_nodes[comp_id[2]] == 4
    assert up_nodes[comp_id[0]] == 2
    assert up_nodes[comp_id[5]] == 1


def test_normalize_nontrivial_replaces_subsingleton_excluder() -> None:
    # Simulate: (rigid, totally-disconnected, ~ultraconnected) <=> (rigid, totally-disconnected, ~subsingleton)
    lits = [("rigid", True), ("totally-disconnected", True), ("ultraconnected", False)]

    def sat_implies(assump: list[tuple[str, bool]], target: tuple[str, bool]) -> bool:
        aset = set(assump)
        if target == ("subsingleton", False):
            return ("ultraconnected", False) in aset
        if target == ("ultraconnected", False):
            return ("totally-disconnected", True) in aset and ("subsingleton", False) in aset
        return target in aset

    norm_lits, conds = fc.normalize_nontrivial(lits, sat_implies)
    assert conds == ["nontrivial"]
    assert norm_lits == [("rigid", True), ("totally-disconnected", True)]


@pytest.mark.skipif(shutil.which("cc") is None, reason="C compiler not available")
def test_c_engine_dominance_uses_condition_sets(tmp_path: Path, _compiled_engines) -> None:
    engine = _compiled_engines[3].result() if _compiled_engines is not None else fc.compile_engine(n_props=1, cache_dir=tmp_path, opt_level="-O0")
    # One property, five conditions, no operators. Code 4 represents {a,b},
    # which dominates codes 1 and 2 but is incomparable with code 3 ({c}).
    data = tmp_path / "closure_data.bin"
    # Use 18 condition-set codes (> 16) to exercise the 8-bit state-code range:
    # code 17 represents {a,b}, dominating codes 1 and 2, incomparable with code 16 ({c}).
    cond_masks = [0, 1, 2, *([0] * 13), 4, 3]
    data.write_bytes(struct.pack(f"<7I{len(cond_masks)}Q", 1, 5, 0, 0, 0, 1, len(cond_masks), *cond_masks))
    states, result = tmp_path / "in.bin", tmp_path / "out.bin"
    states.write_bytes(struct.pack("<5Q", 4, *(code << fc.CM_SHIFT for code in (1, 2, 16, 17))))
    subprocess.run([engine, data, "unary_fix", states, result, "1"], check=True)
    count, *kept = struct.unpack("<3Q", result.read_bytes())
    assert count == 2
    assert {word >> fc.CM_SHIFT for word in kept} == {16, 17}


@pytest.mark.skipif(shutil.which("cc") is None, reason="C compiler not available")
def test_c_engine_refuses_states_with_four_bit_codes(tmp_path: Path, _compiled_engines) -> None:
    engine = _compiled_engines[3].result() if _compiled_engines is not None else fc.compile_engine(n_props=1, cache_dir=tmp_path, opt_level="-O0")
    data = tmp_path / "closure_data.bin"
    masks = range(16)
    data.write_bytes(struct.pack("<7I16Q", 1, 5, 0, 0, 0, 1, 16, *masks))
    states, result = tmp_path / "in.bin", tmp_path / "out.bin"
    run = [engine, data, "unary_fix", states, result, "1"]
    # Code 0 has the same meaning in both layouts. Any other old code is out of range.
    states.write_bytes(struct.pack("<2Q", 1, 0b01))
    subprocess.run(run, check=True)
    for code in (1, 15):
        states.write_bytes(struct.pack("<2Q", 1, code << 60 | 0b01))
        done = subprocess.run(run, capture_output=True, text=True)
        assert done.returncode != 0 and "condition set code" in done.stderr


def test_admit_preserves_edited_shards(tmp_path, monkeypatch):
    content = load_content(Path(__file__).parent / "fixtures" / "content")
    shards = tmp_path / "FrontierMined"
    shards.mkdir()
    original = shards / "Curated100Shard01.lean"
    original.write_bytes(b"-- Edited by hand\n")
    root = tmp_path / "OpenProblems.lean"
    root.write_text("public import TopologyByExample.OpenProblems.FrontierMined.Admissions\n")
    catalogue = tmp_path / "catalogue.json"
    catalogue.write_text(json.dumps({"problems": [{
        "id": "TBE-OP-0001", "rank": 1, "tier": "C", "logical_type": "Type A (ZFC)",
        "provenance": "frontier-mined", "lean_module": "Example", "domain": "frontier-mined", "wave": "Core",
    }]}))
    monkeypatch.setattr(fc, "SHARD_DIR", shards)
    monkeypatch.setattr(fc, "DEFAULT_FRONTIER_LEAN", shards / "Admissions.lean")
    monkeypatch.setattr(fc, "OPEN_PROBLEMS_ROOT", root)
    monkeypatch.setattr(fc, "REPO_ROOT", tmp_path)
    monkeypatch.setattr(fc, "LEAN_DIR", tmp_path)
    monkeypatch.setattr(fc, "DEFAULT_CATALOGUE_PATH", catalogue)
    # The toy catalogue has no subsingleton property.
    monkeypatch.setattr(fc, "normalize_nontrivial", lambda lits, sat: (lits, []))
    candidates = tmp_path / "candidates.json"
    candidates.write_text(json.dumps({"candidates": [{
        "cid": 1, "rep_names": ["alpha"], "scc_size": 1, "exist_impact": 1, "refute_impact": 1,
        "domain": "frontier-mined", "logical_type": "Type A (ZFC)", "importance_score": 57,
        "tier": "C", "difficulty": "unknown", "difficulty_reason": "",
    }]}))
    assert fc.run_admit(candidates, content=content)["admitted"] == 1
    assert original.read_bytes() == b"-- Edited by hand\n"
    new = shards / "Curated100Shard02.lean"
    assert "ToyAlpha X" in new.read_text()
    assert "FrontierMined.Curated100Shard02" in root.read_text()
    entry = json.loads(catalogue.read_text())["problems"][-1]
    assert entry["lean_file"] == new.relative_to(tmp_path).as_posix()
    assert new.read_text().splitlines()[entry["lean_line"] - 1].startswith("def Curated100Frontier0002 ")
    assert fc.run_admit(candidates, content=content)["admitted"] == 0

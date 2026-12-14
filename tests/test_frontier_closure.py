"""Tests for tools/frontier_closure.py and tools/frontier_closure_engine.c."""
from __future__ import annotations

import json
from pathlib import Path
import shutil
import sys

import pytest

REPO_ROOT = Path(__file__).resolve().parents[1]
if str(REPO_ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(REPO_ROOT / "tools"))

import frontier_closure as fc  # noqa: E402
from topology_by_example.content import load_content  # noqa: E402


@pytest.mark.parametrize("n_props", [1, 5, 30, 31, 32, 33, 64, 302, 350])
def test_state_layout_reserves_condition_bits(n_props: int) -> None:
    w, nw_lits, nw, lit_last_mask, last_mask = fc.state_layout(n_props)
    assert w == 2 * n_props
    assert nw_lits >= 1
    assert nw >= nw_lits
    assert lit_last_mask != 0
    # Bits 60..63 of the final word must never overlap with LAST_MASK.
    assert (last_mask & (0xF << 60)) == 0
    if nw == nw_lits:
        assert last_mask == lit_last_mask
    else:
        assert last_mask == 0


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


def test_score_importance_and_difficulty() -> None:
    size2_main = {
        "size": 17, "rep_k": 2, "rep_main": True, "has_main_member": True,
        "down_nodes": 54, "up_nodes": 226, "one_sided_ref": [], "one_sided_wit": [],
    }
    score, tier = fc.score_importance(size2_main)
    assert 90 <= score <= 99
    assert tier in ("S", "A")
    ltype, diff, _ = fc.estimate_difficulty(size2_main)
    assert ltype == "Type A (ZFC)"
    assert diff == "D4"

    size3_bulk = dict(size2_main, rep_k=3, profile_cluster_size=50, one_sided_ref=["CH"])
    ltype_b, diff_b, _ = fc.estimate_difficulty(size3_bulk)
    assert ltype_b == "Type C (Consistency)"
    assert diff_b == "D2"

    size3_core = dict(size2_main, rep_k=3, profile_cluster_size=5)
    ltype_c, diff_c, _ = fc.estimate_difficulty(size3_core)
    assert ltype_c == "Type A (ZFC)"
    assert diff_c == "D3"

    assert fc.pick_domain(["rigid", "totally-disconnected"]) == "compacta-homogeneity"
    assert fc.pick_domain(["admits-topological-group-structure", "compact"]) == "topological-groups"
    assert fc.pick_domain(["cw-complex", "aspherical"]) == "continua-dimension"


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
def test_c_engine_export_compile_and_verify(tmp_path: Path) -> None:
    content = load_content()
    data_path, meta_path = fc.export_closure_data(content, tmp_path)
    meta = json.loads(meta_path.read_text(encoding="utf-8"))
    engine_path = fc.compile_engine(
        n_props=int(meta["n_props"]),
        max_clause_words=int(meta["max_cw"]),
        cache_dir=tmp_path / "bin",
    )
    n_verified = fc.verify_engine(engine_path, data_path, meta)
    assert n_verified == len(meta["samples"])
    assert n_verified > 0

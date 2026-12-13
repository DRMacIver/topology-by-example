"""Checks of the BS(1,2) mapping-torus blocks and the 161-point Higman model."""

from __future__ import annotations

import json
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_t0_higman_blocks as hb  # noqa: E402

BLOCK_DIGEST = "f5ecf3ff14942c838e08c804c7b3262fa15d6966740c8d5848d12a620e03fec9"
HIGMAN_DIGEST = "6bbb2c7903d1300847252a8fc81258f4e2dacc637c61a9cfa2d9d6c9dc9005bc"
PRIMES = (2, 3, 5, 7)


@pytest.fixture(scope="module")
def block():
    return hb.model("block")


@pytest.fixture(scope="module")
def higman():
    return hb.model("higman")


def test_sizes_and_order_axioms(block, higman):
    for P, code, _ in (block, higman):
        assert hb.is_partial_order(P)
        assert hb.code_is_valid(code.rows)
        assert len(code.labels) == len(code.rows) == P.n
    assert block[0].n == 44 and higman[0].n == 161


def test_codes_are_pinned(block, higman):
    assert hb.rows_digest(block[1].rows) == BLOCK_DIGEST
    assert hb.rows_digest(higman[1].rows) == HIGMAN_DIGEST
    assert block[1].rows[:6] == [1, 2, 4, 8, 16, 32]


def test_higman_matches_scratch_json_when_present(higman):
    path = Path(__file__).resolve().parents[1] / "work/finite-poset-study/O2-scratch/higman_blocks.json"
    if not path.exists():
        pytest.skip("scratch export not available")
    data = json.loads(path.read_text())
    assert data["rows"] == higman[1].rows and data["labels"] == higman[1].labels


def test_block_index_sets(block):
    _, _, s = block
    assert s["A"] == [0, 1, 14, 15]
    assert len(s["U"]) == 36 and len(s["V"]) == 24
    assert set(s["U"]) & set(s["V"]) == set(s["L1"]) | set(s["L3"])
    assert sorted(s["A"] + s["L0"] + s["L1"] + s["L2"] + s["L3"] + s["L4"]) == list(range(44))


def test_block_cut(block):
    assert all(hb.block_cut_checks(block[0]).values())


def test_higman_cuts(higman):
    results = hb.higman_cut_checks(higman[0])
    assert results and all(results.values()), [k for k, v in results.items() if not v]


def test_higman_index_sets(higman):
    _, _, s = higman
    assert s["v"] == [0]
    assert all(len(s[f"A{b}"]) == 6 for b in range(4))
    assert len({x for b in range(4) for j in range(5) for x in s[f"B{b}L{j}"]}) == 160


def test_euler_characteristic(block, higman):
    assert hb.euler_characteristic(hb.chains(block[0])) == 0
    assert hb.euler_characteristic(hb.chains(higman[0])) == 1


@pytest.mark.parametrize("p", PRIMES)
def test_betti_numbers(block, higman, p):
    assert hb.betti_numbers(hb.chains(block[0]), p) == [1, 1, 0, 0]
    assert hb.betti_numbers(hb.chains(higman[0]), p) == [1, 0, 0, 0, 0]


def test_lean_literal_wraps():
    text = hb.lean_literal(list(range(1, 80)))
    assert text.startswith("⟨[1, 2") and text.endswith("by decide +kernel⟩")
    assert all(len(line) <= 100 for line in text.splitlines())


def test_main_lean_output(capsys):
    assert hb.main(["--model", "block", "--format", "lean"]) == 0
    out = capsys.readouterr().out
    assert "-- A: [0, 1, 14, 15]" in out and "decide +kernel" in out


BLOCK46_ROWS_HEAD = [1, 2, 4, 8, 16, 32, 65, 160, 257, 513, 1025, 2080, 4097, 8224, 16385, 32769]
BLOCK46_ROWS_TAIL = [17662784860217, 35324563072051]


def test_block46_matches_lean_block_code():
    P, code, sets = hb.model("block46")
    assert len(code.rows) == 46
    assert code.rows[:16] == BLOCK46_ROWS_HEAD and code.rows[-2:] == BLOCK46_ROWS_TAIL
    assert hb.code_is_valid(code.rows)
    assert sets["L1"] == [22, 23, 24, 25, 38, 39, 40, 41]
    assert sets["L3"] == [26, 27, 28, 29, 42, 43, 44, 45]
    assert sets["L2"] == [1, 2, 3, 4, 16, 17, 18, 19]
    mask = lambda xs: sum(1 << x for x in xs)
    assert mask(sets["U"]) == 70368743194593
    assert mask(sets["V"]) == 70094936801310


@pytest.fixture(scope="module")
def aspherical():
    return hb.aspherical_data()


def test_aspherical_model_is_the_pinned_higman_model(aspherical, higman):
    assert aspherical["codes"]["higmanBlocks"].rows == higman[1].rows


def test_aspherical_pieces(aspherical):
    c = aspherical["codes"]
    assert [len(c[k].rows) for k in ("hop", "xa", "blockOp", "circle6", "wedge")] == [
        161, 86, 46, 6, 11]
    e = aspherical["embs"]
    # the pieces cover, and meet exactly in the gluing subspaces
    full = (1 << 86) - 1
    assert e["blockXA0"].mask | e["blockXA1"].mask == full
    assert e["blockXA0"].mask & e["blockXA1"].mask == e["circleXA"].mask
    assert e["xaHopA"].mask | e["xaHopB"].mask == (1 << 161) - 1
    assert e["xaHopA"].mask & e["xaHopB"].mask == e["wedgeHop"].mask


def test_aspherical_lean_is_fresh():
    assert hb.main(["--aspherical-lean", "--check"]) == 0

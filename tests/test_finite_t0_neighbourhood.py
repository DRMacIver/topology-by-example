"""Tests of the neighbourhood round (`tools/finite_t0_neighbourhood.py`)."""

from __future__ import annotations

import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_poset_constructions as fc  # noqa: E402
import finite_t0_neighbourhood as N  # noqa: E402
import finite_t0_random as T  # noqa: E402
import finite_t0_reduce as R  # noqa: E402

needs_allowed = pytest.mark.skipif(not R.ALLOWED.exists(), reason="work/finite-poset-study not present")


def sampler_word(text: str, names: str = "abc") -> list[int]:
    return [(names.index(c.lower()) + 1) * (-1 if c.isupper() else 1) for c in text]


# ⟨a, b | BAbaabA, aBabAAb⟩: a two-relator presentation whose torsion-freeness and asphericity
# the automations leave undecided (problem backlog, entry 6).
UNDECIDED = [sampler_word("BAbaabA"), sampler_word("aBabAAb")]


def test_presentation_key_is_invariant_under_relabelling():
    a = [(0, 2, 1, 3)]                         # a b A B
    b = [(2, 0, 3, 1)]                         # b a B A (swap the generators)
    c = [(3, 1, 2, 0)]                         # inverse of a cyclic permutation
    assert N.pres_key(2, a) == N.pres_key(2, b) == N.pres_key(2, c)
    assert N.pres_key(2, a) != N.pres_key(2, [(0, 0, 2)])


def test_presentation_moves_are_smaller():
    rels = [(0, 2, 1, 3), (0, 0, 2)]
    for move, g, rs in N.presentation_moves(2, rels):
        assert (sum(map(len, rs)), g) < (sum(map(len, rels)), 2) or len(rs) < len(rels)


@needs_allowed
def test_reduction_is_deterministic_and_keeps_its_interestingness():
    down = T.beat_core(fc.presentation_complex(2, UNDECIDED))
    runs = [N.reduce_candidate(down, N.reduce_settings(), max_tests=2, pres_tests=3)
            for _ in range(2)]
    assert runs[0] == runs[1]
    out = runs[0]
    assert out["status_det"] == "pending"
    assert set(out["undecided"]) >= {"aspherical", "torsion-free-fundamental-group"}
    core = R.from_covers(out["n"], [tuple(p) for p in out["covers"]])
    assert repr(N.invariants(core)) == out["invariants"]
    for p in out["presentations"]:
        und, _, ab = N.presentation_status(p["gens"], [tuple(w) for w in p["rels"]],
                                           N.reduce_settings())
        assert sorted(und) == p["undecided"] and list(ab) == list(p["abelianisation"])

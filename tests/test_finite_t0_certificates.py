"""Fast checks of the map-property certificate emitter (small posets only)."""

from __future__ import annotations

import sys
from itertools import permutations, product
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_t0_certificates as fc  # noqa: E402

# Points 0..3: two minima below two maxima (the pseudocircle).
PSEUDOCIRCLE = fc.from_covers(4, [(0, 2), (0, 3), (1, 2), (1, 3)])
# A chain of three points, and the three-point "V" (one minimum below two maxima).
CHAIN3 = fc.from_covers(3, [(0, 1), (1, 2)])
VEE = fc.from_covers(3, [(0, 1), (0, 2)])
ANTICHAIN2 = fc.from_covers(2, [])


def brute_maps(order: fc.Order):
    p = fc.Poset(order)
    return [g for g in product(range(p.n), repeat=p.n) if fc.is_monotone(p, g)]


def brute_auts(order: fc.Order):
    p = fc.Poset(order)
    return {g for g in permutations(range(p.n)) if fc.is_automorphism(p, g)}


def has_fpp(order: fc.Order) -> bool:
    return all(any(g[i] == i for i in range(len(g))) for g in brute_maps(order))


@pytest.mark.parametrize("order", [CHAIN3, VEE, PSEUDOCIRCLE, ANTICHAIN2])
def test_fpp_certificate_agrees_with_brute_force(order):
    p = fc.Poset(order)
    if has_fpp(order):
        tokens, _ = fc.fpp_certificate(p)
        assert fc.replay(p, fc.incomparable_domains(p), tokens, [], strict=False)
    else:
        image = fc.fixed_point_free_map(p)
        assert image is not None
        assert fc.is_monotone(p, image)
        assert all(image[i] != i for i in range(p.n))


@pytest.mark.parametrize("order", [CHAIN3, VEE, PSEUDOCIRCLE, ANTICHAIN2])
def test_aut_certificate_lists_every_automorphism(order):
    p = fc.Poset(order)
    tokens, accepted, _ = fc.aut_certificate(p)
    assert set(accepted) == brute_auts(order)
    assert fc.replay(p, fc.degree_domains(p), tokens, accepted, strict=True)


def test_circle_model_fpp_and_automorphisms():
    p = fc.Poset(fc.construction("circle-model"))
    assert p.n == 14
    tokens, stats = fc.fpp_certificate(p)
    assert fc.replay(p, fc.incomparable_domains(p), tokens, [], strict=False)
    assert stats.nodes == 27
    _, accepted, _ = fc.aut_certificate(p)
    assert len(accepted) == 4


def test_wrong_certificate_is_rejected():
    p = fc.Poset(fc.construction("circle-model"))
    assert not fc.replay(p, fc.incomparable_domains(p), [0], [], strict=False)


def test_linear_extension_relabels():
    # 0 above 1: not labelled along a linear extension.
    order = (0b011, 0b010, 0b100)
    relabelled = fc.linear_extension(order)
    assert all(relabelled[j] < 1 << (j + 1) for j in range(3))
    assert sorted(d.bit_count() for d in relabelled) == [1, 1, 2]


def test_lean_theorems_shapes():
    src = fc.lean_theorems(PSEUDOCIRCLE, "fpp", "pc")
    assert "theorem pc_not_fpp : ¬OrderFixedPointProperty pcCode.Space" in src
    src = fc.lean_theorems(CHAIN3, "aut", "ch")
    assert "theorem ch_rigid : OrderRigid chCode.Space" in src
    assert all(len(line) <= 100 for line in fc.wrap_lean(src).split("\n"))

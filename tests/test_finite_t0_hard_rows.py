"""Tests for tools/finite_t0_hard_rows.py (parcel M3 of the 32-property finite T₀ study)."""

from __future__ import annotations

import json
from pathlib import Path
import random
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_t0_hard_rows as hr  # noqa: E402
from finite_poset_constructions import computed_components, relabel  # noqa: E402
from finite_poset_search import PROPERTIES  # noqa: E402

FULL = lambda order: (1 << len(order)) - 1  # noqa: E731


def homology(space):
    order, _ = space
    return hr.sparse_homology(order, FULL(order))[0]


def test_crown_maps_are_order_preserving():
    for k, l, d in ((4, 2, 1), (4, 2, 2), (2, 2, -1), (3, 2, 1), (2, 2, 1)):
        src, dst = hr.crown_piece(k, "s"), hr.crown_piece(l, "d")
        f = hr.crown_map(k, "s", l, "d", d)
        di = dst.index()
        for x in range(len(src.names)):
            for y in hr.bits(src.lower[x]):
                assert dst.lower[di[f[src.names[x]]]] >> di[f[src.names[y]]] & 1


def test_sparse_homology_agrees_with_dense_code():
    rng = random.Random(3)
    spaces = [hr.balanced_s3()[0], hr.moore_z2_2()[0], hr.s3_sphere()[0], hr.s2_sphere()[0]]
    for _ in range(15):  # random posets of height at most three
        n = rng.randint(4, 9)
        lower = [1 << i for i in range(n)]
        for j in range(n):
            for i in range(j):
                if rng.random() < 0.35:
                    lower[j] |= lower[i]
        spaces.append(relabel(lower))
    for order in spaces:
        for comp, mask in zip(computed_components(order), hr.component_masks(order)):
            assert comp.homology == hr.sparse_homology(order, mask)[0]


def test_graph_of_spaces_homology():
    assert homology(hr.x7()) == ((1, ()), (0, (2,)))
    assert homology(hr.xa_rot()) == ((1, ()), (0, ()), (1, ()))
    assert homology(hr.xa_plain()) == ((1, ()), (0, ()), (1, ()))
    assert homology(hr.wtw()) == ((1, ()), (0, ()), (1, (2,)))
    assert homology(hr.x8()) == ((1, ()), (0, ()), (0, (2,)))
    assert homology(hr.balanced_s3()) == ((1, ()), (0, (2,)))


def test_free_involution_of_xa():
    order, names = hr.xa_rot()
    f = hr.explicit_fixed_point_free_map(order)
    assert f is not None and all(f[x] != x for x in range(len(order)))
    assert hr.is_order_preserving(order, f)
    # the same attachment without the half-turn has no fixed-point-free automorphism
    plain, _ = hr.xa_plain()
    assert hr.explicit_fixed_point_free_map(plain) is None


def test_doubled_wedge_has_free_automorphism():
    a = hr.wedge(hr.p2i(), hr.moore_z2_2())
    s3 = hr.s3_sphere()
    tops = hr.maximal_names(*s3)
    d = hr.doubled_wedge(a, s3, tops[0], tops[1])
    assert hr.explicit_fixed_point_free_map(d[0]) is not None
    assert homology(d) == ((1, ()), (0, ()), (0, (2, 2)), (1, ()))


def test_row_of_balanced_s3_matches_evaluator():
    base = hr.base_o2()
    values, evidence = hr.row_of(base.order, base.declared, cross_check=True)
    assert evidence["evaluator"]
    assert values["fixed-point-property"] and values["rationally-acyclic"]
    assert not values["acyclic"] and not values["aspherical"]
    assert values["finite-fundamental-group"] and not values["abelian-fundamental-group"]


def test_scheme_decorations_keep_the_core():
    base = hr.base_o2()
    homology, core = hr.sparse_homology(base.order, (1 << len(base.order)) - 1)
    for term in hr.scheme_terms(base):
        order = hr.build(term)
        assert hr.sparse_homology(order, (1 << len(order)) - 1) == (homology, core)


WITNESSES = Path(__file__).resolve().parents[1] / "work" / "finite-poset-study" / "M3-witnesses.json"


@pytest.mark.skipif(not WITNESSES.exists(), reason="no M3 witness report")
def test_small_witnesses_rebuild():
    report = json.loads(WITNESSES.read_text())
    bases = {b.name: b for name, group in hr.all_bases().items() if name in ("other", "x7", "fpp")
             for b in group()}
    small = [w for w in report["witnesses"] if w["n"] <= 140 and w["base"] in bases][:4]
    for w in small:
        order = hr.build(w["recipe"])
        assert len(order) == w["n"]
        base = bases[w["base"]]
        hr.base_row(base)
        core = hr.sparse_homology(base.order, FULL(base.order))[1]
        values, _ = hr.row_of(order, base.declared, core_fpp=(core, base.core_fpp)
                              if base.core_fpp is not None else None)
        assert hr.row_string(values) == w["row"]
        assert set(values) == set(PROPERTIES)

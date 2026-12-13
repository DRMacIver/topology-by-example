"""Checks of the symmetric constructions of tools/finite_t0_symmetric_witnesses.py."""

import importlib
from pathlib import Path

import pytest


@pytest.fixture(scope="module")
def sw():
    path = str(Path(__file__).parents[1] / "tools")
    with pytest.MonkeyPatch.context() as patch:
        patch.syspath_prepend(path)
        yield importlib.import_module("finite_t0_symmetric_witnesses")


def is_poset(order):
    n = len(order)
    for j, row in enumerate(order):
        if not row >> j & 1:
            return False
        for i in range(n):
            if row >> i & 1 and i != j and order[i] >> j & 1:
                return False  # antisymmetry
            if row >> i & 1 and order[i] & ~row:
                return False  # transitivity
    return True


def is_automorphism(order, g):
    return all((order[y] >> x & 1) == (order[g[y]] >> g[x] & 1)
               for x in range(len(order)) for y in range(len(order)))


def test_crown_is_a_circle_with_a_free_rotation(sw):
    for n in (2, 3, 5):
        order = sw.crown(n)
        assert is_poset(order)
        rotation = [(i + 1) % n for i in range(n)] + [n + (i + 1) % n for i in range(n)]
        assert is_automorphism(order, rotation)
        row = sw.full_row({"op": "crown", "n": n})
        assert row["components"] == [{"homology": [[1, []], [1, []]], "pi1": "Z", "aspherical": True}]
        assert row["values"]["homeomorphism-fixed-point-property"] is False


@pytest.mark.parametrize("name", ["klein", "z2"])
def test_double_covers(sw, name):
    order = sw.sym_build({"op": "double-cover", "name": name})
    assert is_poset(order)
    deck = [x ^ 1 for x in range(len(order))]
    assert is_automorphism(order, deck) and all(deck[x] != x for x in range(len(order)))
    row = sw.full_row({"op": "double-cover", "name": name})
    assert not row["undecided"] and row["values"]["connected"]
    expected = {"klein": [[1, []], [1, [2]]], "z2": [[1, []], [0, [2]], [3, []]]}[name]
    assert row["components"][0]["homology"] == expected


def test_cocycle_condition(sw):
    from finite_poset_constructions import presentation_complex
    generators, relators, values = sw.COVERS["klein"][:3]
    base = presentation_complex(generators, relators)
    first = sum(4 * len(r) for r in relators)
    loops = [([(first, first + 2 + 3 * i), (first + 1 + 3 * i, first + 2 + 3 * i),
               (first + 1 + 3 * i, first + 3 + 3 * i), (first, first + 3 + 3 * i)], values[i])
             for i in range(generators)]
    phi = sw._cocycle(base, loops)
    for z, row in enumerate(base):
        for y in range(len(base)):
            if y != z and row >> y & 1:
                for x in range(len(base)):
                    if x != y and base[y] >> x & 1:
                        assert phi[x, y] ^ phi[y, z] ^ phi[x, z] == 0
    for edges, value in loops:
        assert sum(phi[e] for e in edges) % 2 == value


def test_attach_keeps_dimension_one_and_the_symmetry(sw):
    term = sw.attach_term("S3", [(0, sw.PIECE_ATOMS["M"])])
    assert all(a["mode"] == "min" for a in term["attach"])
    order = sw.sym_build(term)
    assert is_poset(order) and len(order) == 8 + 2 * (15 - 1)
    row = sw.full_row(term)  # raises if the transfer rules disagree with the evaluator
    v = row["values"]
    assert v["dim-at-most-one"] and v["simply-connected"] and v["euler-characteristic-zero"]
    assert not v["homeomorphism-fixed-point-property"] and not v["fixed-point-property"]
    assert not v["torsion-free-homology"]


def test_attach_rejects_non_extremal_points(sw):
    hub = sw.sym_build(sw.S2_T)
    middle = next(x for x in range(len(hub)) if not sw.is_minimal(hub, x) and not sw.is_maximal(hub, x))
    with pytest.raises(ValueError):
        sw.attach_orders(hub, [(middle, sw.sym_build("circle-4"), 0, "min")])


def test_union_key_matches_the_rules(sw):
    models = sw.union_models(sw.connected_models(max_points=40), wanted=set(), max_points=40)
    assert models == []  # nothing wanted, nothing returned
    m = sw.Model("pair", {"op": "disjoint-union", "of": [sw.S3_T, sw.S3_T]})
    key = dict(zip(sw.CORE_INVARIANT, m.key()))
    assert not key["connected"] and key["euler-characteristic-zero"] and not key["h-space"]


def test_search_finds_a_symmetric_decoration(sw):
    import random

    import finite_poset_decorate as fd
    term = sw.attach_term("C4", [(0, sw.PIECE_ATOMS["RP2"])])
    row = sw.full_row(term)
    target = dict(row["values"])
    target["semiregular"] = True
    state = sw.make_state("C4[RP2]", term)
    search = sw.SymmetricSearch({fd.vector_of(target)}, random.Random(0), seconds=30)
    search.run([state])
    assert search.done()
    witness = sw.verify(search.found[fd.vector_of(target)], target)
    assert witness is not None and witness["values"] == target

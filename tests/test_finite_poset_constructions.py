"""Check the explicit finite-space constructions against the gaps they witness."""

import importlib
from itertools import combinations
from pathlib import Path

import pytest


@pytest.fixture(scope="module")
def constructions():
    tools = str(Path(__file__).parents[1] / "tools")
    with pytest.MonkeyPatch.context() as patch:
        patch.syspath_prepend(tools)
        yield importlib.import_module("finite_poset_constructions")


@pytest.fixture(scope="module")
def report(constructions):
    return {w["name"]: w for w in constructions.witnesses()}


EXPECTED = {
    "circle-model": (14, [1]),
    "decorated-suspension": (54, [2, 3, 4, 5, 6]),
    "doubled-rooted-tree": (28, [8, 9, 15, 17]),
    "doubled-suspension": (108, [10]),
    "distinct-suspensions": (114, [11, 12, 13]),
    "doubled-rooted-tree-and-doubled-bicycle": (62, [18]),
    "tripled-suspension-and-tripled-bicycle": (213, [19]),
    "symmetric-suspension-and-bicycle": (70, [20]),
}


def test_witnessed_gaps(constructions, report):
    assert {name: (w["n"], w["gaps"]) for name, w in report.items()} == EXPECTED
    settled = {i for w in report.values() for i in w["gaps"]}
    assert set(range(1, 21)) - settled == {7, 14, 16}
    for w in report.values():
        assert all(w["values"][p] is not None for p in constructions.PROJECTED)


def test_circle_model_directly(constructions):
    """Euler characteristic by chain counting and the fixed-point property by SAT."""
    from pysat.solvers import Solver

    order = constructions.circle_model()
    n = len(order)
    below = [set(constructions.bits(row)) for row in order]
    # Alternating count of nonempty chains, by their largest element.
    signed = {}
    for x in sorted(range(n), key=lambda x: len(below[x])):
        signed[x] = 1 - sum(signed[y] for y in below[x] - {x})
    assert sum(signed.values()) == 0
    # No order-preserving map without a fixed point.
    var = lambda x, y: x * n + y + 1
    with Solver() as sat:
        for x in range(n):
            sat.add_clause([var(x, y) for y in range(n) if y != x])
            sat.add_clause([-var(x, x)])
            for a, b in combinations(range(n), 2):
                sat.add_clause([-var(x, a), -var(x, b)])
            for w in below[x] - {x}:
                for y in range(n):
                    sat.add_clause([-var(w, y)] + [var(x, z) for z in range(n) if y in below[z]])
        assert not sat.solve()


def test_suspension_pieces_are_rigid_and_distinct(constructions):
    first, second = constructions.rigid_projective_planes()
    assert len(first) == 16 and len(second) == 18
    for facets in (first, second):
        assert constructions.is_rigid(constructions.reverse_inclusion(constructions.face_masks(facets)))
    rigid = constructions.decorated_suspension(first, marked=True)
    other = constructions.decorated_suspension(second, marked=True)
    assert constructions.is_rigid(constructions.disjoint(rigid, other))
    assert not constructions.is_rigid(constructions.decorated_suspension(first, marked=False))

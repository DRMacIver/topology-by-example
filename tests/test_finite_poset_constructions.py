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


# name: (points, first-round gaps, gaps of the 17-gap diagnosis)
EXPECTED = {
    "circle-model": (14, [1], []),
    "decorated-suspension": (54, [2, 3, 4, 5, 6], []),
    "doubled-rooted-tree": (28, [8, 9, 15, 17], []),
    "doubled-suspension": (108, [10], []),
    "distinct-suspensions": (114, [11, 12, 13], []),
    "doubled-rooted-tree-and-doubled-bicycle": (62, [18], []),
    "tripled-suspension-and-tripled-bicycle": (213, [19], []),
    "symmetric-suspension-and-bicycle": (70, [20], []),
    "circle-model-plus-beat-point": (15, [1], [2]),
    "circle-model-plus-three-twins": (17, [1], [4]),
    "projective-plane-faces-plus-beat-point": (32, [3], [5, 11]),
    "projective-plane-faces-plus-two-beat-points": (33, [3, 5], [5, 7]),
    "dimension-one-search-plus-beat-point": (34, [2], [6, 10]),
    "dimension-one-search-plus-other-beat-point": (34, [2, 4], [6, 8]),
    "sweep-242-plus-beat-point": (15, [12], [15]),
    "decorated-suspension-plus-beat-point": (55, [2, 3, 6], [10, 11, 12]),
    "distinct-suspensions-plus-beat-point": (115, [11], [17]),
    "doubled-rigid-projective-plane": (98, [10], [13]),
    "distinct-rigid-projective-planes": (104, [13], [16]),
    "doubled-rigid-projective-plane-plus-point": (100, [10], [13, 14]),
    "doubled-decorated-suspension-plus-point": (110, [10], [14]),
    "circle-model-semiregular": (20, [1, 3], [3, 5, 11]),
    "circle-model-plus-beat-point-semiregular": (21, [1, 3, 5], [2, 3, 5, 7]),
    "circle-model-plus-three-twins-semiregular": (23, [1], [3, 4]),
    "dimension-one-search-semiregular": (35, [6], [9, 12]),
    "double-suspension-of-circle-model": (18, [1, 2], [1, 6, 10]),
    "double-suspension-of-circle-model-with-twins": (21, [1], [1, 4]),
    "rigid-double-suspension-of-circle-model": (20, [1, 2, 4], [1, 2, 6, 8]),
    "double-suspension-of-circle-model-semiregular": (32, [1, 2, 3, 6], [1, 3, 10, 11, 12]),
    "double-suspension-of-circle-model-with-twins-semiregular": (35, [1, 6], [1, 3, 4, 9, 12]),
    "rigid-double-suspension-of-circle-model-semiregular": (30, [1, 2, 3, 4, 5, 6], [1, 2, 3]),
}


def test_witnessed_gaps(constructions, report):
    assert {name: (w["n"], w["gaps"], w["diagnosis_gaps"]) for name, w in report.items()} == EXPECTED
    settled = {i for w in report.values() for i in w["gaps"]}
    assert set(range(1, 21)) - settled == {7, 14, 16}
    diagnosed = {i for w in report.values() for i in w["diagnosis_gaps"]}
    assert diagnosed == set(range(1, len(constructions.DIAGNOSIS_GAPS) + 1))
    for w in report.values():
        assert all(w["values"][p] is not None for p in constructions.PROJECTED)
    # Every construction has its own projection.
    projections = {tuple(w["values"][p] for p in constructions.PROJECTED) for w in report.values()}
    assert len(projections) == len(report)


def test_labels_are_linear_extensions(constructions):
    """The order complex of the evaluator assumes labels along a linear extension."""
    for name, order in constructions.constructions().items():
        assert constructions.is_linear_extension(order), name


def test_stored_bases(constructions):
    sizes = {name: len(constructions.stored_base(name)) for name in constructions.stored_bases()}
    assert sizes == {"z3-trial-dimension-one": 33, "z3-sweep-242": 14}
    for entry in constructions.stored_bases().values():
        assert entry["provenance"]


def test_manifest_recipes_rebuild(constructions, report):
    import json

    document = json.loads(json.dumps(constructions.manifest(list(report.values()))))
    assert [c["name"] for c in document["constructions"]] == list(EXPECTED)
    for entry in document["constructions"]:
        for recipe in (entry["recipe"], entry["expanded_recipe"]):
            order = constructions.build(recipe)
            assert constructions.covers(order) == report[entry["name"]]["covers"]
        assert entry["diagnosis_gaps"] == EXPECTED[entry["name"]][2]


def _euler(constructions, order):
    """Alternating count of nonempty chains, by their largest element."""
    below = [set(constructions.bits(row)) for row in order]
    signed = {}
    for x in sorted(range(len(order)), key=lambda x: len(below[x])):
        signed[x] = 1 - sum(signed[y] for y in below[x] - {x})
    return sum(signed.values())


def _has_fixed_point_property(constructions, order):
    """No order-preserving self-map without a fixed point, by SAT."""
    from pysat.solvers import Solver

    n = len(order)
    below = [set(constructions.bits(row)) for row in order]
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
        return not sat.solve()


def _minima_below(constructions, order):
    minimal = {x for x, row in enumerate(order) if row == 1 << x}
    return [len(minimal & set(constructions.bits(row))) for row in order]


def test_suspension(constructions):
    """S(V) has dim <= 1 and Euler characteristic 2 - chi(V); S(S(C)) keeps the FPP."""
    circle = constructions.circle_model()
    once = constructions.suspension(circle)
    twice = constructions.suspension(once)
    assert _euler(constructions, once) == 2 - _euler(constructions, circle) == 2
    assert _euler(constructions, twice) == 0
    assert max(_minima_below(constructions, once)) <= 2
    assert max(_minima_below(constructions, twice)) <= 2
    assert _has_fixed_point_property(constructions, twice)


def test_beat_and_maximal_points_keep_the_core(constructions):
    from finite_poset_search import beat_core, upper_sets

    def core_size(order):
        return beat_core((1 << len(order)) - 1, order, upper_sets(order)).bit_count()

    circle = constructions.circle_model()
    for order in (constructions.add_beat_points(circle, 0, copies=3),
                  constructions.semiregularise(circle),
                  constructions.add_maximal_points(circle, [4, 5])):
        assert constructions.is_linear_extension(order)
        assert core_size(order) == 14
        assert max(_minima_below(constructions, order)) == max(_minima_below(constructions, circle))
    regular = constructions.semiregularise(constructions.suspension(circle))
    assert constructions.evaluate(regular)["semiregular"]
    assert max(_minima_below(constructions, regular)) <= 2


def test_circle_model_directly(constructions):
    """Euler characteristic by chain counting and the fixed-point property by SAT."""
    order = constructions.circle_model()
    assert _euler(constructions, order) == 0
    assert _has_fixed_point_property(constructions, order)


def test_suspension_pieces_are_rigid_and_distinct(constructions):
    first, second = constructions.rigid_projective_planes()
    assert len(first) == 16 and len(second) == 18
    for facets in (first, second):
        assert constructions.is_rigid(constructions.reverse_inclusion(constructions.face_masks(facets)))
    rigid = constructions.decorated_suspension(first, marked=True)
    other = constructions.decorated_suspension(second, marked=True)
    assert constructions.is_rigid(constructions.disjoint(rigid, other))
    assert not constructions.is_rigid(constructions.decorated_suspension(first, marked=False))


def test_full_rows_of_the_constructions(constructions, report):
    """Every derived coordinate agrees with the evaluator, and none is undecided."""
    for name, w in report.items():
        assert w["undecided"] == [], name
        assert all(w["source"][p] == "computed+derived" for p in constructions.DERIVED), name
    assert report["double-suspension-of-circle-model"]["homotopy"][0]["homology"] == [
        [1, []], [0, []], [0, []], [1, []]]
    assert not report["double-suspension-of-circle-model"]["values"]["aspherical"]


def test_presentation_complexes_and_block_operators(constructions):
    c = constructions
    homology = lambda term: [comp.homology for comp in c.computed_components(c.build(term))]
    assert len(c.build(c._pres("z2"))) == 13
    assert homology(c._pres("z2")) == [((1, ()), (0, (2,)))]
    assert homology(c._pres("torus")) == [((1, ()), (2, ()), (1, ()))]
    assert homology(c._pres("klein-bottle")) == [((1, ()), (1, (2,)))]
    assert homology(c._pres("binary-icosahedral")) == [((1, ()),)]
    assert homology({"op": "wedge", "of": ["circle-4", "circle-4"]}) == [((1, ()), (2, ()))]
    assert homology({"op": "product", "of": ["circle-4", "circle-4"]}) == [((1, ()), (2, ()), (1, ()))]
    assert homology({"op": "product", "of": ["circle-4", c._pres("z2")]}) == [
        ((1, ()), (1, (2,)), (0, (2,)))]
    # The evaluator leaves the torus's π₁ coordinates open; the declared type fills them.
    torus = c.full_row(c._pres("torus"))
    assert torus["source"]["abelian-fundamental-group"] == "derived"
    assert torus["values"]["abelian-fundamental-group"] and torus["values"]["aspherical"]
    icosahedral = c.full_row(c._pres("binary-icosahedral"))
    assert icosahedral["values"]["acyclic"] and not icosahedral["values"]["simply-connected"]
    assert not icosahedral["values"]["abelian-fundamental-group"]


def test_suspension_of_a_disconnected_space(constructions):
    c = constructions
    term = c._susp(c._union("circle-4", "circle-4"))
    row = c.full_row(term)  # raises if the rules contradict the evaluator
    [component] = row["components"]
    assert component["pi1"] == "Z" and component["homology"] == [[1, []], [1, []], [2, []]]
    assert row["values"]["abelian-fundamental-group"] and not row["values"]["aspherical"]


def test_sat_fixed_point_free_map(constructions):
    from finite_poset_search import fixed_point_free_map, posets_by_size

    for layer in posets_by_size(6):
        for order in layer:
            up = constructions.upper_sets(order)
            assert constructions.sat_fixed_point_free_map(order, up) == fixed_point_free_map(order, up)


def test_dual_and_term_pool(constructions):
    c = constructions
    row = c.full_row({"op": "dual", "of": c._pres("torus")})
    assert row["undecided"] == [] and row["values"]["aspherical"]
    assert "dual" in row["rules"]
    names = [label for label, _ in c.term_pool(1, 2)]
    assert len(names) == len(set(names))
    witnesses = [{"name": "a", "n": 4, "recipe": "circle-4",
                  "values": {**{p: False for p in c.PROPERTIES}, "connected": True},
                  "homotopy": [{"homology": [[1, []], [1, []]]}]},
                 {"name": "b", "n": 14, "recipe": "circle-model",
                  "values": {**{p: False for p in c.PROPERTIES}, "connected": True},
                  "homotopy": [{"homology": [[1, []], [1, []]]}]}]
    assert c.union_representatives(witnesses) == {"a": "circle-4"}
    unions = dict(c.union_terms({"a": "circle-4"}, decorations=("plain",)))
    assert set(unions) == {"a+a/plain", "point+a+a/plain"}

"""Regression checks for the finite T₀ mechanical search."""

from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

_SPEC = spec_from_file_location(
    "finite_poset_search", Path(__file__).parents[1] / "tools" / "finite_poset_search.py"
)
search = module_from_spec(_SPEC)
_SPEC.loader.exec_module(search)


def test_unlabelled_enumeration_and_witness_minimality():
    result = search.run(5)
    assert [layer["posets"] for layer in result["sizes"]] == [1, 1, 2, 5, 16, 63]
    assert [layer["new_signatures"] for layer in result["sizes"]] == [1, 1, 2, 5, 15, 26]
    assert len(result["properties"]) == 32
    for witness in result["witnesses"]:
        lower = [1 << i for i in range(witness["n"])]
        for a, b in witness["covers"]:
            lower[b] |= lower[a]
        assert witness["values"] == search.evaluate(tuple(lower))


def test_circle_and_sphere_posets():
    circle = search.evaluate((1, 2, 7, 11))
    assert circle["connected"] and circle["aspherical"]
    assert circle["abelian-fundamental-group"] and circle["torsion-free-fundamental-group"]
    assert not circle["finite-fundamental-group"]
    assert not circle["trivial-first-homology"] and circle["euler-characteristic-zero"]
    assert not circle["fixed-point-property"]

    sphere = search.evaluate((1, 2, 7, 11, 31, 47))
    assert sphere["simply-connected"] and sphere["trivial-first-homology"]
    assert not sphere["aspherical"] and not sphere["rationally-acyclic"]
    assert not sphere["euler-characteristic-zero"]


def test_projective_plane_face_poset_detects_torsion():
    # The six-vertex triangulation of the real projective plane.
    facets = [
        (0, 1, 2), (0, 1, 3), (0, 2, 4), (0, 3, 5), (0, 4, 5),
        (1, 2, 5), (1, 3, 4), (1, 4, 5), (2, 3, 4), (2, 3, 5),
    ]
    faces = sorted({
        mask for facet in facets for mask in range(1, 64)
        if all(i in facet for i in search.bits(mask))
    })
    down = tuple(
        sum(1 << i for i, vertex in enumerate(faces) if vertex & face == vertex)
        for face in faces
    )
    betti, torsion, simply_connected, aspherical, abelian, finite, torsion_free = (
        search.component_invariants((1 << len(down)) - 1, down)
    )
    assert betti == [1, 0, 0] and torsion == [False, True, False]
    assert not simply_connected and not aspherical
    assert abelian and finite and not torsion_free


def test_automorphisms_and_biconnectedness_match_direct_checks():
    from itertools import permutations

    for n, layer in enumerate(search.posets_by_size(5)):
        whole = (1 << n) - 1
        for order in layer:
            up = search.upper_sets(order)
            expected = {
                p for p in permutations(range(n))
                if all(sum(1 << p[i] for i in search.bits(order[j])) == order[p[j]]
                       for j in range(n))
            }
            assert set(search.automorphisms(order, up)) == expected
            assert set(search.automorphisms(order, up, fixed_point_free=True)) == {
                p for p in expected if all(i != j for i, j in enumerate(p))
            }
            adjacency = tuple(lo | hi for lo, hi in zip(order, up, strict=True))
            reducible = any(
                side.bit_count() >= 2 and (whole ^ side).bit_count() >= 2
                and next(search.connected_components(adjacency, side)) == side
                and next(search.connected_components(adjacency, whole ^ side)) == whole ^ side
                for side in range(1, whole, 2)
            )
            assert search.evaluate(order)["biconnected"] == (
                len(list(search.connected_components(adjacency, whole))) <= 1 and not reducible
            )


def test_fixed_point_free_map_matches_exhaustive_search():
    from itertools import product

    for n, layer in enumerate(search.posets_by_size(5)):
        for order in layer:
            relations = [(i, j) for j, row in enumerate(order) for i in search.bits(row) if i != j]

            def monotone(image):
                return all(order[image[j]] & (1 << image[i]) for i, j in relations)

            expected = any(monotone(image) for image in product(*(
                [j for j in range(n) if j != i] for i in range(n)
            )))
            answer = search.find_fixed_point_free_map(order, search.upper_sets(order))
            assert (answer is not None) == expected, order
            if answer is not None:
                assert all(i != j for i, j in enumerate(answer))
                assert monotone(answer)

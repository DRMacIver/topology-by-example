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

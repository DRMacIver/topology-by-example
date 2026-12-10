"""Explicit finite T₀ constructions for gaps the solver-guided search left open.

Each construction is a finite poset (open sets are upper sets) built from a
simplicial complex, a finite model of the circle, or disjoint unions of these.
The script evaluates every construction with the finite-space evaluator of
`finite_poset_search.py` and reports which of the twenty minimal gaps recorded
in `notes/finite-spaces-study/z3-search.md` it witnesses. With `--frontier` and
`--known` it also recomputes the projected coverage over the 23 coordinates the
solver handles. The results are computed witnesses; no Lean certificate has
been produced for them.

Building blocks:

* `circle_model`: the core of a double non-Hausdorff mapping cylinder of maps
  of degree one and two from an eight-point model of the circle to two
  four-point models; it has 14 points. Barmak (arXiv:1307.1722, Lemma 10 and
  Figure 2) gives a 14-point finite model of the circle with the fixed-point
  property from mapping cylinders of such maps, after G. Kun. Isomorphism with
  his figure has not been checked.
* `decorated_suspension`: a triangulation K, made rigid by stellar subdivision
  of facets of the six-vertex projective plane, ordered by reverse inclusion,
  with two new points below every face (a non-Hausdorff suspension, weakly
  equivalent to the suspension of K) and a few beat points that break symmetry.
* `rooted_tree`: the reverse face poset of a tree with arms of lengths 1, 2
  and 3, with one extra point below every face; it has a minimum, so it is
  contractible.
* `bicycle`: the reverse face poset of a graph whose realization is a wedge of
  two circles with two pendant edges; its Euler characteristic is -1.
* `face_poset`: a simplicial complex ordered by inclusion (vertices minimal).
* Two posets found by search, read from `tools/data/finite_poset_bases.json`
  (`stored_base`), which records the provenance of each.

Operators:

* `add_beat_points`: new twin points x, each with strict lower set the principal
  lower set of a chosen point y, lying below the upper closure of chosen points
  above y. Each is a down beat point, so the beat-point core is unchanged.
* `add_maximal_points`: one new maximal point directly above each chosen point.
  Above every non-maximal point this makes the poset semiregular and keeps the
  core (`semiregularise`).
* `suspension`: the non-Hausdorff suspension, two new incomparable points below
  everything.
* `disjoint`: the disjoint union.

Every construction is given by a recipe, a term over these bases and operators
(`RECIPES`), and every one is labelled along a linear extension, as the order
complex of `finite_poset_search.py` assumes. `--manifest` writes the recipes
with their evaluated coordinates and the gaps they settle.
"""

from __future__ import annotations

import argparse
from collections.abc import Iterable, Sequence
from functools import cache
from itertools import chain, combinations
import json
from pathlib import Path
import sys

from finite_poset_search import (
    Order, automorphisms, beat_core, bits, covers, evaluate, upper_sets,
)

# The 23 coordinates handled by the solver-guided search.
PROJECTED = (
    "discrete", "indiscrete", "empty", "size-one", "almost-discrete",
    "uniquely-homogeneous", "rigid", "abelian-homeomorphism-group", "normal",
    "completely-normal", "semiregular", "extremally-disconnected", "dim-at-most-one",
    "connected", "hereditarily-connected", "hyperconnected", "ultraconnected",
    "biconnected", "has-dispersion-point", "fixed-point-property",
    "homeomorphism-fixed-point-property", "h-space", "euler-characteristic-zero",
)

# The minimal gaps left by the symmetry-ordering trials, numbered from one.
GAPS = (
    ("fixed-point-property", "euler-characteristic-zero"),
    ("abelian-homeomorphism-group", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("abelian-homeomorphism-group", "semiregular", "fixed-point-property", "~h-space"),
    ("rigid", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("rigid", "semiregular", "fixed-point-property", "~h-space"),
    ("semiregular", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("abelian-homeomorphism-group", "completely-normal", "semiregular",
     "~extremally-disconnected", "~homeomorphism-fixed-point-property"),
    ("abelian-homeomorphism-group", "normal", "semiregular", "~extremally-disconnected",
     "~homeomorphism-fixed-point-property"),
    ("abelian-homeomorphism-group", "normal", "~completely-normal", "semiregular",
     "~homeomorphism-fixed-point-property"),
    ("abelian-homeomorphism-group", "~connected", "~homeomorphism-fixed-point-property",
     "~h-space", "~euler-characteristic-zero"),
    ("rigid", "dim-at-most-one", "~connected", "~h-space", "~euler-characteristic-zero"),
    ("rigid", "semiregular", "dim-at-most-one", "~connected", "~h-space"),
    ("rigid", "semiregular", "~connected", "~h-space", "~euler-characteristic-zero"),
    ("~discrete", "abelian-homeomorphism-group", "completely-normal", "semiregular",
     "~homeomorphism-fixed-point-property"),
    ("~discrete", "abelian-homeomorphism-group", "normal", "semiregular",
     "~homeomorphism-fixed-point-property"),
    ("~uniquely-homogeneous", "abelian-homeomorphism-group", "completely-normal",
     "semiregular", "~homeomorphism-fixed-point-property"),
    ("~uniquely-homogeneous", "abelian-homeomorphism-group", "normal", "semiregular",
     "~homeomorphism-fixed-point-property"),
    ("abelian-homeomorphism-group", "semiregular", "~dim-at-most-one",
     "~homeomorphism-fixed-point-property", "h-space", "euler-characteristic-zero"),
    ("~abelian-homeomorphism-group", "semiregular", "~dim-at-most-one", "~connected",
     "~homeomorphism-fixed-point-property", "~h-space", "euler-characteristic-zero"),
    ("~rigid", "abelian-homeomorphism-group", "semiregular", "~dim-at-most-one",
     "~connected", "homeomorphism-fixed-point-property", "~h-space",
     "euler-characteristic-zero"),
)

# The 17 minimal gaps of notes/finite-spaces-study/gap-diagnosis.md, left once the
# eight constructions of the first round were added, numbered from one.
DIAGNOSIS_GAPS = (
    ("dim-at-most-one", "fixed-point-property", "euler-characteristic-zero"),
    ("rigid", "fixed-point-property", "euler-characteristic-zero"),
    ("semiregular", "fixed-point-property", "euler-characteristic-zero"),
    ("~abelian-homeomorphism-group", "fixed-point-property", "euler-characteristic-zero"),
    ("abelian-homeomorphism-group", "semiregular", "~dim-at-most-one", "fixed-point-property", "~h-space"),
    ("abelian-homeomorphism-group", "~semiregular", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("rigid", "semiregular", "~dim-at-most-one", "fixed-point-property", "~h-space"),
    ("rigid", "~semiregular", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("~abelian-homeomorphism-group", "semiregular", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("~rigid", "abelian-homeomorphism-group", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("~rigid", "abelian-homeomorphism-group", "semiregular", "fixed-point-property", "~h-space"),
    ("~rigid", "semiregular", "dim-at-most-one", "fixed-point-property", "~h-space"),
    ("abelian-homeomorphism-group", "~dim-at-most-one", "~connected",
     "~homeomorphism-fixed-point-property", "~h-space", "~euler-characteristic-zero"),
    ("abelian-homeomorphism-group", "~semiregular", "~connected",
     "~homeomorphism-fixed-point-property", "~h-space", "~euler-characteristic-zero"),
    ("rigid", "semiregular", "dim-at-most-one", "~connected", "~h-space", "euler-characteristic-zero"),
    ("rigid", "semiregular", "~dim-at-most-one", "~connected", "~h-space", "~euler-characteristic-zero"),
    ("rigid", "~semiregular", "dim-at-most-one", "~connected", "~h-space", "~euler-characteristic-zero"),
)

BASES = Path(__file__).parent / "data" / "finite_poset_bases.json"

PROJECTIVE_PLANE = ((0, 1, 2), (0, 1, 3), (0, 2, 4), (0, 3, 5), (0, 4, 5),
                    (1, 2, 5), (1, 3, 4), (1, 4, 5), (2, 3, 4), (2, 3, 5))
TREE = ((0, 1), (0, 2), (2, 3), (0, 4), (4, 5), (5, 6))
BICYCLE = ((0, 1), (1, 2), (0, 2), (0, 3), (3, 4), (4, 5), (0, 5), (1, 6), (3, 7))

Facets = list[tuple[int, ...]]


def face_masks(facets: Iterable[Sequence[int]]) -> set[int]:
    """Every nonempty face of the complex, as a bit set of vertices."""
    return {sum(1 << v for v in face) for facet in facets
            for k in range(1, len(facet) + 1) for face in combinations(facet, k)}


def reverse_inclusion(masks: Iterable[int]) -> Order:
    """Order sets by reverse inclusion: larger sets are lower, so facets are closed points."""
    sets = sorted(masks, reverse=True)  # a superset has a larger mask, hence a linear extension
    return tuple(sum(1 << i for i, x in enumerate(sets[:j + 1]) if x & y == y)
                 for j, y in enumerate(sets))


def is_rigid(order: Order) -> bool:
    identity = tuple(range(len(order)))
    return all(g == identity for g in automorphisms(order, upper_sets(order)))


def subdivide(facets: Facets, facet: tuple[int, ...]) -> Facets:
    """Stellar subdivision of a facet at a new vertex."""
    v = max(chain.from_iterable(facets)) + 1
    return sorted([f for f in facets if f != facet] + [(*edge, v) for edge in combinations(facet, 2)])


def rigid_subdivision(facets: Facets, depth: int) -> tuple[Facets, tuple] | None:
    """Depth-first search for subdivisions making the reverse face poset rigid."""
    if is_rigid(reverse_inclusion(face_masks(facets))):
        return facets, ()
    if depth:
        for facet in facets:
            found = rigid_subdivision(subdivide(facets, facet), depth - 1)
            if found:
                return found[0], (facet, *found[1])
    return None


def rigid_projective_planes() -> tuple[Facets, Facets]:
    """Two nonisomorphic rigid triangulations of the projective plane."""
    first = next(found[0] for depth in range(6)
                 if (found := rigid_subdivision(list(PROJECTIVE_PLANE), depth)))
    second = next(facets for facet in first
                  if is_rigid(reverse_inclusion(face_masks(facets := subdivide(first, facet)))))
    return first, second


def decorated_suspension(facets: Facets, *, marked: bool) -> Order:
    """Two points below the whole complex, each with a beat point above it.

    With vertex set V and new vertices u, w, add V∪{u}, V∪{w}, {u} and {w}.
    Under reverse inclusion V∪{u} and V∪{w} lie below every face of the
    complex, and {u}, {w} are beat points. Marking adds {u, r} for the last
    vertex r, which distinguishes the two suspension points.
    """
    base = face_masks(facets)
    r = 1 << (max(m.bit_length() for m in base) - 1)
    u, w = 2 * r, 4 * r
    vertices = 2 * r - 1
    extra = {vertices | u, vertices | w, u, w}
    if marked:
        extra.add(u | r)
    return reverse_inclusion(base | extra)


def rooted_tree() -> Order:
    """The reverse face poset of the tree with an extra least point."""
    return reverse_inclusion(face_masks(TREE) | {(1 << 7) - 1})


def bicycle() -> Order:
    return reverse_inclusion(face_masks(BICYCLE))


def disjoint(*orders: Order) -> Order:
    out: list[int] = []
    for order in orders:
        offset = len(out)
        out.extend(row << offset for row in order)
    return tuple(out)


def circle_model() -> Order:
    """The core of a double mapping cylinder of degree one and two circle maps.

    Points 0-3 are the vertices and 4-7 the edges of the eight-point circle.
    Each target has two vertices (0, 1) and two edges (2, 3) above both. A
    source point x lies below a target point y when its image is at most y.
    """
    once = (0, 0, 1, 1, 0, 2, 1, 3)
    twice = (0, 1, 0, 1, 2, 3, 2, 3)
    lower = [1 << i for i in range(16)]
    for i in range(4):
        lower[4 + i] |= (1 << i) | (1 << ((i + 1) % 4))
    for offset, images in ((8, once), (12, twice)):
        for v in (2, 3):
            lower[offset + v] |= (1 << offset) | (1 << (offset + 1))
        for i, j in enumerate(images):
            lower[offset + j] |= 1 << i
    for j in range(16):  # the labels form a linear extension, so one pass closes transitively
        for i in bits(lower[j] ^ (1 << j)):
            lower[j] |= lower[i]
    order = tuple(lower)
    remaining = list(bits(beat_core((1 << 16) - 1, order, upper_sets(order))))
    return tuple(sum(1 << i for i, x in enumerate(remaining) if order[y] >> x & 1)
                 for y in remaining)


def is_linear_extension(order: Order) -> bool:
    """Whether every point lies above only points with smaller labels."""
    return all(row >> (j + 1) == 0 for j, row in enumerate(order))


def relabel(lower: Sequence[int]) -> Order:
    """Relabel an order by the sizes of principal lower sets (stable), a linear extension."""
    perm = sorted(range(len(lower)), key=lambda i: lower[i].bit_count())
    new = {old: k for k, old in enumerate(perm)}
    return tuple(sum(1 << new[i] for i in bits(lower[old])) for old in perm)


def from_covers(n: int, pairs: Iterable[Sequence[int]]) -> Order:
    """A poset from cover pairs (below, above) labelled along a linear extension."""
    lower = [1 << i for i in range(n)]
    for i, j in pairs:
        if not 0 <= i < j < n:
            raise ValueError("covers must respect a linear extension")
        lower[j] |= 1 << i
    for j in range(n):
        for i in bits(lower[j] ^ (1 << j)):
            lower[j] |= lower[i]
    return tuple(lower)


@cache
def stored_bases() -> dict:
    return json.loads(BASES.read_text(encoding="utf-8"))["bases"]


def stored_base(name: str) -> Order:
    entry = stored_bases()[name]
    return from_covers(entry["n"], entry["covers"])


def face_poset(facets: Iterable[Sequence[int]]) -> Order:
    """The faces of a complex ordered by inclusion, labelled by (size, vertex mask)."""
    faces = sorted(face_masks(facets), key=lambda f: (f.bit_count(), f))
    return tuple(sum(1 << i for i, other in enumerate(faces) if face & other == other)
                 for face in faces)


def add_beat_points(order: Order, beats: int, below: Iterable[int] = (), copies: int = 1) -> Order:
    """Add `copies` incomparable twins whose strict lower set is the lower set of `beats`.

    The new points also lie below every point above one of `below` (points
    strictly above `beats`). Each new point is a down beat point. The result is
    relabelled by `relabel`, as in the decoration probe of
    `finite_poset_gap_diagnosis.py`.
    """
    n = len(order)
    up = upper_sets(order)
    above = 0
    for z in below:
        if not (order[z] >> beats & 1) or z == beats:
            raise ValueError("beat points may only be attached below points above the one they beat")
        above |= up[z]
    lower = list(order) + [order[beats] | 1 << (n + k) for k in range(copies)]
    for z in bits(above):
        for k in range(copies):
            lower[z] |= lower[n + k]
    return relabel(lower)


def add_maximal_points(order: Order, points: Iterable[int]) -> Order:
    """One new maximal point directly above each of `points`, appended in order.

    Each new point is a down beat point. Appending keeps the labels a linear
    extension.
    """
    out = list(order)
    for x in points:
        out.append(order[x] | 1 << len(out))
    return tuple(out)


def non_maximal(order: Order) -> list[int]:
    return [x for x, row in enumerate(upper_sets(order)) if row & (row - 1)]


def semiregularise(order: Order) -> Order:
    """A new maximal point directly above every non-maximal point.

    The result is semiregular: with M(x) the maximal points above x, a finite
    T₀ space is semiregular exactly when M(x) ⊆ M(p) implies p ≤ x, and the new
    point above x is in M(p) only for p ≤ x. The new points dismantle, so the
    core is unchanged, and the minimal points below each point are unchanged.
    """
    return add_maximal_points(order, non_maximal(order))


def suspension(order: Order) -> Order:
    """The non-Hausdorff suspension: new incomparable minimal points 0 and 1 below all."""
    return (1, 2) + tuple(row << 2 | 3 for row in order)


# ---------------------------------------------------------------- recipes

@cache
def complexes() -> dict[str, Facets]:
    plane, other_plane = rigid_projective_planes()
    return {
        "projective-plane-6": list(PROJECTIVE_PLANE),
        "rigid-projective-plane": plane,
        "rigid-projective-plane-2": other_plane,
    }


def _build(term) -> Order:
    if isinstance(term, str):
        return _named(term)
    op = term["op"]
    if op == "stored":
        return stored_base(term["name"])
    if op == "face-poset":
        return face_poset(complexes()[term["complex"]])
    if op == "reverse-face-poset":
        return reverse_inclusion(face_masks(complexes()[term["complex"]]))
    if op == "decorated-suspension":
        return decorated_suspension(complexes()[term["complex"]], marked=term["marked"])
    if op == "disjoint-union":
        return disjoint(*map(_build, term["of"]))
    if op == "add-beat-points":
        return add_beat_points(_build(term["of"]), term["beats"], term.get("below", ()),
                               term.get("copies", 1))
    if op == "add-maximal-points":
        return add_maximal_points(_build(term["of"]), term["above"])
    if op == "suspension":
        return suspension(_build(term["of"]))
    if op == "semiregularise":
        return semiregularise(_build(term["of"]))
    raise ValueError(f"unknown operator {op}")


def _named(name: str) -> Order:
    if name == "circle-model":
        return circle_model()
    if name == "rooted-tree":
        return rooted_tree()
    if name == "bicycle":
        return bicycle()
    return build(RECIPES[name])


def build(term) -> Order:
    """Build a recipe term: a construction name or an operator applied to terms."""
    return _build_cached(json.dumps(term, sort_keys=True))


@cache
def _build_cached(key: str) -> Order:
    return _build(json.loads(key))


def expand(term):
    """Inline every construction name in a recipe term; atoms stay as names."""
    if isinstance(term, str):
        return expand(RECIPES[term]) if term in RECIPES else term
    return {key: [expand(t) for t in value] if key == "of" and isinstance(value, list)
            else expand(value) if key == "of" else value for key, value in term.items()}


def _beat(of, beats: int, below: Sequence[int] = (), copies: int = 1) -> dict:
    return {"op": "add-beat-points", "of": of, "beats": beats, "below": list(below), "copies": copies}


def _suspend2(of) -> dict:
    return {"op": "suspension", "of": {"op": "suspension", "of": of}}


def _union(*terms) -> dict:
    return {"op": "disjoint-union", "of": list(terms)}


_SUSPENSION = {"op": "decorated-suspension", "complex": "rigid-projective-plane", "marked": True}
_SUSPENSION_2 = {"op": "decorated-suspension", "complex": "rigid-projective-plane-2", "marked": True}
_SYMMETRIC = {"op": "decorated-suspension", "complex": "rigid-projective-plane", "marked": False}
_PLANE = {"op": "reverse-face-poset", "complex": "rigid-projective-plane"}
_PLANE_2 = {"op": "reverse-face-poset", "complex": "rigid-projective-plane-2"}
_PLANE_UP = {"op": "add-maximal-points", "of": _PLANE, "above": [6]}
_SUSPENSION_UP = {"op": "add-maximal-points", "of": _SUSPENSION, "above": [1]}
_FACES = {"op": "face-poset", "complex": "projective-plane-6"}
_DIM_ONE = {"op": "stored", "name": "z3-trial-dimension-one"}

# Name -> recipe. Names without a recipe ("circle-model", "rooted-tree",
# "bicycle") are atoms built by the functions of the same name.
RECIPES: dict[str, dict] = {
    # First round.
    "decorated-suspension": _SUSPENSION,
    "doubled-rooted-tree": _union("rooted-tree", "rooted-tree"),
    "doubled-suspension": _union(_SUSPENSION, _SUSPENSION),
    "distinct-suspensions": _union(_SUSPENSION, _SUSPENSION_2),
    "doubled-rooted-tree-and-doubled-bicycle": _union("rooted-tree", "rooted-tree", "bicycle", "bicycle"),
    "tripled-suspension-and-tripled-bicycle": _union(_SUSPENSION, _SUSPENSION, _SUSPENSION,
                                                     "bicycle", "bicycle", "bicycle"),
    "symmetric-suspension-and-bicycle": _union(_SYMMETRIC, "bicycle"),
    # Beat-point decorations found by the probe of finite_poset_gap_diagnosis.py.
    "circle-model-plus-beat-point": _beat("circle-model", 0),
    "circle-model-plus-three-twins": _beat("circle-model", 0, copies=3),
    "projective-plane-faces-plus-beat-point": _beat(_FACES, 0, [22, 23]),
    "projective-plane-faces-plus-two-beat-points": _beat(_beat(_FACES, 0, [22, 23]), 0, [7, 10]),
    "dimension-one-search-plus-beat-point": _beat(_DIM_ONE, 0, [23, 24]),
    "dimension-one-search-plus-other-beat-point": _beat(_DIM_ONE, 0, [8, 25]),
    "sweep-242-plus-beat-point": _beat({"op": "stored", "name": "z3-sweep-242"}, 3, [4, 10]),
    "decorated-suspension-plus-beat-point": _beat(_SUSPENSION, 0),
    "distinct-suspensions-plus-beat-point": _beat("distinct-suspensions", 0, [1]),
    # Disjoint unions of reverse face posets of rigid projective planes.
    "doubled-rigid-projective-plane": _union(_PLANE, _PLANE),
    "distinct-rigid-projective-planes": _union(_PLANE, _PLANE_2),
    "doubled-rigid-projective-plane-plus-point": _union(_PLANE_UP, _PLANE_UP),
    "doubled-decorated-suspension-plus-point": _union(_SUSPENSION_UP, _SUSPENSION_UP),
    # New maximal points above non-maximal points (a pruned semiregularisation).
    "circle-model-semiregular": {"op": "add-maximal-points", "of": "circle-model",
                                 "above": [4, 5, 6, 7, 10, 11]},
    "circle-model-plus-beat-point-semiregular": {
        "op": "add-maximal-points", "of": "circle-model-plus-beat-point", "above": [5, 6, 7, 8, 9, 10]},
    "circle-model-plus-three-twins-semiregular": {
        "op": "add-maximal-points", "of": "circle-model-plus-three-twins", "above": [7, 8, 9, 10, 11, 12]},
    "dimension-one-search-semiregular": {"op": "add-maximal-points", "of": _DIM_ONE, "above": [0, 1]},
    # Double non-Hausdorff suspensions, and decorations of them.
    "double-suspension-of-circle-model": _suspend2("circle-model"),
    "double-suspension-of-circle-model-with-twins": _suspend2("circle-model-plus-three-twins"),
    "rigid-double-suspension-of-circle-model": _beat(_suspend2("circle-model-plus-beat-point"), 0, [2]),
    "double-suspension-of-circle-model-semiregular": {"op": "semiregularise",
                                                      "of": "double-suspension-of-circle-model"},
    "double-suspension-of-circle-model-with-twins-semiregular": {
        "op": "semiregularise", "of": "double-suspension-of-circle-model-with-twins"},
    "rigid-double-suspension-of-circle-model-semiregular": {
        "op": "add-maximal-points", "of": "rigid-double-suspension-of-circle-model",
        "above": [1, 2, 3, 4, 10, 11, 12, 13, 14, 15]},
}

# The order in which `constructions` lists them (first round first).
NAMES = ("circle-model", *RECIPES)


def constructions() -> dict[str, Order]:
    return {name: _named(name) for name in NAMES}


def satisfies(literals: Iterable[str], values: dict[str, bool | None]) -> bool:
    return all(values[lit.removeprefix("~")] is (not lit.startswith("~")) for lit in literals)


def witnesses(gaps: Sequence[Sequence[str]] = GAPS) -> list[dict]:
    report = []
    for name, order in constructions().items():
        values = evaluate(order)
        report.append({
            "name": name, "n": len(order), "covers": covers(order), "values": values,
            "gaps": [i for i, gap in enumerate(gaps, 1) if satisfies(gap, values)],
            "diagnosis_gaps": [i for i, gap in enumerate(DIAGNOSIS_GAPS, 1) if satisfies(gap, values)],
        })
    return report


def manifest(found: Sequence[dict]) -> dict:
    """Recipes, projected values and settled gaps, for a later certification pass."""
    return {
        "properties": list(PROJECTED),
        "diagnosis_gaps": [list(gap) for gap in DIAGNOSIS_GAPS],
        "first_round_gaps": [list(gap) for gap in GAPS],
        "operators": {
            "stored": "a poset from tools/data/finite_poset_bases.json",
            "face-poset": "a simplicial complex ordered by inclusion",
            "reverse-face-poset": "a simplicial complex ordered by reverse inclusion",
            "decorated-suspension": "finite_poset_constructions.decorated_suspension",
            "disjoint-union": "disjoint union, components labelled in turn",
            "add-beat-points": "copies twins with strict lower set that of `beats`, below the upper "
                               "closure of `below`; relabelled",
            "add-maximal-points": "one new maximal point directly above each of `above`, appended",
            "suspension": "two new incomparable points below everything, labelled 0 and 1",
            "semiregularise": "add-maximal-points above every non-maximal point, in label order",
        },
        "atoms": {"circle-model": "finite_poset_constructions.circle_model",
                  "rooted-tree": "finite_poset_constructions.rooted_tree",
                  "bicycle": "finite_poset_constructions.bicycle"},
        "complexes": {name: [list(f) for f in facets] for name, facets in complexes().items()},
        "bases": {name: entry["provenance"] for name, entry in stored_bases().items()},
        "constructions": [{
            "name": w["name"], "n": w["n"],
            "recipe": RECIPES.get(w["name"], w["name"]),
            "expanded_recipe": expand(w["name"]),
            "values": {p: w["values"][p] for p in PROJECTED},
            "projection": "".join("1" if w["values"][p] else "0" for p in PROJECTED),
            "diagnosis_gaps": w["diagnosis_gaps"],
            "first_round_gaps": w["gaps"],
        } for w in found],
    }


# ---------------------------------------------------------------- projected coverage

def _mask(values: Iterable[bool]) -> int:
    return sum(1 << i for i, v in enumerate(values) if v)


def minimal_gaps(allowed: set[int], seen: set[int]) -> list[tuple[str, ...]]:
    """Minimal partial assignments true of some allowed unwitnessed profile and of no witness."""
    from pysat.solvers import Solver

    gaps = set()
    width = len(PROJECTED)
    for profile in sorted(allowed - seen):
        differences = [witness ^ profile for witness in seen]
        clauses = [[i + 1 for i in range(width) if d >> i & 1] for d in differences]
        with Solver(bootstrap_with=clauses) as sat:
            while sat.solve():
                chosen = _mask(literal > 0 for literal in sat.get_model()[:width])
                for i in range(width):
                    smaller = chosen & ~(1 << i)
                    if all(smaller & d for d in differences):
                        chosen = smaller
                indices = [i for i in range(width) if chosen >> i & 1]
                gaps.add(tuple(PROJECTED[i] if profile >> i & 1 else "~" + PROJECTED[i]
                               for i in indices))
                sat.add_clause([-i - 1 for i in indices])
    return sorted(gaps, key=lambda row: (len(row), row))


def coverage(frontier: dict, known: Iterable[dict], new: Iterable[dict],
             forbidden: Sequence[Sequence[str]] = ()) -> dict:
    """Projected coverage of the allowed complete profiles of a frontier report."""
    indices = [frontier["properties"].index(p) for p in PROJECTED]
    rows = chain.from_iterable(frontier["candidate_profiles"].values())
    allowed = {_mask(row[i] == "1" for i in indices) for row in rows}
    for literals in forbidden:
        allowed = {p for p in allowed
                   if not satisfies(literals, {q: bool(p >> i & 1) for i, q in enumerate(PROJECTED)})}

    def project(witnesses: Iterable[dict]) -> set[int]:
        return {_mask(w["values"][p] for p in PROJECTED) for w in witnesses
                if all(w["values"][p] is not None for p in PROJECTED)}

    before = project(known) & allowed
    after = before | (project(new) & allowed)
    return {
        "allowed_complete_projections": len(allowed),
        "witnessed_before": len(before),
        "witnessed_after": len(after),
        "minimal_unwitnessed_assignments": minimal_gaps(allowed, after),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--frontier", type=Path,
                        help="frontier report from finite_poset_frontier.py, for --known coverage")
    parser.add_argument("--known", type=Path, nargs="*", default=[],
                        help="reports whose `witnesses` were already known")
    parser.add_argument("--forbid", action="append", default=[], metavar="LITERALS",
                        help="comma-separated literals no allowed profile may satisfy (repeatable)")
    parser.add_argument("--output", "-o", type=Path, help="write JSON here instead of stdout")
    parser.add_argument("--manifest", type=Path,
                        help="also write the recipes, projected values and settled gaps here")
    args = parser.parse_args()
    if args.known and not args.frontier:
        parser.error("--known requires --frontier")
    found = witnesses()
    if args.manifest:
        args.manifest.write_text(json.dumps(manifest(found), indent=1) + "\n", encoding="utf-8")
    settled = sorted({i for w in found for i in w["gaps"]})
    document: dict = {
        "properties": list(PROJECTED),
        "gaps": [list(gap) for gap in GAPS],
        "settled_gaps": settled,
        "unsettled_gaps": [i for i in range(1, len(GAPS) + 1) if i not in settled],
        "witnesses": found,
    }
    if args.frontier:
        known = chain.from_iterable(json.loads(path.read_text())["witnesses"] for path in args.known)
        document["coverage"] = coverage(json.loads(args.frontier.read_text()), known, found,
                                        [lits.split(",") for lits in args.forbid])
    text = json.dumps(document, indent=2) + "\n"
    if args.output:
        args.output.write_text(text, encoding="utf-8")
    else:
        print(text, end="")
    for w in found:
        print(f"{w['name']}: {w['n']} points, gaps {w['gaps']}, diagnosis gaps {w['diagnosis_gaps']}",
              file=sys.stderr)


if __name__ == "__main__":
    main()

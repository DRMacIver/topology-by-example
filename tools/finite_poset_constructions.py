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
from dataclasses import dataclass
from functools import cache
from itertools import chain, combinations, combinations_with_replacement
import json
from pathlib import Path
import sys

from finite_poset_search import (
    PROPERTIES, Order, automorphisms, beat_core, bits, component_invariants, connected_components,
    covers, evaluate, homology as evaluator_homology, order_complex, simplicial_core, upper_sets,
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
    try:
        from topology_by_example._query import poset_is_rigid as _native_is_rigid
    except ImportError:
        _native_is_rigid = None
    if _native_is_rigid is not None:
        return bool(_native_is_rigid(len(order), order, upper_sets(order)))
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


def is_beat_point(lower: Sequence[int], alive: int, x: int) -> bool:
    """Whether `x` is a beat point of the subposet on `alive` (rows are principal lower sets)."""
    bit = 1 << x
    below = lower[x] & alive & ~bit
    if below and any(lower[i] & below == below for i in bits(below)):
        return True
    above = [y for y in bits(alive & ~bit) if lower[y] & bit]
    return bool(above) and any(all(lower[y] >> u & 1 for y in above) for u in above)


def beat_steps(order: Order, steps: Iterable[dict], *, compact: bool = True) -> tuple[list[int], int]:
    """Apply beat-point insertions and deletions to `order`, checking each one.

    Points keep their labels; a new point gets the next unused label and a
    deleted point stays as a dead label (bit cleared from `alive`). Steps:

    * ``{"above": p, "under": S}``: a new point q with strict lower set the
      principal lower set of p, lying below the upper closure of S (points
      strictly above p). Its strict lower set has maximum p: a down beat point.
    * ``{"below": p, "over": S}``: dually, a new point q above the lower closure
      of S (points strictly below p) and below every point of the principal
      upper set of p: an up beat point.
    * ``{"remove": x}``: delete x, which must be a beat point of the current poset.

    Every step adds or removes a beat point, so the core is unchanged.
    Returns the rows and the mask of live labels (rows may mention dead labels).
    """
    lower = list(order)
    alive = (1 << len(lower)) - 1
    for step in steps:
        q = len(lower)
        if "above" in step:
            p, chosen = step["above"], step.get("under", ())
            if not alive >> p & 1 or any(not alive >> s & 1 or s == p or not lower[s] >> p & 1
                                         for s in chosen):
                raise ValueError(f"bad beat insertion {step}")
            mask = sum(1 << s for s in chosen)
            row = (lower[p] & alive) | 1 << q
            lower.append(row)
            for y in bits(alive):
                if lower[y] & mask:
                    lower[y] |= row
        elif "below" in step:
            p, chosen = step["below"], step.get("over", ())
            if not alive >> p & 1 or any(not alive >> s & 1 or s == p or not lower[p] >> s & 1
                                         for s in chosen):
                raise ValueError(f"bad beat insertion {step}")
            row = 1 << q
            for s in chosen:
                row |= lower[s] & alive
            lower.append(row)
            for y in bits(alive):
                if lower[y] >> p & 1:
                    lower[y] |= 1 << q
        elif "remove" in step:
            x = step["remove"]
            if not alive >> x & 1 or not is_beat_point(lower, alive, x):
                raise ValueError(f"{x} is not a beat point")
            alive ^= 1 << x
            continue
        else:
            raise ValueError(f"unknown beat step {step}")
        alive |= 1 << q
    return lower, alive


def restrict(lower: Sequence[int], alive: int) -> Order:
    """The subposet on the live labels, renumbered in label order."""
    labels = list(bits(alive))
    index = {old: new for new, old in enumerate(labels)}
    return tuple(sum(1 << index[i] for i in bits(lower[old] & alive)) for old in labels)


def beat_extension(order: Order, steps: Iterable[dict]) -> Order:
    """`beat_steps`, restricted to the live points and relabelled along a linear extension."""
    return relabel(restrict(*beat_steps(order, steps)))


def order_from_cover_list(n: int, pairs: Iterable[Sequence[int]]) -> Order:
    """A poset from cover pairs in any labelling, relabelled along a linear extension."""
    lower = [1 << i for i in range(n)]
    for i, j in pairs:
        lower[j] |= 1 << i
    changed = True
    while changed:
        changed = False
        for j in range(n):
            closed = lower[j]
            for i in bits(lower[j] ^ (1 << j)):
                closed |= lower[i]
            if closed != lower[j]:
                lower[j], changed = closed, True
    return relabel(lower)


def suspension(order: Order) -> Order:
    """The non-Hausdorff suspension: new incomparable minimal points 0 and 1 below all."""
    return (1, 2) + tuple(row << 2 | 3 for row in order)


# The four-point circle: two minimal points below two maximal points.
CIRCLE_4: Order = (1, 2, 7, 11)


def wedge_posets(a: Order, b: Order) -> Order:
    """Identify the last point of `a` with the last point of `b`, both maximal.

    With labels along linear extensions the last points are maximal. Chains
    through the common point lie in one of the two pieces, so the order complex
    is the one-point union of the two order complexes.
    """
    for order in (a, b):
        if not is_linear_extension(order):
            raise ValueError("wedge pieces must be labelled along linear extensions")
    n, m = len(a), len(b)
    glue = lambda j: n - 1 if j == m - 1 else n + j
    lower = list(a) + [0] * (m - 1)
    for j, row in enumerate(b):
        k = glue(j)
        lower[k] |= sum(1 << glue(i) for i in bits(row))
    return relabel(lower)


def product_posets(a: Order, b: Order) -> Order:
    """The product order; its order complex realizes the product of the realizations."""
    m = len(b)
    return tuple(sum(1 << (i * m + j) for i in bits(x) for j in bits(y)) for x in a for y in b)


def presentation_complex(generators: int, relators: Sequence[Sequence[int]]) -> Order:
    """A finite model of the presentation complex of a group presentation.

    Letters are ±(i + 1) for generator i. The 1-skeleton is a wedge of four-point
    circles at a minimal point v: generator i has a minimal point pᵢ and two
    maximal points eᵢ, eᵢ' above v and pᵢ, and the letter +(i + 1) runs
    v, eᵢ, pᵢ, eᵢ', v. A relator of length L is attached along a crown S of 2L
    minimal and 2L maximal points by the non-Hausdorff mapping cylinder of the
    order-preserving map f from S onto its edge path (s ≤ x when f(s) ≤ x),
    and S is coned off by one new point above S. The order complex is
    homotopy equivalent to the 1-skeleton with one disc glued along each
    relator (McCord and Barmak's non-Hausdorff mapping cylinder).
    """
    graph_points = 1 + 3 * generators
    crowns = [4 * len(r) for r in relators]
    first_graph = sum(crowns)
    v = first_graph
    p = [first_graph + 1 + 3 * i for i in range(generators)]
    e = [(p[i] + 1, p[i] + 2) for i in range(generators)]
    n = first_graph + graph_points + len(relators)
    lower = [1 << x for x in range(n)]
    for i in range(generators):
        for edge in e[i]:
            lower[edge] |= 1 << v | 1 << p[i]
    offset = 0
    for r, relator in enumerate(relators):
        vertices, edges = [], []  # edges[j] joins vertices[j] and vertices[j + 1]
        for letter in relator:
            i = abs(letter) - 1
            vertices += [v, p[i]]
            edges += [e[i][0], e[i][1]] if letter > 0 else [e[i][1], e[i][0]]
        length = len(vertices)
        minima = list(range(offset, offset + length))
        maxima = list(range(offset + length, offset + 2 * length))
        for j in range(length):
            lower[maxima[j]] |= 1 << minima[j] | 1 << minima[(j + 1) % length]
            # The mapping cylinder: below every point above the image.
            lower[vertices[j]] |= 1 << minima[j]
            lower[edges[j]] |= 1 << minima[j] | 1 << minima[(j + 1) % length] | 1 << maxima[j]
        cone = first_graph + graph_points + r
        lower[cone] |= sum(1 << x for x in minima + maxima)
        offset += 2 * length
    for j in range(n):  # labels follow a linear extension
        for i in bits(lower[j] ^ (1 << j)):
            lower[j] |= lower[i]
    out = tuple(lower)
    assert is_linear_extension(out)
    return out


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
    if op == "dual":
        return relabel(upper_sets(_build(term["of"])))
    if op == "beat-extension":
        return beat_extension(_build(term["of"]), term["steps"])
    if op == "covers":
        return order_from_cover_list(term["n"], term["covers"])
    if op == "presentation":
        generators, relators = PRESENTATIONS[term["name"]][:2]
        return presentation_complex(generators, relators)
    if op == "wedge":
        out = _build(term["of"][0])
        for t in term["of"][1:]:
            out = wedge_posets(out, _build(t))
        return out
    if op == "product":
        out = _build(term["of"][0])
        for t in term["of"][1:]:
            out = product_posets(out, _build(t))
        return out
    raise ValueError(f"unknown operator {op}")


def _named(name: str) -> Order:
    if name == "circle-model":
        return circle_model()
    if name == "circle-4":
        return CIRCLE_4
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


# ---------------------------------------------------------------- homotopy transfer rules
#
# The coordinates below depend only on the weak homotopy type of the space
# (McCord: a finite T₀ space is weakly equivalent to its order complex), so
# they can be carried through a recipe term from the homotopy types of its
# atoms. Each rule is a paper argument, not a Lean proof. Every derived value
# is cross-checked against the evaluator wherever the evaluator decides it.

# The nine coordinates outside the 23-property projection.
NINE = (
    "simply-connected", "aspherical", "abelian-fundamental-group", "finite-fundamental-group",
    "torsion-free-fundamental-group", "acyclic", "rationally-acyclic", "torsion-free-homology",
    "trivial-first-homology",
)
# The coordinates the transfer rules derive.
DERIVED = ("empty", "connected", *NINE, "euler-characteristic-zero")

Tri = bool | None

# The rules, by name. Each is a paper argument (not proved in Lean).
TRANSFER_RULES: dict[str, str] = {
    "definitions": (
        "componentwise definitions of the catalogue (Profile.lean): simply connected and the two "
        "acyclicities need a nonempty path-connected space; asphericity and the three properties of "
        "fundamental groups quantify over all basepoints, so they hold on a disjoint union exactly when "
        "they hold on every component (vacuously on the empty space); integral homology is the direct "
        "sum over path components, so torsion-free homology and trivial H₁ are componentwise and the "
        "Euler characteristic is additive"),
    "beat-points": (
        "removing a beat point is a strong deformation retraction (Stong), so adding beat points or a "
        "new maximal point directly above an existing point (a down beat point), or deleting beat "
        "points, keeps the homotopy type and the components"),
    "suspension": (
        "the order complex of the non-Hausdorff suspension S(X) is the simplicial suspension of the "
        "order complex of X, so H̃ₙ₊₁(S(X)) = H̃ₙ(X) and S(∅) is two points; for X with k ≥ 1 components "
        "X₁, …, Xₖ, S(X) is homotopy equivalent to the wedge of the S(Xᵢ) and k − 1 circles, each S(Xᵢ) "
        "simply connected (van Kampen over the two cones), so π₁(S(X)) is free of rank k − 1; S(X) is "
        "aspherical exactly when every Xᵢ is integrally acyclic: then S(X) is a wedge of circles, and "
        "otherwise some S(Xᵢ) is a simply connected homotopy retract with nonzero reduced homology, hence "
        "(Hurewicz) a nonzero higher homotopy group"),
    "wedge": (
        "the wedge of connected spaces at common maximal (or common minimal) points has as order complex "
        "the one-point union of the order complexes; reduced homology adds, π₁ is the free product "
        "(van Kampen), and the wedge is aspherical exactly when both pieces are (K(G,1) ∨ K(H,1) is a "
        "K(G∗H,1); each piece is a retract)"),
    "product": (
        "the order complex of a product of posets is homeomorphic to the product of the order "
        "complexes; homology by the Künneth formula, π₁ the direct product, and the product of "
        "connected spaces is aspherical exactly when both factors are (πₙ of a product is the product)"),
    "free-product": (
        "a free product of two nontrivial groups is infinite and nonabelian; its torsion elements are "
        "conjugate into the factors"),
    "direct-product": ("a direct product of groups is trivial, abelian, finite or torsion-free exactly "
                       "when both factors are"),
    "dual": "the opposite order has the same order complex, hence the same weak homotopy type",
    "known-type": "the stated homotopy type of an atom (see HOMOTOPY_TYPES)",
    "computed": "computed from the order complex of the beat-point core of an atom by the evaluator",
}


def _and(*values: Tri) -> Tri:
    if any(v is False for v in values):
        return False
    return None if any(v is None for v in values) else True


@dataclass(frozen=True)
class Group:
    """What is known of the fundamental group of one path component."""
    name: str
    trivial: Tri
    abelian: Tri
    finite: Tri
    torsion_free: Tri


TRIVIAL_GROUP = Group("1", True, True, True, True)


def free_group(rank: int) -> Group:
    if rank == 0:
        return TRIVIAL_GROUP
    return Group(f"F{rank}" if rank > 1 else "Z", False, rank == 1, False, True)


def cyclic_group(order: int) -> Group:
    return TRIVIAL_GROUP if order == 1 else Group(f"Z/{order}", False, True, True, False)


def free_product(g: Group, h: Group) -> Group:
    if g.trivial:
        return h
    if h.trivial:
        return g
    both_nontrivial = g.trivial is False and h.trivial is False
    return Group(
        f"({g.name})*({h.name})", _and(g.trivial, h.trivial),
        False if both_nontrivial or g.abelian is False or h.abelian is False else None,
        False if both_nontrivial or g.finite is False or h.finite is False else None,
        _and(g.torsion_free, h.torsion_free))


def direct_product(g: Group, h: Group) -> Group:
    if g.trivial:
        return h
    if h.trivial:
        return g
    return Group(f"({g.name})x({h.name})", _and(g.trivial, h.trivial), _and(g.abelian, h.abelian),
                 _and(g.finite, h.finite), _and(g.torsion_free, h.torsion_free))


# Integral homology of one component: (Betti number, primary torsion orders) by degree from 0.
Homology = tuple[tuple[int, tuple[int, ...]], ...]


@dataclass(frozen=True)
class Component:
    """The homotopy invariants of one path component."""
    homology: Homology | None  # None only in a declaration: take the computed homology
    pi1: Group
    aspherical: Tri
    rules: frozenset[str] = frozenset()


def _trim(groups: Sequence[tuple[int, tuple[int, ...]]]) -> Homology:
    groups = [(b, tuple(sorted(t))) for b, t in groups]
    while len(groups) > 1 and groups[-1] == (0, ()):
        groups.pop()
    return tuple(groups)


def _primary(n: int) -> list[int]:
    """The prime-power factors of n."""
    out, p = [], 2
    while n > 1:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n //= p
                q *= p
            out.append(q)
        p += 1
    return out


def _gcd_primary(a: int, b: int) -> int:
    from math import gcd
    return gcd(a, b)  # prime powers: the smaller power of a common prime, else 1


def _tensor(x: tuple[int, tuple[int, ...]], y: tuple[int, tuple[int, ...]]) -> tuple[int, list[int]]:
    (a, s), (b, t) = x, y
    torsion = [q for q in s for _ in range(b)] + [q for q in t for _ in range(a)]
    torsion += [g for p in s for q in t if (g := _gcd_primary(p, q)) > 1]
    return a * b, torsion


def _tor(x: tuple[int, tuple[int, ...]], y: tuple[int, tuple[int, ...]]) -> list[int]:
    return [g for p in x[1] for q in y[1] if (g := _gcd_primary(p, q)) > 1]


def kunneth(h: Homology, k: Homology) -> Homology:
    top = len(h) + len(k)
    out = [[0, []] for _ in range(top)]
    for i, x in enumerate(h):
        for j, y in enumerate(k):
            rank, torsion = _tensor(x, y)
            out[i + j][0] += rank
            out[i + j][1] += torsion
            out[i + j + 1][1] += _tor(x, y)
    return _trim([(b, tuple(t)) for b, t in out])


def _reduced_is_zero(h: Homology) -> bool:
    return all(b == 0 and not t for b, t in h[1:])


def _euler(h: Homology) -> int:
    return sum((-1) ** n * b for n, (b, _) in enumerate(h))


POINT = Component(((1, ()),), TRIVIAL_GROUP, True)


def sphere(n: int) -> Component:
    if n == 0:
        raise ValueError("S⁰ is two components")
    homology = _trim([(1, ())] + [(0, ())] * (n - 1) + [(1, ())])
    return Component(homology, free_group(1) if n == 1 else TRIVIAL_GROUP, n == 1)


def suspend(components: Sequence[Component]) -> list[Component]:
    """Rule `suspension`."""
    if not components:
        return [POINT, POINT]
    k = len(components)
    reduced = [(k - 1, ())] + [(0, ())] * (max(len(c.homology) for c in components) - 1)
    for c in components:
        for n, (b, t) in enumerate(c.homology[1:], 1):
            reduced[n] = (reduced[n][0] + b, reduced[n][1] + t)
    rules = frozenset({"suspension"}).union(*(c.rules for c in components))
    aspherical = all(_reduced_is_zero(c.homology) for c in components)
    return [Component(_trim([(1, ())] + reduced), free_group(k - 1), aspherical, rules)]


def wedge(a: Component, b: Component) -> Component:
    """Rule `wedge`, for two connected spaces."""
    reduced = [(0, ())] * (max(len(a.homology), len(b.homology)))
    for c in (a, b):
        for n, (x, t) in enumerate(c.homology[1:], 1):
            reduced[n] = (reduced[n][0] + x, reduced[n][1] + t)
    reduced[0] = (1, ())
    return Component(_trim(reduced), free_product(a.pi1, b.pi1), _and(a.aspherical, b.aspherical),
                     a.rules | b.rules | {"wedge", "free-product"})


def product(a: Component, b: Component) -> Component:
    """Rule `product`, for two connected spaces."""
    return Component(kunneth(a.homology, b.homology), direct_product(a.pi1, b.pi1),
                     _and(a.aspherical, b.aspherical), a.rules | b.rules | {"product", "direct-product"})


def _diagonal(matrix: list[list[int]], width: int) -> list[int]:
    """Nonzero diagonal entries after unimodular Euclidean row and column operations."""
    height = len(matrix)
    out = []
    rank = 0
    while rank < min(width, height):
        pivot = next(((i, j) for i in range(rank, height) for j in range(rank, width) if matrix[i][j]),
                     None)
        if pivot is None:
            break
        i, j = pivot
        matrix[rank], matrix[i] = matrix[i], matrix[rank]
        for row in matrix:
            row[rank], row[j] = row[j], row[rank]
        while True:
            d = matrix[rank][rank]
            moved = False
            for i in range(rank + 1, height):
                if matrix[i][rank]:
                    q = matrix[i][rank] // d
                    for j in range(rank, width):
                        matrix[i][j] -= q * matrix[rank][j]
                    if matrix[i][rank]:
                        matrix[rank], matrix[i] = matrix[i], matrix[rank]
                        moved = True
                        break
            if moved:
                continue
            for j in range(rank + 1, width):
                if matrix[rank][j]:
                    q = matrix[rank][j] // d
                    for row in matrix:
                        row[j] -= q * row[rank]
                    if matrix[rank][j]:
                        for row in matrix:
                            row[rank], row[j] = row[j], row[rank]
                        moved = True
                        break
            if not moved:
                break
        out.append(abs(matrix[rank][rank]))
        rank += 1
    return out


def integral_homology(simplices: set[int]) -> Homology:
    """Integral homology of a simplicial complex, with torsion as prime powers.

    A diagonal form of a boundary matrix presents its cokernel as the direct sum of
    the cyclic groups of the diagonal entries, so no divisibility is needed.
    """
    if simplices:
        try:
            from topology_by_example import _query
            fn = getattr(_query, "simplices_reduced_homology", None)
        except ImportError:
            fn = None
        if fn is not None and max(simplices).bit_length() <= 128:
            res = fn(list(simplices))
            if res is not None:
                reduced = res[1:]
                groups = []
                for deg, (r, tors) in enumerate(reduced):
                    b = int(r) + (1 if deg == 0 else 0)
                    t = tuple(sorted(q for d in tors for q in _primary(int(d))))
                    groups.append((b, t))
                return _trim(groups)
    dimension = max(s.bit_count() for s in simplices) - 1
    chains = [sorted(s for s in simplices if s.bit_count() == d + 1) for d in range(dimension + 1)]
    ranks, torsion = [0], []
    for low, high in zip(chains, chains[1:]):
        index = {s: i for i, s in enumerate(low)}
        matrix = [[0] * len(high) for _ in low]
        for column, s in enumerate(high):
            for i, point in enumerate(bits(s)):
                matrix[index[s ^ (1 << point)]][column] = (-1) ** i
        diagonal = _diagonal(matrix, len(high))
        ranks.append(len(diagonal))
        torsion.append([q for d in diagonal if d > 1 for q in _primary(d)])
    ranks.append(0)
    torsion.append([])
    return _trim([(len(group) - ranks[i] - ranks[i + 1], tuple(torsion[i]))
                  for i, group in enumerate(chains)])


def _integral_homology_poset(core: int, order: Order) -> Homology:
    """Integral homology of the order complex of subposet `core` of `order`."""
    try:
        from topology_by_example import _query
        fn = getattr(_query, "poset_reduced_homology_adj", None)
    except ImportError:
        fn = None
    if fn is not None and core:
        pts = list(bits(core))
        idx = {p: i for i, p in enumerate(pts)}
        strict_down = [
            [idx[q] for q in bits(order[p] & core & ~(1 << p))]
            for p in pts
        ]
        res = fn(strict_down)
        if res is not None:
            reduced = res[1:]
            groups = []
            for deg, (r, tors) in enumerate(reduced):
                b = int(r) + (1 if deg == 0 else 0)
                t = tuple(sorted(q for d in tors for q in _primary(int(d))))
                groups.append((b, t))
            return _trim(groups)
    return integral_homology(simplicial_core(order_complex(core, order)))


def computed_components(order: Order) -> list[Component]:
    """Invariants of each component computed from the order complex of its core."""
    n = len(order)
    up = upper_sets(order)
    adjacency = tuple(lo | hi for lo, hi in zip(order, up, strict=True))
    out = []
    for component in connected_components(adjacency, (1 << n) - 1):
        core = beat_core(component, order, up)
        homology = _integral_homology_poset(core, order)
        inv = component_invariants(core, order)
        flags = [bool(t) for _, t in homology]
        # (the two above may both come of one elimination in Rust: the evaluator's own way, by
        # the diagonal form of each boundary matrix of the complex, must agree as well)
        for betti, torsion in ((inv.betti, inv.torsion),
                               evaluator_homology(simplicial_core(order_complex(core, order)))):
            if (_trim([(b, ()) for b in betti]) != _trim([(b, ()) for b, _ in homology])
                    or any(torsion[len(flags):]) or flags != list(torsion[:len(flags)])):
                raise AssertionError("integral homology disagrees with the evaluator")
        group = Group("computed", inv.simply_connected, inv.abelian_fundamental_group,
                      inv.finite_fundamental_group, inv.torsion_free_fundamental_group)
        out.append(Component(homology, group, inv.aspherical, frozenset({"computed"})))
    return out


def _merge_group(computed: Group, known: Group) -> Group:
    fields = {}
    for field in ("trivial", "abelian", "finite", "torsion_free"):
        a, b = getattr(computed, field), getattr(known, field)
        if a is not None and b is not None and a != b:
            raise ValueError(f"declared π₁ {known.name} disagrees with the evaluator on {field}")
        fields[field] = b if b is not None else a
    return Group(known.name, **fields)


def merge(computed: Sequence[Component], known: Sequence[Component]) -> list[Component]:
    """Fill the computed invariants of an atom from its declared homotopy type, checking agreement.

    Components are matched by homology after sorting; a mismatch is an error.
    """
    if len(known) == len(computed) == 1 and known[0].homology is None:
        known = [Component(computed[0].homology, known[0].pi1, known[0].aspherical, known[0].rules)]
    key = lambda c: c.homology
    computed, known = sorted(computed, key=key), sorted(known, key=key)
    if [c.homology for c in computed] != [c.homology for c in known]:
        raise ValueError("declared homotopy type disagrees with the computed homology")
    out = []
    for c, k in zip(computed, known, strict=True):
        if None not in (c.aspherical, k.aspherical) and c.aspherical != k.aspherical:
            raise ValueError("declared asphericity disagrees with the evaluator")
        out.append(Component(c.homology, _merge_group(c.pi1, k.pi1),
                             k.aspherical if k.aspherical is not None else c.aspherical,
                             c.rules | k.rules | {"known-type"}))
    return out


RP2 = Component(((1, ()), (0, (2,))), cyclic_group(2), False)
CIRCLE = sphere(1)

# Declared homotopy types of atoms and complexes, with the reason.
HOMOTOPY_TYPES: dict[str, tuple[list[Component], str]] = {
    "circle-model": ([CIRCLE], "the double mapping cylinder of a degree-one and a degree-two map from a "
                               "circle; the degree-one map is a homotopy equivalence, so the double mapping "
                               "cylinder is homotopy equivalent to the target circle of the other map"),
    "rooted-tree": ([POINT], "it has a least point"),
    "bicycle": ([wedge(CIRCLE, CIRCLE)], "a connected graph with Euler characteristic −1 is a wedge of "
                                         "two circles up to homotopy"),
    "projective-plane-6": ([RP2], "the six-vertex triangulation of the real projective plane"),
    "rigid-projective-plane": ([RP2], "stellar subdivisions of the six-vertex projective plane"),
    "rigid-projective-plane-2": ([RP2], "stellar subdivisions of the six-vertex projective plane"),
    "z3-sweep-242": ([CIRCLE, CIRCLE], "each component's order complex collapses to a cycle graph"),
    "circle-4": ([CIRCLE], "the four-point circle, the non-Hausdorff suspension of two points"),
}

KLEIN_GROUP = Group("Klein bottle group", False, False, False, True)
SURFACE_GROUP = Group("genus-two surface group", False, False, False, True)
BINARY_ICOSAHEDRAL = Group("binary icosahedral group (order 120)", False, False, True, False)
S3_GROUP = Group("symmetric group S3", False, False, True, False)
HIGMAN_GROUP = Group("Higman's group", False, False, False, True)

# name: (generators, relators, declared component with homology from the complex, reason).
# Letters are ±(i + 1) for generator i.
PRESENTATIONS: dict[str, tuple[int, list[list[int]], Component, str]] = {
    "z2": (1, [[1, 1]], Component(None, cyclic_group(2), False),
           "⟨a | a²⟩, the projective plane: a finite nontrivial π₁ is not torsion-free, so a "
           "finite-dimensional complex with it is not aspherical"),
    "z3": (1, [[1, 1, 1]], Component(None, cyclic_group(3), False),
           "⟨a | a³⟩, a Moore space M(Z/3, 1); as for the projective plane"),
    "torus": (2, [[1, 2, -1, -2]], Component(None, Group("Z^2", False, True, False, True), True),
              "⟨a, b | aba⁻¹b⁻¹⟩, the torus, a closed surface of nonpositive Euler characteristic, "
              "hence aspherical"),
    "klein-bottle": (2, [[1, 2, -1, 2]], Component(None, KLEIN_GROUP, True),
                     "⟨a, b | aba⁻¹b⟩, the Klein bottle: aspherical (a closed surface "
                     "other than the sphere and projective plane); π₁ is torsion-free and nonabelian, "
                     "an extension of Z by Z"),
    "genus-two": (4, [[1, 2, -1, -2, 3, 4, -3, -4]], Component(None, SURFACE_GROUP, True),
                  "⟨a, b, c, d | [a, b][c, d]⟩, the closed orientable surface of genus two: aspherical, "
                  "π₁ torsion-free and nonabelian"),
    "binary-icosahedral": (2, [[1, 1, -2, -2, -2], [1, 1, -1, 2, -1, 2, -1, 2, -1, 2, -1, 2]],
                           Component(None, BINARY_ICOSAHEDRAL, False),
                           "⟨r, s | r² = s³ = (s⁻¹r)⁵⟩, from ⟨r, s, t | r² = s³ = t⁵ = rst⟩ with "
                           "t = s⁻¹r, the binary icosahedral group of order 120 (Coxeter–Moser): perfect, "
                           "nonabelian, finite with an element of order two, so the complex is not "
                           "aspherical; the presentation is balanced, so the complex is acyclic"),
    "s3": (2, [[1, 1], [2, 2], [1, 2, 1, 2, 1, 2]], Component(None, S3_GROUP, False),
           "⟨a, b | a², b², (ab)³⟩, the symmetric group S₃: finite, nonabelian, with torsion"),
    "higman": (4, [[2, 1, -2, -1, -1], [3, 2, -3, -2, -2], [4, 3, -4, -3, -3], [1, 4, -1, -4, -4]],
               Component(None, HIGMAN_GROUP, True),
               "Higman's group ⟨a, b, c, d | bab⁻¹ = a², cbc⁻¹ = b², dcd⁻¹ = c², ada⁻¹ = d²⟩: infinite, "
               "nonabelian, torsion-free and acyclic, and its presentation complex is aspherical "
               "(Baumslag, Dyer and Heller 1980; LITERATURE CLAIM, NOT CHECKED HERE)"),
}
HOMOTOPY_TYPES.update({"presentation:" + name: ([component], reason)
                       for name, (_, _, component, reason) in PRESENTATIONS.items()})


def homotopy(term) -> list[Component]:
    """The components of a recipe term with their invariants, by the transfer rules."""
    return list(_homotopy_cached(json.dumps(term, sort_keys=True)))


@cache
def _homotopy_cached(key: str) -> tuple[Component, ...]:
    return tuple(_homotopy(json.loads(key)))


def _atom(name: str, order: Order) -> list[Component]:
    computed = computed_components(order)
    if name in HOMOTOPY_TYPES:
        return merge(computed, HOMOTOPY_TYPES[name][0])
    return computed


def _homotopy(term) -> list[Component]:
    if isinstance(term, str):
        if term in RECIPES:
            return homotopy(RECIPES[term])
        return _atom(term, _named(term))
    op = term["op"]
    if op == "stored":
        return _atom(term["name"], stored_base(term["name"]))
    if op in ("face-poset", "reverse-face-poset"):
        return _atom(term["complex"], build(term))
    if op == "presentation":
        return _atom("presentation:" + term["name"], build(term))
    if op == "decorated-suspension":
        # The non-Hausdorff suspension of the reverse face poset, with beat points.
        base = _atom(term["complex"], reverse_inclusion(face_masks(complexes()[term["complex"]])))
        return _with_rule(suspend(base), "beat-points")
    if op == "disjoint-union":
        return [c for t in term["of"] for c in homotopy(t)]
    if op == "covers":
        return _atom("covers", build(term))
    if op in ("add-beat-points", "add-maximal-points", "semiregularise", "beat-extension"):
        return _with_rule(homotopy(term["of"]), "beat-points")
    if op == "dual":
        return _with_rule(homotopy(term["of"]), "dual")
    if op == "suspension":
        return suspend(homotopy(term["of"]))
    if op == "wedge":
        parts = [homotopy(t) for t in term["of"]]
        if any(len(p) != 1 for p in parts):
            raise ValueError("wedges are taken of connected spaces")
        out = parts[0][0]
        for p in parts[1:]:
            out = wedge(out, p[0])
        return [out]
    if op == "product":
        out = [POINT]
        for t in term["of"]:
            out = [product(a, b) for a in out for b in homotopy(t)]
        return out
    raise ValueError(f"no transfer rule for {op}")


def _with_rule(components: Sequence[Component], rule: str) -> list[Component]:
    return [Component(c.homology, c.pi1, c.aspherical, c.rules | {rule}) for c in components]


def derived_values(components: Sequence[Component]) -> dict[str, Tri]:
    """The derived coordinates of a space with these components (rule `definitions`)."""
    k = len(components)
    one = components[0] if k == 1 else None
    h1_zero = [len(c.homology) < 2 or c.homology[1] == (0, ()) for c in components]
    return {
        "empty": k == 0,
        "connected": k <= 1,
        "simply-connected": one.pi1.trivial if one else False,
        "aspherical": _and(*(c.aspherical for c in components)),
        "abelian-fundamental-group": _and(*(c.pi1.abelian for c in components)),
        "finite-fundamental-group": _and(*(c.pi1.finite for c in components)),
        "torsion-free-fundamental-group": _and(*(c.pi1.torsion_free for c in components)),
        "acyclic": bool(one) and _reduced_is_zero(one.homology),
        "rationally-acyclic": bool(one) and all(b == 0 for b, _ in one.homology[1:]),
        "torsion-free-homology": not any(t for c in components for _, t in c.homology),
        "trivial-first-homology": all(h1_zero),
        "euler-characteristic-zero": sum(_euler(c.homology) for c in components) == 0,
    }


def sat_fixed_point_free_map(order: Order, up: Order, seconds: float | None = None) -> bool:
    """Whether an order-preserving self-map without a fixed point exists, by SAT.

    A point comparable with its image starts a monotone sequence of iterates,
    which stops at a fixed point, so images are sought among incomparable points.
    With `seconds`, the search runs in a forked child process, which is killed
    after that long, and TimeoutError is raised. (CaDiCaL cannot be interrupted
    from Python: its `interrupt` raises NotImplementedError, so a timer thread
    would leave the limit unenforced.)
    """
    if seconds is not None:
        return _in_child(_sat_fixed_point_free_map, (order, up), seconds)
    return _sat_fixed_point_free_map(order, up)


def _in_child(function, args: tuple, seconds: float) -> bool:
    """`function(*args)` (a bool) in a forked child; TimeoutError after `seconds`."""
    import os
    import select
    import signal

    read, write = os.pipe()
    pid = os.fork()
    if pid == 0:  # the child
        os.close(read)
        code = 1
        try:
            os.write(write, b"1" if function(*args) else b"0")
            code = 0
        finally:
            os._exit(code)
    os.close(write)
    ready, answer = [], b""
    try:
        ready, _, _ = select.select([read], [], [], max(seconds, 0.0))
        if ready:
            answer = os.read(read, 1)
    finally:
        # On a timeout, an interruption (KeyboardInterrupt) or a failed child, kill the child
        # first, so that waiting for it cannot block until the search ends by itself.
        if answer not in (b"0", b"1"):
            try:
                os.kill(pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
        os.close(read)
        os.waitpid(pid, 0)
    if not ready:
        raise TimeoutError("SAT search for a fixed-point-free map interrupted")
    if answer not in (b"0", b"1"):
        raise RuntimeError("SAT search for a fixed-point-free map failed in the child process")
    return answer == b"1"


def _sat_fixed_point_free_map(order: Order, up: Order) -> bool:
    from pysat.card import CardEnc, EncType
    from pysat.solvers import Solver

    n = len(order)
    whole = (1 << n) - 1
    domains = [list(bits(whole ^ (order[x] | up[x]))) for x in range(n)]
    if any(not d for d in domains):
        return False
    var = {(x, y): k + 1 for k, (x, y) in enumerate((x, y) for x in range(n) for y in domains[x])}
    top = len(var)
    with Solver(name="cadical153") as sat:
        for x in range(n):
            literals = [var[x, y] for y in domains[x]]
            encoding = CardEnc.equals(lits=literals, bound=1, top_id=top, encoding=EncType.seqcounter)
            top = max(top, encoding.nv)
            for clause in encoding.clauses:
                sat.add_clause(clause)
        for x in range(n):
            for w in bits(order[x] ^ (1 << x)):  # w < x forces f(w) <= f(x)
                for y in domains[w]:
                    sat.add_clause([-var[w, y]] + [var[x, z] for z in domains[x] if order[z] >> y & 1])
        return sat.solve()


def full_row(term, order: Order | None = None, computed: dict | None = None) -> dict:
    """All 32 coordinates of a term: computed by the evaluator, derived by the rules, or undecided.

    Raises if a derived value contradicts a computed one.
    """
    order = build(term) if order is None else order
    if computed is None:
        computed = evaluate(order, has_fixed_point_free_map=sat_fixed_point_free_map)
    components = homotopy(term)
    derived = derived_values(components)
    values, source = {}, {}
    for p in PROPERTIES:
        c, d = computed[p], derived.get(p)
        if c is not None and d is not None and c != d:
            raise ValueError(f"{p}: evaluator {c}, transfer rules {d}")
        values[p] = c if c is not None else d
        source[p] = ("computed+derived" if c is not None and d is not None else "computed"
                     if c is not None else "derived" if d is not None else "undecided")
    return {
        "values": values,
        "source": source,
        "undecided": [p for p in PROPERTIES if values[p] is None],
        "euler_characteristic": sum(_euler(c.homology) for c in components),
        "components": [{"homology": [[b, list(t)] for b, t in c.homology], "pi1": c.pi1.name,
                        "aspherical": c.aspherical} for c in components],
        "rules": sorted(set().union(*(c.rules for c in components))) if components else [],
    }


def satisfies(literals: Iterable[str], values: dict[str, bool | None]) -> bool:
    return all(values[lit.removeprefix("~")] is (not lit.startswith("~")) for lit in literals)


def witnesses(gaps: Sequence[Sequence[str]] = GAPS) -> list[dict]:
    report = []
    for name, order in constructions().items():
        row = full_row(name, order)
        values = row["values"]
        report.append({
            "name": name, "n": len(order), "covers": covers(order), "values": values,
            "source": row["source"], "undecided": row["undecided"],
            "euler_characteristic": row["euler_characteristic"], "homotopy": row["components"],
            "transfer_rules": row["rules"],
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
            "beat-extension": "beat-point insertions and deletions (finite_poset_constructions.beat_steps), "
                              "each checked, then relabelled",
            "covers": "a poset given by its cover pairs (`n`, `covers`), relabelled",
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
            "full_values": w["values"],
            "full_source": w["source"],
            "undecided": w["undecided"],
            "homotopy": w["homotopy"],
            "transfer_rules": w["transfer_rules"],
        } for w in found],
        "full_properties": list(PROPERTIES),
        "transfer_rules": {"status": "paper arguments, not proved in Lean", **TRANSFER_RULES},
        "homotopy_types": {name: reason for name, (_, reason) in HOMOTOPY_TYPES.items()},
    }


# ---------------------------------------------------------------- term search over blocks

def _pres(name: str) -> dict:
    return {"op": "presentation", "name": name}


def _susp(term) -> dict:
    return {"op": "suspension", "of": term}


# Connected building blocks for the term search, with small finite models.
SEARCH_BLOCKS: dict[str, object] = {
    "point": "rooted-tree",
    "S1": "circle-4",
    "S1-fpp": "circle-model",
    "S2": _susp("circle-4"),
    "S3": _susp(_susp("circle-4")),
    "S2-fpp": _susp("circle-model"),
    "S3-fpp": _susp(_susp("circle-model")),
    "wedge-two-circles": {"op": "wedge", "of": ["circle-4", "circle-4"]},
    "RP2": _pres("z2"),
    "M(Z3,1)": _pres("z3"),
    "M(Z2,2)": _susp(_pres("z2")),
    "torus": {"op": "product", "of": ["circle-4", "circle-4"]},
    "klein-bottle": _pres("klein-bottle"),
    "genus-two": _pres("genus-two"),
    "binary-icosahedral": _pres("binary-icosahedral"),
    "s3": _pres("s3"),
    "higman": _pres("higman"),
    "S1xRP2": {"op": "product", "of": ["circle-4", _pres("z2")]},
    "RP2vM(Z3,1)": {"op": "wedge", "of": [_pres("z2"), _pres("z3")]},
}
# Pieces wedged onto a block: they shift the Euler characteristic, add free or
# torsion homology, or enlarge the fundamental group.
WEDGE_FACTORS = ("S1", "S2", "S3", "M(Z2,2)", "RP2", "S1-fpp", "S3-fpp")
# Factors with the fixed-point property: in the searches so far, wedging finite
# spaces with the property at maximal points kept it (an observation, unproved).
FPP_FACTORS = ("S1-fpp", "S2-fpp", "S3-fpp", "M(Z2,2)", "RP2")
# Decorations that keep the homotopy type: beat points and maximal points.
DECORATIONS = {
    "plain": lambda t: t,
    "semiregular": lambda t: {"op": "semiregularise", "of": t},
    "beat": lambda t: _beat(t, 0),
    "three-twins": lambda t: _beat(t, 0, copies=3),
    "dual": lambda t: {"op": "dual", "of": t},
    "dual-semiregular": lambda t: {"op": "semiregularise", "of": {"op": "dual", "of": t}},
}


def connected_terms(wedges: int = 1, factors: Sequence[str] = WEDGE_FACTORS,
                    blocks: Sequence[str] | None = None) -> dict[str, object]:
    """Blocks, and blocks with up to `wedges` wedge factors (in nondecreasing order)."""
    chosen = {name: SEARCH_BLOCKS[name] for name in (blocks or SEARCH_BLOCKS)}
    out = dict(chosen)
    layer = {name: (term, "") for name, term in chosen.items()}
    for _ in range(wedges):
        layer = {f"{name}v{w}": ({"op": "wedge", "of": [term, SEARCH_BLOCKS[w]]}, w)
                 for name, (term, last) in layer.items() for w in factors if last <= w}
        out.update({name: term for name, (term, _) in layer.items()})
    for name, term in chosen.items():
        out[f"S({name})"] = _susp(term)
    return out


HOMOTOPY_KEY = ("connected", "fixed-point-property", "h-space", *NINE, "euler-characteristic-zero")


def union_representatives(witnesses: Iterable[dict]) -> dict[str, object]:
    """The smallest connected witness recipe per homotopy key, FPP, H-space and Euler characteristic."""
    best: dict[tuple, dict] = {}
    for w in witnesses:
        if not w["values"]["connected"] or w["values"]["empty"] or "recipe" not in w:
            continue
        # The Euler characteristic itself matters for unions, not only whether it vanishes.
        euler = sum(sum((-1) ** n * b for n, (b, _) in enumerate(c["homology"]))
                    for c in w.get("homotopy", ()))
        key = (*(w["values"][p] for p in HOMOTOPY_KEY), euler)
        if key not in best or w["n"] < best[key]["n"]:
            best[key] = w
    return {w["name"]: w["recipe"] for w in best.values()}


def union_terms(bases: dict[str, object], *, sizes: Sequence[int] = (2,), with_point: bool = True,
                decorations: Sequence[str] = ("plain", "beat", "three-twins")):
    """Disjoint unions of the bases (and of a point with them), decorated."""
    names = sorted(bases)
    for k in sizes:
        for parts in combinations_with_replacement(names, k):
            terms = [bases[p] for p in parts]
            variants = [("+".join(parts), terms)]
            if with_point:
                variants.append(("point+" + "+".join(parts), ["rooted-tree", *terms]))
            for label, ts in variants:
                for d in decorations:
                    yield f"{label}/{d}", DECORATIONS[d](_union(*ts))


def term_pool(wedges: int = 1, unions: int = 2, union_bases: Sequence[str] | None = None,
              factors: Sequence[str] = WEDGE_FACTORS, blocks: Sequence[str] | None = None):
    """Decorated connected terms, and disjoint unions of up to `unions` connected terms."""
    connected = connected_terms(wedges, factors, blocks)
    for name, term in connected.items():
        for d, decorate in DECORATIONS.items():
            yield f"{name}/{d}", decorate(term)
    bases = list(union_bases if union_bases is not None else SEARCH_BLOCKS)
    for k in range(2, unions + 1):
        for parts in combinations_with_replacement(bases, k):
            union = _union(*(connected[p] for p in parts))
            for d in ("plain", "beat", "three-twins"):
                yield "+".join(parts) + f"/{d}", DECORATIONS[d](union)


class _Timeout(Exception):
    pass


def term_search(pool, *, seconds: float = 20.0, max_points: int = 260,
                keep=lambda values: True, log=None) -> list[dict]:
    """Evaluate every term of the pool; keep one witness per full profile."""
    import time

    found: dict[tuple, dict] = {}
    for label, term in pool:
        try:
            order = build(term)
        except ValueError:
            continue
        if len(order) > max_points:
            continue
        deadline = time.monotonic() + seconds

        def budget() -> None:
            if time.monotonic() > deadline:
                raise _Timeout

        try:
            computed = evaluate(order, check_budget=budget, has_fixed_point_free_map=sat_fixed_point_free_map)
        except _Timeout:
            if log:
                log(f"timeout: {label} ({len(order)} points)")
            continue
        row = full_row(term, order, computed)
        values = row["values"]
        if row["undecided"] or not keep(values):
            continue
        key = tuple(values[p] for p in PROPERTIES)
        if key not in found or len(order) < found[key]["n"]:
            found[key] = {"name": label, "n": len(order), "covers": covers(order), "values": values,
                          "recipe": term, "source": row["source"], "homotopy": row["components"],
                          "transfer_rules": row["rules"]}
    return list(found.values())


# ---------------------------------------------------------------- projected coverage

def _mask(values: Iterable[bool]) -> int:
    return sum(1 << i for i, v in enumerate(values) if v)


def minimal_gaps(allowed: set[int], seen: set[int],
                 props: Sequence[str] = PROJECTED) -> list[tuple[str, ...]]:
    """Minimal partial assignments true of some allowed unwitnessed profile and of no witness."""
    from pysat.solvers import Solver

    gaps = set()
    width = len(props)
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
                gaps.add(tuple(props[i] if profile >> i & 1 else "~" + props[i]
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
    parser.add_argument("--term-search", type=Path, metavar="OUT",
                        help="evaluate the term pool over SEARCH_BLOCKS and write its witnesses here")
    parser.add_argument("--wedges", type=int, default=1, help="wedge factors per block (term search)")
    parser.add_argument("--unions", type=int, default=2, help="components per union (term search)")
    parser.add_argument("--seconds", type=float, default=20.0, help="evaluation budget per term")
    parser.add_argument("--union-decorations", default="plain,beat,three-twins",
                        help="comma-separated decorations of the unions (with --union-from)")
    parser.add_argument("--blocks", help="semicolon-separated SEARCH_BLOCKS to start from (term search)")
    parser.add_argument("--factors", help="semicolon-separated SEARCH_BLOCKS to wedge on (term search)")
    parser.add_argument("--decorate-all", action="store_true",
                        help="with --union-from: apply --union-decorations to every witness recipe of REPORT")
    parser.add_argument("--fpp-factors", action="store_true",
                        help="wedge only factors with the fixed-point property (term search)")
    parser.add_argument("--union-from", type=Path, metavar="REPORT",
                        help="term search over disjoint unions of pairs (with and without a point) of "
                             "the smallest connected witness per homotopy key in REPORT")
    parser.add_argument("--manifest", type=Path,
                        help="also write the recipes, projected values and settled gaps here")
    args = parser.parse_args()
    if args.known and not args.frontier:
        parser.error("--known requires --frontier")
    if args.term_search:
        if args.union_from:
            reported = json.loads(args.union_from.read_text())["witnesses"]
            if args.decorate_all:
                pool = [(f"{w['name']}|{d}", DECORATIONS[d](w["recipe"]))
                        for w in reported if "recipe" in w for d in args.union_decorations.split(",")]
            else:
                pool = list(union_terms(union_representatives(reported),
                                        decorations=args.union_decorations.split(",")))
        else:
            factors = args.factors.split(";") if args.factors else (
                FPP_FACTORS if args.fpp_factors else WEDGE_FACTORS)
            pool = list(term_pool(args.wedges, args.unions, factors=factors,
                                  blocks=args.blocks.split(";") if args.blocks else None))
        found = term_search(pool, seconds=args.seconds, log=lambda m: print(m, file=sys.stderr))
        args.term_search.write_text(json.dumps({
            "properties": list(PROPERTIES), "terms": len(pool),
            "note": "term search of finite_poset_constructions.py; values computed by the evaluator or "
                    "derived by the transfer rules (paper arguments), see `source`",
            "witnesses": found}, indent=1) + "\n", encoding="utf-8")
        print(f"term search: {len(pool)} terms, {len(found)} distinct full profiles", file=sys.stderr)
        return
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

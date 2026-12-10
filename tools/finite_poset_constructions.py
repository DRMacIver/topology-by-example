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
"""

from __future__ import annotations

import argparse
from collections.abc import Iterable, Sequence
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


def constructions() -> dict[str, Order]:
    plane, other_plane = rigid_projective_planes()
    rigid = decorated_suspension(plane, marked=True)
    rigid_other = decorated_suspension(other_plane, marked=True)
    symmetric = decorated_suspension(plane, marked=False)
    tree, graph = rooted_tree(), bicycle()
    return {
        "circle-model": circle_model(),
        "decorated-suspension": rigid,
        "doubled-rooted-tree": disjoint(tree, tree),
        "doubled-suspension": disjoint(rigid, rigid),
        "distinct-suspensions": disjoint(rigid, rigid_other),
        "doubled-rooted-tree-and-doubled-bicycle": disjoint(tree, tree, graph, graph),
        "tripled-suspension-and-tripled-bicycle": disjoint(rigid, rigid, rigid, graph, graph, graph),
        "symmetric-suspension-and-bicycle": disjoint(symmetric, graph),
    }


def satisfies(literals: Iterable[str], values: dict[str, bool | None]) -> bool:
    return all(values[lit.removeprefix("~")] is (not lit.startswith("~")) for lit in literals)


def witnesses(gaps: Sequence[Sequence[str]] = GAPS) -> list[dict]:
    report = []
    for name, order in constructions().items():
        values = evaluate(order)
        report.append({
            "name": name, "n": len(order), "covers": covers(order), "values": values,
            "gaps": [i for i, gap in enumerate(gaps, 1) if satisfies(gap, values)],
        })
    return report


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
    args = parser.parse_args()
    if args.known and not args.frontier:
        parser.error("--known requires --frontier")
    found = witnesses()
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
        print(f"{w['name']}: {w['n']} points, gaps {w['gaps']}", file=sys.stderr)


if __name__ == "__main__":
    main()

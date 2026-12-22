"""Exhaustively search small finite T₀ spaces using their specialization posets.

Open sets are upper sets. Output contains one smallest example per observed
signature. A null value means the algebraic calculation did not decide that
coordinate; it does not mean the property fails. The search is exploratory,
and its certificates have not been replayed by Lean.
"""

from __future__ import annotations

import argparse
from collections import Counter
from collections.abc import Callable, Iterator, Sequence
import heapq
from itertools import combinations, product
import json
from math import gcd
from pathlib import Path
from typing import NamedTuple

try:
    from topology_by_example._query import poset_refinement as _NATIVE_REFINEMENT
    from topology_by_example._query import poset_upper_sets as _NATIVE_UPPER_SETS
except ImportError:
    _NATIVE_REFINEMENT = None
    _NATIVE_UPPER_SETS = None

# Row i is the bit set of points <= i, including i itself. Search states use
# a linear extension as their labelling.
Order = tuple[int, ...]
Word = tuple[int, ...]
Profile = dict[str, bool | None]

PROPERTIES = (
    "discrete", "indiscrete", "empty", "size-one", "almost-discrete",
    "uniquely-homogeneous", "rigid", "abelian-homeomorphism-group",
    "normal", "completely-normal", "semiregular", "extremally-disconnected",
    "dim-at-most-one", "connected", "hereditarily-connected", "hyperconnected",
    "ultraconnected", "biconnected", "has-dispersion-point", "fixed-point-property",
    "homeomorphism-fixed-point-property", "h-space", "simply-connected", "aspherical",
    "abelian-fundamental-group", "finite-fundamental-group",
    "torsion-free-fundamental-group", "acyclic", "rationally-acyclic",
    "torsion-free-homology", "trivial-first-homology", "euler-characteristic-zero",
)


class ComponentInvariants(NamedTuple):
    """Homology and any homotopy properties decided for one component."""

    betti: list[int]
    torsion: list[bool]
    simply_connected: bool | None
    aspherical: bool | None
    abelian_fundamental_group: bool | None
    finite_fundamental_group: bool | None
    torsion_free_fundamental_group: bool | None


def bits(mask: int) -> Iterator[int]:
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def upper_sets(order: Order) -> Order:
    if _NATIVE_UPPER_SETS is not None:
        return tuple(_NATIVE_UPPER_SETS(list(order)))
    rows = [0] * len(order)
    for point, lower in enumerate(order):
        for below in bits(lower):
            rows[below] |= 1 << point
    return tuple(rows)


def ideal_extensions(order: Order) -> Iterator[Order]:
    """Adjoin one maximal point whose strict lower set is an arbitrary ideal."""
    ideals = [0]
    for point, lower in enumerate(order):
        bit = 1 << point
        strict_lower = lower ^ bit
        ideals.extend(
            ideal | bit for ideal in list(ideals) if strict_lower & ideal == strict_lower
        )
    bit = 1 << len(order)
    for ideal in ideals:
        yield (*order, ideal | bit)


def refinement(order: Order, upper: Order) -> tuple[tuple[int, ...], ...]:
    """Group points by a deterministic isomorphism-invariant color."""
    if _NATIVE_REFINEMENT is not None:
        return tuple(tuple(g) for g in _NATIVE_REFINEMENT(list(order), list(upper)))
    colors = (0,) * len(order)
    while True:
        signatures = [
            (
                colors[point],
                tuple(sorted(colors[i] for i in bits(lower))),
                tuple(sorted(colors[i] for i in bits(upper[point]))),
            )
            for point, lower in enumerate(order)
        ]
        palette = {signature: i for i, signature in enumerate(sorted(set(signatures)))}
        refined = tuple(palette[signature] for signature in signatures)
        if refined == colors:
            break
        colors = refined
    return tuple(
        tuple(i for i, color in enumerate(colors) if color == group)
        for group in range(len(set(colors)))
    )


def relabelings(
    block: tuple[int, ...], order: Order, upper: Order, *, skip_twins: bool
) -> Iterator[tuple[int, ...]]:
    """Enumerate block permutations; interchangeable twins need only one ordering."""
    if not block:
        yield ()
        return
    seen = set()
    for index, point in enumerate(block):
        bit = 1 << point
        neighborhood = (order[point] ^ bit, upper[point] ^ bit)
        if skip_twins and neighborhood in seen:
            continue
        seen.add(neighborhood)
        rest = block[:index] + block[index + 1 :]
        for tail in relabelings(rest, order, upper, skip_twins=skip_twins):
            yield (point, *tail)


def permutations_in_colors(
    order: Order, upper: Order, colors: tuple[tuple[int, ...], ...], *, skip_twins: bool
) -> Iterator[tuple[int, ...]]:
    for blocks in product(
        *(relabelings(block, order, upper, skip_twins=skip_twins) for block in colors)
    ):
        yield tuple(point for block in blocks for point in block)


def canonical_key(order: Order) -> Order:
    upper = upper_sets(order)
    colors = refinement(order, upper)
    key = None
    for labels in permutations_in_colors(order, upper, colors, skip_twins=True):
        image = [0] * len(labels)
        for new, old in enumerate(labels):
            image[old] = 1 << new
        candidate = tuple(sum(image[i] for i in bits(order[point])) for point in labels)
        if key is None or candidate < key:
            key = candidate
    assert key is not None
    return key


def posets_by_size(max_points: int) -> Iterator[list[Order]]:
    """Yield one representative per isomorphism class at each size."""
    layer = [()]
    yield layer
    for _ in range(max_points):
        next_layer = {}
        for order in layer:
            for extension in ideal_extensions(order):
                next_layer.setdefault(canonical_key(extension), extension)
        layer = list(next_layer.values())
        yield layer


def connected_components(adjacency: Order, points: int) -> Iterator[int]:
    while points:
        wave = points & -points
        component = wave
        while wave:
            neighbors = 0
            for point in bits(wave):
                neighbors |= adjacency[point]
            wave = neighbors & points & ~component
            component |= wave
        yield component
        points ^= component


def beat_core(points: int, down: Order, up: Order) -> int:
    """Delete down/up beat points. The result is a strong deformation retract."""
    while points:
        for point in bits(points):
            bit = 1 << point
            lower = down[point] & points & ~bit
            upper = up[point] & points & ~bit
            if any(lower & down[i] == lower for i in bits(lower)):
                points ^= bit
                break
            if any(upper & up[i] == upper for i in bits(upper)):
                points ^= bit
                break
        else:
            return points
    return points


def automorphisms(down: Order, up: Order, *, fixed_point_free: bool = False,
                  check_budget: Callable[[], None] | None = None) -> Iterator[Order]:
    """Enumerate order automorphisms by extending relation-preserving partial bijections."""
    n = len(down)
    domains = [0] * n
    whole = (1 << n) - 1
    unrelated = [whole ^ (lo | hi) for lo, hi in zip(down, up, strict=True)]
    for block in refinement(down, up):
        mask = sum(1 << i for i in block)
        for i in block:
            domains[i] = mask ^ (1 << i) if fixed_point_free else mask
    image = [0] * n

    def extend(choices: list[int], pending: int) -> Iterator[Order]:
        if check_budget is not None:
            check_budget()
        if not pending:
            yield tuple(image)
            return
        # the first pending point with the fewest choices
        point, fewest, left = -1, n + 1, pending
        while left:
            bit = left & -left
            left ^= bit
            i = bit.bit_length() - 1
            count = choices[i].bit_count()
            if count < fewest:
                point, fewest = i, count
        rest = pending ^ (1 << point)
        # the pending points below the point, above it and unrelated to it
        below, above = down[point] & rest, up[point] & rest
        others = [(i, 0 if below >> i & 1 else 1 if above >> i & 1 else 2) for i in bits(rest)]
        for target in bits(choices[point]):
            image[point] = target
            available = ~(1 << target)
            allowed = (down[target] & available, up[target] & available, unrelated[target] & available)
            restricted = choices.copy()
            for other, relation in others:
                restricted[other] &= allowed[relation]
            yield from extend(restricted, rest)

    yield from extend(domains, whole)


def automorphism_group(down: Order, up: Order, *,
                       check_budget: Callable[[], None] | None = None) -> tuple[bool, tuple[Order, Order] | None]:
    """Return rigidity and a noncommuting pair, if the automorphism group is nonabelian."""
    identity = tuple(range(len(down)))
    generators = []
    subgroup = {identity}
    for permutation in automorphisms(down, up, check_budget=check_budget):
        if permutation in subgroup:
            continue
        for g in generators:
            if any(permutation[g[i]] != g[permutation[i]] for i in range(len(down))):
                return False, (g, permutation)
        generators.append(permutation)
        layers = set(subgroup)
        while layers:
            if check_budget is not None:
                check_budget()
            layers = {
                tuple(permutation[j] for j in member) for member in layers
            } - subgroup
            subgroup.update(layers)
    return not generators, None


def automorphism_properties_by_enumeration(
        down: Order, up: Order, *,
        check_budget: Callable[[], None] | None = None) -> tuple[bool, bool, bool]:
    """Rigid, abelian, every automorphism has a fixed point: by enumerating automorphisms.

    Kept as an independent check of `automorphism_properties`; it enumerates the
    whole group when the group is abelian, which is slow for large groups.
    """
    rigid, pair = automorphism_group(down, up, check_budget=check_budget)
    derangements = automorphisms(down, up, fixed_point_free=True, check_budget=check_budget)
    return rigid, pair is None, next(derangements, None) is None


def _cover_lists(down: Order, up: Order) -> tuple[list[list[int]], list[list[int]]]:
    """Lower and upper covers of every point, as index lists."""
    n = len(down)
    below = [[] for _ in range(n)]
    above = [[] for _ in range(n)]
    for x in range(n):
        strict = down[x] ^ (1 << x)
        for y in bits(strict):
            if not any(down[z] >> y & 1 for z in bits(strict ^ (1 << y))):
                below[x].append(y)
                above[y].append(x)
    return below, above


def _refine_together(neighbours: tuple[list[list[int]], list[list[int]]], source: Sequence[int],
                     target: Sequence[int]) -> tuple[tuple[int, ...], tuple[int, ...]] | None:
    """Colour refinement (over covers) of two initial colourings in step, with a shared palette.

    An automorphism carrying the first colouring to the second carries the
    refined colourings to each other; None when the refinements already differ.
    """
    below, above = neighbours

    def signatures(colors: Sequence[int]) -> list[tuple]:
        return [(colors[x], tuple(sorted(colors[i] for i in below[x])),
                 tuple(sorted(colors[i] for i in above[x]))) for x in range(len(colors))]

    a, b = tuple(source), tuple(target)
    classes = len(set(a))
    while True:
        sa = signatures(a)
        sb = sa if b == a else signatures(b)
        if sb is not sa and sorted(sa) != sorted(sb):
            return None
        palette = {signature: i for i, signature in enumerate(sorted(set(sa)))}
        na = tuple(palette[x] for x in sa)
        nb = na if sb is sa else tuple(palette[x] for x in sb)
        if len(palette) == classes:
            return na, nb
        a, b, classes = na, nb, len(palette)


def find_automorphism(down: Order, up: Order, prescribed: dict[int, int], *,
                      check_budget: Callable[[], None] | None = None,
                      neighbours: tuple[list[list[int]], list[list[int]]] | None = None,
                      ) -> Order | None:
    """An automorphism extending the partial map `prescribed`, or None.

    The prescribed points are individualised (each pair gets its own colour)
    and the two colourings refined together; images are then sought among
    points of the same refined colour, as in `automorphisms`.
    """
    n = len(down)
    if neighbours is None:
        neighbours = _cover_lists(down, up)
    source, target = [0] * n, [0] * n
    for k, (x, y) in enumerate(sorted(prescribed.items()), 1):
        source[x] = target[y] = k
    if sorted(source) != sorted(target):
        return None
    refined = _refine_together(neighbours, source, target)
    if refined is None:
        return None
    ca, cb = refined
    if len(set(ca)) == n:
        # A discrete colouring determines the only candidate map.
        where = {colour: j for j, colour in enumerate(cb)}
        image = tuple(where[ca[i]] for i in range(n))
        for x in range(n):
            mapped = 0
            for y in bits(down[x]):
                mapped |= 1 << image[y]
            if mapped != down[image[x]]:
                return None
        return image
    by_colour: dict[int, int] = {}
    for j, colour in enumerate(cb):
        by_colour[colour] = by_colour.get(colour, 0) | 1 << j
    domains = [by_colour.get(ca[i], 0) for i in range(n)]
    return next(_extend_automorphisms(down, up, domains, check_budget), None)


def _extend_automorphisms(down: Order, up: Order, domains: list[int],
                          check_budget: Callable[[], None] | None) -> Iterator[Order]:
    n = len(down)
    whole = (1 << n) - 1
    unrelated = [whole ^ (lo | hi) for lo, hi in zip(down, up, strict=True)]
    image = [0] * n

    def extend(choices: list[int], pending: int) -> Iterator[Order]:
        if check_budget is not None:
            check_budget()
        if not pending:
            yield tuple(image)
            return
        point = min(bits(pending), key=lambda i: choices[i].bit_count())
        rest = pending ^ (1 << point)
        for target in bits(choices[point]):
            image[point] = target
            available = ~(1 << target)
            restricted = choices.copy()
            for other in bits(rest):
                other_bit = 1 << other
                if down[point] & other_bit:
                    allowed = down[target]
                elif up[point] & other_bit:
                    allowed = up[target]
                else:
                    allowed = unrelated[target]
                restricted[other] &= allowed & available
                if not restricted[other]:
                    break
            else:
                yield from extend(restricted, rest)

    if all(domains):
        yield from extend(domains, whole)


def _orbit(point: int, generators: Sequence[Order]) -> set[int]:
    orbit, frontier = {point}, [point]
    while frontier:
        x = frontier.pop()
        for g in generators:
            if g[x] not in orbit:
                orbit.add(g[x])
                frontier.append(g[x])
    return orbit


def automorphism_generators(down: Order, up: Order, *,
                            check_budget: Callable[[], None] | None = None
                            ) -> tuple[list[Order], list[int]]:
    """Generators of the automorphism group and the orbit lengths of a stabiliser chain.

    Base points b₁, b₂, … are chosen in nontrivial cells of the refinement with
    the earlier base points individualised, until the refinement is discrete
    (then only the identity fixes them all). Levels are processed deepest
    first: for the stabiliser G of b₁ … bᵢ₋₁, every candidate image c of bᵢ
    outside the orbit of bᵢ under the generators found so far is tested by
    `find_automorphism`, so each orbit is computed exactly and the generators
    found generate G (Schreier). The group order is the product of the orbit
    lengths.
    """
    n = len(down)
    neighbours = _cover_lists(down, up)
    levels = []
    fixed: list[int] = []
    while True:
        colouring = [0] * n
        for k, x in enumerate(fixed, 1):
            colouring[x] = k
        refined = _refine_together(neighbours, colouring, colouring)
        assert refined is not None
        colours = refined[0]
        cells: dict[int, list[int]] = {}
        for i, c in enumerate(colours):
            cells.setdefault(c, []).append(i)
        nontrivial = [cell for cell in cells.values() if len(cell) > 1]
        if not nontrivial:
            break
        cell = min(nontrivial, key=lambda c: (len(c), c))
        levels.append((list(fixed), cell[0], cell))
        fixed.append(cell[0])
    generators: list[Order] = []
    lengths = []
    for stabilised, point, cell in reversed(levels):
        orbit = _orbit(point, generators)
        for candidate in cell:
            if candidate in orbit:
                continue
            prescribed = {x: x for x in stabilised}
            prescribed[point] = candidate
            g = find_automorphism(down, up, prescribed, check_budget=check_budget,
                                  neighbours=neighbours)
            if g is not None:
                generators.append(g)
                orbit = _orbit(point, generators)
        lengths.append(len(orbit))
    return generators, lengths


def _has_fixed_point_free_element(generators: Sequence[Order], order: int, n: int, *,
                                  check_budget: Callable[[], None] | None = None) -> bool:
    """Close the generators to the group (of the given order) and look for a derangement."""
    identity = tuple(range(n))
    group = {identity}
    frontier = [identity]
    while frontier:
        if check_budget is not None:
            check_budget()
        element = frontier.pop()
        for g in generators:
            product = tuple(g[element[i]] for i in range(n))
            if product not in group:
                if all(product[i] != i for i in range(n)):
                    return True
                group.add(product)
                frontier.append(product)
    assert len(group) == order
    return False


# Groups up to this order are closed to look for a fixed-point-free element;
# larger ones use the backtracking search of `automorphisms`.
ENUMERATION_LIMIT = 512


class _EnumerationLimit(Exception):
    pass


def automorphism_properties(down: Order, up: Order, *,
                            check_budget: Callable[[], None] | None = None,
                            enumeration_limit: int = 5000) -> tuple[bool, bool, bool]:
    """Rigid, abelian automorphism group, every automorphism has a fixed point.

    First the enumeration of `automorphism_group`, stopped after
    `enumeration_limit` search steps: it settles rigidity and commutativity
    quickly for small groups and for nonabelian groups (it stops at the first
    noncommuting pair). Otherwise, generators from `automorphism_generators`:
    the group is abelian when they commute pairwise. A fixed-point-free
    automorphism is looked for by closing the group when its order is at most
    `ENUMERATION_LIMIT`, and otherwise by the backtracking of `automorphisms`.
    """
    n = len(down)
    seen = 0

    def bounded() -> None:
        nonlocal seen
        if check_budget is not None:
            check_budget()
        seen += 1
        if seen > enumeration_limit:
            raise _EnumerationLimit

    try:
        from topology_by_example._query import (
            poset_aut_group as _native_aut_group,
            poset_find_first_aut as _native_first_aut,
        )
    except ImportError:
        _native_aut_group = _native_first_aut = None

    order = None
    generators: list[Order] = []
    if check_budget is None and _native_aut_group is not None and n > 0:
        blocks = refinement(down, up)
        init_all = [0] * n
        init_fpf = [0] * n
        for block in blocks:
            mask = sum(1 << i for i in block)
            for i in block:
                init_all[i] = mask
                init_fpf[i] = mask ^ (1 << i)
        kind, _g, _p = _native_aut_group(n, down, up, init_all, enumeration_limit)
        if kind == "rigid":
            return True, True, n > 0
        if kind in ("abelian", "nonabelian"):
            abelian = kind == "abelian"
            first_fpf = _native_first_aut(n, down, up, init_fpf)
            return False, abelian, first_fpf is None
        # kind == "limit": fall through to automorphism_generators
        generators, lengths = automorphism_generators(down, up, check_budget=check_budget)
        rigid = not generators
        abelian = all(all(g[h[i]] == h[g[i]] for i in range(n))
                      for k, g in enumerate(generators) for h in generators[:k])
        order = 1
        for length in lengths:
            order *= length
        if rigid:
            return True, True, n > 0
        if order <= ENUMERATION_LIMIT:
            return False, abelian, not _has_fixed_point_free_element(generators, order, n,
                                                                     check_budget=check_budget)
        first_fpf = _native_first_aut(n, down, up, init_fpf)
        return False, abelian, first_fpf is None

    try:
        rigid, pair = automorphism_group(down, up, check_budget=bounded)
        abelian = pair is None
    except _EnumerationLimit:
        generators, lengths = automorphism_generators(down, up, check_budget=check_budget)
        rigid = not generators
        abelian = all(all(g[h[i]] == h[g[i]] for i in range(n))
                      for k, g in enumerate(generators) for h in generators[:k])
        order = 1
        for length in lengths:
            order *= length
    if rigid:
        return True, True, n > 0
    if order is not None and order <= ENUMERATION_LIMIT:
        return False, abelian, not _has_fixed_point_free_element(generators, order, n,
                                                                 check_budget=check_budget)
    derangements = automorphisms(down, up, fixed_point_free=True, check_budget=check_budget)
    return False, abelian, next(derangements, None) is None


def find_fixed_point_free_map(down: Order, up: Order, *,
                             check_budget: Callable[[], None] | None = None) -> Order | None:
    """Find a monotone map with no fixed point, if one exists."""
    whole = (1 << len(down)) - 1
    comparable = [lower | upper for lower, upper in zip(down, up, strict=True)]
    # A point comparable to its image starts a monotone sequence of
    # iterates. On a finite poset that sequence stabilizes at a fixed point.
    domains = [whole ^ related for related in comparable]
    degree = [related.bit_count() for related in comparable]

    def search(choices: list[int], forced: list[int]) -> Order | None:
        if check_budget is not None:
            check_budget()
        # Propagate singleton domains until every forced image has been
        # checked against the domains of all comparable source points.
        while forced:
            point = forced.pop()
            image = choices[point].bit_length() - 1
            for source, target in ((down[point], down[image]), (up[point], up[image])):
                for other in bits(source ^ (1 << point)):
                    current = choices[other]
                    narrowed = current & target
                    if not narrowed:
                        return None
                    if narrowed != current:
                        choices[other] = narrowed
                        if not narrowed & (narrowed - 1):
                            forced.append(other)

        pending = [i for i, domain in enumerate(choices) if domain & (domain - 1)]
        if not pending:
            return tuple(choice.bit_length() - 1 for choice in choices)
        point = min(pending, key=lambda i: (choices[i].bit_count(), -degree[i]))
        for image in bits(choices[point]):
            restricted = choices.copy()
            restricted[point] = 1 << image
            result = search(restricted, [point])
            if result is not None:
                return result
        return None

    if 0 in domains:
        return None
    return search(domains, [i for i, domain in enumerate(domains) if not domain & (domain - 1)])


def fixed_point_free_map(down: Order, up: Order, *,
                        check_budget: Callable[[], None] | None = None) -> bool:
    """Decide whether the poset admits a monotone map with no fixed point."""
    return find_fixed_point_free_map(down, up, check_budget=check_budget) is not None


def order_complex(points: int, down: Order) -> set[int]:
    """One bit set per nonempty chain.

    Each chain is grown by adding points in increasing order of the size of
    their principal lower sets, a linear extension, so every chain is reached
    by adding its elements from the bottom up whatever the point labels are.
    """
    chains = {0}
    for point in sorted(bits(points), key=lambda i: down[i].bit_count()):
        bit = 1 << point
        chains.update(
            chain | bit for chain in list(chains) if chain & down[point] == chain
        )
    chains.remove(0)
    return chains


def simplicial_core(simplices: set[int]) -> set[int]:
    """Use elementary collapses to keep the algebraic computations small.

    Each step collapses a free face (a face of exactly one remaining simplex) into that simplex:
    of the simplices with a free face the least, and of its free faces the one missing its least
    point. The cofaces of each face are kept up to date, and the free faces wait in a heap in
    that order (an entry that is no longer free is skipped when it comes up)."""
    remaining = set(simplices)
    cofaces: dict[int, set[int]] = {}
    for simplex in remaining:
        rest = simplex
        while rest:
            bit = rest & -rest
            rest ^= bit
            face = simplex ^ bit
            if face:
                found = cofaces.get(face)
                if found is None:
                    cofaces[face] = {simplex}
                else:
                    found.add(simplex)
    free = []
    for face, extensions in cofaces.items():
        if len(extensions) == 1:
            (simplex,) = extensions
            free.append((simplex, (simplex ^ face).bit_length() - 1))
    heapq.heapify(free)
    while free:
        simplex, point = heapq.heappop(free)
        face = simplex ^ (1 << point)
        extensions = cofaces[face]
        if len(extensions) != 1 or simplex not in extensions:
            continue
        remaining.remove(face)
        remaining.remove(simplex)
        for removed in (face, simplex):
            rest = removed
            while rest:
                bit = rest & -rest
                rest ^= bit
                below = removed ^ bit
                if below:
                    extensions = cofaces[below]
                    extensions.discard(removed)
                    if len(extensions) == 1:
                        (other,) = extensions
                        heapq.heappush(free, (other, (other ^ below).bit_length() - 1))
    return remaining


def boundary_rank_and_torsion(matrix: list[list[int]], width: int) -> tuple[int, bool]:
    """Diagonalize by unimodular Euclidean operations over ℤ.

    Divisibility between diagonal entries is unnecessary: rank and whether
    the cokernel has torsion are invariant under the row/column operations.
    """
    try:
        from topology_by_example._query import boundary_rank_and_torsion as _native_brt
    except ImportError:
        _native_brt = None
    if _native_brt is not None:
        try:
            res = _native_brt(matrix, width)
            if res is not None:
                return res
        except OverflowError:
            pass
    rank = 0
    torsion = False
    height = len(matrix)
    while rank < min(width, height):
        pivot = next(
            ((i, j) for i in range(rank, height) for j in range(rank, width)
             if matrix[i][j]),
            None,
        )
        if pivot is None:
            break
        i, j = pivot
        matrix[rank], matrix[i] = matrix[i], matrix[rank]
        for row in matrix:
            row[rank], row[j] = row[j], row[rank]
        while True:
            divisor = matrix[rank][rank]
            for i in range(rank + 1, height):
                if not matrix[i][rank]:
                    continue
                quotient = matrix[i][rank] // divisor
                for j in range(rank, width):
                    matrix[i][j] -= quotient * matrix[rank][j]
                if matrix[i][rank]:
                    matrix[rank], matrix[i] = matrix[i], matrix[rank]
                    break
            else:
                for j in range(rank + 1, width):
                    if not matrix[rank][j]:
                        continue
                    quotient = matrix[rank][j] // divisor
                    for row in matrix:
                        row[j] -= quotient * row[rank]
                    if matrix[rank][j]:
                        for row in matrix:
                            row[rank], row[j] = row[j], row[rank]
                        break
                else:
                    break
        torsion |= abs(matrix[rank][rank]) > 1
        rank += 1
    return rank, torsion


def homology(simplices: set[int]) -> tuple[list[int], list[bool]]:
    dimension = max(simplex.bit_count() for simplex in simplices) - 1
    chains = [
        sorted(simplex for simplex in simplices if simplex.bit_count() == degree + 1)
        for degree in range(dimension + 1)
    ]
    ranks = [0]
    torsion = []
    for low, high in zip(chains, chains[1:]):
        indices = {simplex: i for i, simplex in enumerate(low)}
        matrix = [[0] * len(high) for _ in low]
        for column, simplex in enumerate(high):
            for i, point in enumerate(bits(simplex)):
                matrix[indices[simplex ^ (1 << point)]][column] = (-1) ** i
        rank, has_torsion = boundary_rank_and_torsion(matrix, len(high))
        ranks.append(rank)
        # im(d) is free, so coker(d_next) ≅ H ⊕ im(d).
        torsion.append(has_torsion)
    ranks.append(0)
    torsion.append(False)
    betti = [len(group) - ranks[i] - ranks[i + 1] for i, group in enumerate(chains)]
    return betti, torsion


def reduce_word(word: Iterator[int]) -> Word:
    reduced: list[int] = []
    for symbol in word:
        if reduced and reduced[-1] == -symbol:
            reduced.pop()
        else:
            reduced.append(symbol)
    left, right = 0, len(reduced)
    while left < right - 1 and reduced[left] == -reduced[right - 1]:
        left += 1
        right -= 1
    return tuple(reduced[left:right])


def fundamental_presentation(simplices: set[int]) -> tuple[set[int], list[Word]]:
    """Contract a spanning tree, then eliminate generators occurring once in a relator."""
    parents = {simplex.bit_length() - 1: simplex.bit_length() - 1
               for simplex in simplices if simplex.bit_count() == 1}
    edges = {}
    generators = set()

    def root(point: int) -> int:
        while point != parents[point]:
            point = parents[point]
        return point

    for edge in sorted(simplex for simplex in simplices if simplex.bit_count() == 2):
        a, b = bits(edge)
        a_root, b_root = root(a), root(b)
        if a_root != b_root:
            parents[a_root] = b_root
            edges[a, b] = 0
        else:
            generator = len(generators) + 1
            edges[a, b] = generator
            generators.add(generator)

    relators = []
    for triangle in sorted(simplex for simplex in simplices if simplex.bit_count() == 3):
        a, b, c = bits(triangle)
        word = reduce_word(symbol for symbol in (edges[a, b], edges[b, c], -edges[a, c])
                           if symbol)
        if word:
            relators.append(word)

    # (which letter a relator gives depends on the relator alone, so it is found once per
    # relator, and a substitution rewrites only the relators that have the letter)
    eliminable: dict[Word, int | None] = {}
    while True:
        for index, word in enumerate(relators):
            if word in eliminable:
                symbol = eliminable[word]
            else:
                multiplicity = Counter(abs(symbol) for symbol in word)
                symbol = eliminable[word] = next(
                    (symbol for symbol in word if multiplicity[abs(symbol)] == 1), None)
            if symbol is not None:
                break
        else:
            return generators, relators
        pos = word.index(symbol)
        # g^±1 · rest = 1 after cyclically permuting this relator.
        rest = word[pos + 1 :] + word[:pos]
        inverse = tuple(-letter for letter in reversed(rest))
        substitutions = {symbol: inverse, -symbol: rest}
        generators.remove(abs(symbol))
        relators.pop(index)
        relators = [
            reduced for word in relators
            if (reduced := word if symbol not in word and -symbol not in word else reduce_word(
                replacement for letter in word
                for replacement in substitutions.get(letter, (letter,))
            ))
        ]


def component_invariants(points: int, down: Order) -> ComponentInvariants:
    """Use McCord's weak equivalence with the realization of the order complex."""
    native = None
    try:
        from topology_by_example import _query
        fn = getattr(_query, "poset_component_algebra", None)
    except ImportError:
        fn = None
    if fn is not None and down and points:
        native = fn(len(down), down, points)
    if native is not None:
        betti, tors_divs, n_gens, relators = native
        torsion = [bool(t) for t in tors_divs]
    else:
        simplices = simplicial_core(order_complex(points, down))
        betti, torsion = homology(simplices)
        generators, relators = fundamental_presentation(simplices)
        n_gens = len(generators)
    first_betti = betti[1] if len(betti) > 1 else 0
    simply_connected = None
    abelian = None
    finite = False if first_betti else None
    torsion_free = None
    aspherical = None
    if not relators:
        rank = n_gens
        simply_connected = finite = rank == 0
        abelian = rank <= 1
        torsion_free = True
        if len(betti) <= 2 or rank == 0:
            # For simply connected CW complexes, acyclicity implies contractibility.
            aspherical = not any(betti[2:]) and not any(torsion)
        elif any(betti[2:]) or any(torsion):
            # A K(F_r,1) has the homotopy type of a wedge of circles.
            aspherical = False
    elif n_gens == 1:
        order = gcd(*(len(word) for word in relators))
        simply_connected = torsion_free = order == 1
        abelian = finite = True
        euler = sum((-1)**i * rank for i, rank in enumerate(betti))
        if order * euler != 1:
            aspherical = False
        elif order == 1:
            aspherical = not any(betti[1:]) and not any(torsion)
    elif first_betti or (len(torsion) > 1 and torsion[1]):
        simply_connected = False
    return ComponentInvariants(
        betti, torsion, simply_connected, aspherical, abelian, finite, torsion_free
    )


def all_known(values: Iterator[bool | None]) -> bool | None:
    result = True
    for value in values:
        if value is False:
            return False
        if value is None:
            result = None
    return result


# Coordinates fixed by the beat-point core: removing a beat point is a strong
# deformation retraction that keeps path components (Stong), and the
# fixed-point property passes both ways between a poset and the poset with a
# beat point removed (the argument is recorded in `CORE_INVARIANCE` of
# finite_poset_gap_diagnosis.py). The other coordinates ("decoration
# coordinates") are order-theoretic or automorphism-theoretic, and
# `decoration_values` computes them without any homology.
CORE_INVARIANT = (
    "empty", "connected", "fixed-point-property", "h-space", "simply-connected", "aspherical",
    "abelian-fundamental-group", "finite-fundamental-group", "torsion-free-fundamental-group",
    "acyclic", "rationally-acyclic", "torsion-free-homology", "trivial-first-homology",
    "euler-characteristic-zero",
)
DECORATION_PROPERTIES = tuple(p for p in PROPERTIES if p not in CORE_INVARIANT)


def decoration_values(down: Order, up: Order | None = None, *,
                      check_budget: Callable[[], None] | None = None,
                      with_automorphisms: bool = True) -> Profile:
    """The coordinates other than the core-invariant ones, plus `empty` and `connected`.

    With `with_automorphisms=False` the three automorphism coordinates (rigid,
    abelian homeomorphism group, homeomorphism fixed-point property) are None.
    """
    n = len(down)
    if up is None:
        up = upper_sets(down)
    if with_automorphisms:
        rigid, abelian_aut, homeo_fixed = automorphism_properties(down, up, check_budget=check_budget)
    else:
        rigid = abelian_aut = homeo_fixed = None
    try:
        from topology_by_example._query import poset_decoration_flags as _native_flags
    except ImportError:
        _native_flags = None
    if _native_flags is not None:
        (
            discrete, indiscrete, empty, size_one, almost_discrete, uniquely_homogeneous,
            normal, completely_normal, semiregular, extremally_disconnected, dim_at_most_one,
            connected, hereditarily_connected, hyperconnected, ultraconnected, biconnected_v,
            has_dispersion_point,
        ) = _native_flags(n, down, up)
        return {
            "discrete": discrete, "indiscrete": indiscrete, "empty": empty, "size-one": size_one,
            "almost-discrete": almost_discrete, "uniquely-homogeneous": uniquely_homogeneous,
            "rigid": rigid, "abelian-homeomorphism-group": abelian_aut,
            "normal": normal, "completely-normal": completely_normal,
            "semiregular": semiregular, "extremally-disconnected": extremally_disconnected,
            "dim-at-most-one": dim_at_most_one, "connected": connected,
            "hereditarily-connected": hereditarily_connected, "hyperconnected": hyperconnected,
            "ultraconnected": ultraconnected, "biconnected": biconnected_v,
            "has-dispersion-point": has_dispersion_point,
            "homeomorphism-fixed-point-property": homeo_fixed,
        }
    whole = (1 << n) - 1
    adjacency = tuple(lower | upper for lower, upper in zip(down, up, strict=True))
    connected = next(connected_components(adjacency, whole), 0) == whole
    minima = sum(1 << i for i, lower in enumerate(down) if lower.bit_count() == 1)
    maxima = sum(1 << i for i, upper in enumerate(up) if upper.bit_count() == 1)
    # The cover by principal upsets of minimal points forces this multiplicity.
    # For any other cover, assign each such upset to one member containing it.
    least_counts = [(lower & minima).bit_count() for lower in down]
    discrete = minima == whole

    def biconnected() -> bool:
        # Two connected pieces of size at least two must each contain an edge.
        # In a connected graph, two disjoint edges can be grown into such a partition.
        if not connected:
            return False
        edges = [1 << i | 1 << j for j, row in enumerate(down) for i in bits(row ^ (1 << j))]
        return not any(not left & right for left, right in combinations(edges, 2))

    # Principal upsets must themselves be regular open. The closure of an
    # upset contains exactly the points whose own upsets meet it.
    def regular(upper: int) -> bool:
        closure = sum(1 << i for i, row in enumerate(up) if upper & row)
        interior = sum(1 << i for i, row in enumerate(up) if row & closure == row)
        return interior == upper

    return {
        "discrete": discrete, "indiscrete": n <= 1, "empty": n == 0, "size-one": n == 1,
        "almost-discrete": n - maxima.bit_count() == 1,
        "uniquely-homogeneous": discrete and n <= 2, "rigid": rigid,
        "abelian-homeomorphism-group": abelian_aut,
        "normal": all(count <= 1 for count in least_counts),
        "completely-normal": all(all(adjacency[i] & lower == lower for i in bits(lower))
                                 for lower in down),
        "semiregular": all(regular(upper) for upper in up),
        "extremally-disconnected": all((upper & maxima).bit_count() <= 1 for upper in up),
        "dim-at-most-one": all(count <= 2 for count in least_counts),
        "connected": connected,
        "hereditarily-connected": all(row == whole for row in adjacency),
        "hyperconnected": maxima.bit_count() <= 1,
        "ultraconnected": minima.bit_count() <= 1,
        "biconnected": biconnected(),
        "has-dispersion-point": connected and any(
            all((row & ~(1 << point)).bit_count() == 1
                for i, row in enumerate(adjacency) if i != point)
            for point in range(n)
        ),
        "homeomorphism-fixed-point-property": homeo_fixed,
    }


def evaluate(down: Order, *, check_budget: Callable[[], None] | None = None,
             has_fixed_point_free_map: Callable[[Order, Order], bool] | None = None) -> Profile:
    """All coordinates; `has_fixed_point_free_map` may replace the built-in backtracking search."""
    n = len(down)
    whole = (1 << n) - 1
    up = upper_sets(down)
    local = decoration_values(down, up, check_budget=check_budget)
    adjacency = tuple(lower | upper for lower, upper in zip(down, up, strict=True))
    components = list(connected_components(adjacency, whole))
    cores = [beat_core(component, down, up) for component in components]
    homeo_fixed = local["homeomorphism-fixed-point-property"]
    invariants = []
    for core in cores:
        if check_budget is not None:
            check_budget()
        invariants.append(component_invariants(core, down))
    rationally_acyclic = len(invariants) == 1 and not any(invariants[0].betti[1:])
    # Finite-poset Lefschetz gives a fixed point when the space is rationally acyclic.
    fixed = (
        homeo_fixed and len(cores) == 1
        and (rationally_acyclic or not (
            has_fixed_point_free_map(down, up) if has_fixed_point_free_map is not None
            else fixed_point_free_map(down, up, check_budget=check_budget)))
    )
    torsion_free_homology = not any(any(invariant.torsion) for invariant in invariants)
    homotopy = {
        "fixed-point-property": fixed,
        "h-space": any(core.bit_count() == 1 for core in cores),
        "simply-connected": invariants[0].simply_connected if len(invariants) == 1 else False,
        "aspherical": all_known(component.aspherical for component in invariants),
        "abelian-fundamental-group": all_known(
            component.abelian_fundamental_group for component in invariants),
        "finite-fundamental-group": all_known(
            component.finite_fundamental_group for component in invariants),
        "torsion-free-fundamental-group": all_known(
            component.torsion_free_fundamental_group for component in invariants),
        "acyclic": rationally_acyclic and torsion_free_homology,
        "rationally-acyclic": rationally_acyclic,
        "torsion-free-homology": torsion_free_homology,
        "trivial-first-homology": all(len(rank) < 2 or (rank[1] == 0 and not torsion[1])
                                      for rank, torsion, *_ in invariants),
        "euler-characteristic-zero": sum((-1)**i * value for rank, *_ in invariants
                                         for i, value in enumerate(rank)) == 0,
    }
    return {p: local[p] if p in local else homotopy[p] for p in PROPERTIES}


def covers(down: Order) -> list[list[int]]:
    relations = []
    for point, lower in enumerate(down):
        predecessors = lower ^ (1 << point)
        for below in bits(predecessors):
            if not any(down[i] & (1 << below) for i in bits(predecessors ^ (1 << below))):
                relations.append([below, point])
    return relations


def run(max_points: int) -> dict:
    witnesses = {}
    sizes = []
    for n, layer in enumerate(posets_by_size(max_points)):
        before = len(witnesses)
        for order in layer:
            values = evaluate(order)
            signature = tuple(values.values())
            if signature not in witnesses:
                witnesses[signature] = {"n": n, "covers": covers(order), "values": values}
        sizes.append({
            "n": n, "posets": len(layer), "new_signatures": len(witnesses) - before,
        })
    return {
        "max_points": max_points,
        "properties": list(PROPERTIES),
        "sizes": sizes,
        "witnesses": list(witnesses.values()),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-points", type=int, default=7, help="largest poset size (default 7)")
    parser.add_argument("--output", "-o", type=Path, help="write JSON to this file instead of stdout")
    args = parser.parse_args()
    if args.max_points < 0:
        parser.error("--max-points must be nonnegative")
    document = json.dumps(run(args.max_points), indent=2) + "\n"
    if args.output:
        args.output.write_text(document, encoding="utf-8")
    else:
        print(document, end="")


if __name__ == "__main__":
    main()

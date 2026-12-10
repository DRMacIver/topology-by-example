"""Exhaustively search small finite T₀ spaces using their specialization posets.

Open sets are upper sets. Output contains one smallest example per observed
signature. A null value means the algebraic calculation did not decide that
coordinate; it does not mean the property fails. The search is exploratory,
and its certificates have not been replayed by Lean.
"""

from __future__ import annotations

import argparse
from collections import Counter
from collections.abc import Callable, Iterator
from itertools import combinations, product
import json
from math import gcd
from pathlib import Path
from typing import NamedTuple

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


def automorphism_properties(down: Order, up: Order, *,
                            check_budget: Callable[[], None] | None = None) -> tuple[bool, bool, bool]:
    rigid, pair = automorphism_group(down, up, check_budget=check_budget)
    derangements = automorphisms(down, up, fixed_point_free=True, check_budget=check_budget)
    return rigid, pair is None, next(derangements, None) is None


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
    """Use elementary collapses to keep the algebraic computations small."""
    remaining = set(simplices)
    while True:
        cofaces: dict[int, list[int]] = {}
        for simplex in sorted(remaining):
            for point in bits(simplex):
                face = simplex ^ (1 << point)
                if face:
                    cofaces.setdefault(face, []).append(simplex)
        for face, extensions in cofaces.items():
            if len(extensions) == 1:
                remaining.remove(face)
                remaining.remove(extensions[0])
                break
        else:
            return remaining


def boundary_rank_and_torsion(matrix: list[list[int]], width: int) -> tuple[int, bool]:
    """Diagonalize by unimodular Euclidean operations over ℤ.

    Divisibility between diagonal entries is unnecessary: rank and whether
    the cokernel has torsion are invariant under the row/column operations.
    """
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

    while True:
        for index, word in enumerate(relators):
            multiplicity = Counter(abs(symbol) for symbol in word)
            symbol = next((symbol for symbol in word if multiplicity[abs(symbol)] == 1), None)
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
            if (reduced := reduce_word(
                replacement for letter in word
                for replacement in substitutions.get(letter, (letter,))
            ))
        ]


def component_invariants(points: int, down: Order) -> ComponentInvariants:
    """Use McCord's weak equivalence with the realization of the order complex."""
    simplices = simplicial_core(order_complex(points, down))
    betti, torsion = homology(simplices)
    generators, relators = fundamental_presentation(simplices)
    first_betti = betti[1] if len(betti) > 1 else 0
    simply_connected = None
    abelian = None
    finite = False if first_betti else None
    torsion_free = None
    aspherical = None
    if not relators:
        rank = len(generators)
        simply_connected = finite = rank == 0
        abelian = rank <= 1
        torsion_free = True
        if len(betti) <= 2 or rank == 0:
            # For simply connected CW complexes, acyclicity implies contractibility.
            aspherical = not any(betti[2:]) and not any(torsion)
        elif any(betti[2:]) or any(torsion):
            # A K(F_r,1) has the homotopy type of a wedge of circles.
            aspherical = False
    elif len(generators) == 1:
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


def evaluate(down: Order, *, check_budget: Callable[[], None] | None = None,
             has_fixed_point_free_map: Callable[[Order, Order], bool] | None = None) -> Profile:
    """All coordinates; `has_fixed_point_free_map` may replace the built-in backtracking search."""
    n = len(down)
    whole = (1 << n) - 1
    up = upper_sets(down)
    adjacency = tuple(lower | upper for lower, upper in zip(down, up, strict=True))
    components = list(connected_components(adjacency, whole))
    cores = [beat_core(component, down, up) for component in components]
    minima = sum(1 << i for i, lower in enumerate(down) if lower.bit_count() == 1)
    maxima = sum(1 << i for i, upper in enumerate(up) if upper.bit_count() == 1)
    # The cover by principal upsets of minimal points forces this multiplicity.
    # For any other cover, assign each such upset to one member containing it.
    least_counts = [(lower & minima).bit_count() for lower in down]
    connected = len(components) <= 1
    discrete = minima == whole
    chain = all(row == whole for row in adjacency)
    # Two connected pieces of size at least two must each contain an edge.
    # In a connected graph, two disjoint edges can be grown into such a partition.
    edges = [1 << i | 1 << j for j, row in enumerate(down) for i in bits(row ^ (1 << j))]
    biconnected = connected and not any(not left & right for left, right in combinations(edges, 2))

    # Principal upsets must themselves be regular open. The closure of an
    # upset contains exactly the points whose own upsets meet it.
    def regular(upper: int) -> bool:
        closure = sum(1 << i for i, row in enumerate(up) if upper & row)
        interior = sum(1 << i for i, row in enumerate(up) if row & closure == row)
        return interior == upper

    rigid, abelian_aut, homeo_fixed = automorphism_properties(down, up, check_budget=check_budget)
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
    return dict(zip(PROPERTIES, (
        discrete, n <= 1, n == 0, n == 1, n - maxima.bit_count() == 1,
        discrete and n <= 2, rigid, abelian_aut,
        all(count <= 1 for count in least_counts),
        all(all(adjacency[i] & lower == lower for i in bits(lower)) for lower in down),
        all(regular(upper) for upper in up),
        all((upper & maxima).bit_count() <= 1 for upper in up),
        all(count <= 2 for count in least_counts),
        connected, chain, maxima.bit_count() <= 1, minima.bit_count() <= 1,
        biconnected,
        connected and any(
            all((row & ~(1 << point)).bit_count() == 1
                for i, row in enumerate(adjacency) if i != point)
            for point in range(n)
        ),
        fixed, homeo_fixed, any(core.bit_count() == 1 for core in cores),
        invariants[0].simply_connected if len(invariants) == 1 else False,
        all_known(component.aspherical for component in invariants),
        all_known(component.abelian_fundamental_group for component in invariants),
        all_known(component.finite_fundamental_group for component in invariants),
        all_known(component.torsion_free_fundamental_group for component in invariants),
        rationally_acyclic and torsion_free_homology, rationally_acyclic,
        torsion_free_homology,
        all(len(rank) < 2 or (rank[1] == 0 and not torsion[1])
            for rank, torsion, *_ in invariants),
        sum((-1)**i * value for rank, *_ in invariants for i, value in enumerate(rank)) == 0,
    ), strict=True))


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

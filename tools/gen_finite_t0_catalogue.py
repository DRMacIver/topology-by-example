"""Finite T₀ catalogue data and checks."""

from __future__ import annotations

import argparse
from functools import partial
import json
from pathlib import Path
import subprocess

import gen_finite_t0_compact as compact
import gen_finite_t0_seifert_rows as seifert
import gen_finite_t0_joined_row as joined
import gen_finite_t0_split_sphere as split
import gen_finite_t0_small_klein as small_klein
import gen_finite_t0_small_groups as small_groups
import gen_finite_t0_paired_orders as paired
import gen_finite_t0_bubble_rows as bubble
import gen_finite_t0_seam_rows as seam
import gen_finite_t0_klein_circles as klein_circles

LIMIT = 1000
DECORATED_MODELS = {w | bits for w in seam.BASE_WORDS for bits in (0, 1024, 1024 | 128)}
DECORATED_MODELS.update(word | bits for word, *_ in paired.FAMILIES
                        for bits in (1024, 1024 | 128))
SMALL_ORDERS = {
    **{f"SeamRows{i}": partial(seam.rows, i) for i in range(4)},
    "BubbleRows": bubble.rows,
    **{f"PairedOrders{i}": partial(paired.rows, i) for i in range(len(paired.FAMILIES))},
    "SmallKlein": small_klein.rows,
    "SmallGroups": small_groups.rows,
    "SmallGroupsEight": small_groups.eight_rows,
    "KleinCircles": klein_circles.rows,
    "SeifertRows": seifert.rows,
    "JoinedRow": joined.rows,
    "SplitRows": split.rows,
    "SplitJoinedRows": split.joined_rows,
}
# The wedge identifies a single maximum of each summand.
SPLIT_WEDGES = {
    1150297280: ("FixedWedge.splitMoving", 211 + 113 - 1, 77 + 41 - 1),
    77079744: ("FixedWedge.splitKlein", 34 + 33 - 1, 18 + 17 - 1),
    1687692480: ("FixedWedge.splitFree", 114 + 113 - 1, 42 + 41 - 1),
    1150821568: ("FixedWedge.splitTorsion", 214 + 113 - 1, 78 + 41 - 1),
    3836740800: ("FixedWedge.isolatedFree", 114 + 113, 42 + 41),
    3299869888: ("FixedWedge.isolatedTorsion", 214 + 113, 78 + 41),
}
# A rigid acyclic Higman order joined to a fixed-point model of the circle.
ACYCLIC_WEDGES = compact.MARKED_WEDGES | {2761434304: (2090345664, 2778211520)}
# Use the uncut torsion summand first and the semiregular completion second.
HOMOLOGY_WEDGES = {2216174784: (1465398464, 2753045696)}
WEDGES = ACYCLIC_WEDGES | compact.FIXED_WEDGES | HOMOLOGY_WEDGES


def direct_wedges(p: compact.Plan) -> dict[int, tuple[int, int, int]]:
    """Choose two largest principal ideals and certify connectivity off the left point."""
    roots = p.direct.keys() - compact.MARKED - compact.STRUCTURAL.keys() - compact.FIXED_WEDGES.keys()
    result = {}
    for w, (x, y) in sorted(WEDGES.items()):
        if w not in p.direct or (x & y & 1088) != 1088 or y & 256:
            continue
        a = compact.wedges.source_code(p.direct[x])
        if w not in HOMOLOGY_WEDGES and not (y & ~x & (1 << 26)) and (
                y not in roots | compact.FENCED_SEEDS.keys() or len(a) <= p.direct[y].points):
            continue
        i = max(range(len(a)), key=lambda k: a[k].bit_count())
        start = 0 if i else 1
        seen = 1 << start
        goal = ((1 << len(a)) - 1) ^ (1 << i)
        for steps in range(len(a)):
            if seen == goal:
                result[w] = i, start, steps
                break
            prev = seen
            for k, mask in enumerate(a):
                if prev & (1 << k):
                    seen |= mask
                elif prev & mask:
                    seen |= 1 << k
            seen &= goal
            if seen == prev:
                break
    return result


def fence(down: tuple[int, ...]) -> tuple[list[int], list[int], list[int]]:
    """Walk through all points, using common lower bounds to join adjacent peaks."""
    neighbours = [{j for j, b in enumerate(down) if i != j and a & b}
                  for i, a in enumerate(down)]
    remaining = set(range(len(down)))
    peaks = [min(remaining, key=lambda i: (len(neighbours[i]), i))]
    remaining.remove(peaks[0])
    while remaining:
        # Seek the nearest unvisited vertex, preferring low remaining degree.
        paths = [[peaks[-1]]]
        seen = set(paths[0])
        for path in paths:
            i = path[-1]
            options = neighbours[i] & remaining
            if options:
                j = min(options, key=lambda k: (len(neighbours[k] & remaining), k))
                peaks.extend(path[1:] + [j])
                remaining.remove(j)
                break
            for j in sorted(neighbours[i] - seen):
                paths.append(path + [j])
                seen.add(j)
        else:
            raise ValueError("A single path cannot visit all components")
    valleys = [(down[i] & down[j]).bit_length() - 1 for i, j in zip(peaks, peaks[1:])]
    valleys.append(peaks[-1])
    return peaks, valleys, [peaks.index(i) for i in range(len(down))]


# Properties inherited by retracts: abelian, finite and torsion-free fundamental
# group, torsion-free homology and trivial first homology.
RETRACT_MASK = sum(1 << i for i in (24, 25, 26, 29, 30))


def distinct_sum(x: int, y: int) -> int | None:
    """Mirror FastSum.distinctSum for two nondiscrete certified models."""
    if x & 8193 != 8192 or y & 1:
        return None
    if not (y & ~x & RETRACT_MASK):
        return None
    if not ((x | y) & (1 << 31) or x & y & (1 << 28)):
        return None
    return (x & y & (compact.unions.BOTH | (1 << 31))) | ((x | y) & compact.unions.EITHER)


_SMALLER_PLAN_CACHE: list[tuple[compact.Plan, tuple[compact.Plan, dict[int, tuple[int, int]]]]] = []


def smaller_plan(p: compact.Plan) -> tuple[compact.Plan, dict[int, tuple[int, int]]]:
    """Find short derivations with known point and maximum counts.

    Keep the coverage proof as a fallback for constructions outside this cost
    model. Caps and rigid completions use the maximum count, so retain
    it alongside the size. This is a heuristic for choosing witnesses.
    """
    for cached_in, (res_plan, res_costs) in _SMALLER_PLAN_CACHE:
        if cached_in == p:
            return compact.Plan(**{k: v.copy() for k, v in vars(res_plan).items()}), dict(res_costs)
    in_snap = compact.Plan(**{k: v.copy() for k, v in vars(p).items()})
    roots = p.direct.keys() - compact.MARKED - compact.STRUCTURAL.keys() - compact.FIXED_WEDGES.keys()
    sources = {w: p.direct[w] for w in sorted(roots)}
    codes = compact.unions.codes(sources, projected=True)
    assert codes.keys() == roots
    result = compact.Plan(**{k: v.copy() for k, v in vars(p).items()})
    costs = compact.FENCED_SEEDS.copy()
    for w, down in codes.items():
        below = 0
        for i, mask in enumerate(down):
            below |= mask & ~(1 << i)
        costs[w] = len(down), len(down) - below.bit_count()

    ds_index = None

    def offer(w: int | None, n: int, m: int, edges: dict,
              source: int | tuple[int, int] | compact.doubles.Source) -> None:
        if w is None or w in roots or n > LIMIT or (n, m) >= costs.get(w, (LIMIT + 1, 0)):
            return
        assert w in allowed
        for group in vars(result).values():
            group.pop(w, None)
        edges[w] = source
        costs[w] = n, m
        if ds_index is not None:
            ds_index.note_cost(w, n, m)
        queue.append(w)

    allowed = p.words()
    wedges: dict[int, list[tuple[int, int]]] = {}
    for w in direct_wedges(p):
        x, y = WEDGES[w]
        wedges.setdefault(y, []).append((w, x))
    queue = sorted(costs)
    # Replace oversized recipes only in the concrete catalogue. The original
    # coverage derivation continues to determine the full set of target words.
    for name, orders in SMALL_ORDERS.items():
        for w, down in sorted(orders().items()):
            n = len(down)
            m = sum(not any(b >> i & 1 for b in down[i + 1:]) for i in range(n))
            source = compact.doubles.Source(n, w, name)
            offer(w, n, m, result.direct, source)
            if w not in DECORATED_MODELS and result.direct.get(w) == source:
                sources[w] = source
    for w, (_, n, m) in SPLIT_WEDGES.items():
        offer(w, n, m, result.direct, compact.doubles.Source(n, w, "SplitWedges"))
    # Only direct codes can use the order and Euler checks.
    data = compact.unions.metrics(sources)
    for w, (n, x, y) in sorted(compact.unions.candidates(data).items()):
        offer(w, n, costs[x][1] + costs[y][1], result.pairs, (x, y))
    # Keep a cheapest representative per combination of relevant coordinates.
    # The left summand must be connected. Either side can improve.
    connected: dict[int, tuple[int, int, int]] = {}
    partners: dict[int, tuple[int, int, int]] = {}
    relevant = compact.unions.BOTH | compact.unions.EITHER | (1 << 28) | (1 << 31)
    try:
        from topology_by_example._query import DistinctSumIndex as _NativeDistinctSumIndex
    except ImportError:
        _NativeDistinctSumIndex = None
    ds_index = (
        _NativeDistinctSumIndex(
            relevant, RETRACT_MASK, compact.unions.BOTH, compact.unions.EITHER, LIMIT
        )
        if _NativeDistinctSumIndex is not None
        else None
    )
    if ds_index is not None:
        for w, (cn, cm) in costs.items():
            ds_index.note_cost(w, cn, cm)
        for r in roots:
            ds_index.note_cost(r, 0, 0)

    def combine(a: int, b: int) -> None:
        w = distinct_sum(a, b)
        if w is not None:
            offer(w, costs[a][0] + costs[b][0], costs[a][1] + costs[b][1], result.pairs, (a, b))

    # Improvements append to the queue, including improvements of previous inputs.
    for x in queue:
        n, m = costs[x]
        for w, left in wedges.get(x, []):
            a, b = costs[left]
            offer(w, n + a - 1, m + b - 1, result.direct, p.direct[w])
        if not x & 1:
            if ds_index is not None:
                for w, ns, ms, a, b in ds_index.update(x, n, m):
                    offer(w, ns, ms, result.pairs, (a, b))
            else:
                key = x & relevant
                candidate = n, m, x
                if x & 8192 and (key not in connected or candidate < connected[key]):
                    connected[key] = candidate
                    for _, _, y in partners.values():
                        combine(x, y)
                if key not in partners or candidate < partners[key]:
                    partners[key] = candidate
                    for _, _, y in connected.values():
                        combine(y, x)
        for w in compact.unions.caps({x}):
            if x & 64 and not x & 4096:
                offer(w, n + 1, m, result.fans, (x, 1))
            else:
                offer(w, n + m, m, result.caps, x)
        offer(compact.doubles.double(x, connected_only=False), 2 * n, 2 * m, result.copies, x)
        if (x in roots and x & (8192 | 4096 | 64) == 8192
                and (target := compact.rigid(x)) is not None and target not in roots):
            peaks, _, _ = fence(codes[x])
            base = n + 2 * len(peaks)
            offer(target, 2 * base - m, base, result.fences, x)
        if x & 64 and not x & 4096:
            # Rigid inputs need no orbit labels. Connected ones have no isolated
            # points and can omit the first set of leaves.
            size, maxima = (4 * n - m, 2 * n) if x & 8192 else (7 * n, 4 * n)
            offer(compact.rigid(x), size, maxima, result.rigid, x)
        if not x & (256 | 2048 | 4096):
            # All automorphisms fix the common predecessor of the tips.
            # Three tips force noncommutativity even on a nonrigid input.
            base = (x & ~192) | 1048576
            if x & 64:
                offer(base | 128, n + 2, m + 1, result.fans, (x, 2))
            offer(base, n + 3, m + 2, result.fans, (x, 3))
        offer(compact.twin(x), 3 * n, 2 * n, result.twins, x)
        # Recover the rigid second factor, or lift noncommuting automorphisms.
        if x & 1088 == 1088 or not x & 128:
            for op, f, edges in ((compact.circle, 4, result.circles),
                                 (compact.sphere, 6, result.spheres)):
                if (w := op(x, bool(x & 128))) is not None:
                    offer(w & ~1024, f * n, 2 * m, edges, x)
                    if x & 1024:
                        # Maxima of the second factor suffice to separate the first.
                        leaves = (f - 2) * m
                        offer(w, f * n + leaves, 2 * m + leaves, edges, x)
                        if x & 64:
                            # Break all level swaps in a single nonmaximal fibre.
                            leaves += f // 2
                            offer(compact.rigid(w), f * n + leaves, 2 * m + leaves, edges, x)
                    else:
                        offer(w, 2 * f * n - 2 * m, f * n, edges, x)
        offer(compact.circle(x, False), 12 * n, 8 * n, result.circles, x)
        offer(compact.sphere(x, False), 18 * n, 12 * n, result.spheres, x)
    if len(_SMALLER_PLAN_CACHE) >= 4:
        _SMALLER_PLAN_CACHE.pop(0)
    _SMALLER_PLAN_CACHE.append((in_snap, (compact.Plan(**{k: v.copy() for k, v in vars(result).items()}), dict(costs))))
    return result, costs


def check_sizes(p: compact.Plan) -> None:
    """Require the complete plan to agree with every built Lean enumeration."""
    plan, costs = smaller_plan(p)
    words = costs.keys()
    if words != plan.words():
        raise ValueError("The size model must cover every catalogue word")
    lean = compact.doubles.DIRECTORY.parents[1]
    export = lean.parent / "tools/export_finite_t0_catalogue.lean"
    result = subprocess.run(
        ["lake", "env", "lean", "--run", str(export), "--all-sizes"],
        cwd=lean, text=True, stdout=subprocess.PIPE, check=True,
    )
    rows = [json.loads(line) for line in result.stdout.splitlines()]
    sizes = {entry["word"]: entry["size"] for entry in rows}
    if sizes.keys() != words or len(rows) != len(words):
        raise ValueError("Lean returned missing, unexpected or duplicate words")
    for w, (n, _) in costs.items():
        if sizes[w] != n:
            raise ValueError(f"Word {w} has {sizes[w]} points, predicted {n}")
    small = sum(n < 200 for n in sizes.values())
    within = sum(n <= LIMIT for n in sizes.values())
    print(f"Lean enumerated {len(words)} witnesses, {small} below 200, {within} at most {LIMIT}.")
    largest = max(sizes.values())
    maxima = sorted(w for w in sizes if sizes[w] == largest)
    print(f"Largest witness has {largest} points for {maxima}.")
    if within != len(words):
        raise ValueError("A planned witness exceeded the point limit")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check-sizes", action="store_true", help="compare all sizes to compiled models")
    parser.parse_args()
    check_sizes(compact.plan())

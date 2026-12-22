"""Finite T₀ compact data and checks."""

from __future__ import annotations

from collections import Counter
from dataclasses import dataclass, field
from functools import cache
from pathlib import Path

import gen_finite_t0_doubles as doubles
import gen_finite_t0_extensions as extensions
import gen_finite_t0_low_dim as low_dim
import gen_finite_t0_torsion_wedges as torsion
import gen_finite_t0_unions as unions
import gen_finite_t0_wedges as wedges

PREFIX = "TopologyByExample.FinitePoset."
MODULE = "TopologyByExample.Wip.FiniteT0Reduced"
CHECK = "(by decide +kernel)"

# Structural proofs yield membership directly, without a Code for pair checks.
# Size estimates are used only to prioritize smaller derivations. The free
# union consists of two cylinders intersecting in a torus. Orbit marking
# at most doubles its size at each bit and at four additional decorations.
FREE_UNION = 2 * (161**2 + 4) * 4 - 4**2
HIGMAN_CROSS = 2 * 161 * 6 - 6**2
PAIRED = FREE_UNION + 2 * (HIGMAN_CROSS - 1)
# Attach a pair of rationally acyclic degree-two cylinders at exchanged points.
DEGREE_SIZE = 8 * 161 + 16 + 32 + 161 + 4
TORSION_ZERO = FREE_UNION + 2 * (DEGREE_SIZE - 1)
TORSION_NEGATIVE = PAIRED + 2 * (DEGREE_SIZE - 1)


def symmetry_cost(n: int, abelian: bool) -> int:
    return n << (n.bit_length() + 4) if abelian else 3 * n


# A maximum of each summand is identified before rigid marking.
FIXED_WEDGES = {
    2216174784: (2753044672, 1465398464),
    270017728: (2090345664, 320349376),
}


# The acyclic left summand preserves the right summand's homology and Euler
# characteristic. Unlike a checked order, the marked wedge does not come
# with a cardinality certificate. Use distinct_pair for sums involving it.
MARKED_WEDGES = {
    **{wedges.target(v): (wedges.LEFT, v) for group in wedges.RIGHT for v in group},
    **{torsion.target(v): (torsion.LEFT, v) for v in torsion.SITES},
    # Perfect finite fundamental group and simply connected right summand.
    1108354240: (torsion.LEFT, 1196438720),
    1108878528: (torsion.LEFT, 1196958912),
    1645225152: (torsion.LEFT, 1733309632),
    1645749440: (torsion.LEFT, 1733829824),
    3256362176: (torsion.LEFT, 3344446656),
    3792708800: (torsion.LEFT, 3880793280),
    3793233088: (torsion.LEFT, 3881317568),
}


MARKED_EXTENSIONS = {extensions.target(w): w for w in extensions.PATHS}
MARKED = MARKED_WEDGES.keys() | MARKED_EXTENSIONS.keys()


# The mapping cylinder has 16 + 4 + 161 points before marking.
ATTACHMENT_SUMMAND = 1465398464
# Each of the N + 3 rounds subdivides two edges, adding four points.
TORUS_SIZE = 2 * 161 * 4 + 16
FIXED_TORUS = TORUS_SIZE + 4 * (TORUS_SIZE + 3)
# Point and maximum counts of small structural seeds.
FENCED_SEEDS = {
    1687167168: (191, 32), 1687167104: (192, 33),
    1686118528: (190, 32), 1686119552: (348, 190), 1687168192: (538, 285),
    1419256000: (167, 25), 1419257024: (309, 167),
    18359488: (158, 84), 2165843136: (221, 117), 2778211520: (63, 33),
    613950656: (121, 63), 76555456: (179, 93),
    345515200: (877, 449), 337126592: (983, 507),
}
STRUCTURAL = {
    **{w: ("FastPinnedDouble", f"DoubleCylinder.HigmanDouble.{name}", FENCED_SEEDS[w][0])
       for w, name in [(1687167168, "single"), (1687167104, "pair")]},
    **{w: ("FastDoubleRows", f"DoubleCylinder.HigmanDouble.{name}", FENCED_SEEDS[w][0])
       for w, name in [(1686118528, "witness"), (1686119552, "semi"), (1687168192, "separate")]},
    18359488: ("FastFixedAbelian", "FixedAbelian.nonzero", FENCED_SEEDS[18359488][0]),
    2165843136: ("FastFixedAbelian", "FixedAbelian.zero", FENCED_SEEDS[2165843136][0]),
    2778211520: ("FastFixedCircle", "FixedCircle.witness", FENCED_SEEDS[2778211520][0]),
    76555456: ("FastKleinRows", "PerfectWedge.rigidKlein", FENCED_SEEDS[76555456][0]),
    613950656: ("FastJoinRows", "DoubleCylinder.JoinRows.circleNegative", FENCED_SEEDS[613950656][0]),
    **{word: ("FastJoinRows", f"DoubleCylinder.JoinRows.{name}", symmetry_cost(size, True))
       for word, name, size in [
           (2761434304, "circleZero", 161 + 10),
           (2224563392, "kleinZero", FIXED_TORUS + 181 - 1),
           (77079744, "kleinNegative", 2 * FIXED_TORUS + 181 - 2),
           (3835176128, "freeZero", FIXED_TORUS),
           (1687692480, "freeNegative", 2 * FIXED_TORUS - 1),
           (3298305216, "torsionZero", FIXED_TORUS + DEGREE_SIZE - 1),
           (1150821568, "torsionNegative", 2 * FIXED_TORUS + DEGREE_SIZE - 2),
       ]},
    1419256000: ("FastBundleRows", "BundleAttachment.witness", FENCED_SEEDS[1419256000][0]),
    1419257024: ("FastBundleRows", "BundleAttachment.semi", FENCED_SEEDS[1419257024][0]),
    # Two products of the Higman model with a circle and the seven-point overlap.
    2081957056: ("FastPuncturedRows", "DoubleCylinder.Punctured.witness",
                 symmetry_cost(2 * 161 * 4 + 7, True)),
    345515200: ("FastAttachmentRows", "DoubleCylinder.KleinAttachment.asphericalRow",
                FENCED_SEEDS[345515200][0]),
    337126592: ("FastAttachmentRows", "attachedWedge", FENCED_SEEDS[337126592][0]),
    **{word + (128 if ab else 0): (
        "FastTorsionRows", f"(PerfectWedge.torsion{name} {str(eu).lower()} {str(ab).lower()})",
        symmetry_cost(size, ab))
       for word, name, eu, size in [
           (1149248512, "Connected", False, TORSION_NEGATIVE),
           (3296732160, "Connected", True, TORSION_ZERO),
           (1151337472, "Isolated", False, TORSION_ZERO + 2),
           (3298821120, "Isolated", True, TORSION_NEGATIVE + 2)]
       for ab in (False, True)},
    **{75506688 + (128 if ab else 0): ("FastKleinRows",
                                      f"(PerfectWedge.kleinRow {str(ab).lower()})",
                                      symmetry_cost(3 * 16 - 2, ab))
       for ab in (False, True)},
    **{word + (128 if ab else 0): ("FastPerfectRows",
                                   f"(PerfectWedge.{name} {str(ab).lower()})",
                                   symmetry_cost(size, ab))
       for word, name, size in [(3835692032, "isolated", PAIRED + 2)]
       for ab in (False, True)},
    3833603072: ("FastFreeCross", "(HigmanAspherical.FreeSeam.witness false)", symmetry_cost(FREE_UNION, False)),
    3833603200: ("FastFreeCross", "(HigmanAspherical.FreeSeam.witness true)",
                 symmetry_cost(FREE_UNION, True)),
    3833594880: ("FastHigmanRows", "HigmanAspherical.double_twins", 3 * 2 * HIGMAN_CROSS),
}


@dataclass
class Plan:
    direct: dict[int, doubles.Source]
    copies: dict[int, int]
    pairs: dict[int, tuple[int, int]]
    caps: dict[int, int]
    twins: dict[int, int]
    rigid: dict[int, int]
    spheres: dict[int, int]
    circles: dict[int, int]
    fans: dict[int, tuple[int, int]] = field(default_factory=dict)
    fences: dict[int, int] = field(default_factory=dict)

    def unary(self) -> dict[int, int]:
        fans = {w: x for w, (x, _) in self.fans.items()}
        return self.copies | self.twins | self.rigid | self.spheres | self.circles | fans | self.fences

    def words(self) -> set[int]:
        return (self.direct.keys() | self.pairs.keys() | self.caps.keys() | self.unary().keys())


def twin(w: int) -> int | None:
    """Mirror Twins.word on spaces that are neither normal nor extremally disconnected."""
    if w & ((1 << 8) | (1 << 11)):
        return None
    return (w & ~192) | 1024 | ((w & 64) << 1)


def rigid(w: int) -> int | None:
    """Use the semiregular construction when dimension is greater than one."""
    if w & ((1 << 8) | (1 << 11)):
        return None
    return (w & 4293406720) | 192 | (1 << 20) | (0 if w & 4096 else 1024)


def sphere(w: int, abelian: bool) -> int | None:
    """Multiply a connected nonnormal nonaspherical space by the six-point sphere."""
    if w & ((1 << 8) | (1 << 13) | (1 << 23)) != 1 << 13:
        return None
    return (9344 if abelian else 9216) | (3879731200 & w)


def circle(w: int, abelian: bool) -> int | None:
    """A circle factor preserves asphericity and makes the Euler characteristic zero."""
    if w & ((1 << 8) | (1 << 13)) != 1 << 13:
        return None
    return (9344 if abelian else 9216) | (1 << 31) | (629145600 & w)


def closure(words: set[int], *, connected_only: bool = False, rigidify: bool = True) -> set[int]:
    """Close under the unary constructions, including iterated twins."""
    try:
        from topology_by_example._query import compact_closure as _native_closure
    except ImportError:
        _native_closure = None
    if _native_closure is not None:
        return set(_native_closure(list(words), connected_only, rigidify))
    seen = set(words)
    queue = list(seen)
    while queue:
        w = queue.pop()
        for v in (doubles.double(w, connected_only=connected_only), twin(w),
                  rigid(w) if rigidify else None):
            if v is not None and v not in seen:
                seen.add(v)
                queue.append(v)
    # A cap can always be applied last. Twins ignore the semiregularity
    # coordinate and doubling commutes with capping on the eligible words.
    return seen | unions.caps(seen).keys()


def compose(direct: dict[int, doubles.Source], data: dict[int, tuple[int, int]]) -> Plan:
    """Build a proof forest, reusing earlier roots and sharing intermediate rows."""
    p = Plan(direct, {}, {}, {}, {}, {}, {}, {})
    pairs = unions.candidates({w: data[w] for w in direct if w in data})
    reached = set(direct)

    def expand(roots: list[int], *, mark: bool = False) -> None:
        for w in roots:
            for child, edges in [(doubles.double(w, connected_only=False), p.copies),
                                 (twin(w), p.twins), (rigid(w) if mark else None, p.rigid)]:
                if child is None or child in reached:
                    continue
                if mark and not child & 3328 and (child | 1024) in reached:
                    continue
                edges[child] = w
                reached.add(child)
                roots.append(child)

    expand(sorted(direct, key=lambda x: (direct[x].points, x)))
    # A pair proof may involve an Euler calculation. Prefer deriving
    # the same word from an existing root or a cap if possible.
    for w in sorted(pairs, key=lambda x: (not x & 1024, pairs[x], x)):
        if w in reached or (not w & 3328 and (w | 1024) in reached):
            continue
        _, x, y = pairs[w]
        p.pairs[w] = (x, y)
        reached.add(w)
        expand([w])
    # A rigidification adds many leaves. Prefer all earlier constructions,
    # including a single cap on a semiregular row, before marking any points.
    expand(sorted(reached), mark=True)
    # Try products after smaller representatives. Prefer the four-point
    # circle when either factor would work. Both operations are idempotent.
    parents = sorted(reached, key=lambda x: (x not in direct,
                                              direct[x].points if x in direct else 0, x))
    for product, edges in [(circle, p.circles), (sphere, p.spheres)]:
        for w in parents:
            for abelian in (False, True):
                child = product(w, abelian)
                if child is not None and child not in reached:
                    edges[child] = w
                    reached.add(child)
                    expand([child], mark=True)
    p.caps = {w: v for w, v in unions.caps(reached).items() if w not in reached}
    return p


def sources() -> dict[int, doubles.Source]:
    base = torsion.previous_sources()
    for i, (w, down) in enumerate(low_dim.ROWS.items()):
        assert w not in base
        base[w] = doubles.Source(len(down), w, f"FastLowDim{i}")
    for w, (x, y) in FIXED_WEDGES.items():
        assert w not in base
        size = base[x].points + base[y].points - 1
        base[w] = doubles.Source(symmetry_cost(size, True), w, "FastFixedRows")
    for w, (namespace, _, points) in STRUCTURAL.items():
        assert w not in base
        base[w] = doubles.Source(points, w, namespace)
    for i, group in enumerate(torsion.GROUPS):
        for w in group:
            v = torsion.target(w)
            assert v not in base
            n = base[torsion.LEFT].points + base[w].points - 1
            base[v] = doubles.Source(n, v, f"FastTorsionWedges{i}")
    return base


# Small standalone proofs that also replace expensive inputs to sums and doubles.
# Select separately from the initial coverage search so the latter stays stable.
SMALL_SEEDS = (
    17835200, 84943040, 613426368, 621813952, 1108353216, 1196433600, 1733304512,
    2232426688, 2769297600, 2777686208, 3792707776, 3794796736, 3878683840, 3880788160,
)


def plan() -> Plan:
    """The compact plan: computed once in a process (it depends on the tracked data alone and
    takes a second or two), and given to each caller as a plan of its own, with its own dicts
    (their values are immutable)."""
    kept = _plan()
    return Plan(**{k: v.copy() for k, v in vars(kept).items()})


@cache
def _plan() -> Plan:
    base = sources()
    data = unions.metrics(base)
    target = closure(base.keys() | unions.candidates(data).keys())
    assert target <= doubles.allowed()

    # Start with connected rows that cannot be obtained by a cap or
    # twins. Leave cycles of mutually derivable words to the greedy step.
    connected = {w for w in base if w & (1 << 13)}
    seeds = connected - unions.caps(connected).keys() - {twin(w) for w in connected if twin(w) != w}
    # Each wedge theorem takes the row of the right summand as an argument.
    # Rigid semiregular rows can also come from marking nonrigid witnesses.
    # Try removing their standalone certificates. Keep the arguments of the
    # wedge proofs and the rows whose modules are imported in full anyway.
    required = {w for group in wedges.RIGHT for w in group}
    required.update(extensions.PATHS)
    required.update(torsion.SITES)
    required.update(w for pair in MARKED_WEDGES.values() for w in pair)
    required.add(ATTACHMENT_SUMMAND)
    required.update(w for pair in FIXED_WEDGES.values() for w in pair)
    seeds.update(required, STRUCTURAL, FIXED_WEDGES)
    mandatory = seeds - {w for w in seeds - required
                         if base[w].namespace.startswith("Reduced") and rigid(w) == w}
    primary = {w: data[w] for w in sorted(seeds & data.keys())}
    missing = target - closure(seeds | unions.candidates(primary).keys())

    # A disconnected seed can serve many targets when paired with a
    # connected one. Prefer many new rows and small certificates.
    options = {}
    cand_ws = sorted(data.keys() - seeds)
    try:
        from topology_by_example._query import unions_pair_gains_closed as _native_pair_gains
    except ImportError:
        _native_pair_gains = None
    if _native_pair_gains is not None and cand_ws:
        w_items = [(w, data[w][0], data[w][1]) for w in cand_ws]
        p_items = [(x, data[x][0], data[x][1]) for x in primary]
        closed_list = _native_pair_gains(w_items, p_items, unions.BOTH, unions.EITHER)
        for w, closed in zip(cand_ws, closed_list, strict=True):
            options[w] = missing.intersection(closed)
    else:
        for w in cand_ws:
            gains = {w}
            for x in primary:
                gains.update(unions.candidates({w: data[w], x: data[x]}))
            options[w] = missing & closure(gains)
    while missing and options:
        best = max(options, key=lambda w: (len(options[w] & missing) / data[w][0] ** 0.7, -w))
        if not options[best] & missing:
            break
        seeds.add(best)
        missing -= options.pop(best)
    # Some older proofs refer to external codes with no local size data.
    seeds.update(missing)
    # Pairs between two later choices can make an earlier seed redundant.
    # Remove expensive ones first, rechecking all targets after each deletion.
    for w in sorted(seeds - mandatory, key=lambda v: (-base[v].points, v)):
        rest = seeds - {w}
        pairs = unions.candidates({v: data[v] for v in sorted(rest & data.keys())})
        if target <= closure(rest | pairs.keys()):
            seeds = rest
    # Some free actions are already represented by individual certificates.
    # A product may replace one only if all dependent sums can still be proved.
    sphere_rows = {v for w in target for ab in (False, True)
                   if (v := sphere(w, ab)) is not None}
    circle_rows = {v for w in target for ab in (False, True)
                   if (v := circle(w, ab)) is not None}
    expected = closure(target | sphere_rows | circle_rows)

    def build(words: set[int]) -> Plan:
        return compose({w: base[w] for w in sorted(words)}, data)

    result = build(seeds)
    products = sphere_rows | circle_rows
    replaceable = {w for w in seeds - required if (w | 1024) in products
                   and base[w].namespace.startswith("Reduced")}
    for w in sorted(replaceable, key=lambda v: (-base[v].points, v)):
        candidate = build(seeds - {w})
        if candidate.words() == expected:
            seeds.remove(w)
            result = candidate
    for w in SMALL_SEEDS:
        edges = result.caps if w in result.caps else result.rigid
        del edges[w]
        result.direct[w] = base[w]
    assert result.words() == expected
    assert result.words() <= doubles.allowed()
    return result

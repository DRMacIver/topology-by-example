"""Compile the finite T₀ table from a small set of directly checked witnesses.

The default output checks the composition step against existing build products.
With --seeds, also extract the transitive dependencies of the selected declarations
from the old build's Lean reference index. Build the old certificates once before
extraction. The index only selects source lines. Lean checks every retained proof.

Build the checked-in table from lean/ with

    lake build --wfail TopologyByExample.Wip.FiniteT0Compact

To regenerate from the project root after building the original certificates, run
the following with the project Python interpreter (append --check for comparison):

    python tools/gen_finite_t0_compact.py lean/TopologyByExample/Wip/FiniteT0Compact.lean \
        --parts 12 --prefix TopologyByExample.Wip
"""

from __future__ import annotations

import argparse
from collections import Counter
from dataclasses import dataclass, field
import json
from pathlib import Path
import re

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
    for w in sorted(data.keys() - seeds):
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


def row(source: doubles.Source) -> str:
    assert source.word not in MARKED
    return f"{source.namespace}.row{source.word}"


def proof(p: Plan, w: int) -> str:
    if w in p.direct:
        if w in MARKED:
            return f"marked{w}"
        if w in FIXED_WEDGES:
            return f"fixed{w}"
        if w in STRUCTURAL:
            return STRUCTURAL[w][1]
        return row(p.direct[w]) + ".mem"
    if w not in p.pairs:
        if w in p.copies:
            op, x = "double_word", p.copies[w]
        elif w in p.circles:
            op = "SphereProduct.circle " + ("true" if w & 128 else "false")
            x = p.circles[w]
        elif w in p.spheres:
            op = "SphereProduct.twice " + ("true" if w & 128 else "false")
            x = p.spheres[w]
        elif w in p.rigid:
            op = "Rigidify.semi_word" if w & 1024 else "Rigidify.rigid_word"
            x = p.rigid[w]
        else:
            op, x = "Twins.twin_word", p.twins[w]
        source = proof(p, x) if x in p.direct else f"built{x}"
        return f"({op} (v := {w}) {source}\n      {CHECK})"
    x, y = p.pairs[w]
    if x in MARKED or y in MARKED:
        return (f"(FastSum.distinct_pair (t := {w})\n      {proof(p, x)} {proof(p, y)}\n"
                f"      {CHECK} {CHECK})")
    checks = CHECK
    if x in {left for left, _ in MARKED_WEDGES.values()}:
        checks = (f"⟨{CHECK}, {CHECK},\n"
                  f"        FixedWedge.sum_euler euler{x} {CHECK}, {CHECK}⟩")
    return (f"(pair_word (t := {w})\n      {row(p.direct[x])} {row(p.direct[y])}\n"
            f"      {checks})")


CLASSIFICATION = """
open FullUpperBound

/-- Exactly 2260 rows occur among finite T₀ spaces. -/
theorem ncard_realisedRows : realisedRows.ncard = 2260 :=
  le_antisymm ncard_realisedRows_le lowerBound

/-- The rows in the upper-bound enumeration are precisely the realised rows. -/
theorem realisedRows_eq : realisedRows = Set.range allowedRows := by
  refine Set.eq_of_subset_of_ncard_le ?_ ?_ (Set.finite_range _)
  · intro r hr
    obtain ⟨j, hj⟩ := exists_eq_allowedRows r (satisfies_fullClauses hr)
    exact ⟨j, hj.symm⟩
  · rw [ncard_realisedRows, ← Set.image_univ]
    exact le_trans Set.ncard_image_le (by simp)

/-- Every entry has a finite T₀ witness with all 32 coordinates verified. -/
theorem witness (j : Fin 2260) :
    ∃ (X : Type) (_ : TopologicalSpace X), Finite X ∧ T0Space X ∧
      ∀ i, (coordinate i).holds X ↔ allowedRows j i = true := by
  change allowedRows j ∈ realisedRows
  rw [realisedRows_eq]
  exact Set.mem_range_self j

/-- The clauses give a necessary and sufficient condition on a full row. -/
theorem realised_iff (r : Slices.Row 32) :
    r ∈ realisedRows ↔ ∀ cl ∈ fullClauses, Slices.Sparse.Satisfies cl r := by
  refine ⟨satisfies_fullClauses, fun hr ↦ ?_⟩
  obtain ⟨j, rfl⟩ := exists_eq_allowedRows r hr
  exact witness j

assert_standard_axioms ncard_realisedRows
assert_standard_axioms witness
assert_standard_axioms realised_iff
"""


def aggregate(p: Plan) -> str:
    """Emit adjacent source/cap pairs to avoid repeating the source proof."""
    targets = {source: target for target, source in p.caps.items()}
    # Use bit 10 as a tie-breaker to put each cap immediately after its source.
    # Lean checks strict monotonicity of the entire list.
    sources = sorted(p.words() - p.caps.keys(), key=lambda w: (w | 1024, not (w & 1024)))
    parts = []
    out = [f"namespace {PREFIX}Compact", "",
           "-- Check independent blocks in parallel once all imported modules have built.",
           "set_option Elab.async true", ""]
    for v, w in MARKED_EXTENSIONS.items():
        if v in p.direct:
            assert rigid(w) == v
            out.extend([f"private theorem marked{v} : wordRow32 {v} ∈ realisedRows :=",
                        f"  Rigidify.semi_word {proof(p, w)} {CHECK}", ""])
    # Computing the Euler characteristic traverses the entire left space.
    for x in sorted({x for w, (x, _) in MARKED_WEDGES.items() if w in p.direct}):
        out.extend([f"private theorem euler{x} : FixedWedge.unitEuler {row(p.direct[x])} :=",
                    "  by decide +kernel", ""])
    # A torsion wedge may use an earlier Higman wedge as its right summand.
    for w, (x, y) in MARKED_WEDGES.items():
        if w in p.direct:
            out.extend([f"private theorem marked{w} : wordRow32 {w} ∈ realisedRows :=",
                        f"  FixedWedge.marked_wedge {row(p.direct[x])} euler{x}",
                        f"    {proof(p, y)}",
                        f"    {CHECK} {CHECK}", ""])
    for w, (x, y) in FIXED_WEDGES.items():
        out.extend([f"private theorem fixed{w} : wordRow32 {w} ∈ realisedRows :=",
                    f"  FixedWedge.wedge_word {row(p.direct[x])} {row(p.direct[y])}",
                    f"    {CHECK} {CHECK}", ""])
    out.extend(["private theorem attachedWedge : wordRow32 337126592 ∈ realisedRows :=",
                f"  DoubleCylinder.KleinAttachment.wedgeRow {row(p.direct[ATTACHMENT_SUMMAND])}",
                f"    {CHECK} {CHECK}", ""])
    shared = set()
    unary = p.unary()
    def share(w: int) -> None:
        if w in p.direct or w in shared:
            return
        if w in unary:
            share(unary[w])
        out.extend([f"private theorem built{w} : wordRow32 {w} ∈ realisedRows :=",
                    "  " + proof(p, w), ""])
        shared.add(w)

    for w in sorted(set(unary.values())):
        share(w)
    for i in range(0, len(sources), 30):
        words, args = [], []
        for w in sources[i:i + 30]:
            term = f"built{w}" if w in shared else proof(p, w)
            words.append(w)
            if w in targets:
                words.append(targets[w])
                args.append(f"  withCap {term}\n    {CHECK} <|")
            else:
                args.append(f"  .cons {term} <|")
        part = f"part{len(parts)}"
        parts.append(part)
        lits = ",\n   ".join(", ".join(map(str, words[j:j + 6]))
                             for j in range(0, len(words), 6))
        out.extend([f"/-- Certified words, part {i // 30}. -/",
                    f"def {part} : List ℕ :=\n  [{lits}]", "",
                    f"theorem {part}_ok : AllRealised32 {part} :=", *args, "  .nil", ""])
    out += ["/-- All certified words. -/", "def words : List ℕ :=",
            "  " + " ++\n    ".join(parts), "", "theorem allRealised : AllRealised32 words :=",
            *[f"  {part}_ok.append <|" for part in parts[:-1]], f"  {parts[-1]}_ok", "",
            f"theorem lowerBound : {len(p.words())} ≤ realisedRows.ncard :=",
            f"  lowerBound_of_ordered allRealised {CHECK} {CHECK}",
            f"    {CHECK}", "", "assert_standard_axioms lowerBound", "",
            CLASSIFICATION.strip(), "", f"end {PREFIX}Compact", ""]
    return "\n".join(out)


def prune(lines: list[str], declarations: set[int], selected: set[int]) -> str:
    """Preserve namespace context and scoped options of the selected declarations."""
    out: list[str] = []
    options: list[str] = []
    for i in range(lines.index("@[expose] public section") + 1, len(lines)):
        line = lines[i]
        if i in declarations:
            if i in selected:
                out.extend(options)
                out.append(line)
            options = []
        elif line.startswith("set_option ") and line.endswith(" in"):
            options.append(line)
        elif options and line.startswith("--"):
            # In particular preserve the required explanation for maxHeartbeats.
            options.append(line)
        elif line.startswith(("namespace ", "end ", "open ", "variable ", "set_option ")):
            out.append(line)
        elif line.startswith("  ") and out and out[-1].startswith("variable "):
            out.append(line)
        elif not line:
            if out and out[-1]:
                out.append("")
        elif not line.startswith("--"):
            raise ValueError(f"unindexed command at line {i + 1}: {line[:80]}")
    return "\n".join(out)


def group_literals(text: str) -> str:
    """Replace generated closed constructor trees with equivalent JSON literals."""
    def encode(m: re.Match[str]) -> str:
        prefix, tree = m.groups()
        literal = tree.replace("⟨", "[").replace("⟩", "]")
        json.loads(literal)  # Only the generator's literal fragment is supported.
        lines = f'{prefix}groupCert% "{literal}"'.splitlines()
        for i, line in enumerate(lines):
            if len(line) > 100:
                cut = line.rindex(", ", 0, 100)
                lines[i] = line[:cut + 1] + "\n    " + line[cut + 2:]
        return "\n".join(lines)

    return re.sub(r"(def \w+ : (?:Pres|Derivation|Tietze) :=\s*)(⟨.*?⟩)(?=\n)",
                  encode, text, flags=re.S)


def reuse_upper_sets(text: str, *, packed: bool = False) -> str:
    """Reuse local transpose proofs when checking a clopen partition."""
    proof = r"Bool.and_intro (Bool.and_intro \2_ups (by decide +kernel)) (by decide +kernel)"
    if packed:
        proof = r"Code.piecesOK_of_packed \2_ups (by decide +kernel)"
        text = re.sub(r"(\(emb := w\d+Emb\)) \(by decide \+kernel\) (core\d+_fpp)",
                      r"\1 (Code.embedCheck_of_packed (by decide +kernel)) \2", text)
    return re.sub(
        r"(theorem row\d+_partition : (w\d+)\.piecesOK \2Ups\s+row\d+Pieces = true :=)"
        r" by decide \+kernel",
        r"\1\n  " + proof,
        text)


def column_checks(text: str) -> str:
    """Check transposes and explicit maps with packed column operations."""
    text = re.sub(r"(theorem w\d+_ups : w\d+\.upsOK w\d+Ups = true :=) by decide \+kernel",
                  r"\1\n  Code.upsOK_of_transposeOK (by decide +kernel)", text)

    def replace(m: re.Match[str]) -> str:
        rule, args, checks = m.groups()
        maps = 2 if rule == "AutomorphismsCommute" else 1
        # One range and one column check per map, plus the counterexample.
        assert checks.count(CHECK) == (3 if rule == "FixedPointProperty" else 3 * maps + 1)
        tail = f"\n      {CHECK} {CHECK}" * maps
        return f"Code.not_order{rule}_of_columns {args}{tail} {CHECK}"

    return re.sub(
        r"Code\.not_order(Rigid|AutomorphismFixedPointProperty|AutomorphismsCommute|"
        r"FixedPointProperty)_of_lists (\(g := \w+\)(?: \(k := \w+\))?)"
        r"((?:\s+\(by decide \+kernel\))+)", replace, text)


def partition(roots: list[set[str]], shared: set[str], cost: dict[str, int],
              count: int, limit: int = 4) -> list[set[str]]:
    """Split dependency-closed sets into common declarations and independent parts.

    A dependency of a declaration used by more than limit roots is itself used
    by at least that many roots. Thus the common module is dependency-closed.
    Keep less widely shared proofs with their users by merging overlapping sets.
    """
    if count < 1:
        raise ValueError("expected a positive number of parts")
    uses = Counter(k for group in roots for k in group)
    common = shared | {k for k, n in uses.items() if n > limit}
    clusters: list[set[str]] = []
    for root in roots:
        group = root - common
        if not group:
            continue
        for i in reversed(range(len(clusters))):
            if not group.isdisjoint(clusters[i]):
                group.update(clusters.pop(i))
        clusters.append(group)

    def weight(group: set[str]) -> int:
        return sum(cost[k] for k in group)

    parts: list[set[str]] = [set() for _ in range(count)]
    for group in sorted(clusters, key=weight, reverse=True):
        min(parts, key=weight).update(group)
    return [common, *parts]


def scoped_opens(body: str, available: set[str]) -> str:
    """Drop the optional weak-core namespace when it lives only in sibling parts."""
    if any(k.startswith(PREFIX + "ReducedWeakCores.") for k in available):
        return body
    return body.replace("open MapSearch Pi1Cert.Examples ReducedWeakCores",
                        "open MapSearch Pi1Cert.Examples")


def share_homology(body: str) -> str:
    """Reuse identical homology proofs for wedge summands within a compilation unit."""
    seen = {}
    aliases = {}

    def retain(match: re.Match) -> str:
        name, proof = match.groups()
        if "def cert : FCert" not in proof:
            return match[0]
        first = seen.setdefault(proof, name)
        if first == name:
            return match[0]
        aliases[name] = first
        return ""

    body = re.sub(r"^namespace (\w+)\n\n/-- [^\n]* -/\n(def code : Code := .*?)^end \1\n",
                  retain, body, flags=re.M | re.S)
    for name, first in aliases.items():
        body = body.replace(f"HomologyCert.{name}.", f"HomologyCert.{first}.")
    return body


def extract(p: Plan, count: int = 0) -> tuple[list[str], list[str]]:
    """Read the Lean index from a previous build and slice back from the seed theorems."""
    src = doubles.DIRECTORY
    idx = src.parents[1] / ".lake/build/lib/lean/TopologyByExample/Wip"
    files: dict[str, list[str]] = {}
    spans: dict[str, tuple[str, range]] = {}
    deps: dict[str, set[str]] = {}
    order: list[str] = []
    imports: set[str] = set()
    projected = "TopologyByExample.Slices.FiniteT0.Witnesses"
    batches: dict[str, set[str]] = {}

    def extract_module(name: str) -> bool:
        # The low-dimensional witnesses already import this obstruction.
        # Keep its declarations in a single module in the combined table.
        return name.startswith(MODULE) and name != MODULE + "FreeObstruction"

    def visit(module: str) -> None:
        if module in files:
            return
        name = module.split(".")[-1]
        files[module] = lines = (src / f"{name}.lean").read_text().splitlines()
        info = json.loads((idx / f"{name}.ilean").read_text())
        for line in lines:
            if line.startswith(("public import ", "import ")):
                child = line.split()[-1]
                if extract_module(child):
                    visit(child)
                elif child != projected:
                    imports.add(line)
        order.append(module)
        for decl, (start, _, end, *_) in info["decls"].items():
            spans[decl] = module, range(start, end + 1)
            deps[decl] = set()
        refs = iter(info["references"])
        for key, ref in zip(refs, refs, strict=True):
            # The projected table imports every batch. Use the defining module
            # of each referenced witness, including those used only in proofs.
            if key[0] == 0 and key[1].startswith(projected + "."):
                batches.setdefault(key[1], set()).update(
                    use[4] for use in ref["usages"] if len(use) > 4)
            if key[0] == 0 and extract_module(key[1]):
                for use in ref["usages"]:
                    if len(use) > 4 and use[4] in deps:
                        deps[use[4]].add(key[2])

    visit("TopologyByExample.Wip.FiniteT0" + doubles.BASE)
    def require(decl: str) -> set[str]:
        used = set()
        todo = [decl]
        while todo:
            key = todo.pop()
            if key not in used:
                used.add(key)
                todo.extend(deps[key])
        return used

    roots = [require(PREFIX + row(s)) for s in p.direct.values()
             if s.namespace.startswith("Reduced") and s.word not in MARKED_WEDGES]
    needed = set().union(*roots)
    imports.update("public import " + name for name, users in batches.items()
                   if not users.isdisjoint(needed))
    groups = [needed]
    if count:
        cost = {k: sum(len(files[m][i]) for i in span)
                for k, (m, span) in spans.items() if k in needed}
        groups = partition(roots, set(), cost, count)
    all_lines: dict[str, set[int]] = {m: set() for m in order}
    for module, span in spans.values():
        all_lines[module].update(span)

    def render(group: set[str]) -> str:
        selected: dict[str, set[int]] = {m: set() for m in order}
        for decl in group:
            module, span = spans[decl]
            selected[module].update(span)
        body = "\n".join(prune(files[m], all_lines[m], selected[m]) for m in order if selected[m])
        body = scoped_opens(body, group | groups[0])
        # AsphericalFree and Aspherical.Acyclicity are now in scope together.
        body = body.replace("(acyclic_of_simplyConnected_aspherical ha)",
                            "(TopologyByExample.acyclic_of_simplyConnected_aspherical ha)")
        return share_homology(group_literals(reuse_upper_sets(column_checks(body), packed=True)))

    imports.add("public import TopologyByExample.Wip.FiniteT0FastPieces")
    imports.add(LITERAL)
    return sorted(imports), [render(group) for group in groups]


LITERAL = "import TopologyByExample.Wip.FiniteT0FastLiteral"


def module_text(p: Plan, imports: list[str], body: str) -> str:
    return f"""/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{chr(10).join(imports)}

/-!
# Finite space witnesses by composition

The {len(p.words())} rows are realised by combining explicit orders with constructions
including disjoint sums, wedges, decorations and products with a circle or sphere.

Generated by `tools/gen_finite_t0_compact.py` from the reduced witnesses.
The generator was written by Codex (OpenAI's AI model) using certificates by
Claude (Anthropic's AI model) and Codex, working under the direction of
David R. MacIver, who reviews this work and is responsible for it.
-/

@[expose] public section

{body.rstrip()}
"""


def table_imports(imports: list[str]) -> list[str]:
    # Let Lake discover the long Higman and upper-bound dependency chains
    # before the independent seed proofs fill its queue.
    return [
        "public import TopologyByExample.Wip.FiniteT0FastHigman",
        "public import TopologyByExample.Wip.FiniteT0FullUpperBoundFinal",
        *imports,
        *(f"public import TopologyByExample.Wip.FiniteT0{ns}"
          for ns in sorted({ns for ns, _, _ in STRUCTURAL.values()})),
        *(f"public import TopologyByExample.Wip.FiniteT0FastLowDim{i}"
          for i in range(len(low_dim.ROWS))),
        "public import TopologyByExample.Wip.FiniteT0FastPacked",
        "public import TopologyByExample.Wip.FiniteT0FastFixedRows",
        "public import TopologyByExample.Wip.FiniteT0FastTwins",
        "public import TopologyByExample.Wip.FiniteT0FastSphereRows",
        "public import TopologyByExample.Wip.FiniteT0FastRigidSemi",
        "public import TopologyByExample.Wip.FiniteT0FastKlein",
        "public import TopologyByExample.Wip.FiniteT0FastMarkedWedge",
        "public import TopologyByExample.Wip.FiniteT0FastMarkedPair",
        "import TopologyByExample.Crosswalk.AssertDecl",
    ]


def table(p: Plan, imports: list[str], body: str = "") -> str:
    return module_text(p, table_imports(imports), body + "\n" + aggregate(p))


def classification(p: Plan) -> str:
    """Recover the compact classification from the executable catalogue."""
    body = f"""namespace {PREFIX}Compact

/-- The packed words in catalogue order. -/
def words : List ℕ := Catalogue.models.map Sigma.fst

theorem allRealised : AllRealised32 words := by
  intro w hw
  obtain ⟨e, _, rfl⟩ := List.mem_map.mp hw
  exact Catalogue.sound e

theorem lowerBound : 2260 ≤ realisedRows.ncard := by
  rw [← Catalogue.exhaustive, Set.ncard_range_of_injective Catalogue.unique_profile,
    Nat.card_fin, Catalogue.count]

assert_standard_axioms lowerBound
{CLASSIFICATION}
end {PREFIX}Compact"""
    return module_text(p, [
        "public import TopologyByExample.Wip.FiniteT0Catalogue",
        "import TopologyByExample.Crosswalk.AssertDecl",
    ], body)


def generate(p: Plan, seeds: bool) -> str:
    if seeds:
        imports, (body,) = extract(p)
        return table(p, imports, body)
    return table(p, ["public import TopologyByExample.Wip.FiniteT0" + doubles.BASE])


def modules(p: Plan, stem: str, count: int, prefix: str = "") -> dict[str, str]:
    """Return sibling Lean files in dependency order."""
    imports, (common, *parts) = extract(p, count)
    base = prefix + "." if prefix else ""
    name = stem + "Common"
    result = {name: module_text(p, imports, common)}
    parents = ["public import " + base + name, LITERAL]
    children = []
    for i, part in enumerate(parts):
        child = f"{stem}Part{i}"
        result[child] = module_text(p, parents, part)
        children.append("public import " + base + child)
    if stem == "FiniteT0Compact" and prefix == "TopologyByExample.Wip":
        from gen_finite_t0_catalogue import generate as catalogue

        result["FiniteT0Catalogue"] = catalogue(p, count)
        result[stem] = classification(p)
    else:
        result[stem] = table(p, children)
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--seeds", action="store_true",
                      help="include selected seed proofs instead of importing the old build")
    mode.add_argument("--parts", type=int, help="split the selected proofs across N modules")
    parser.add_argument("--prefix", default="", help="module prefix for sibling imports")
    parser.add_argument("--check", action="store_true", help="compare without writing")
    args = parser.parse_args()
    p = plan()
    if args.parts is not None:
        if args.parts < 1 or args.output.suffix != ".lean":
            parser.error("--parts needs a positive count and a .lean output")
        files = {args.output.with_name(name + ".lean"): text for name, text in
                 modules(p, args.output.stem, args.parts, args.prefix).items()}
    else:
        files = {args.output: generate(p, args.seeds)}
    if args.check:
        stale = [str(path) for path, text in files.items()
                 if not path.exists() or path.read_text() != text]
        if stale:
            parser.error("missing or stale files: " + ", ".join(stale))
    else:
        for path, text in files.items():
            if not path.exists() or path.read_text() != text:
                path.write_text(text)
    print(f"{len(p.direct)} seeds, {len(p.copies)} doubles, {len(p.pairs)} sums, "
          f"{len(p.twins)} twins, {len(p.rigid)} rigidifications, "
          f"{len(p.spheres)} sphere products, {len(p.circles)} circle products, "
          f"{len(p.caps)} caps, {len(p.words())} rows")


if __name__ == "__main__":
    main()

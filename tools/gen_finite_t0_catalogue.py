"""Generate executable Lean models from the compact finite space construction plan.

Run with the project Python environment. No old Lean reference index is needed.
"""

from __future__ import annotations

import argparse
from functools import partial
import json
from pathlib import Path
import subprocess
import textwrap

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
OUTPUT = compact.doubles.DIRECTORY / "FiniteT0Catalogue.lean"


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


def smaller_plan(p: compact.Plan) -> tuple[compact.Plan, dict[int, tuple[int, int]]]:
    """Find short derivations with known point and maximum counts.

    Keep the coverage proof as a fallback for constructions outside this cost
    model. Caps and rigid completions use the maximum count, so retain
    it alongside the size. This is a heuristic for choosing witnesses.
    """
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

    def offer(w: int | None, n: int, m: int, edges: dict,
              source: int | tuple[int, int] | compact.doubles.Source) -> None:
        if w is None or w in roots or n > LIMIT or (n, m) >= costs.get(w, (LIMIT + 1, 0)):
            return
        assert w in allowed
        for group in vars(result).values():
            group.pop(w, None)
        edges[w] = source
        costs[w] = n, m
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
    return result, costs


def recipes(p: compact.Plan) -> dict[int, str]:
    """Build in dependency order, retaining only fully concrete derivations."""
    roots = p.direct.keys() - compact.MARKED - compact.STRUCTURAL.keys() - compact.FIXED_WEDGES.keys()
    roots.difference_update(SPLIT_WEDGES)
    roots.update(w for w, source in p.direct.items() if source.namespace in SMALL_ORDERS)
    # Decorated orders support general model operations, but have no literal Code.
    roots.difference_update(DECORATED_MODELS)
    entries = {w: f".ofCode {compact.row(p.direct[w])}" for w in sorted(roots)}
    for w, source in sorted(p.direct.items()):
        if w in DECORATED_MODELS:
            entries[w] = compact.row(source)
        elif source.namespace == "SplitWedges":
            entries[w] = SPLIT_WEDGES[w][0]
    for w, (x, y) in sorted(p.pairs.items()):
        if x in roots and y in roots and distinct_sum(x, y) != w:
            term = compact.proof(p, w)
            assert term.startswith("(pair_word ")
            entries[w] = term[1:-1].replace("pair_word ", "Certified.pair ", 1)
    for w, (module, term, _) in sorted(compact.STRUCTURAL.items()):
        if w not in p.direct or w in ACYCLIC_WEDGES or w in entries:
            continue
        if (w in compact.FENCED_SEEDS and module != "FastAttachmentRows") or module in {
            "FastFixedAbelian", "FastFixedCircle", "FastPuncturedRows",
            "FastJoinRows",
        }:
            entries[w] = term + "Model"
        elif module == "FastHigmanRows":
            entries[w] = "HigmanAspherical.doubleTwinsModel"
        elif module in {"FastFreeCross", "FastPerfectRows", "FastKleinRows", "FastTorsionRows"}:
            assert term.startswith("(") and term.endswith(")")
            name, args = term[1:-1].split(" ", 1)
            entries[w] = f"{name}Model {args}"
        elif module == "FastAttachmentRows":
            if term == "attachedWedge":
                right = compact.row(p.direct[compact.ATTACHMENT_SUMMAND])
                entries[w] = (f"DoubleCylinder.KleinAttachment.wedgeModel {right}\n"
                              f"    {compact.CHECK} attachmentWalk")
            else:
                assert term == "DoubleCylinder.KleinAttachment.asphericalRow"
                entries[w] = "DoubleCylinder.KleinAttachment.asphericalModel"
    orders = compact.unions.codes({x: p.direct[x] for x in p.fences.values()}, projected=True)
    for w, x in sorted(p.fences.items()):
        peaks, valleys, visits = fence(orders[x])
        data = ",\n      ".join(textwrap.fill(str(xs), width=92, subsequent_indent="        ")
                                 for xs in (peaks, valleys, visits))
        entries[w] = (f"Fence.certified (n := {len(peaks)}) {compact.row(p.direct[x])}\n"
                      f"    ⟨{data}⟩\n    {compact.CHECK} {compact.CHECK}\n"
                      f"    {compact.CHECK} {compact.CHECK} {compact.CHECK}")
    direct = direct_wedges(p)
    rigid = {w: x for w, x in compact.MARKED_EXTENSIONS.items() if w in p.direct} | p.rigid
    assert all(w & 1024 for w in rigid)
    while True:
        before = len(entries)
        for w, (x, y) in sorted(compact.FIXED_WEDGES.items()):
            if w in HOMOLOGY_WEDGES and w in direct:
                code, other = HOMOLOGY_WEDGES[w]
                if other in entries and w not in entries:
                    i, start, steps = direct[w]
                    check = compact.CHECK
                    entries[w] = (
                        f"FixedWedge.homologyWedge (FixedWedge.choosePoint row{other} {check})\n"
                        f"    {compact.row(p.direct[code])} ⟨{i}, {check}⟩\n"
                        f"    (Code.uncut_sound _ ⟨{start}, {check}⟩ {steps} {check} {check})\n"
                        f"    {check} {check}")
                continue
            if w in p.direct and x in roots and y in roots:
                if w in direct:
                    i, start, steps = direct[w]
                    b = compact.wedges.source_code(p.direct[y])
                    j = max(range(len(b)), key=lambda k: b[k].bit_count())
                    check = compact.CHECK
                    entries[w] = (
                        f"FixedWedge.fixedDirect {compact.row(p.direct[x])} "
                        f"{compact.row(p.direct[y])}\n"
                        f"    ⟨{i}, {check}⟩ ⟨{j}, {check}⟩\n"
                        f"    (Code.uncut_sound _ ⟨{start}, {check}⟩ {steps} {check} {check})\n"
                        f"    {check} {check}\n    {check} {check} {check}")
                    continue
                entries[w] = (f"FixedWedge.certified {compact.row(p.direct[x])} "
                              f"{compact.row(p.direct[y])}\n    {compact.CHECK} {compact.CHECK}")
        for w, (x, y) in sorted(ACYCLIC_WEDGES.items()):
            if w in p.direct and w not in entries and x in roots and y in entries:
                if w in direct:
                    i, start, steps = direct[w]
                    check = compact.CHECK
                    left = compact.row(p.direct[x])
                    right = f"(FixedWedge.choosePoint row{y} {check})"
                    if y & ~x & (1 << 26):
                        obstruction = f"(FixedWedge.torsionObstruction {left} _ {check})"
                    elif y in compact.FENCED_SEEDS:
                        obstruction = f"(FixedWedge.modelSizeObstruction {left}\n      row{y} {check})"
                    else:
                        obstruction = f"(FixedWedge.sizeObstruction {left}\n      {compact.row(p.direct[y])} {check})"
                    entries[w] = (
                        f"FixedWedge.directWedge {left}\n    {right}\n"
                        f"    euler{x} ⟨{i}, {check}⟩\n"
                        f"    (Code.uncut_sound _ ⟨{start}, {check}⟩ {steps} {check} {check})\n"
                        f"    {check}\n    {obstruction}\n    {check} {check} {check}")
                    continue
                entries[w] = (f"FixedWedge.markedCertified {compact.row(p.direct[x])} euler{x}\n"
                              f"    row{y} {compact.CHECK} {compact.CHECK}")
        for w, (x, k) in sorted(p.fans.items()):
            if x in entries and w not in entries:
                entries[w] = f"Fan.certified {k} row{x} {compact.CHECK}"
        for name, edges in [("double", p.copies), ("twins", p.twins),
                            ("cap", p.caps), ("rigid", rigid)]:
            for w, x in sorted(edges.items()):
                if x in entries and w not in entries:
                    op = "Rigidify.completeRigid" if name == "rigid" and x & 64 else f".{name}"
                    entries[w] = f"{op} row{x} {compact.CHECK}"
        for w, (x, y) in sorted(p.pairs.items()):
            if w not in entries and x in entries and y in entries:
                assert distinct_sum(x, y) == w
                entries[w] = f"FastSum.distinctSum row{x} row{y} {compact.CHECK}"
        for circle, edges in [(True, p.circles), (False, p.spheres)]:
            for w, x in sorted(edges.items()):
                if x in entries and w not in entries:
                    args = f"{str(circle).lower()} {str(bool(w & 128)).lower()}"
                    if w & 64:
                        op = f"SphereProduct.sparseSeparatedCertified {str(circle).lower()}"
                        entries[w] = f"{op} row{x} {compact.CHECK}"
                        continue
                    if (x & 1088 == 1088 if w & 128 else not x & 128):
                        ctor = "sparseLayeredCertified" if w & x & 1024 else "layeredCertified"
                        op = f"SphereProduct.{ctor} {args} {str(bool(w & 1024)).lower()}"
                        entries[w] = f"{op} row{x} {compact.CHECK}"
                        continue
                    entries[w] = f"SphereProduct.certified {args} row{x} {compact.CHECK}"
        if len(entries) == before:
            assert entries.keys() == compact.doubles.allowed()
            return entries


COVERAGE = """/-- The exact coordinate vector of the model at each position. -/
def profileAt (i : Fin models.length) : Slices.Row 32 := wordRow32 (models.get i).1

/-- Instantiate just one witness, retaining its exact type. -/
def witnessAt (i : Fin models.length) : Certified (models.get i).1 := (models.get i).2 ()

theorem agrees (i : Fin models.length) (j : Fin 32) :
    (coordinate j).holds (witnessAt i).model.carrier ↔ profileAt i j = true :=
  (witnessAt i).correct j

private theorem profiles_injective (l : List (Σ w, Unit → Certified w))
    (hd : (l.map Sigma.fst).Nodup)
    (hb : (l.map Sigma.fst).all (fun w ↦ Nat.blt w (2 ^ 32)) = true) :
    Function.Injective (fun i : Fin l.length ↦ wordRow32 (l.get i).1) := by
  apply Slices.Sparse.bitRows_injective (fun i : Fin l.length ↦ (l.get i).1)
  · intro i
    exact Nat.blt_eq.mp (List.all_eq_true.mp hb _ (List.mem_map_of_mem (List.get_mem l i)))
  · intro i j eq
    have h := List.nodup_iff_injective_get.mp hd
    have e := h (a₁ := ⟨i.val, by simp⟩) (a₂ := ⟨j.val, by simp⟩) (by
      simpa only [List.get_eq_getElem, List.getElem_map] using eq)
    exact Fin.ext (congrArg (@Fin.val (l.map Sigma.fst).length) e)

theorem unique_profile : Function.Injective profileAt :=
  profiles_injective models distinct (by decide +kernel)

/-- Every realised profile occurs, and the model at its position has that profile. -/
theorem exhaustive : Set.range profileAt = realisedRows := by
  refine Set.eq_of_subset_of_ncard_le ?_ ?_ (Set.toFinite _)
  · rintro _ ⟨i, rfl⟩
    exact (witnessAt i).mem
  · rw [Set.ncard_range_of_injective unique_profile, Nat.card_fin, count]
    exact FullUpperBound.ncard_realisedRows_le

assert_standard_axioms agrees
assert_standard_axioms unique_profile
assert_standard_axioms exhaustive
"""


def generate(p: compact.Plan, count: int = 12) -> str:
    p, _ = smaller_plan(p)
    entries = recipes(p)
    imports = compact.table_imports([
        f"public import TopologyByExample.Wip.FiniteT0CompactPart{i}" for i in range(count)
    ])
    for name in SMALL_ORDERS:
        imports.insert(-1, f"public import TopologyByExample.Wip.FiniteT0{name}")
    imports.insert(-1, "public import TopologyByExample.Wip.FiniteT0SplitWedges")
    imports.insert(-1, "public import TopologyByExample.Wip.FiniteT0FastFence")
    imports.insert(-1, "public import TopologyByExample.Wip.FiniteT0FastFan")
    imports.insert(-1, "public import TopologyByExample.Wip.FiniteT0SparseProduct")
    # Discover the long Seifert, group and bubble proof chains before queuing all
    # the independent seed modules. Keep the same set of direct imports.
    priority = ("SplitJoinedRows", "SeamRows3", "SmallGroups", "BubbleRows", "PairedOrders6")
    for name in reversed(priority):
        line = f"public import TopologyByExample.Wip.FiniteT0{name}"
        imports.remove(line)
        imports.insert(0, line)
    lines = ["""/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

""" + "\n".join(imports) + """

/-!
# Concrete finite space witnesses indexed by their 32-bit profiles

Generated by `tools/gen_finite_t0_catalogue.py`. Each definition contains both
a point enumeration with comparison and a proof of its complete profile.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews this work and is responsible for it.
The sparse product recipes were added by Codex under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Catalogue

set_option Elab.async true
"""]
    # Start the expensive walk check asynchronously, before the row definitions.
    if "attachmentWalk" in entries.get(337126592, ""):
        right = compact.row(p.direct[compact.ATTACHMENT_SUMMAND])
        lines.extend(["theorem attachmentWalk :",
                      f"    DoubleCylinder.KleinAttachment.Valid {right} {compact.CHECK} :=",
                      "  by decide +kernel", ""])
    for w in sorted({x for x, _ in compact.MARKED_WEDGES.values()}):
        lines.extend([f"theorem euler{w} : FixedWedge.unitEuler {compact.row(p.direct[w])} :=",
                      "  by decide +kernel", ""])
    for w, term in entries.items():
        lines.extend([f"/-- A finite model of profile {w}. -/",
                      f"def row{w} : Certified {w} :=", "  " + term, ""])
    words = sorted(entries, key=lambda w: (w | 1024, not (w & 1024)))
    # Share the tail by name. Kernel checks can read each cons directly
    # without reducing an append at every block boundary.
    tail = "[]"
    for i in reversed(range(0, len(words), 40)):
        name = f"suffix{i}"
        lines.extend([f"/-- The enumeration from index {i} onwards. -/",
                      f"def {name} : List (Σ w, Unit → Certified w) :="])
        lines.extend(f"  ⟨{w}, fun _ ↦ row{w}⟩ ::" for w in words[i:i + 40])
        lines.extend([f"  {tail}", ""])
        tail = name
    lines.extend(["/-- The concrete models, paired with the profiles they realise. -/",
                  f"def models : List (Σ w, Unit → Certified w) := {tail}", "",
                  f"theorem count : models.length = {len(words)} := by decide +kernel", "",
                  "theorem distinct : (models.map Sigma.fst).Nodup :=",
                  "  (Compact.orderedFrom_sound (lo := 0) (by decide +kernel)).1", "",
                  "theorem sound (e : Σ w, Unit → Certified w) : wordRow32 e.1 ∈ realisedRows :=",
                  "  (e.2 ()).mem", "",
                  "assert_standard_axioms count", "assert_standard_axioms distinct",
                  "assert_standard_axioms models", "", COVERAGE,
                  "end TopologyByExample.FinitePoset.Catalogue", ""])
    return "\n".join(lines)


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


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--check-sizes", action="store_true",
                        help="check freshness and compare all sizes with built Lean models")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    if args.check_sizes and args.output != OUTPUT:
        parser.error("--check-sizes requires the project's catalogue")
    plan = compact.plan()
    files = {args.output: generate(plan)}
    if args.output == OUTPUT:
        files[OUTPUT.with_name("FiniteT0Compact.lean")] = compact.classification(plan)
    for path, text in files.items():
        if args.check or args.check_sizes:
            if not path.exists() or path.read_text() != text:
                parser.error(f"missing or stale file: {path}")
        else:
            path.write_text(text)
    if args.check_sizes:
        check_sizes(plan)


if __name__ == "__main__":
    main()

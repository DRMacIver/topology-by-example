/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HilbertRepresentations

/-!
# Hilbert and reflexive representations of free topological groups

TBE-OP-0876 and TBE-OP-1446 ask the same question. The former uses
complex unitary operators and specifies the generating embedding. The
latter uses real Hilbert spaces and quantifies over groups that admit such
a generating embedding. The compact Hausdorff, compact metrizable and
reflexive versions follow by restriction of hypotheses or representation
classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Resolved.AsplundRepresentations

namespace TopologyByExample.OpenProblems.Resolved.FreeGroupRepresentations

/-- The two definitions agree after allowing the embedding of the generators to vary. -/
theorem free_iff {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G] :
    IsFreeTopGroupOf X G ↔ ∃ ι : X → G, IsMarkovFreeTopGroup X G ι := by
  constructor
  · rintro ⟨ht, hs, ι, he, hu⟩
    exact ⟨ι, ht, hs, he, hu⟩
  · rintro ⟨ι, ht, hs, he, hu⟩
    exact ⟨ht, hs, ι, he, hu⟩

/-- TBE-OP-0876 and TBE-OP-1446 are equivalent by complexification and restriction of scalars. -/
theorem op1446_iff_op0876 :
    PestovFreeTopGroupTychonoffHilbertRep ↔ MegrelishviliFreeTopGroupUnitarilyRepresentable := by
  constructor
  · intro h X G _ _ _ ι hX hG
    have := hG.1
    exact unitary_of_hilbertRep (h X G hX (free_iff.mpr ⟨ι, hG⟩))
  · intro h X G _ _ _ hX hG
    have := hG.1
    obtain ⟨ι, hi⟩ := free_iff.mp hG
    exact hilbertRep_of_unitary (h X G ι hX hi)

/-- TBE-OP-1446 implies its compact Hausdorff restriction TBE-OP-1445. -/
theorem op1446_implies_op1445 (h : PestovFreeTopGroupTychonoffHilbertRep) :
    PestovFreeTopGroupCompactHilbertRep :=
  fun X G _ _ _ _ _ ↦ h X G inferInstance

/-- TBE-OP-1445 implies the compact metrizable unitary version TBE-OP-0675. -/
theorem op1445_implies_op0675 (h : PestovFreeTopGroupCompactHilbertRep) :
    PestovFreeTopGroupCompactMetricUnitarilyRepresentable := by
  intro X G _ _ _ ι hX hm hG
  have := hG.1
  exact unitary_of_hilbertRep (h X G hX inferInstance (free_iff.mpr ⟨ι, hG⟩))

/-- TBE-OP-0876 implies the reflexive version TBE-OP-1548. -/
theorem op0876_implies_op1548 (h : MegrelishviliFreeTopGroupUnitarilyRepresentable) :
    MegrelishviliFreeTopGroupReflexivelyRepresentable := by
  intro X G _ _ _ ι hX hG
  have := hG.1
  exact reflexivelyRep_of_unitary (h X G ι hX hG)

/-- TBE-OP-1548 implies its compact Hausdorff restriction TBE-OP-2298. -/
theorem op1548_implies_op2298 (h : MegrelishviliFreeTopGroupReflexivelyRepresentable) :
    GlasnerMegrelishviliFreeTopGroupCompactReflexiveRep := by
  intro X G _ _ _ hc hs hG
  have := hG.1
  obtain ⟨ι, hi⟩ := free_iff.mp hG
  exact reflexivelyRepresentable_iff.mpr (h X G ι inferInstance hi)

/-- TBE-OP-1445 implies the compact Hausdorff reflexive version TBE-OP-2298. -/
theorem op1445_implies_op2298 (h : PestovFreeTopGroupCompactHilbertRep) :
    GlasnerMegrelishviliFreeTopGroupCompactReflexiveRep :=
  fun X G _ _ _ hc hs hG ↦ reflexivelyRepresentable_of_hilbert (h X G hc hs hG)

end TopologyByExample.OpenProblems.Resolved.FreeGroupRepresentations

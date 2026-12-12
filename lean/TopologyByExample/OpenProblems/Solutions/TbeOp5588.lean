/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29BDiscrete

/-!
# TBE-OP-5588: the countable star is not countably compact

We prove `¬ FrontierMined.PartialMatchCountableStarHasCountablyCompact`. The countable star is the
wedge of countably many unit intervals at `0` with the weak topology, in which a set is closed when
its trace on every spoke is closed. Every set of tips of spokes meets each spoke in at most one
point, so it is closed. The tips thus form an infinite set all of whose subsets are closed, which
cannot exist in a countably compact space: an accumulation point `a` of it would be avoided by the
closed set of the other tips. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5588

open Set Filter Topology
open scoped unitInterval
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  CWStar

/-- Every set of tips of the spokes of a CW-star is closed. -/
theorem isClosed_of_subset_range_tip {ι : Type*} {t : Set (CWStar ι)}
    (ht : t ⊆ range tip) : IsClosed t := by
  refine (isClosed_iff t).2 fun i ↦ Set.Subsingleton.isClosed ?_
  have key : ∀ u : I, spoke i u ∈ t → u = 1 := by
    intro u hu
    obtain ⟨j, hj⟩ := ht hu
    by_cases hu0 : u.val = 0
    · rw [show u = 0 from Subtype.ext hu0, spoke_zero, tip_eq] at hj
      exact absurd hj (by simp)
    · rw [spoke_of_pos i (lt_of_le_of_ne u.property.1 (Ne.symm hu0)), tip_eq] at hj
      simp only [pt.injEq, Subtype.mk.injEq] at hj
      exact Subtype.ext hj.2.symm
  intro a ha b hb
  rw [key a ha, key b hb]

/-- Distinct spokes have distinct tips. -/
theorem tip_injective {ι : Type*} : Function.Injective (tip : ι → CWStar ι) := by
  intro a b h
  simp only [tip_eq, pt.injEq] at h
  exact h.1

/-- TBE-OP-5588: the countable star is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchCountableStarHasCountablyCompact :=
  fun h ↦ Set.infinite_range_of_injective (tip_injective (ι := ℕ))
    (@Sweep29BDiscrete.finite_of_forall_isClosed _ _ h _ fun _ ht ↦
      isClosed_of_subset_range_tip ht)

end TopologyByExample.OpenProblems.Solutions.TbeOp5588

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Solutions.Sweep29BDiscrete

/-!
# TBE-OP-5787: the uncountable bouquet of circles is not Lindelöf

We prove `¬ FrontierMined.PartialMatchUncountableBouquetHasLindelof`. The uncountable bouquet is
the wedge of `ω₁` circles with the weak topology, in which a set is closed when its trace on every
petal is closed. Every set of midpoints of petals meets each petal in at most one point, so it is
closed. The midpoints thus form an uncountable closed discrete set, which cannot exist in a
Lindelöf space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5787

open Set Filter Topology
open scoped unitInterval
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  Bouquet

/-- Every set of midpoints of the petals of a bouquet of circles is closed. -/
theorem isClosed_of_subset_range_midpoint {ι : Type*} {t : Set (Bouquet ι)}
    (ht : t ⊆ range Bouquet.midpoint) : IsClosed t := by
  refine (isClosed_iff t).2 fun i ↦ Set.Subsingleton.isClosed ?_
  have key : ∀ u : I, petal i u ∈ t → u.val = 1 / 2 := by
    intro u hu
    obtain ⟨j, hj⟩ := ht hu
    by_cases hu0 : 0 < u.val ∧ u.val < 1
    · rw [petal_of_mem_Ioo i hu0.1 hu0.2, Bouquet.midpoint] at hj
      simp only [pt.injEq, Subtype.mk.injEq] at hj
      exact hj.2.symm
    · rw [petal_of_not_mem_Ioo i hu0, Bouquet.midpoint] at hj
      exact absurd hj (by simp)
  intro a ha b hb
  exact Subtype.ext ((key a ha).trans (key b hb).symm)

/-- Distinct petals have distinct midpoints. -/
theorem midpoint_injective {ι : Type*} : Function.Injective (Bouquet.midpoint : ι → Bouquet ι) := by
  intro a b h
  simp only [Bouquet.midpoint, pt.injEq] at h
  exact h.1

/-- TBE-OP-5787: the uncountable bouquet of circles is not Lindelöf. -/
theorem disproved : ¬ FrontierMined.PartialMatchUncountableBouquetHasLindelof :=
  fun h ↦ not_countable_univ (by
    simpa using (@Sweep29BDiscrete.countable_of_forall_isClosed _ _ h _ fun _ ht ↦
      isClosed_of_subset_range_midpoint ht).preimage (midpoint_injective (ι := OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp5787

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0626.Closed
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.ScottCompleteLattice

/-!
# A nonsober countable Scott lattice

We use the Dedekind–MacNeille completion from Lucas Wiman's solution of TBE-OP-0626,
a variant of the construction of Miao, Xi, Li and Zhao.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CountableScottLattice

open OpenProblems.Solutions.TbeOp0626

/-- The complete lattice of cuts of the poset of rows, with its Scott topology. -/
abbrev Space := DedekindCut Pt

/-- The closed irreducible set of proper cuts has no generic point. -/
theorem not_soberSpace : ¬ SoberSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober isIrreducible_A isClosed_A
  exact not_closure_singleton_eq_A x hx

/-- The least cut belongs to every nonempty closed subset. -/
theorem ultraconnectedSpace : UltraconnectedSpace Space where
  closure_inter_closure_nonempty x y := by
    rw [Topology.IsScott.closure_singleton, Topology.IsScott.closure_singleton]
    exact ⟨⊥, Set.mem_Iic.mpr bot_le, Set.mem_Iic.mpr bot_le⟩

/-- The top cut is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  have he : Aᶜ = ({⊤} : Set Space) := by
    ext x
    constructor
    · intro hx
      refine Set.mem_singleton_iff.mpr (top_unique ?_)
      rw [← DedekindCut.left_subset_left_iff, ← DedekindCut.lowerBounds_right x,
        Set.not_nonempty_iff_eq_empty.mp (show ¬ x.right.Nonempty from hx),
        lowerBounds_empty]
      exact Set.subset_univ _
    · rintro (rfl : x = ⊤) hx
      apply not_closure_singleton_eq_A ⊤
      rw [Topology.IsScott.closure_singleton]
      exact Set.Subset.antisymm
        (fun _ h ↦ Topology.IsScott.isLowerSet_of_isClosed isClosed_A h hx)
        (fun _ _ ↦ Set.mem_Iic.mpr le_top)
  exact ⟨⊤, he ▸ isClosed_A.isOpen_compl⟩

end TopologyByExample.CountableScottLattice

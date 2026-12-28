/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Spaces.CocountableRows

/-!
# A cover by rows in the topology of cocountable tails

Every subset of a single row has open complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CocountableRows

open Space

theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  let s (i : ℕ) := {z : Space | z.row = i}
  have ho (i : ℕ) {U : Set Space} (h : (s i)ᶜ ⊆ U) : IsOpen U := by
    refine fun _ ↦ ⟨i + 1, ∅, countable_empty, fun j hj x _ ↦ h ?_⟩
    exact Nat.ne_of_gt hj
  refine ⟨s, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.row, rfl⟩,
    fun i ↦ ⟨isOpen_compl_iff.mp (ho i Subset.rfl), ?_⟩⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨insert x (s i)ᶜ, ho i (subset_insert _ _), ?_⟩
  ext y
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
  grind

end TopologyByExample.CocountableRows

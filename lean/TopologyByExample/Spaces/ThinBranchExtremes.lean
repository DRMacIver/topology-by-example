/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchLists

/-!
# Eventually constant branches and all branches

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

/-- Sequences obtained by repeating the last letter of a finite word. -/
def eventual (I : Type) := {x : ℕ → I | ∃ n, ∀ k ≥ n, x k = x n}

theorem eventual_listed (I : Type) [Nonempty I] : Listed (eventual I) := by
  refine listed_iff.mpr ⟨fun n ↦ {x | ∀ k ≥ n, x k = x n}, fun _ h ↦ mem_iUnion.mpr h,
    fun n ↦ ⟨n + 1, ?_⟩⟩
  intro x hx y hy h
  funext i
  by_cases hi : n ≤ i
  · exact (hx i hi).trans ((seg_eq.mp h n n.lt_succ_self).trans (hy i hi).symm)
  exact seg_eq.mp h i (Nat.lt_succ_of_lt (lt_of_not_ge hi))

theorem all_not_thin (I : Type) [Infinite I] : ¬Thin (univ : Set (ℕ → I)) := by
  have hi : #Bool ≤ #I := by
    rw [mk_bool]
    exact (show 2 ≤ ℵ₀ by simp).trans (aleph0_le_mk I)
  obtain ⟨e⟩ := (Cardinal.le_def Bool I).mp hi
  let f (u : ℕ → Bool) := e ∘ u
  have hf : Function.Injective f := fun _ _ h ↦ funext fun i ↦ e.injective (congrFun h i)
  intro hh
  have hc : (range f).Countable := by
    apply (hh _ (countable_range e)).mono
    rintro _ ⟨u, rfl⟩
    exact ⟨mem_univ _, range_comp_subset_range _ _⟩
  have := mk_le_aleph0_iff.mpr hc.to_subtype
  rw [mk_range_eq f hf, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0] at this
  exact aleph0_lt_continuum.not_ge this

theorem all_size (I : Type) [Infinite I] (hi : #I ≤ 𝔠) : #(univ : Set (ℕ → I)) = 𝔠 := by
  rw [mk_univ, mk_arrow, lift_id, lift_id, mk_nat]
  refine le_antisymm ((power_le_power_right hi).trans_eq continuum_power_aleph0) ?_
  rw [← two_power_aleph0]
  exact power_le_power_right ((show 2 ≤ ℵ₀ by simp).trans (aleph0_le_mk I))

end TopologyByExample.ThinBranch

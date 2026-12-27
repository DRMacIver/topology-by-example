/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionCuts

/-!
# The reflected null trace and the left cuts it supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open CantorCofiniteArcs

theorem uncountable : ¬trace.Countable := by
  intro h
  apply not_isMeagre_of_isOpen (isOpen_Ioo (a := (0 : ℝ)) (b := 1))
    (nonempty_Ioo.mpr zero_lt_one)
  apply meagre_of_countable
  apply ((h.image cantorFun).union (countable_range (Rat.cast : ℚ → ℝ))).mono
  intro x hx
  by_cases hi : Irrational x
  · exact Or.inl (trace_values hx hi)
  · exact Or.inr (not_not.mp hi)

theorem left_cut_of_small {I : Rule} {A : Set ℝ} (hc : IsClosed A)
    (hs : ∀ x, I.small x A) {x : Line I} (hx : x.val ∈ A) :
    ∃ U : Set (Line I), IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, y.val ∈ A → x.val ≤ y.val := by
  have hf : Hole I x.val (A ∩ Iio x.val) := by
    refine ⟨I.mono inter_subset_left (hs _), inter_subset_right, ?_⟩
    rw [inter_comm, ← insert_inter_of_mem hx, insert_Iio]
    exact isClosed_Iic.inter hc
  exact ⟨_, basic isOpen_univ hf, ⟨mem_univ _, hf.avoids⟩,
    fun _ hy hm ↦ le_of_not_gt fun h ↦ hy.2 ⟨hm, h⟩⟩

end TopologyByExample.LeftDeletion.Line

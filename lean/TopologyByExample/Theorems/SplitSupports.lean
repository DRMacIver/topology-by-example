/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.TypeStar
import TopologyByExample.Theorems.SparseTwin001

/-!
# Restricting finitely many infinite supports

We retain infinitely many coordinates of each support while leaving two
disjoint infinite sets available for new labels and blanks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.UpperLabels

private theorem retain {ι : Type*} (D : ι → Set ℕ) (h : ∀ i, (D i).Infinite)
    (s : Set ι) (hs : s.Finite) :
    ∃ A : Set ℕ, Aᶜ.Infinite ∧ ∀ i ∈ s, (A ∩ D i).Infinite := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, by rw [compl_empty]; exact infinite_univ, by simp⟩
  | @insert i s _ _ ih =>
    obtain ⟨A, hc, ha⟩ := ih
    rcases (A ∩ D i).infinite_or_finite with hi | hi
    · exact ⟨A, hc, forall_mem_insert.mpr ⟨hi, ha⟩⟩
    have hd : (D i \ A).Infinite := by
      apply ((h i).sdiff hi).mono
      exact fun _ hx ↦ ⟨hx.1, fun hm ↦ hx.2 ⟨hm, hx.1⟩⟩
    obtain ⟨B, hb, C, hc, hB, hC, hbc⟩ := InfiniteThinning.exists_disjoint_infinite_subsets hd
    refine ⟨A ∪ B, hC.mono ?_, forall_mem_insert.mpr ⟨hB.mono ?_, ?_⟩⟩
    · exact fun _ hx hm ↦ hm.elim (hc hx).2 fun hy ↦ disjoint_left.mp hbc hy hx
    · exact fun _ hx ↦ ⟨Or.inr hx, (hb hx).1⟩
    · exact fun j hj ↦ (ha j hj).mono (inter_subset_inter_left _ subset_union_left)

/-- Keep infinitely many points of each support and reserve disjoint infinite sets
for labels and blanks. -/
theorem split_supports {ι : Type*} [Finite ι] (D : ι → Set ℕ) (h : ∀ i, (D i).Infinite) :
    ∃ A B C : Set ℕ, (∀ i, (A ∩ D i).Infinite) ∧ B.Infinite ∧ C.Infinite ∧
      Disjoint A B ∧ Disjoint A C ∧ Disjoint B C := by
  obtain ⟨A, hc, ha⟩ := retain D h univ finite_univ
  obtain ⟨B, hb, C, hc, hB, hC, hbc⟩ := InfiniteThinning.exists_disjoint_infinite_subsets hc
  exact ⟨A, B, C, fun i ↦ ha i (mem_univ i), hB, hC,
    disjoint_left.mpr fun _ hx hy ↦ hb hy hx, disjoint_left.mpr fun _ hx hy ↦ hc hy hx, hbc⟩

end TopologyByExample.UpperLabels

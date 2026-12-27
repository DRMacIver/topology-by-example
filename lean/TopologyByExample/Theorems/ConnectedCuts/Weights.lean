/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Algebra.Order.Ring.Int

/-!
# Grouping unequal positive weights

Removing a prescribed number of the smallest weights leaves total
weight at least proportional to the ratio of the two cardinalities.
Iterating this step avoids any assumption that the original weights
were comparable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ConnectedCuts.Dyadic

open Finset

variable {ι : Type*} [DecidableEq ι] {s : Finset ι} (w : ι → ℤ) {q D : ℕ}

private theorem smallest (hq : q ≤ s.card) :
    ∃ t ⊆ s, t.card = q ∧ ∀ i ∈ t, ∀ j ∈ s \ t, w i ≤ w j := by
  induction q with
  | zero => exact ⟨∅, empty_subset _, card_empty, by simp⟩
  | succ q ih =>
    obtain ⟨t, ht, he, hmin⟩ := ih (Nat.le_of_succ_le hq)
    obtain ⟨x, hx, hl⟩ := (s \ t).exists_min_image w
      (sdiff_nonempty_of_card_lt_card (by omega))
    obtain ⟨hs, hn⟩ := mem_sdiff.mp hx
    refine ⟨insert x t, insert_subset hs ht, by rw [card_insert_of_notMem hn, he], ?_⟩
    intro i hi j hj
    have hj' : j ∈ s \ t := mem_sdiff.mpr
      ⟨(mem_sdiff.mp hj).1, fun hjt ↦ (mem_sdiff.mp hj).2 (mem_insert_of_mem hjt)⟩
    rcases mem_insert.mp hi with rfl | hi
    · exact hl j hj'
    · exact hmin i hi j hj'

/-- A block of `q` small weights and the large sum of the remaining ones. -/
theorem split_weights (hw : ∀ i ∈ s, 0 < w i) (hq : 0 < q) (hs : (D + 1) * q ≤ s.card) :
    ∃ t ⊆ s, t.card = q ∧ 0 < ∑ i ∈ t, w i ∧
      (D : ℤ) * (∑ i ∈ t, w i) ≤ ∑ i ∈ s \ t, w i := by
  rw [add_mul, one_mul] at hs
  obtain ⟨t, ht, he, hmin⟩ := smallest (s := s) w (q := q) (by omega)
  have hn : t.Nonempty := card_pos.mp (by omega)
  obtain ⟨x, hx, hmax⟩ := t.exists_max_image w hn
  refine ⟨t, ht, he, sum_pos (fun i hi ↦ hw i (ht hi)) hn, ?_⟩
  have hlow := t.sum_le_card_nsmul w (w x) hmax
  have hhigh := (s \ t).card_nsmul_le_sum w (w x) (hmin x hx)
  rw [nsmul_eq_mul, he] at hlow
  rw [nsmul_eq_mul] at hhigh
  have hsize : D * q ≤ (s \ t).card := by rw [card_sdiff_of_subset ht, he]; omega
  calc
    _ ≤ (D : ℤ) * (q * w x) := mul_le_mul_of_nonneg_left hlow (by exact_mod_cast Nat.zero_le D)
    _ = ((D * q : ℕ) : ℤ) * w x := by rw [Nat.cast_mul, mul_assoc]
    _ ≤ ((s \ t).card : ℤ) * w x :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hsize) (hw x (ht hx)).le
    _ ≤ _ := hhigh

end TopologyByExample.ConnectedCuts.Dyadic

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Flow
import Mathlib.Tactic.Abel

/-!
# Lifting circulations under a surjection

Choose a lift on each matched pair. Correct the sum in every row
after the first along the edge joining it directly to the first row.
The total sum is zero by cancellation, so the first row balances too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function

namespace TopologyByExample.TriangleGroups.Marked

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

/-- Put each entire row sum at its first sheet. -/
def excess (v : Sheet → A) (s : Sheet) : A :=
  if col s = 0 then ∑ j, v (entry (row s) j) else 0

theorem excess_mate (v : Sheet → A) (s : Sheet) (h : row s ≠ 0) :
    excess v (left s) = 0 := by
  have hn : col (left s) ≠ 0 := by
    intro he
    have hd := left_row (row (left s))
    rw [← he, entry_eq, left_twice] at hd
    exact h hd
  rw [excess, ite_eq_right hn]

/-- Adjust by subtracting the excess and adding its opposite end. -/
def correct (v : Sheet → A) (s : Sheet) : A := v s - excess v s + excess v (left s)

theorem correct_row (v : Sheet → A) (i : Fin 13) (hi : i ≠ 0) :
    ∑ j, correct v (entry i j) = 0 := by
  have hz (j) := excess_mate v (entry i j) (by rwa [row_entry])
  simp only [correct, hz, add_zero, Finset.sum_sub_distrib]
  simp [excess]

theorem correct_anti {v : Sheet → A} (h : ∀ s, v (left s) = -v s) (s : Sheet) :
    correct v (left s) = -correct v s := by
  rw [correct, correct, h, left_twice]
  abel

/-- A circulation from an antisymmetric assignment. -/
def balanced (v : Sheet → A) (h₀ : v 0 = 0) (h : ∀ s, v (left s) = -v s) : Flow A where
  val := correct v
  zero := by rw [correct, (left_fixed 0).mpr rfl, sub_add_cancel, h₀]
  anti := correct_anti h
  balance i := by
    by_cases hi : i = 0
    · subst i
      have ht := sum_anti _ (correct_anti h)
      rw [← Equiv.sum_comp unroll, Fintype.sum_prod_type] at ht
      change (∑ i, ∑ j, correct v (entry i j)) = _ at ht
      rw [Finset.sum_eq_single 0 (fun j _ hj ↦ correct_row _ _ hj) (by simp)] at ht
      rw [ht, correct, (left_fixed 0).mpr rfl, sub_add_cancel, h₀]
    exact correct_row v i hi

namespace Flow

variable (u : Flow A) (p : B →+ A)

theorem lift_pairs (hp : Surjective p) : ∃ v : Sheet → B, v 0 = 0 ∧
    (∀ s, v (left s) = -v s) ∧ ∀ s, p (v s) = u.val s := by
  choose r hr using hp
  let v (s : Sheet) := if s < left s then r (u.val s) else
    if left s < s then -r (u.val (left s)) else 0
  refine ⟨v, by simp [v, (left_fixed 0).mpr rfl], fun s ↦ ?_, fun s ↦ ?_⟩
  · rcases lt_trichotomy s (left s) with h | h | h
    · simp [v, left_twice, h, not_lt_of_ge h.le]
    · simp [v, ← h]
    simp [v, left_twice, h, not_lt_of_ge h.le]
  rcases lt_trichotomy s (left s) with h | h | h
  · simp [v, h, hr]
  · rw [(left_fixed s).mp h.symm]
    simp [v, (left_fixed 0).mpr rfl, u.zero]
  simp [v, h, not_lt_of_ge h.le, hr, u.anti]

theorem lift (hp : Surjective p) : ∃ w : Flow B, ∀ s, p (w.val s) = u.val s := by
  obtain ⟨v, h₀, h, he⟩ := u.lift_pairs p hp
  have hz (s : Sheet) : p (excess v s) = 0 := by
    unfold excess
    split
    · simp only [map_sum, he, u.balance]
    exact map_zero _
  refine ⟨balanced v h₀ h, fun s ↦ ?_⟩
  change p (correct v s) = _
  rw [correct, map_add, map_sub, he, hz, hz, sub_zero, add_zero]

end Flow

end TopologyByExample.TriangleGroups.Marked

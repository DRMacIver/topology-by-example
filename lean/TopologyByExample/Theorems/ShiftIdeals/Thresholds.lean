/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftIdeals.Reset
public import TopologyByExample.Theorems.ShiftIdeals.Distances
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-!
# Slowly varying thresholds

The square root compresses any fixed translation error on sufficiently
large distances. At high levels the weight already absorbs the whole
translation error, leaving only finitely many levels to check on a
given ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Real

namespace TopologyByExample.ShiftIdeals

private theorem root_bound (B : ℝ) :
    ∃ k : ℕ, ∀ y : ℕ, k ≤ y → B ≤ √((y : ℝ) + 1) := by
  obtain ⟨k, hk⟩ := exists_nat_gt (B ^ 2)
  refine ⟨k, fun y hy ↦ Real.le_sqrt_of_sq_le ?_⟩
  linarith [show (k : ℝ) ≤ y by exact_mod_cast hy]

private theorem roots {x y k n : ℕ} (h : x ≤ y + k ∧ y ≤ x + k)
    (hk : (k : ℝ) ≤ (n + 1 : ℝ) * √((y : ℝ) + 1)) :
    |√((x : ℝ) + 1) - √((y : ℝ) + 1)| ≤ n + 1 := by
  have hx : 0 < (x : ℝ) + 1 := by positivity
  have hy : 0 < (y : ℝ) + 1 := by positivity
  have hs := add_pos (Real.sqrt_pos.mpr hx) (Real.sqrt_pos.mpr hy)
  apply (mul_le_mul_iff_left₀ hs).mp
  refine le_trans ?_ (hk.trans (mul_le_mul_of_nonneg_left
    (le_add_of_nonneg_left (Real.sqrt_nonneg _)) (by positivity)))
  conv_lhs =>
    rhs
    rw [← abs_of_nonneg hs.le]
  rw [← abs_mul, mul_comm, ← sq_sub_sq, Real.sq_sqrt hx.le, Real.sq_sqrt hy.le]
  obtain ⟨hxk, hyk⟩ := h
  have hx' : (x : ℝ) ≤ y + (k : ℝ) := by exact_mod_cast hxk
  have hy' : (y : ℝ) ≤ x + (k : ℝ) := by exact_mod_cast hyk
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Weight assigned to a square-root difference at level n. -/
def weight (n : ℕ) : ℝ := (budget n - budget (n + 1)) / (n + 1 : ℝ)

theorem weight_pos (n : ℕ) : 0 < weight n :=
  div_pos (budget_drop _) (by positivity)

/-- A slowly growing unbounded function vanishing at distance zero. -/
def threshold (n y : ℕ) : ℝ := weight n * (√((y : ℝ) + 1) - 1)

theorem threshold_zero (n : ℕ) : threshold n 0 = 0 := by simp [threshold]

theorem threshold_mono (n : ℕ) : Monotone (threshold n) := fun _ _ h ↦
  mul_le_mul_of_nonneg_left (sub_le_sub_right
    (Real.sqrt_le_sqrt (add_le_add_left (Nat.cast_le.mpr h) 1)) 1) (weight_pos n).le

theorem threshold_large (B : ℝ) (n : ℕ) :
    ∃ k : ℕ, ∀ y : ℕ, k ≤ y → B ≤ threshold n y := by
  obtain ⟨k, hk⟩ := root_bound (B / weight n + 1)
  exact ⟨k, fun y hy ↦ (div_le_iff₀' (weight_pos n)).mp (le_sub_iff_add_le.mpr (hk y hy))⟩

theorem threshold_change {x y k n : ℕ} (h : x ≤ y + k ∧ y ≤ x + k)
    (hk : (k : ℝ) ≤ (n + 1 : ℝ) * √((y : ℝ) + 1)) :
    |threshold n x - threshold n y| ≤ budget n - budget (n + 1) := by
  rw [threshold, threshold, ← mul_sub, sub_sub_sub_cancel_right, abs_mul,
    abs_of_pos (weight_pos n)]
  refine (mul_le_mul_of_nonneg_left (roots h hk) (weight_pos n).le).trans ?_
  exact (div_mul_cancel₀ _ (show (n + 1 : ℝ) ≠ 0 by positivity)).le

namespace Distances

variable {G : Type*} [AddGroup G] {p : ℕ → Free G} (D : Distances p)

/-- Thresholds supplied by the distances to clopen separators. -/
def R (t : G) (n : ℕ) := threshold n (D.d n t)

theorem high (n : ℕ) (B : ℝ) : ∀ᶠ t in (p n).val, B ≤ D.R t n := by
  obtain ⟨k, hk⟩ := threshold_large B n
  exact (D.large le_rfl k).mono fun _ ht ↦ hk _ ht

theorem low (n : ℕ) (z : G) : ∃ B, ∀ᶠ t in (p (n + 1)).val, D.R (t + z) n ≤ B := by
  obtain ⟨k, hk⟩ := D.small n z
  exact ⟨threshold n k, hk.mono fun _ ht ↦ threshold_mono n ht⟩

theorem change (j : ℕ) (z : G) : ∀ᶠ t in (p j).val, ∀ n ≥ j,
    |D.R (t + z) n - D.R t n| ≤ budget n - budget (n + 1) := by
  obtain ⟨k, hk⟩ := D.variation z
  obtain ⟨m, hm⟩ := root_bound k
  have he : ∀ᶠ t in (p j).val, ∀ n ∈ Finset.range k, j ≤ n → m ≤ D.d n t := by
    refine (eventually_all_finset _).mpr fun n _ ↦ ?_
    by_cases hn : j ≤ n
    · exact (D.large hn m).mono fun _ ht _ ↦ ht
    exact Eventually.of_forall fun _ h ↦ (hn h).elim
  filter_upwards [he] with t ht
  intro n hn
  apply threshold_change (hk n t)
  rcases lt_or_ge n k with hnk | hnk
  · refine (hm _ (ht n (Finset.mem_range.mpr hnk) hn)).trans ?_
    exact le_mul_of_one_le_left (Real.sqrt_nonneg _) (by simp)
  · have hle : (k : ℝ) ≤ n := by exact_mod_cast hnk
    refine (hle.trans (by simp : (n : ℝ) ≤ n + 1)).trans ?_
    exact le_mul_of_one_le_right (by positivity) (Real.le_sqrt_of_sq_le (by simp))

end Distances

end TopologyByExample.ShiftIdeals

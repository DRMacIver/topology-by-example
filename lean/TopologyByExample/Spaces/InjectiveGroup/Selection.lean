/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Base
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Tactic.Linarith

/-!
# Selecting the last successful trial

The probability of selecting at most `k` is the probability of rejecting
every trial indexed at least `k`. A product estimate controls that probability
by the total proposed mass, before capping.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

theorem prod_miss (a : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (n : ℕ) :
    (∏ i ∈ Finset.range n, (1 - min 1 (a i))) * (1 + ∑ i ∈ Finset.range n, a i) ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.prod_range_succ, Finset.sum_range_succ, mul_assoc]
    apply le_trans _ ih
    refine mul_le_mul_of_nonneg_left ?_
      (Finset.prod_nonneg fun i _ ↦ sub_nonneg.mpr (min_le_left _ _))
    have hs := Finset.sum_nonneg (s := Finset.range n) fun i _ ↦ ha i
    rcases le_total 1 (a n) with h | h
    · rw [min_eq_left h, sub_self, zero_mul]
      exact add_nonneg zero_le_one hs
    · rw [min_eq_right h]
      nlinarith only [mul_nonneg (ha n) hs, sq_nonneg (a n)]

namespace Base

variable (B : Base)

/-- The last successful index plus one, or zero when there is no success. -/
def pick (p : ℕ → ℝ) (u : B.X) : ℕ → ℕ
  | 0 => 0
  | n + 1 => if B.coin n u < p n then n + 1 else pick p u n

theorem pick_le (p : ℕ → ℝ) (u : B.X) (n : ℕ) : B.pick p u n ≤ n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    rw [pick]
    split
    · exact le_rfl
    · exact ih.trans (Nat.le_succ _)

theorem pick_stable (p : ℕ → ℝ) (u : B.X) {m n : ℕ} (hm : ∀ i ≥ m, p i = 0)
    (h : m ≤ n) : B.pick p u n = B.pick p u m := by
  induction n, h using Nat.le_induction with
  | base => rfl
  | succ i hi ih => rw [pick, hm i hi, ite_eq_right (not_lt_of_ge (B.nonneg i _)), ih]

/-- The rejection indicator as a product of single tests. -/
theorem pick_product (p : ℕ → ℝ) (u : B.X) (k n : ℕ) :
    (if B.pick p u n ≤ k then (1 : ℝ) else 0) =
      ∏ i ∈ Finset.range n, (1 - cut (B.coin i u) (if k ≤ i then p i else 0)) := by
  induction n with
  | zero => simp [pick]
  | succ n ih =>
    rw [Finset.prod_range_succ, ← ih, pick]
    by_cases h : k ≤ n
    · rw [ite_eq_left h, cut]
      by_cases hs : B.coin n u < p n
      · rw [ite_eq_left hs, ite_eq_left hs, ite_eq_right (by omega), sub_self, mul_zero]
      · rw [ite_eq_right hs, ite_eq_right hs, sub_zero, mul_one]
    · have hp := B.pick_le p u n
      rw [ite_eq_right h, cut, ite_eq_right (not_lt_of_ge (B.nonneg _ _)),
        ite_eq_left (hp.trans (by omega)),
        sub_zero, mul_one]
      split <;> rw [ite_eq_left (by omega)]

theorem pick_probability (p : ℕ → ℝ) (hp : ∀ i, p i ∈ Icc 0 1) (k n : ℕ) :
    B.mean (fun u ↦ if B.pick p u n ≤ k then (1 : ℝ) else 0) =
      ∏ i ∈ Finset.range n, (1 - (if k ≤ i then p i else 0)) := by
  simp_rw [B.pick_product]
  exact B.reject n _ fun i ↦ by split <;> first | exact hp _ | simp

end Base
end
end TopologyByExample.InjectiveGroup

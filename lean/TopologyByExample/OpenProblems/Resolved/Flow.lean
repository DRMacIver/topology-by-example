/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The flow through a cut of two families of inverse matrices

Let `A r` and `B r` be matrices with finite rows whose rows and columns are indexed by the natural
numbers, and let `I` be a finite set of indices. If `A r` and `B r` are inverse to each other up to
diagonal matrices, then the difference of the traces of the two products over `I` is determined by
the entries which connect `I` with its complement. If only indices in a finite set `Ω` are connected
in this way and the entries with indices in `Ω` have small variation as `r` runs from `0` to `R`,
then the difference of the traces cannot change too often.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Finset

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

private theorem flow_eq {A B : ℕ → ℕ → ℝ} {I Ω E : Finset ℕ} (hIE : I ⊆ E)
    (hA : ∀ j ∈ I, ∀ k ∉ E, A j k = 0) (hB : ∀ j ∈ I, ∀ k ∉ E, B j k = 0)
    (hΩ : ∀ j ∈ I, ∀ k ∉ I, A j k ≠ 0 ∨ B j k ≠ 0 → j ∈ Ω ∧ k ∈ Ω) :
    ∑ j ∈ I, ∑ k ∈ E, A j k * B k j - ∑ j ∈ I, ∑ k ∈ E, B j k * A k j =
      ∑ j ∈ Ω ∩ I, ∑ k ∈ Ω \ I, (A j k * B k j - B j k * A k j) := by
  have key (P Q : ℕ → ℕ → ℝ) (hP : ∀ j ∈ I, ∀ k ∉ E, P j k = 0)
      (h : ∀ j ∈ I, ∀ k ∉ I, P j k ≠ 0 → j ∈ Ω ∧ k ∈ Ω) :
      ∑ j ∈ I, ∑ k ∈ E, P j k * Q k j = ∑ j ∈ I, ∑ k ∈ I, P j k * Q k j +
        ∑ j ∈ Ω ∩ I, ∑ k ∈ Ω \ I, P j k * Q k j := by
    have h1 : ∑ j ∈ I, ∑ k ∈ E \ I, P j k * Q k j =
        ∑ j ∈ Ω ∩ I, ∑ k ∈ Ω \ I, P j k * Q k j := by
      rw [← sum_subset (inter_subset_right : Ω ∩ I ⊆ I)]
      · refine sum_congr rfl fun j hj ↦ ?_
        have hj := mem_inter.1 hj
        have h2 : ∑ k ∈ E \ I, P j k * Q k j = ∑ k ∈ (E \ I) ∪ (Ω \ I), P j k * Q k j :=
          sum_subset subset_union_left fun k hk hk' ↦ by
            have h3 : k ∉ E := fun h ↦ hk' (mem_sdiff.2 ⟨h, by
              rcases mem_union.1 hk with h4 | h4 <;> exact (mem_sdiff.1 h4).2⟩)
            rw [hP j hj.2 k h3, zero_mul]
        rw [h2]
        refine (sum_subset subset_union_right fun k hk hk' ↦ ?_).symm
        have h3 : k ∉ I := by
          rcases mem_union.1 hk with h4 | h4 <;> exact (mem_sdiff.1 h4).2
        by_contra h4
        exact hk' (mem_sdiff.2 ⟨(h j hj.2 k h3 (left_ne_zero_of_mul h4)).2, h3⟩)
      · intro j hj hj'
        refine sum_eq_zero fun k hk ↦ ?_
        by_contra h4
        exact hj' (mem_inter.2 ⟨(h j hj k (mem_sdiff.1 hk).2 (left_ne_zero_of_mul h4)).1, hj⟩)
    rw [← h1, ← sum_add_distrib]
    exact sum_congr rfl fun j _ ↦ (add_comm _ _).trans (sum_sdiff hIE) |>.symm
  rw [key A B hA fun j hj k hk h ↦ hΩ j hj k hk (.inl h),
    key B A hB fun j hj k hk h ↦ hΩ j hj k hk (.inr h)]
  have h1 : ∑ j ∈ I, ∑ k ∈ I, A j k * B k j = ∑ j ∈ I, ∑ k ∈ I, B j k * A k j := by
    rw [sum_comm]
    exact sum_congr rfl fun j _ ↦ sum_congr rfl fun k _ ↦ mul_comm _ _
  rw [h1, add_sub_add_left_eq_sub, ← sum_sub_distrib]
  exact sum_congr rfl fun j _ ↦ (sum_sub_distrib ..).symm

/-- A bound for the number of times the difference of the traces can change. -/
theorem flow_bound {R : ℕ} {A B : ℕ → ℕ → ℕ → ℝ} {I Ω : Finset ℕ} {E : ℕ → Finset ℕ} {C V : ℝ}
    (hC : 0 ≤ C) (hIE : ∀ r, I ⊆ E r)
    (hA : ∀ r, ∀ j ∈ I, ∀ k ∉ E r, A r j k = 0) (hB : ∀ r, ∀ j ∈ I, ∀ k ∉ E r, B r j k = 0)
    (hΩ : ∀ r ≤ R, ∀ j ∈ I, ∀ k ∉ I, A r j k ≠ 0 ∨ B r j k ≠ 0 → j ∈ Ω ∧ k ∈ Ω)
    (hAC : ∀ r ≤ R, ∀ j ∈ Ω, ∀ k ∈ Ω, |A r j k| ≤ C)
    (hBC : ∀ r ≤ R, ∀ j ∈ Ω, ∀ k ∈ Ω, |B r j k| ≤ C)
    (hAV : ∀ j ∈ Ω, ∑ r ∈ range R, ∑ k ∈ Ω, |A (r + 1) j k - A r j k| ≤ V)
    (hBV : ∀ j ∈ Ω, ∑ r ∈ range R, ∑ k ∈ Ω, |B (r + 1) j k - B r j k| ≤ V)
    (hΦ : ∀ r < R, 1 ≤ |(∑ j ∈ I, ∑ k ∈ E (r + 1), A (r + 1) j k * B (r + 1) k j -
      ∑ j ∈ I, ∑ k ∈ E (r + 1), B (r + 1) j k * A (r + 1) k j) -
      (∑ j ∈ I, ∑ k ∈ E r, A r j k * B r k j - ∑ j ∈ I, ∑ k ∈ E r, B r j k * A r k j)|) :
    (R : ℝ) ≤ 4 * C * V * Ω.card := by
  let a (r j k : ℕ) : ℝ := |A (r + 1) j k - A r j k|
  let b (r j k : ℕ) : ℝ := |B (r + 1) j k - B r j k|
  have hprod {x y x' y' : ℝ} (hx : |x'| ≤ C) (hy : |y| ≤ C) :
      |x' * y' - x * y| ≤ C * |x' - x| + C * |y' - y| := by
    have h1 : x' * y' - x * y = (x' - x) * y + x' * (y' - y) := by ring
    rw [h1]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul, mul_comm]
      exact mul_le_mul_of_nonneg_right hy (abs_nonneg _)
    · rw [abs_mul]
      exact mul_le_mul_of_nonneg_right hx (abs_nonneg _)
  have hstep (r : ℕ) (hr : r < R) : 1 ≤ ∑ j ∈ Ω, ∑ k ∈ Ω,
      (C * a r j k + C * b r k j + (C * b r j k + C * a r k j)) := by
    have hn (j k : ℕ) : 0 ≤ C * a r j k + C * b r k j + (C * b r j k + C * a r k j) := by
      have h1 : 0 ≤ a r j k := abs_nonneg _
      have h2 : 0 ≤ a r k j := abs_nonneg _
      have h3 : 0 ≤ b r j k := abs_nonneg _
      have h4 : 0 ≤ b r k j := abs_nonneg _
      positivity
    refine (hΦ r hr).trans ?_
    rw [flow_eq (hIE _) (hA _) (hB _) (hΩ _ hr), flow_eq (hIE _) (hA _) (hB _) (hΩ _ hr.le),
      ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun j hj ↦ ?_).trans
      (sum_le_sum_of_subset_of_nonneg inter_subset_left fun j _ _ ↦ sum_nonneg fun k _ ↦ hn j k))
    rw [← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun k hk ↦ ?_).trans
      (sum_le_sum_of_subset_of_nonneg sdiff_subset fun k _ _ ↦ hn j k))
    have hj' := (mem_inter.1 hj).1
    have hk' := (mem_sdiff.1 hk).1
    rw [sub_sub_sub_comm]
    exact (abs_sub _ _).trans (add_le_add
      (hprod (hAC _ hr _ hj' _ hk') (hBC _ hr.le _ hk' _ hj'))
      (hprod (hBC _ hr _ hj' _ hk') (hAC _ hr.le _ hk' _ hj')))
  have hsum : (R : ℝ) ≤ ∑ r ∈ range R, ∑ j ∈ Ω, ∑ k ∈ Ω,
      (C * a r j k + C * b r k j + (C * b r j k + C * a r k j)) := by
    have h := sum_le_sum fun r (hr : r ∈ range R) ↦ hstep r (mem_range.1 hr)
    rwa [sum_const, card_range, nsmul_eq_mul, mul_one] at h
  have heq (r : ℕ) : ∑ j ∈ Ω, ∑ k ∈ Ω,
      (C * a r j k + C * b r k j + (C * b r j k + C * a r k j)) =
      ∑ j ∈ Ω, (2 * C * ∑ k ∈ Ω, a r j k + 2 * C * ∑ k ∈ Ω, b r j k) := by
    have h1 : ∑ j ∈ Ω, ∑ k ∈ Ω, a r k j = ∑ j ∈ Ω, ∑ k ∈ Ω, a r j k := sum_comm
    have h2 : ∑ j ∈ Ω, ∑ k ∈ Ω, b r k j = ∑ j ∈ Ω, ∑ k ∈ Ω, b r j k := sum_comm
    simp only [sum_add_distrib, ← mul_sum]
    rw [h1, h2]
    ring
  simp only [heq] at hsum
  rw [sum_comm] at hsum
  refine hsum.trans ((sum_le_sum fun j hj ↦ (?_ : _ ≤ 4 * C * V)).trans_eq ?_)
  · rw [sum_add_distrib, ← mul_sum, ← mul_sum]
    have h1 := mul_le_mul_of_nonneg_left (hAV j hj) (by positivity : 0 ≤ 2 * C)
    have h2 := mul_le_mul_of_nonneg_left (hBV j hj) (by positivity : 0 ≤ 2 * C)
    linarith
  · rw [sum_const, nsmul_eq_mul, mul_comm]

end TopologyByExample.OpenProblems.Resolved.MutualClosed

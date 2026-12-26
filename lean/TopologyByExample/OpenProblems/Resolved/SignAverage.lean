/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity
public import Mathlib.Data.Finset.Max

/-!
# An inequality for matrices which attain all sign patterns

Let `a` be a real matrix with finitely many rows, each of `ℓ¹`-norm at most `M`. If for every choice
of signs there is a vector with entries bounded by `C` whose products with the rows have these signs
and are at least `1 / 2` in absolute value, then the sum over all columns of the largest entry of
the column is at least `N / (4 * M * C ^ 2)`, where `N` is the number of rows. The proof averages
over all signs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Resolved.BetaNatOperators

/-- The sign `1` or `-1` given by a Boolean value. -/
def sg (b : Bool) : ℝ := if b then 1 else -1

theorem sg_mul_self (b : Bool) : sg b * sg b = 1 := by
  cases b <;> simp [sg]

theorem abs_sg (b : Bool) : |sg b| = 1 := by
  cases b <;> simp [sg]

theorem sg_not (b : Bool) : sg (!b) = - sg b := by
  cases b <;> simp [sg]

variable {ι Ω : Type} [Fintype ι] [DecidableEq ι] [Fintype Ω]

/-- Different signs are orthogonal. -/
theorem sum_sg_mul_sg {i j : ι} (hij : i ≠ j) : ∑ ε : ι → Bool, sg (ε i) * sg (ε j) = 0 := by
  let F : (ι → Bool) ≃ (ι → Bool) :=
    { toFun := fun ε ↦ Function.update ε i (!ε i)
      invFun := fun ε ↦ Function.update ε i (!ε i)
      left_inv := fun ε ↦ by simp
      right_inv := fun ε ↦ by simp }
  have h1 : ∑ ε : ι → Bool, sg (ε i) * sg (ε j) =
      ∑ ε : ι → Bool, -(sg (ε i) * sg (ε j)) := by
    refine (F.sum_comp fun ε ↦ sg (ε i) * sg (ε j)).symm.trans (sum_congr rfl fun ε _ ↦ ?_)
    have h2 : F ε i = !ε i := Function.update_self ..
    have h3 : F ε j = ε j := Function.update_of_ne hij.symm ..
    rw [h2, h3, sg_not, neg_mul]
  rw [sum_neg_distrib] at h1
  linarith

/-- The average of the squares of all signed sums is the sum of the squares. -/
theorem sum_signed_sq (x : ι → ℝ) : ∑ ε : ι → Bool, (∑ i, sg (ε i) * x i) ^ 2 =
    (Fintype.card (ι → Bool) : ℝ) * ∑ i, x i ^ 2 := by
  have h1 (ε : ι → Bool) : (∑ i, sg (ε i) * x i) ^ 2 =
      ∑ i, ∑ j, sg (ε i) * sg (ε j) * (x i * x j) := by
    rw [sq, sum_mul_sum]
    exact sum_congr rfl fun i _ ↦ sum_congr rfl fun j _ ↦ by ring
  simp_rw [h1]
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun i _ ↦ ?_
  rw [sum_comm, sum_eq_single i]
  · simp only [sg_mul_self, one_mul, sum_const, card_univ, nsmul_eq_mul, sq]
  · intro j _ hj
    rw [← sum_mul, sum_sg_mul_sg hj.symm, zero_mul]
  · exact fun h ↦ absurd (mem_univ i) h

/-- The average of the absolute values of all signed sums, estimated by the largest entry and the
sum of the absolute values. -/
theorem sum_abs_signed_le (x : ι → ℝ) {m t : ℝ} (hm0 : 0 ≤ m) (hm : ∀ i, |x i| ≤ m)
    (ht : 0 < t) :
    ∑ ε : ι → Bool, |∑ i, sg (ε i) * x i| ≤
      (Fintype.card (ι → Bool) : ℝ) * ((t * m + (∑ i, |x i|) / t) / 2) := by
  set s := ∑ i, |x i| with hs
  have hs0 : 0 ≤ s := sum_nonneg fun i _ ↦ abs_nonneg _
  rcases hs0.eq_or_lt with h0 | h0
  · have hx (i) : x i = 0 := abs_eq_zero.1
      ((sum_eq_zero_iff_of_nonneg fun i _ ↦ abs_nonneg _).1 (hs.symm.trans h0.symm) i (mem_univ i))
    have h2 : 0 ≤ (Fintype.card (ι → Bool) : ℝ) * ((t * m + s / t) / 2) := by
      positivity
    simpa [hx] using h2
  · have h1 (ε : ι → Bool) : |∑ i, sg (ε i) * x i| ≤
        (t / s * (∑ i, sg (ε i) * x i) ^ 2 + s / t) / 2 := by
      set X := ∑ i, sg (ε i) * x i
      have h2 : 0 ≤ t / s * (|X| - s / t) ^ 2 := by positivity
      have h3 : t / s * (|X| - s / t) ^ 2 = t / s * X ^ 2 + s / t - 2 * |X| := by
        rw [sub_sq, sq_abs]
        field_simp
        ring
      linarith
    refine (sum_le_sum fun ε _ ↦ h1 ε).trans ?_
    rw [← sum_div, sum_add_distrib, ← mul_sum, sum_signed_sq, sum_const, card_univ, nsmul_eq_mul]
    have h4 : ∑ i, x i ^ 2 ≤ m * s := by
      rw [hs, mul_sum]
      refine sum_le_sum fun i _ ↦ ?_
      rw [← sq_abs, sq]
      exact mul_le_mul_of_nonneg_right (hm i) (abs_nonneg _)
    have h5 : t / s * ∑ i, x i ^ 2 ≤ t * m := by
      refine (mul_le_mul_of_nonneg_left h4 (by positivity)).trans_eq ?_
      field_simp
    have h6 := mul_le_mul_of_nonneg_left h5 (Nat.cast_nonneg (α := ℝ) (Fintype.card (ι → Bool)))
    linarith

omit [DecidableEq ι] in
/-- The columns of a matrix which attains all sign patterns have large maxima. -/
theorem card_le_sum_max [Nonempty ι] (a : ι → Ω → ℝ) {M C : ℝ} (hM : 0 < M) (hC : 0 < C)
    (ha : ∀ i, ∑ ω, |a i ω| ≤ M)
    (hpat : ∀ ε : ι → Bool, ∃ g : Ω → ℝ, (∀ ω, |g ω| ≤ C) ∧
      ∀ i, 1 / 2 ≤ sg (ε i) * ∑ ω, a i ω * g ω) :
    ∃ c : Ω → ι, (Fintype.card ι : ℝ) ≤ 4 * M * C ^ 2 * ∑ ω, |a (c ω) ω| := by
  classical
  have hc (ω : Ω) : ∃ i, ∀ j, |a j ω| ≤ |a i ω| := by
    obtain ⟨i, -, hi⟩ := univ.exists_max_image (fun i ↦ |a i ω|) univ_nonempty
    exact ⟨i, fun j ↦ hi j (mem_univ j)⟩
  choose c hc using hc
  refine ⟨c, ?_⟩
  set N : ℝ := (Fintype.card ι : ℝ)
  set P : ℝ := (Fintype.card (ι → Bool) : ℝ)
  have hP : 0 < P := by
    exact Nat.cast_pos.2 Fintype.card_pos
  have h1 (ε : ι → Bool) : N / 2 ≤ C * ∑ ω, |∑ i, sg (ε i) * a i ω| := by
    obtain ⟨g, hg, hp⟩ := hpat ε
    calc N / 2 = ∑ _i : ι, (1 / 2 : ℝ) := by
          rw [sum_const, card_univ, nsmul_eq_mul]
          ring
      _ ≤ ∑ i, sg (ε i) * ∑ ω, a i ω * g ω := sum_le_sum fun i _ ↦ hp i
      _ = ∑ ω, (∑ i, sg (ε i) * a i ω) * g ω := by
          simp_rw [mul_sum, sum_mul]
          rw [sum_comm]
          exact sum_congr rfl fun ω _ ↦ sum_congr rfl fun i _ ↦ by ring
      _ ≤ ∑ ω, C * |∑ i, sg (ε i) * a i ω| := sum_le_sum fun ω _ ↦ by
          refine (le_abs_self _).trans ?_
          rw [abs_mul, mul_comm]
          exact mul_le_mul_of_nonneg_right (hg ω) (abs_nonneg _)
      _ = _ := (mul_sum _ _ _).symm
  let t := 2 * M * C
  have ht : 0 < t := by positivity
  have h2 : P * (N / 2) ≤ C * (P * ((t * ∑ ω, |a (c ω) ω| + N * M / t) / 2)) := by
    calc P * (N / 2) = ∑ _ε : ι → Bool, N / 2 := by
          rw [sum_const, card_univ, nsmul_eq_mul]
      _ ≤ ∑ ε : ι → Bool, C * ∑ ω, |∑ i, sg (ε i) * a i ω| := sum_le_sum fun ε _ ↦ h1 ε
      _ = C * ∑ ω, ∑ ε : ι → Bool, |∑ i, sg (ε i) * a i ω| := by
          rw [← mul_sum, sum_comm]
      _ ≤ C * ∑ ω, P * ((t * |a (c ω) ω| + (∑ i, |a i ω|) / t) / 2) :=
          mul_le_mul_of_nonneg_left (sum_le_sum fun ω _ ↦
            sum_abs_signed_le (fun i ↦ a i ω) (abs_nonneg _) (hc ω) ht) hC.le
      _ = C * (P * ((t * ∑ ω, |a (c ω) ω| + (∑ ω, ∑ i, |a i ω|) / t) / 2)) := by
          rw [← mul_sum, ← sum_div, sum_add_distrib, ← mul_sum, ← sum_div]
      _ ≤ _ := by
          have h3 : ∑ ω, ∑ i, |a i ω| ≤ N * M := by
            rw [sum_comm]
            refine (sum_le_sum fun i _ ↦ ha i).trans_eq ?_
            rw [sum_const, card_univ, nsmul_eq_mul]
          gcongr
  have h4 : N / 2 ≤ C * ((t * ∑ ω, |a (c ω) ω| + N * M / t) / 2) := by
    refine le_of_mul_le_mul_left (h2.trans_eq ?_) hP
    ring
  have h5 : C * (N * M / t) = N / 2 := by
    simp only [t]
    field_simp
  have h6 : C * (t * ∑ ω, |a (c ω) ω|) = 2 * M * C ^ 2 * ∑ ω, |a (c ω) ω| := by
    simp only [t]
    ring
  linarith

end TopologyByExample.OpenProblems.Resolved.BetaNatOperators

end

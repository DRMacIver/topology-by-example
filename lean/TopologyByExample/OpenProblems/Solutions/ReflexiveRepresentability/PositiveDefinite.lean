/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-!
# The kernel `exp (-‖x - y‖₁)` is positive semidefinite

We show that the kernel `(a, b) ↦ exp (-|a - b|)` on `ℝ` is positive semidefinite, and deduce
with the Schur product theorem that `(x, y) ↦ exp (-∑ₜ |x t - y t|)` is positive semidefinite on
finitely supported real functions `S →₀ ℝ`. This is a case of Schoenberg's theorem on negative
definite kernels.

For the one-dimensional kernel we use the representation
`exp (-|a - b|) = 2 ∫ gₐ gᵦ`, where `gₐ t = exp (t - a)` for `t ≤ a` and `0` otherwise, so that
every quadratic form of the kernel is twice the integral of a square.

## Main results

* `posSemidef_exp_neg_abs_sub`: the kernel `exp (-|a - b|)` on `ℝ`.
* `posSemidef_exp_neg_sum_abs_sub`: the kernel `exp (-∑ₜ |x t - y t|)` on `S →₀ ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open MeasureTheory Set Real

namespace TopologyByExample.ReflexiveRepresentability

/-- The function `t ↦ exp (t - a)` on `(-∞, a]`, extended by zero. -/
noncomputable def expIic (a : ℝ) : ℝ → ℝ := (Iic a).indicator fun t => exp (t - a)

theorem expIic_mul_expIic (a b t : ℝ) :
    expIic a t * expIic b t =
      (Iic (min a b)).indicator (fun t => exp (-a - b) * exp (2 * t)) t := by
  simp only [expIic, indicator]
  by_cases ha : t ≤ a <;> by_cases hb : t ≤ b <;>
    simp [ha, hb, ← exp_add, mem_Iic, le_min_iff]
  ring_nf

theorem integrable_expIic_mul_expIic (a b : ℝ) :
    Integrable fun t => expIic a t * expIic b t := by
  simp_rw [expIic_mul_expIic]
  exact IntegrableOn.integrable_indicator
    ((integrableOn_exp_mul_Iic two_pos (min a b)).const_mul _) measurableSet_Iic

theorem integral_expIic_mul_expIic (a b : ℝ) :
    ∫ t, expIic a t * expIic b t = exp (-|a - b|) / 2 := by
  simp_rw [expIic_mul_expIic]
  rw [integral_indicator measurableSet_Iic, integral_const_mul, integral_exp_mul_Iic two_pos,
    mul_div_assoc', ← exp_add]
  congr 2
  rcases le_total a b with h | h
  · rw [min_eq_left h, abs_of_nonpos (by linarith)]; ring
  · rw [min_eq_right h, abs_of_nonneg (by linarith)]; ring

/-- The kernel `exp (-|a - b|)` on `ℝ` is positive semidefinite. -/
theorem posSemidef_exp_neg_abs_sub :
    (Matrix.of fun a b : ℝ => exp (-|a - b|)).PosSemidef := by
  refine ⟨?_, fun x => ?_⟩
  · ext a b
    simp [abs_sub_comm]
  · have key : ∀ a b : ℝ, exp (-|a - b|) = 2 * ∫ t, expIic a t * expIic b t := fun a b => by
      rw [integral_expIic_mul_expIic]; ring
    have hint : ∀ (a b : ℝ) (c d : ℝ),
        Integrable fun t => c * expIic a t * (d * expIic b t) := fun a b c d => by
      have := (integrable_expIic_mul_expIic a b).const_mul (c * d)
      refine this.congr (Filter.Eventually.of_forall fun t => ?_)
      ring
    have : (x.sum fun a xa => x.sum fun b xb => star xa * (Matrix.of fun a b : ℝ =>
        exp (-|a - b|)) a b * xb) =
        2 * ∫ t, (x.sum fun a xa => xa * expIic a t) ^ 2 := by
      simp only [Matrix.of_apply, star_trivial, key, Finsupp.sum, sq, Finset.sum_mul_sum]
      rw [integral_finsetSum _ fun a _ => integrable_finsetSum _ fun b _ => hint a b _ _]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [integral_finsetSum _ fun b _ => hint a b _ _, Finset.mul_sum]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [show (fun t => x a * expIic a t * (x b * expIic b t)) =
        fun t => (x a * x b) * (expIic a t * expIic b t) by ext t; ring, integral_const_mul]
      ring
    rw [this]
    exact mul_nonneg zero_le_two (integral_nonneg fun t => sq_nonneg _)

/-- The kernel `exp (-∑ₜ |x t - y t|)` on finitely supported functions `S →₀ ℝ` is positive
semidefinite. -/
theorem posSemidef_exp_neg_sum_abs_sub (S : Type*) :
    (Matrix.of fun x y : S →₀ ℝ => exp (-((x - y).sum fun _ a => |a|))).PosSemidef := by
  classical
  -- products of the one-dimensional kernels over finite sets of coordinates
  have hprod : ∀ F : Finset S, (Matrix.of fun x y : S →₀ ℝ =>
      ∏ t ∈ F, exp (-|x t - y t|)).PosSemidef := by
    intro F
    induction F using Finset.induction_on with
    | empty =>
      have h1 := (Matrix.PosSemidef.one (n := Unit) (R := ℝ)).submatrix
        (fun _ : S →₀ ℝ => ())
      convert h1 using 1
      ext x y
      simp
    | insert t F htF ih =>
      have ht := posSemidef_exp_neg_abs_sub.submatrix fun x : S →₀ ℝ => x t
      convert ht.hadamard ih using 1
      ext x y
      simp [Finset.prod_insert htF]
  rw [Matrix.posSemidef_iff_submatrix_finset]
  intro s
  convert (hprod (s.biUnion fun x => x.support)).submatrix ((↑) : s → S →₀ ℝ) using 1
  ext x y
  simp only [Matrix.submatrix_apply, Matrix.of_apply]
  rw [← exp_sum, Finset.sum_neg_distrib]
  congr 2
  rw [Finsupp.sum_of_support_subset _ (s := s.biUnion fun x => x.support)]
  · simp
  · intro t ht
    rw [Finsupp.mem_support_iff, Finsupp.sub_apply] at ht
    rw [Finset.mem_biUnion]
    by_cases hx : (x : S →₀ ℝ) t = 0
    · exact ⟨y, y.property, by rw [Finsupp.mem_support_iff]; intro hy; exact ht (by simp [hx, hy])⟩
    · exact ⟨x, x.property, Finsupp.mem_support_iff.2 hx⟩
  · simp

end TopologyByExample.ReflexiveRepresentability

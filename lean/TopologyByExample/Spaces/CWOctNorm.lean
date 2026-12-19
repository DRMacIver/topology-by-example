/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWOctBase
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Multiplicativity and polarization of the octonion norm

Quaternionic real parts are invariant under cyclic permutation, so the
mixed terms cancel in the norm calculation. Polarizing twice gives the
Clifford relations for multiplication by imaginary octonions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped Quaternion InnerProductSpace

namespace TopologyByExample.CWOct

private theorem mixed (a b c d : ℍ) : ⟪a * c, star d * b⟫_ℝ = ⟪d * a, b * star c⟫_ℝ := by
  have rotate (x y : ℍ) : (x * y).re = (y * x).re := by
    simp only [Quaternion.re_mul, mul_comm]
  rw [Quaternion.inner_def, Quaternion.inner_def, star_mul, star_mul, star_star, star_star,
    ← mul_assoc, rotate _ d]
  simp only [mul_assoc]

theorem norm_mul (x y : O) : ‖mul x y‖ = ‖x‖ * ‖y‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mp
  rw [mul_pow, WithLp.prod_norm_sq_eq_of_L2, WithLp.prod_norm_sq_eq_of_L2,
    WithLp.prod_norm_sq_eq_of_L2]
  simp only [mul, WithLp.toLp_fst, WithLp.toLp_snd, norm_sub_sq_real, norm_add_sq_real,
    _root_.norm_mul, Quaternion.norm_star, mixed]
  ring

theorem inner_left (a x y : O) : ⟪mul a x, mul a y⟫_ℝ = ‖a‖ ^ 2 * ⟪x, y⟫_ℝ := by
  have h := norm_add_sq_real (mul a x) (mul a y)
  rw [← mul_add, norm_mul, norm_mul, norm_mul, mul_pow, norm_add_sq_real] at h
  linarith only [h]

theorem inner_right (a x y : O) : ⟪mul x a, mul y a⟫_ℝ = ‖a‖ ^ 2 * ⟪x, y⟫_ℝ := by
  have h := norm_add_sq_real (mul x a) (mul y a)
  rw [← add_mul, norm_mul, norm_mul, norm_mul, mul_pow, norm_add_sq_real] at h
  linarith only [h]

theorem polar (a b x y : O) :
    ⟪mul a x, mul b y⟫_ℝ + ⟪mul b x, mul a y⟫_ℝ = 2 * ⟪a, b⟫_ℝ * ⟪x, y⟫_ℝ := by
  have h := inner_left (a + b) x y
  rw [add_mul, add_mul, inner_add_left, inner_add_right, inner_add_right, inner_left,
    inner_left, norm_add_sq_real] at h
  linarith only [h]

variable {a b : O}

theorem skew (ha : ⟪e, a⟫_ℝ = 0) (x y : O) :
    ⟪mul a x, y⟫_ℝ = -⟪x, mul a y⟫_ℝ := by
  have h := polar e a x y
  rw [e_mul, e_mul, ha, mul_zero, zero_mul] at h
  linarith only [h]

theorem pair {x y : O} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hex : ⟪e, x⟫_ℝ = 0) (hey : ⟪e, y⟫_ℝ = 0) (hxy : ⟪x, y⟫_ℝ = 0) :
    ‖mul x y‖ = 1 ∧ ⟪e, mul x y⟫_ℝ = 0 ∧ ⟪x, mul x y⟫_ℝ = 0 ∧ ⟪y, mul x y⟫_ℝ = 0 := by
  refine ⟨by rw [norm_mul, hx, hy, one_mul], ?_, ?_, ?_⟩
  · rw [real_inner_comm, skew hex, mul_e, real_inner_comm, hxy, neg_zero]
  · simpa only [mul_e, hey, mul_zero] using inner_left x e y
  · simpa only [e_mul, hex, mul_zero] using inner_right y e x

theorem square_left (ha : ⟪e, a⟫_ℝ = 0) (na : ‖a‖ = 1) (x : O) :
    mul a (mul a x) = -x := by
  apply ext_inner_right ℝ
  intro y
  rw [skew ha, inner_left, na, one_pow, one_mul, inner_neg_left]

theorem square (ha : ⟪e, a⟫_ℝ = 0) (na : ‖a‖ = 1) : mul a a = -e := by
  simpa only [mul_e] using square_left ha na e

theorem anti_left (ha : ⟪e, a⟫_ℝ = 0) (hb : ⟪e, b⟫_ℝ = 0) (hab : ⟪a, b⟫_ℝ = 0)
    (x : O) : mul a (mul b x) = -mul b (mul a x) := by
  apply ext_inner_right ℝ
  intro y
  have h := polar a b x y
  rw [hab, mul_zero, zero_mul] at h
  rw [skew ha, inner_neg_left, skew hb (mul a x) y, neg_neg]
  linarith only [h]

theorem anti (ha : ⟪e, a⟫_ℝ = 0) (hb : ⟪e, b⟫_ℝ = 0) (hab : ⟪a, b⟫_ℝ = 0) :
    mul a b = -mul b a := by
  simpa only [mul_e] using anti_left ha hb hab e

end TopologyByExample.CWOct

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.RingDivision
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt

/-!
# A polynomial obstruction in odd dimension

The complex root i has odd multiplicity in any odd power of
1 + X². Consequently a nonzero constant times the corresponding
odd power of the Pythagorean dilation cannot agree locally with
a polynomial.

The proof develops Milnor's argument in odd ambient dimension,
following the two-sphere case in `PolishSpacesSphereRP2` written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Polynomial Set Filter Topology

namespace TopologyByExample.Banach.HairyBall

/-- An odd power of 1 + X² is not a polynomial square. -/
theorem odd_pow_one_add_sq {n : ℕ} (hn : Odd n) (p : ℝ[X]) :
    ((1 : ℝ[X]) + X ^ 2) ^ n ≠ p ^ 2 := by
  intro h
  have hc := congrArg (Polynomial.map (algebraMap ℝ ℂ)) h
  simp only [Polynomial.map_pow, Polynomial.map_add, Polynomial.map_one, Polynomial.map_X] at hc
  have hi : (C Complex.I : ℂ[X]) ^ 2 = -1 := by
    rw [← map_pow, Complex.I_sq, map_neg, map_one]
  have he : (1 : ℂ[X]) + X ^ 2 = (X - C Complex.I) * (X + C Complex.I) := by
    linear_combination hi
  let q := p.map (algebraMap ℝ ℂ)
  have hq : (X - C Complex.I) ^ n * (X + C Complex.I) ^ n = q * q := by
    rw [← mul_pow, ← he, hc, sq]
  have hr : ¬ ((X + C Complex.I : ℂ[X]) ^ n).IsRoot Complex.I := by
    simp only [IsRoot.def, eval_pow, eval_add, eval_X, eval_C]
    exact pow_ne_zero _ fun h ↦ by simpa using congrArg Complex.im h
  have hne : (X - C Complex.I) ^ n * (X + C Complex.I) ^ n ≠ 0 :=
    mul_ne_zero (pow_ne_zero n (X_sub_C_ne_zero _)) (fun h ↦ hr (by rw [h]; simp))
  have hm := congrArg (rootMultiplicity Complex.I) hq
  rw [rootMultiplicity_mul hne, rootMultiplicity_X_sub_C_pow, rootMultiplicity_eq_zero hr,
    rootMultiplicity_mul (hq ▸ hne)] at hm
  obtain ⟨k, hk⟩ := hn
  omega

/-- The volume factor of an odd-dimensional Pythagorean dilation
cannot be polynomial in the displacement time near zero. -/
theorem not_polynomial_dilation {n : ℕ} (hn : Odd n) {V : ℝ} (hv : V ≠ 0) (p : ℝ[X]) :
    ¬ ∀ᶠ t : ℝ in 𝓝 0, Real.sqrt (1 + t ^ 2) ^ n * V = p.eval t := by
  intro he
  apply odd_pow_one_add_sq hn (p * C V⁻¹)
  apply eq_of_infinite_eval_eq
  apply infinite_of_mem_nhds 0
  filter_upwards [he] with t ht
  simp only [eval_pow, eval_add, eval_one, eval_X, eval_mul, eval_C, ← ht,
    mul_inv_cancel_right₀ hv]
  rw [← pow_mul, Nat.mul_comm, pow_mul, Real.sq_sqrt (by positivity)]

end TopologyByExample.Banach.HairyBall

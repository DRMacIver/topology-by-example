/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.SpecificFunctions.Pow
public import Mathlib.Analysis.MeanInequalitiesPow

/-!
# Scalar Clarkson inequalities and their equality cases

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach

private theorem abs_pow_half (a p : ℝ) : (a ^ 2) ^ (p / 2) = |a| ^ p := by
  rw [← sq_abs, ← Real.rpow_natCast_mul (abs_nonneg a)]
  congr 1
  norm_num
  ring

private theorem ne_of_mul_ne {a b : ℝ} (h : a * b ≠ 0) : (a + b) ^ 2 ≠ (a - b) ^ 2 := by
  intro he
  apply h
  linarith

private theorem average_sq (a b : ℝ) :
    (1 / 2 : ℝ) • (a + b) ^ 2 + (1 / 2 : ℝ) • (a - b) ^ 2 = a ^ 2 + b ^ 2 := by
  simp only [smul_eq_mul]
  ring

/-- Scalar strict Clarkson inequality above the Hilbert exponent. -/
theorem strict_clarkson_gt {a b p : ℝ} (hp : 2 < p) (h : a * b ≠ 0) :
    2 * (|a| ^ p + |b| ^ p) < |a + b| ^ p + |a - b| ^ p := by
  have hr : 1 < p / 2 := by linarith
  have h₁ := (strictConvexOn_rpow hr).2
    (show (a + b) ^ 2 ∈ Ici (0 : ℝ) from sq_nonneg _)
    (show (a - b) ^ 2 ∈ Ici (0 : ℝ) from sq_nonneg _) (ne_of_mul_ne h)
    (show (0 : ℝ) < 1 / 2 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num) (by norm_num)
  have h₂ := Real.add_rpow_le_rpow_add (sq_nonneg a) (sq_nonneg b) hr.le
  rw [average_sq] at h₁
  simp only [abs_pow_half, smul_eq_mul] at h₁ h₂
  linarith

/-- Scalar strict Clarkson inequality below the Hilbert exponent. -/
theorem strict_clarkson_lt {a b p : ℝ} (hp : 0 < p) (hp' : p < 2) (h : a * b ≠ 0) :
    |a + b| ^ p + |a - b| ^ p < 2 * (|a| ^ p + |b| ^ p) := by
  have hr : p / 2 < 1 := by linarith
  have hs : 0 < p / 2 := half_pos hp
  have h₁ := (Real.strictConcaveOn_rpow hs hr).2
    (show (a + b) ^ 2 ∈ Ici (0 : ℝ) from sq_nonneg _)
    (show (a - b) ^ 2 ∈ Ici (0 : ℝ) from sq_nonneg _) (ne_of_mul_ne h)
    (show (0 : ℝ) < 1 / 2 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num) (by norm_num)
  have h₂ := Real.rpow_add_le_add_rpow (sq_nonneg a) (sq_nonneg b) hs.le hr.le
  rw [average_sq] at h₁
  simp only [abs_pow_half, smul_eq_mul] at h₁ h₂
  linarith

theorem clarkson_eq_of_mul_eq_zero {a b p : ℝ} (hp : 0 < p) (h : a * b = 0) :
    |a + b| ^ p + |a - b| ^ p = 2 * (|a| ^ p + |b| ^ p) := by
  rcases mul_eq_zero.mp h with rfl | rfl <;> simp [Real.zero_rpow hp.ne', two_mul]

end TopologyByExample.Banach

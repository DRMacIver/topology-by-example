/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith

/-!
# Radial rotations of a square

Normalize complex multiplication to preserve the maximum norm of
the real and imaginary coordinates. This gives a continuous family
of homeomorphisms of the square preserving every concentric square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach.SquareRotation

/-- The maximum norm on the complex plane. -/
def squareNorm (z : ℂ) : ℝ := max |z.re| |z.im|

/-- The maximum norm is continuous. -/
theorem continuous_squareNorm : Continuous squareNorm :=
  Complex.continuous_re.abs.max Complex.continuous_im.abs

/-- The maximum norm is nonnegative. -/
theorem squareNorm_nonneg (z : ℂ) : 0 ≤ squareNorm z :=
  (abs_nonneg _).trans (le_max_left _ _)

/-- The maximum norm is nonzero away from the origin. -/
theorem squareNorm_ne_zero {z : ℂ} (hz : z ≠ 0) : squareNorm z ≠ 0 := by
  intro h
  have he := Complex.norm_le_sqrt_two_mul_max z
  change ‖z‖ ≤ √2 * squareNorm z at he
  rw [h, mul_zero] at he
  exact hz (norm_le_zero_iff.mp he)

/-- Positive real homogeneity of the maximum norm. -/
theorem squareNorm_smul {c : ℝ} (hc : 0 ≤ c) (z : ℂ) : squareNorm (c • z) = c * squareNorm z := by
  simp only [squareNorm, Complex.smul_re, Complex.smul_im, smul_eq_mul, abs_mul,
    abs_of_nonneg hc, mul_max_of_nonneg _ _ hc]

/-- Multiply by `a` and restore the maximum norm. -/
def rotate (a z : ℂ) : ℂ := (squareNorm z / squareNorm (a * z)) • (a * z)

/-- Rotation fixes the origin. -/
@[simp] theorem rotate_zero (a : ℂ) : rotate a 0 = 0 := by simp [rotate]

/-- Multipliers other than zero preserve the maximum norm. -/
theorem squareNorm_rotate {a : ℂ} (ha : a ≠ 0) (z : ℂ) :
    squareNorm (rotate a z) = squareNorm z := by
  by_cases hz : z = 0
  · simp [hz]
  rw [rotate, squareNorm_smul (div_nonneg (squareNorm_nonneg _) (squareNorm_nonneg _)),
    div_mul_cancel₀ _ (squareNorm_ne_zero (mul_ne_zero ha hz))]

/-- Multiplication by the reciprocal reverses a radial rotation. -/
theorem rotate_inv {a : ℂ} (ha : a ≠ 0) (z : ℂ) : rotate a⁻¹ (rotate a z) = z := by
  by_cases hz : z = 0
  · simp [hz]
  have hm : a⁻¹ * rotate a z = (squareNorm z / squareNorm (a * z)) • z := by
    rw [rotate, mul_smul_comm, inv_mul_cancel_left₀ ha]
  rw [rotate, squareNorm_rotate ha, hm,
    squareNorm_smul (div_nonneg (squareNorm_nonneg _) (squareNorm_nonneg _)), smul_smul]
  have h₁ := squareNorm_ne_zero hz
  have h₂ := squareNorm_ne_zero (mul_ne_zero ha hz)
  rw [div_mul_eq_mul_div, mul_comm (squareNorm z), div_self (mul_ne_zero (div_ne_zero h₁ h₂) h₁),
    one_smul]

/-- Continuous dependence of the normalized rotation, including at the center. -/
theorem continuous_rotate {X : Type*} [TopologicalSpace X] {a z : X → ℂ}
    (ha : Continuous a) (hz : Continuous z) (hne : ∀ x, a x ≠ 0) :
    Continuous fun x ↦ rotate (a x) (z x) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : z x = 0
  · rw [ContinuousAt, hx, rotate_zero]
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    refine squeeze_zero (fun _ ↦ norm_nonneg _) (fun y ↦ ?_)
      (show Tendsto (fun y ↦ √2 * squareNorm (z y)) (𝓝 x) (𝓝 0) from ?_)
    · rw [← squareNorm_rotate (hne y) (z y)]
      exact Complex.norm_le_sqrt_two_mul_max _
    · have hh := (continuous_const (y := √2) |>.mul (continuous_squareNorm.comp hz)).tendsto x
      simpa [hx, squareNorm, Function.comp_def] using! hh
  · exact ((continuous_squareNorm.comp hz).continuousAt.div
      (continuous_squareNorm.comp (ha.mul hz)).continuousAt
      (squareNorm_ne_zero (mul_ne_zero (hne x) hx))).smul (ha.mul hz).continuousAt

/-- The multiplier one gives the identity. -/
@[simp] theorem rotate_one (z : ℂ) : rotate 1 z = z := by
  by_cases hz : z = 0
  · simp [hz]
  rw [rotate, one_mul, div_self (squareNorm_ne_zero hz), one_smul]

/-- Multiplication by the imaginary unit is already a maximum-norm isometry. -/
@[simp] theorem rotate_I (z : ℂ) : rotate Complex.I z = Complex.I * z := by
  by_cases hz : z = 0
  · simp [hz]
  have h : squareNorm (Complex.I * z) = squareNorm z := by simp [squareNorm, max_comm]
  rw [rotate, h, div_self (squareNorm_ne_zero hz), one_smul]

end TopologyByExample.Banach.SquareRotation

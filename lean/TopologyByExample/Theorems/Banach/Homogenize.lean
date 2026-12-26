/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Normed.Operator.NNNorm

/-!
# Homogenizing nonlinear right inverses

Taking the odd part and then extending radially from the unit sphere
turns a section of a real linear map into a homogeneous section.
Continuity is preserved if the section is bounded on the unit ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function NormedSpace Topology

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Average a map and its reflection through the origin. -/
def oddPart (f : E → F) (x : E) : F := (2 : ℝ)⁻¹ • (f x - f (-x))

/-- Extend from the unit sphere by positive homogeneity, taking zero to zero. -/
def radialExtension (f : E → F) (x : E) : F := ‖x‖ • f (normalize x)

variable (f : E → F)

omit [NormedSpace ℝ E] in
/-- The odd part commutes with negation. -/
theorem oddPart_neg (x : E) : oddPart f (-x) = -oddPart f x := by
  simp only [oddPart, neg_neg, ← smul_neg, neg_sub]

omit [NormedSpace ℝ E] in
/-- The odd part preserves the origin. -/
@[simp]
theorem oddPart_zero : oddPart f 0 = 0 := by simp [oddPart]

/-- Radial extension preserves the origin. -/
@[simp]
theorem radialExtension_zero : radialExtension f 0 = 0 := by simp [radialExtension]

/-- Radial extension is homogeneous for nonnegative real scalars. -/
theorem radialExtension_smul_of_nonneg {r : ℝ} (hr : 0 ≤ r) (x : E) :
    radialExtension f (r • x) = r • radialExtension f x := by
  rcases hr.eq_or_lt with h | h
  · simp [← h]
  rw [radialExtension, radialExtension, normalize_smul_of_pos h, norm_smul,
    Real.norm_of_nonneg hr, mul_smul]

/-- Starting with an odd map gives homogeneity for all real scalars. -/
theorem radialExtension_oddPart_smul (r : ℝ) (x : E) :
    radialExtension (oddPart f) (r • x) = r • radialExtension (oddPart f) x := by
  rcases le_or_gt 0 r with hr | hr
  · exact radialExtension_smul_of_nonneg _ hr x
  rw [radialExtension, radialExtension, normalize_smul_of_neg hr, norm_smul,
    Real.norm_of_nonpos hr.le, oddPart_neg, mul_smul, neg_smul, smul_neg, smul_neg, neg_neg]

/-- Neither operation changes the section property. -/
theorem rightInverse_radialExtension_oddPart {q : F →L[ℝ] E} (hr : RightInverse f q) :
    RightInverse (radialExtension (oddPart f)) q := by
  intro x
  rw [radialExtension, oddPart, map_smul, map_smul, map_sub, hr, hr, sub_neg_eq_add, ← two_smul ℝ,
    inv_smul_smul₀ (two_ne_zero' ℝ), norm_smul_normalize]

/-- Normalization always takes values in the closed unit ball. -/
theorem norm_normalize_le_one (x : E) : ‖normalize x‖ ≤ 1 := by
  by_cases hx : x = 0
  · simp [hx]
  exact (norm_normalize hx).le

variable {f} {M : ℝ}

omit [NormedSpace ℝ E] in
/-- Taking the odd part keeps a uniform bound on the unit ball. -/
theorem norm_oddPart_le (hb : ∀ x, ‖x‖ ≤ 1 → ‖f x‖ ≤ M) (x : E) (hx : ‖x‖ ≤ 1) :
    ‖oddPart f x‖ ≤ M := by
  rw [oddPart, norm_smul, Real.norm_of_nonneg (by positivity)]
  exact (inv_mul_le_iff₀ (by norm_num : (0 : ℝ) < 2)).mpr
    ((norm_sub_le _ _).trans (by
      rw [two_mul]
      exact add_le_add (hb x hx) (hb (-x) (by rwa [norm_neg]))))

/-- A uniform bound on the unit ball yields a linear norm bound after radial extension. -/
theorem norm_radialExtension_le (hb : ∀ x, ‖x‖ ≤ 1 → ‖f x‖ ≤ M) (x : E) :
    ‖radialExtension f x‖ ≤ M * ‖x‖ := by
  rw [radialExtension, norm_smul, Real.norm_of_nonneg (norm_nonneg _), mul_comm]
  exact mul_le_mul_of_nonneg_right (hb _ (norm_normalize_le_one x)) (norm_nonneg _)

omit [NormedSpace ℝ E] in
/-- Continuity of the odd part. -/
theorem continuous_oddPart (hf : Continuous f) : Continuous (oddPart f) :=
  continuous_const.smul (hf.sub (hf.comp continuous_neg))

/-- The bound on the unit ball controls continuity at zero. -/
theorem continuous_radialExtension (hf : Continuous f) (hb : ∀ x, ‖x‖ ≤ 1 → ‖f x‖ ≤ M) :
    Continuous (radialExtension f) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : x = 0
  · rw [hx, ContinuousAt, radialExtension_zero, tendsto_zero_iff_norm_tendsto_zero]
    exact squeeze_zero (fun _ ↦ norm_nonneg _) (norm_radialExtension_le hb)
      (by simpa using (show Continuous (fun y : E ↦ M * ‖y‖) from
        continuous_const.mul continuous_norm).tendsto (0 : E))
  have hn : ContinuousAt normalize x :=
    (continuous_norm.continuousAt.inv₀ (norm_ne_zero_iff.mpr hx)).smul continuousAt_id
  exact continuous_norm.continuousAt.smul (hf.continuousAt.comp hn)

end TopologyByExample.Banach

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# Polar coordinates on a punctured closed ball

The reciprocal radius minus one parametrizes a closed ray, starting
at zero on the unit sphere. With this coordinate the punctured closed
ball becomes the product of its outer sphere with a closed ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric NormedSpace
open scoped NNReal

namespace TopologyByExample.Banach

/-- Nonzero elements in the closed unit ball. -/
abbrev PuncturedUnitBall (E : Type*) [NormedAddCommGroup E] :=
  {x : {x : E // x ≠ 0} // ‖x.val‖ ≤ 1}

namespace PuncturedUnitBall

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [NormedSpace ℝ E] in
/-- Each point in this ball has positive norm. -/
theorem norm_pos (x : PuncturedUnitBall E) : 0 < ‖x.val.val‖ :=
  norm_pos_iff.mpr x.val.property

/-- The radial coordinate, vanishing at the unit sphere and increasing inwards. -/
def height (x : PuncturedUnitBall E) : ℝ≥0 :=
  ⟨‖x.val.val‖⁻¹ - 1, sub_nonneg.mpr (one_le_inv₀ (norm_pos x) |>.mpr x.property)⟩

omit [NormedSpace ℝ E] in
/-- The radius is recovered from the height. -/
theorem height_add_one (x : PuncturedUnitBall E) :
    (height x : ℝ) + 1 = ‖x.val.val‖⁻¹ := sub_add_cancel _ _

omit [NormedSpace ℝ E] in
/-- Height is continuous on the punctured ball. -/
theorem continuous_height : Continuous (height (E := E)) := by
  have h : Continuous (fun x : PuncturedUnitBall E ↦ x.val.val) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  exact ((h.norm.inv₀ (fun x ↦ (norm_pos x).ne')).sub continuous_const).subtype_mk _

/-- Normalized direction, bundled as a point on the unit sphere. -/
def direction (x : PuncturedUnitBall E) : sphere (0 : E) 1 :=
  ⟨normalize x.val.val, mem_sphere_zero_iff_norm.mpr (norm_normalize x.val.property)⟩

/-- Continuity of the direction. -/
theorem continuous_direction : Continuous (direction (E := E)) := by
  have h : Continuous (fun x : PuncturedUnitBall E ↦ x.val.val) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  exact ((h.norm.inv₀ (fun x ↦ (norm_pos x).ne')).smul h).subtype_mk _

/-- The point associated to a direction and an inward height. -/
def point (p : sphere (0 : E) 1 × ℝ≥0) : PuncturedUnitBall E := by
  have h : 0 < (p.2 : ℝ) + 1 := by positivity
  refine ⟨⟨((p.2 : ℝ) + 1)⁻¹ • p.1.val, smul_ne_zero (inv_pos.mpr h).ne'
    (ne_of_mem_sphere p.1.property one_ne_zero)⟩, ?_⟩
  change ‖((p.2 : ℝ) + 1)⁻¹ • p.1.val‖ ≤ _
  rw [norm_smul, Real.norm_of_nonneg (by positivity), mem_sphere_zero_iff_norm.mp p.1.property,
    mul_one]
  exact (inv_le_one₀ h).mpr (le_add_of_nonneg_left p.2.coe_nonneg)

/-- The punctured closed ball is a product of its sphere and a closed ray. -/
def polar : PuncturedUnitBall E ≃ₜ sphere (0 : E) 1 × ℝ≥0 where
  toFun x := (direction x, height x)
  invFun := point
  left_inv x := by
    refine Subtype.ext (Subtype.ext ?_)
    change ((height x : ℝ) + 1)⁻¹ • normalize x.val.val = x.val.val
    rw [height_add_one, inv_inv, norm_smul_normalize]
  right_inv p := by
    have h : 0 < (p.2 : ℝ) + 1 := by positivity
    have h₁ := mem_sphere_zero_iff_norm.mp p.1.property
    refine Prod.ext (Subtype.ext ?_) (NNReal.eq ?_)
    · change normalize (((p.2 : ℝ) + 1)⁻¹ • p.1.val) = p.1.val
      rw [normalize_smul_of_pos (inv_pos.mpr h), normalize_eq_self_of_norm_eq_one h₁]
    change ‖((p.2 : ℝ) + 1)⁻¹ • p.1.val‖⁻¹ - 1 = (p.2 : ℝ)
    rw [norm_smul, Real.norm_of_nonneg (by positivity), h₁, mul_one, inv_inv, add_sub_cancel_right]
  continuous_toFun := continuous_direction.prodMk continuous_height
  continuous_invFun := by
    have h : Continuous (fun p : sphere (0 : E) 1 × ℝ≥0 ↦ (p.2 : ℝ) + 1) :=
      (NNReal.continuous_coe.comp continuous_snd).add continuous_const
    exact (((h.inv₀ (by intro p; positivity)).smul
      (continuous_subtypeVal.comp continuous_fst)).subtype_mk _).subtype_mk _

/-- Height zero corresponds precisely to the sphere. -/
theorem polar_snd_eq_zero_iff (x : PuncturedUnitBall E) :
    (polar x).2 = 0 ↔ ‖x.val.val‖ = 1 := by
  rw [← NNReal.coe_inj, NNReal.coe_zero]
  change ‖x.val.val‖⁻¹ - 1 = 0 ↔ _
  rw [sub_eq_zero, inv_eq_one]

end PuncturedUnitBall

end TopologyByExample.Banach

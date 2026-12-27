/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RadialBounds
import TopologyByExample.Theorems.Banach.Sequence.C0Map
import Mathlib.Tactic.Ring

/-!
# Making homogeneous homeomorphisms norm preserving

For a homogeneous homeomorphism, rescale each image along its ray
to have the norm of the original point. The new homeomorphism remains
homogeneous. If the original map and its inverse were Lipschitz with
constants C and D, both new maps have Lipschitz constant at most 2CD + 1.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open NormedSpace
open scoped NNReal

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  (e : E ≃ₜ F) (hm : ∀ (r : ℝ) (x : E), e (r • x) = r • e x)

include hm in
/-- A homogeneous homeomorphism must preserve the origin. -/
theorem map_zero_of_homogeneous : e 0 = 0 := by simpa using hm 0 0

include hm in
/-- The inverse of a homogeneous homeomorphism is homogeneous. -/
theorem symm_smul_of_homogeneous (r : ℝ) (y : F) : e.symm (r • y) = r • e.symm y := by
  apply e.injective
  rw [hm, e.apply_symm_apply, e.apply_symm_apply]

/-- Adjust the radius of the image along its ray. -/
def radialAdjustment (x : E) : F := ‖x‖ • normalize (e x)

include hm

/-- The radial adjustment preserves norms pointwise. -/
theorem norm_radialAdjustment (x : E) : ‖radialAdjustment e x‖ = ‖x‖ := by
  by_cases hx : x = 0
  · simp [hx, radialAdjustment]
  have he : e x ≠ 0 := fun h ↦ hx (e.injective (h.trans (map_zero_of_homogeneous e hm).symm))
  rw [radialAdjustment, norm_smul, norm_normalize he, mul_one, Real.norm_of_nonneg (norm_nonneg _)]

/-- Continuity of the radial adjustment. -/
theorem continuous_radialAdjustment : Continuous (radialAdjustment e) := by
  refine continuous_iff_continuousAt.mpr fun x ↦
    tendsto_smul_normalize (continuous_norm.tendsto x) (e.continuous.tendsto x) ?_
  exact fun h ↦ norm_eq_zero.mpr (e.injective (h.trans (map_zero_of_homogeneous e hm).symm))

/-- The radial adjustment of the inverse recovers the original point. -/
theorem radialAdjustment_symm_apply (x : E) :
    radialAdjustment e.symm (radialAdjustment e x) = x := by
  have hi := symm_smul_of_homogeneous e hm
  rw [radialAdjustment, norm_radialAdjustment e hm]
  by_cases hx : x = 0
  · rw [hx, norm_zero, zero_smul]
  have he : e x ≠ 0 := fun h ↦ hx (e.injective (h.trans (map_zero_of_homogeneous e hm).symm))
  rw [radialAdjustment, hi, normalize_smul_of_pos (norm_pos_iff.mpr hx)]
  have hd : e.symm (normalize (e x)) = ‖e x‖⁻¹ • x := by
    rw [NormedSpace.normalize, hi, e.symm_apply_apply]
  rw [hd, normalize_smul_of_pos (inv_pos.mpr (norm_pos_iff.mpr he)), norm_smul_normalize]

/-- The norm-preserving homeomorphism obtained by adjusting each image along its ray. -/
def radialHomeomorph : E ≃ₜ F where
  toFun := radialAdjustment e
  invFun := radialAdjustment e.symm
  left_inv := radialAdjustment_symm_apply e hm
  right_inv := radialAdjustment_symm_apply e.symm (symm_smul_of_homogeneous e hm)
  continuous_toFun := continuous_radialAdjustment e hm
  continuous_invFun := continuous_radialAdjustment e.symm (symm_smul_of_homogeneous e hm)

/-- Preservation of norms by the bundled homeomorphism. -/
@[simp]
theorem norm_radialHomeomorph (x : E) : ‖radialHomeomorph e hm x‖ = ‖x‖ :=
  norm_radialAdjustment e hm x

/-- The adjusted homeomorphism is still homogeneous. -/
theorem radialHomeomorph_smul (r : ℝ) (x : E) :
    radialHomeomorph e hm (r • x) = r • radialHomeomorph e hm x := by
  change ‖r • x‖ • normalize (e (r • x)) = r • ‖x‖ • normalize (e x)
  rw [hm, norm_smul]
  rcases lt_trichotomy 0 r with h | rfl | h
  · rw [Real.norm_of_nonneg h.le, normalize_smul_of_pos h, mul_smul]
  · simp
  rw [Real.norm_of_nonpos h.le, normalize_smul_of_neg h, mul_smul,
    neg_smul, smul_neg, smul_neg, neg_neg]

/-- Radial adjustment has a quantitative Lipschitz bound in terms of the
forward and backward constants. -/
theorem lipschitz_radialHomeomorph {C D : ℝ≥0}
    (he : LipschitzWith C e) (hi : LipschitzWith D e.symm) :
    LipschitzWith (2 * C * D + 1) (radialHomeomorph e hm) := by
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  have hx : ‖x‖ ≤ D * ‖e x‖ := by
    have h := hi.dist_le_mul (e x) (e 0)
    rwa [e.symm_apply_apply, e.symm_apply_apply, map_zero_of_homogeneous e hm,
      dist_zero_right, dist_zero_right] at h
  have hd : |‖x‖ - ‖y‖| ≤ dist x y := by rw [dist_eq_norm]; exact abs_norm_sub_norm_le _ _
  refine (dist_smul_le_of_nonneg (norm_nonneg x) ‖y‖ (normalize (e x)) (normalize (e y))).trans ?_
  have h₁ := mul_le_mul_of_nonneg_right hx
    (dist_nonneg (x := normalize (e x)) (y := normalize (e y)))
  rw [mul_assoc] at h₁
  have h₂ := (norm_mul_dist_normalize_le (e x) (e y)).trans
    (mul_le_mul_of_nonneg_left (he.dist_le_mul x y) zero_le_two)
  refine (add_le_add (h₁.trans (mul_le_mul_of_nonneg_left h₂ D.coe_nonneg))
    ((mul_le_of_le_one_right (abs_nonneg _) (norm_normalize_le_one _)).trans hd)).trans_eq ?_
  norm_num
  ring

end TopologyByExample.Banach

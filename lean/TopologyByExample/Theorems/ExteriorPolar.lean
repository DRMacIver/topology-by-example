/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.RadialEquiv
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Polar coordinates outside a closed ball

The radial coordinate can start at any nonnegative radius. In
particular the exterior of a closed ball is homeomorphic to the
complement of the centre, in any real normed space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric NormedSpace

namespace TopologyByExample

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] {r : ℝ}

/-- Unit direction and distance from a closed ball, in that order. -/
noncomputable def exteriorPolar (hr : 0 ≤ r) :
    {x : E | r < ‖x‖} ≃ₜ sphere (0 : E) 1 × Ioi (0 : ℝ) where
  toFun x :=
    (⟨normalize (x : E), mem_sphere_zero_iff_norm.mpr
      (norm_normalize (norm_pos_iff.mp (hr.trans_lt x.property)))⟩,
     ⟨‖(x : E)‖ - r, sub_pos.mpr x.property⟩)
  invFun p := ⟨(p.2.val + r) • p.1.val, by
    have hp := show 0 < p.2.val from p.2.property
    rw [mem_ofPred, norm_smul, Real.norm_of_nonneg (add_nonneg hp.le hr),
      mem_sphere_zero_iff_norm.mp p.1.property, mul_one]
    exact lt_add_of_pos_left _ hp⟩
  left_inv x := by
    apply Subtype.ext
    change (‖(x : E)‖ - r + r) • normalize (x : E) = _
    rw [sub_add_cancel, norm_smul_normalize]
  right_inv p := by
    have hp := show 0 < p.2.val from p.2.property
    have hp' := add_pos_of_pos_of_nonneg hp hr
    have hx := mem_sphere_zero_iff_norm.mp p.1.property
    apply Prod.ext <;> apply Subtype.ext
    · exact (normalize_smul_of_pos hp' p.1.val).trans (normalize_eq_self_of_norm_eq_one hx)
    · change ‖(p.2.val + r) • p.1.val‖ - r = p.2.val
      rw [norm_smul, Real.norm_of_nonneg hp'.le, hx, mul_one, add_sub_cancel_right]
  continuous_toFun := by
    have hv : Continuous (Subtype.val : {x : E | r < ‖x‖} → E) := continuous_subtypeVal
    exact ((hv.norm.inv₀ fun x ↦ (hr.trans_lt x.property).ne').smul hv |>.subtype_mk _).prodMk
      ((hv.norm.sub continuous_const).subtype_mk _)
  continuous_invFun := by
    exact (((continuous_snd.subtypeVal).add continuous_const).smul
      continuous_fst.subtypeVal).subtype_mk _

/-- Removing a closed ball about the origin gives the same homeomorphism
type as removing the origin. -/
noncomputable def exteriorHomeomorphPunctured (hr : 0 ≤ r) :
    {x : E | r < ‖x‖} ≃ₜ ({0}ᶜ : Set E) :=
  (exteriorPolar E hr).trans (homeomorphUnitSphereProd E).symm

end TopologyByExample

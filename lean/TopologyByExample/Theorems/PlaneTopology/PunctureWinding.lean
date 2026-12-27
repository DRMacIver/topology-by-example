/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.CirclePhase
public import TopologyByExample.Theorems.PlaneTopology.TwoPunctures

/-!
# A circle coordinate on the twice-punctured plane

Taking the phase of `(z + 1)/z` measures the difference of the winding numbers
about the punctures. It gives a retraction onto a circle, and large inputs always
land in the open right semicircle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function

namespace TopologyByExample

namespace TwoPunctures

/-- The ratio of the two displacements from the punctures. -/
def ratio (z : Space) : ℂ := 1 + z.val⁻¹

/-- The ratio has neither poles nor zeroes on the punctured plane. -/
theorem ratio_ne_zero (z : Space) : ratio z ≠ 0 := by
  have h := z.property.1
  rw [ratio, ← div_self h, ← one_div, ← add_div]
  exact div_ne_zero (by rw [← sub_neg_eq_add z.val 1, sub_ne_zero]; exact z.property.2) h

/-- This coordinate measures relative winding around the two punctures. -/
def winding : C(Space, Circle) where
  toFun z := circlePhase (ratio z) (ratio_ne_zero z)
  continuous_toFun := continuous_circlePhase
    (continuous_const.add (continuous_subtypeVal.inv₀ (fun z : Space ↦ z.property.1))) _

/-- The phase takes the right half-plane to the right semicircle. -/
theorem winding_re_pos {z : Space} (h : 0 < z.val.re) : 0 < (winding z : ℂ).re := by
  apply circlePhase_re_pos (ratio_ne_zero z)
  rw [ratio, Complex.add_re, Complex.one_re, Complex.inv_re]
  exact add_pos_of_pos_of_nonneg one_pos (div_nonneg h.le (Complex.normSq_nonneg _))

/-- Large points also go to the right semicircle. -/
theorem winding_re_pos_of_large {z : Space} (h : 1 < ‖z.val‖) : 0 < (winding z : ℂ).re := by
  apply circlePhase_re_pos (ratio_ne_zero z)
  rw [ratio, Complex.add_re, Complex.one_re]
  have hr := Complex.re_le_norm (-z.val⁻¹)
  rw [Complex.neg_re, norm_neg, norm_inv] at hr
  linarith [inv_lt_one_of_one_lt₀ h]

/-- The inverse formula has no pole on the circle. -/
theorem denom_ne_zero (w : Circle) : 2 * (w : ℂ) - 1 ≠ 0 := by
  intro h
  have := congrArg norm (sub_eq_zero.mp h)
  norm_num [norm_mul] at this

/-- Inverting the ratio on a circle of radius two. -/
def windingSection : C(Circle, Space) where
  toFun w := ⟨(2 * (w : ℂ) - 1)⁻¹, inv_ne_zero (denom_ne_zero w), by
    intro h
    have ht := congrArg Inv.inv h
    rw [inv_inv, inv_neg, inv_one] at ht
    have hb : 2 * (w : ℂ) = 0 := by linear_combination ht
    exact (mul_ne_zero two_ne_zero w.coe_ne_zero) hb⟩
  continuous_toFun :=
    (Continuous.inv₀ (by fun_prop) denom_ne_zero).subtype_mk _

/-- The section realises every phase exactly. -/
theorem leftInverse_winding : LeftInverse winding windingSection := by
  intro w
  apply Circle.ext
  change NormedSpace.normalize (1 + ((2 * (w : ℂ) - 1)⁻¹)⁻¹) = (w : ℂ)
  rw [inv_inv, add_comm, sub_add_cancel,
    show (2 : ℂ) * w = (2 : ℝ) • (w : ℂ) by simp [Complex.real_smul],
    NormedSpace.normalize_smul_of_pos two_pos,
    NormedSpace.normalize_eq_self_of_norm_eq_one w.norm_coe]

end TwoPunctures

end TopologyByExample

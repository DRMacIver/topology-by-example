/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# Straightening a closed half-cylinder

Dilate the radial cross section by one plus the height, then subtract
the graph of the maximum of one and the norm. This takes the base and
lateral boundary together to the boundary of a closed half-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric
open scoped NNReal

namespace TopologyByExample.Banach.HalfCylinder

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Dilate the cross section at height t by the factor t+1. -/
def expand (p : ℝ≥0 × closedBall (0 : E) 1) : E := ((p.1 : ℝ) + 1) • p.2.val

/-- The expanded vector stays in the ball of the expanded radius. -/
theorem norm_expand_le (p : ℝ≥0 × closedBall (0 : E) 1) :
    ‖expand p‖ ≤ (p.1 : ℝ) + 1 := by
  rw [expand, norm_smul, Real.norm_of_nonneg (by positivity)]
  exact mul_le_of_le_one_right (by positivity)
    (by simpa only [mem_closedBall, dist_zero_right] using p.2.property)

/-- The height above the lower graph of the expanded cylinder. -/
def lift (p : ℝ≥0 × closedBall (0 : E) 1) : ℝ≥0 :=
  ⟨(p.1 : ℝ) + 1 - max 1 ‖expand p‖, sub_nonneg.mpr
    (max_le (le_add_of_nonneg_left p.1.coe_nonneg) (norm_expand_le p))⟩

/-- Reconstruct the original expansion factor from the straightened coordinates. -/
def scale (q : E × ℝ≥0) : ℝ := (q.2 : ℝ) + max 1 ‖q.1‖

omit [NormedSpace ℝ E] in
/-- The expansion factor is at least one everywhere. -/
theorem one_le_scale (q : E × ℝ≥0) : 1 ≤ scale q :=
  (le_max_left _ _).trans (le_add_of_nonneg_left q.2.coe_nonneg)

omit [NormedSpace ℝ E] in
/-- The expansion factor is positive. -/
theorem scale_pos (q : E × ℝ≥0) : 0 < scale q := zero_lt_one.trans_le (one_le_scale q)

/-- Undo the dilation to obtain a point of the closed unit ball. -/
def shrink (q : E × ℝ≥0) : closedBall (0 : E) 1 :=
  ⟨(scale q)⁻¹ • q.1, by
    rw [mem_closedBall, dist_zero_right, norm_smul, Real.norm_of_nonneg
      (inv_nonneg.mpr (scale_pos q).le), inv_mul_le_iff₀ (scale_pos q), mul_one]
    exact (le_max_right _ _).trans (le_add_of_nonneg_left q.2.coe_nonneg)⟩

/-- Straightening does recover the original expansion factor. -/
theorem scale_expand_lift (p : ℝ≥0 × closedBall (0 : E) 1) :
    scale (expand p, lift p) = (p.1 : ℝ) + 1 := sub_add_cancel _ _

/-- First coordinate of the inverse cylinder map. -/
def lower (q : E × ℝ≥0) : ℝ≥0 := ⟨scale q - 1, sub_nonneg.mpr (one_le_scale q)⟩

omit [NormedSpace ℝ E] in
/-- The original expansion factor is one more than the original height. -/
theorem lower_add_one (q : E × ℝ≥0) : (lower q : ℝ) + 1 = scale q := sub_add_cancel _ _

/-- Dilation after shrinking recovers the vector. -/
theorem expand_lower_shrink (q : E × ℝ≥0) : expand (lower q, shrink q) = q.1 := by
  change ((lower q : ℝ) + 1) • (scale q)⁻¹ • q.1 = q.1
  rw [lower_add_one, smul_inv_smul₀ (scale_pos q).ne']

/-- Straighten the half-cylinder with closed unit ball cross section. -/
def straighten : (ℝ≥0 × closedBall (0 : E) 1) ≃ₜ E × ℝ≥0 where
  toFun p := (expand p, lift p)
  invFun q := (lower q, shrink q)
  left_inv p := by
    refine Prod.ext (NNReal.eq ?_) (Subtype.ext ?_)
    · change scale (expand p, lift p) - 1 = (p.1 : ℝ)
      rw [scale_expand_lift, add_sub_cancel_right]
    change (scale (expand p, lift p))⁻¹ • expand p = p.2.val
    rw [scale_expand_lift, expand, inv_smul_smul₀ (by positivity)]
  right_inv q := by
    refine Prod.ext (expand_lower_shrink q) (NNReal.eq ?_)
    change (lower q : ℝ) + 1 - max 1 ‖expand (lower q, shrink q)‖ = (q.2 : ℝ)
    rw [lower_add_one, expand_lower_shrink, scale, add_sub_cancel_right]
  continuous_toFun := by
    have h : Continuous (fun p : ℝ≥0 × closedBall (0 : E) 1 ↦ (p.1 : ℝ) + 1) :=
      (NNReal.continuous_coe.comp continuous_fst).add continuous_const
    have he : Continuous (expand (E := E)) :=
      h.smul (continuous_subtypeVal.comp continuous_snd)
    exact he.prodMk ((h.sub (continuous_const.max he.norm)).subtype_mk _)
  continuous_invFun := by
    have h : Continuous (scale (E := E)) := (NNReal.continuous_coe.comp continuous_snd).add
      (continuous_const.max continuous_fst.norm)
    exact ((h.sub continuous_const).subtype_mk _).prodMk
      (((h.inv₀ fun q ↦ (scale_pos q).ne').smul continuous_fst).subtype_mk _)

/-- The base and side of the cylinder are carried onto the boundary plane. -/
theorem straighten_snd_eq_zero_iff (p : ℝ≥0 × closedBall (0 : E) 1) :
    (straighten p).2 = 0 ↔ p.1 = 0 ∨ ‖p.2.val‖ = 1 := by
  rw [← NNReal.coe_inj, NNReal.coe_zero]
  change (p.1 : ℝ) + 1 - max 1 ‖expand p‖ = 0 ↔ _
  rw [sub_eq_zero]
  have h : 0 < (p.1 : ℝ) + 1 := by positivity
  have hb : (p.1 : ℝ) + 1 = ‖expand p‖ ↔ ‖p.2.val‖ = 1 := by
    rw [expand, norm_smul, Real.norm_of_nonneg h.le]
    exact ⟨fun he ↦ mul_left_cancel₀ h.ne' (he.symm.trans (mul_one _).symm),
      fun he ↦ by rw [he, mul_one]⟩
  have ha : (p.1 : ℝ) + 1 = 1 ↔ p.1 = 0 := by simp
  rw [← hb, ← ha]
  constructor
  · intro he
    rcases max_choice 1 ‖expand p‖ with h₁ | h₁
    · exact .inl (he.trans h₁)
    exact .inr (he.trans h₁)
  exact fun h' ↦ le_antisymm (h'.elim (fun h₁ ↦ h₁.le.trans (le_max_left _ _))
    (fun h₁ ↦ h₁.le.trans (le_max_right _ _)))
    (max_le (le_add_of_nonneg_left p.1.coe_nonneg) (norm_expand_le p))

end TopologyByExample.Banach.HalfCylinder

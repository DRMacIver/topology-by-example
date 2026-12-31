/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Radial compression with a uniform bound on the scalar

The radial coefficient times the distance to the boundary is uniformly
small. On the boundary the coefficient itself is one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex.Cancellation.Cone

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {ε : ℝ}

private def factor (ε r : ℝ) : ℝ := ε / (ε + max 0 (1 - r))

private theorem factor_bounds (hε : 0 < ε) (r : ℝ) : factor ε r ∈ Ioc (0 : ℝ) 1 := by
  have hm : 0 ≤ max 0 (1 - r) := le_max_left _ _
  exact ⟨div_pos hε (by positivity), (div_le_one (by positivity : 0 < ε + max 0 (1 - r))).mpr
    (le_add_of_nonneg_right hm)⟩

private theorem factor_outer (ε : ℝ) (hε : 0 < ε) {r : ℝ} (hr : 1 ≤ r) :
    factor ε r = 1 := by
  rw [factor, max_eq_left (sub_nonpos.mpr hr), add_zero, div_self hε.ne']

private def shrink (ε : ℝ) (x : V) : V := factor ε ‖x‖ • x

private theorem shrink_injective (hε : 0 < ε) : Function.Injective (shrink ε : V → V) := by
  intro x y h
  have eq : ‖x‖ = ‖y‖ := by
    wlog hlo : ‖x‖ ≤ ‖y‖ generalizing x y
    · exact (this h.symm (le_of_not_ge hlo)).symm
    have hx := (factor_bounds hε ‖x‖).1
    have hy := (factor_bounds hε ‖y‖).1
    have hl : factor ε ‖x‖ ≤ factor ε ‖y‖ :=
      div_le_div_of_nonneg_left hε.le (add_pos_of_pos_of_nonneg hε (le_max_left _ _))
        (add_le_add le_rfl (max_le_max le_rfl (sub_le_sub_left hlo _)))
    apply hlo.eq_of_not_lt
    intro he
    have hn := congrArg norm h
    rw [shrink, shrink, norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs,
      abs_of_pos hx, abs_of_pos hy] at hn
    exact hn.not_lt ((mul_lt_mul_of_pos_left he hx).trans_le
      (mul_le_mul_of_nonneg_right hl (norm_nonneg _)))
  rw [shrink, shrink, eq] at h
  exact (smul_right_injective V (factor_bounds hε ‖y‖).1.ne') h

private def enlarge (ε : ℝ) (y : V) : V := ((1 + ε) / (ε + min ‖y‖ 1)) • y

private theorem shrink_enlarge (hε : 0 < ε) (y : V) : shrink ε (enlarge ε y) = y := by
  rcases le_total ‖y‖ 1 with h | h
  · have hd : 0 < ε + ‖y‖ := by positivity
    have hw : 0 < (1 + ε) / (ε + ‖y‖) := by positivity
    have hn : ‖enlarge ε y‖ = (1 + ε) / (ε + ‖y‖) * ‖y‖ := by
      rw [enlarge, min_eq_left h, norm_smul, Real.norm_eq_abs, abs_of_pos hw]
    have ha : 0 ≤ 1 - (1 + ε) / (ε + ‖y‖) * ‖y‖ := by
      rw [sub_nonneg, div_mul_eq_mul_div, div_le_iff₀ hd]
      nlinarith
    have hb : ε + (1 - (1 + ε) / (ε + ‖y‖) * ‖y‖) = (1 + ε) / (ε + ‖y‖) * ε := by
      field_simp
      ring
    rw [shrink, hn, factor, max_eq_right ha, hb, enlarge, min_eq_left h, smul_smul,
      mul_comm _ ε, div_mul_eq_div_div, div_self hε.ne', one_div, inv_mul_cancel₀ hw.ne',
      one_smul]
  · have he : enlarge ε y = y := by
      rw [enlarge, min_eq_right h, add_comm ε, div_self (by positivity), one_smul]
    rw [he, shrink, factor_outer ε hε h, one_smul]

/-- Compress the interior of the unit ball along rays. -/
theorem compression (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] (hε : 0 < ε) :
    ∃ R : V ≃ₜ V, (∀ x, x ∉ ball 0 1 → R x = x) ∧
      ∀ x : V, ‖x‖ ≤ 1 → ∃ t ∈ Icc (0 : ℝ) 1, R x = t • x ∧ (1 - ‖x‖) * t ≤ ε := by
  have hc : Continuous (shrink ε : V → V) := by
    unfold shrink factor
    exact (continuous_const.div (continuous_const.add
      (continuous_const.max (continuous_const.sub continuous_norm)))
      (fun x ↦ (add_pos_of_pos_of_nonneg hε (le_max_left _ _)).ne')).smul continuous_id
  have hd : Continuous (enlarge ε : V → V) := by
    unfold enlarge
    exact (continuous_const.div (continuous_const.add (continuous_norm.min continuous_const))
      (fun x ↦ (add_pos_of_pos_of_nonneg hε
        (le_min (norm_nonneg x) zero_le_one)).ne')).smul continuous_id
  let R : V ≃ₜ V := {
    toFun := shrink ε
    invFun := enlarge ε
    left_inv := fun x ↦ shrink_injective hε (shrink_enlarge hε _)
    right_inv := shrink_enlarge hε
    continuous_toFun := hc
    continuous_invFun := hd }
  refine ⟨R, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · change factor ε ‖x‖ • x = x
    rw [factor_outer ε hε (le_of_not_gt (mt mem_ball_zero_iff.mpr hx)), one_smul]
  · refine ⟨_, Ioc_subset_Icc_self (factor_bounds hε ‖x‖), rfl, ?_⟩
    rw [factor, max_eq_right (sub_nonneg.mpr hx), ← mul_div_assoc,
      div_le_iff₀ (add_pos_of_pos_of_nonneg hε (sub_nonneg.mpr hx))]
    nlinarith [sq_nonneg ε]

end TopologyByExample.FixedPointIndex.Cancellation.Cone

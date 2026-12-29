/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Straight coordinates for a circular band

Two changes of coordinates on the plane turn the complex exponential
into a local chart which is exactly straight on a prescribed rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real

/-- The logarithm above a positive cutoff, continued linearly below it. -/
def lowerLog (a : ℝ) (ha : 0 < a) : ℝ ≃ₜ ℝ where
  toFun y := log (max a y) + (min a y - a)
  invFun t := exp (max (log a) t) + (min (log a) t - log a)
  left_inv y := by
    rcases le_total a y with h|h
    · have h' := log_le_log ha h
      simp only [max_eq_right h, min_eq_left h, sub_self, add_zero, max_eq_right h',
        min_eq_left h', exp_log (ha.trans_le h)]
    · dsimp only
      rw [max_eq_left h, min_eq_right h]
      have h' : log a + (y - a) ≤ log a := by linarith
      rw [max_eq_left h', min_eq_right h', exp_log ha]
      abel
  right_inv t := by
    rcases le_total (log a) t with h|h
    · have h' : a ≤ exp t := by simpa [exp_log ha] using exp_le_exp.mpr h
      simp only [max_eq_right h, min_eq_left h, sub_self, add_zero, max_eq_right h',
        min_eq_left h', log_exp]
    · dsimp only
      rw [max_eq_left h, min_eq_right h, exp_log ha]
      have h' : a + (t - log a) ≤ a := by linarith
      rw [max_eq_left h', min_eq_right h']
      abel
  continuous_toFun := by
    exact (Continuous.log (by fun_prop) fun y ↦ (ha.trans_le (le_max_left _ _)).ne').add
      (by fun_prop)
  continuous_invFun := by fun_prop

theorem lowerLog_apply {a y : ℝ} (ha : 0 < a) (h : a ≤ y) : lowerLog a ha y = log y := by
  change log (max a y) + (min a y - a) = _
  rw [max_eq_right h, min_eq_left h, sub_self, add_zero]

/-- Measure the slope over a horizontal coordinate floored at a positive value. -/
def slopeChart (a : ℝ) (ha : 0 < a) : ℝ × ℝ ≃ₜ ℝ × ℝ where
  toFun p := (p.2 / max a p.1, p.1)
  invFun p := (p.2, p.1 * max a p.2)
  left_inv p := Prod.ext rfl (div_mul_cancel₀ _ (ha.trans_le (le_max_left _ _)).ne')
  right_inv p := Prod.ext (mul_div_cancel_right₀ _ (ha.trans_le (le_max_left _ _)).ne') rfl
  continuous_toFun := by
    exact (continuous_snd.div (by fun_prop) fun p ↦
      (ha.trans_le (le_max_left _ _)).ne').prodMk continuous_fst
  continuous_invFun := by fun_prop

/-- Subtract the logarithm of the cosine to recover the radial coordinate. -/
def radialChart : ℝ × ℝ ≃ₜ ℝ × ℝ where
  toFun p := (p.1, p.2 - log (cos (arctan p.1)))
  invFun p := (p.1, p.2 + log (cos (arctan p.1)))
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun := by
    have h : Continuous fun t : ℝ ↦ log (cos (arctan t)) :=
      Continuous.log (by fun_prop) fun t ↦ (cos_arctan_pos t).ne'
    exact continuous_fst.prodMk (continuous_snd.sub (h.comp continuous_fst))
  continuous_invFun := by
    have h : Continuous fun t : ℝ ↦ log (cos (arctan t)) :=
      Continuous.log (by fun_prop) fun t ↦ (cos_arctan_pos t).ne'
    exact continuous_fst.prodMk (continuous_snd.add (h.comp continuous_fst))

end TopologyByExample.FixedPointIndex.TorusTrick

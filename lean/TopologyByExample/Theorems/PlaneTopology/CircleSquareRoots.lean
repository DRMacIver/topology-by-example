/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Order.IntermediateValue

/-!
# A sharp obstruction to continuous square roots on a circle

If a continuous square on the circle approximates the coordinate
function, its worst error is at least one. The obstruction follows
from an odd real-valued function on the double cover of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- An odd real function on the circle has a zero if it is continuous. -/
theorem exists_zero_of_odd_circle {h : Circle → ℝ}
    (hh : Continuous h) (ho : ∀ u, h (-u) = -h u) : ∃ u, h u = 0 := by
  rcases le_total (h 1) 0 with hs | hs
  · exact intermediate_value_univ 1 (-1) hh ⟨hs, by rw [ho]; exact neg_nonneg.mpr hs⟩
  · exact intermediate_value_univ (-1) 1 hh ⟨by rw [ho]; exact neg_nonpos.mpr hs, hs⟩

/-- A square of a continuous complex-valued function cannot approximate
the coordinate on a circle of radius R with uniform error below R. -/
theorem exists_norm_sq_sub_ge_circle {f : Circle → ℂ} (hf : Continuous f) (R : ℝ) :
    ∃ z : Circle, R ≤ ‖f z ^ 2 - R * (z : ℂ)‖ := by
  let g (u : Circle) := f (u ^ 2) / (u : ℂ)
  have hg : Continuous g := (hf.comp (continuous_id.pow 2)).div
    continuous_subtypeVal Circle.coe_ne_zero
  obtain ⟨u, hu⟩ := exists_zero_of_odd_circle hg.re (fun u ↦ by
    change (f ((-u) ^ 2) / ((-u : Circle) : ℂ)).re = -(f (u ^ 2) / (u : ℂ)).re
    simp [div_neg])
  have hr : (g u).re = 0 := hu
  have hle : (g u ^ 2).re ≤ 0 := by
    rw [sq, Complex.mul_re, hr]
    nlinarith [sq_nonneg (g u).im]
  refine ⟨u ^ 2, ?_⟩
  have he : g u ^ 2 - R = (f (u ^ 2) ^ 2 - R * ((u ^ 2 : Circle) : ℂ)) /
      ((u : ℂ) ^ 2) := by
    unfold g
    rw [div_pow, Circle.coe_pow, sub_div, mul_div_cancel_right₀ _ (pow_ne_zero _ u.coe_ne_zero)]
  have h := (neg_le_abs (g u ^ 2 - R).re).trans (Complex.abs_re_le_norm _)
  rw [Complex.sub_re, Complex.ofReal_re, he, norm_div, norm_pow, u.norm_coe, one_pow,
    div_one] at h
  linarith

/-- The circle coordinate has no continuous complex square root. -/
theorem not_exists_continuous_circle_sq :
    ¬∃ f : Circle → ℂ, Continuous f ∧ ∀ z, f z ^ 2 = z := by
  rintro ⟨f, hf, he⟩
  obtain ⟨z, hz⟩ := exists_norm_sq_sub_ge_circle hf 1
  norm_num [he] at hz

end TopologyByExample

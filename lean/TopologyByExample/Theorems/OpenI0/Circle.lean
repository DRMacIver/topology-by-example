/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenI0.Polynomial
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic.Linarith

/-!
# Small roots in the circle

Every point of the circle is the same fixed power of a point in any
prescribed identity neighborhood. The exponent is chosen using the
uniform bound on principal arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section

open Metric

theorem dist_coe (x y : Circle) : dist x y = ‖(x : ℂ) - (y : ℂ)‖ := by
  change dist (x : ℂ) (y : ℂ) = _
  exact dist_eq_norm _ _

theorem dist_div (x y : Circle) : dist (x / y) 1 = dist x y := by
  rw [dist_coe, Circle.coe_one, Circle.coe_div, ← div_self (Circle.coe_ne_zero y), ← sub_div,
    norm_div, Circle.norm_coe, div_one, dist_coe]

theorem dist_mul (x y : Circle) : dist (x * y) 1 ≤ dist x 1 + dist y 1 := by
  have h : dist (x * y) y = dist x 1 := by
    rw [← dist_div, mul_div_cancel_right]
  exact (dist_triangle _ y _).trans_eq (by rw [h])

theorem exists_small_roots {r : ℝ} (hr : 0 < r) :
    ∃ N : ℕ, ∀ x : Circle, ∃ t ∈ ball (1 : Circle) r, t ^ N = x := by
  have hc : ContinuousAt Circle.exp 0 := Circle.exp.continuous.continuousAt
  obtain ⟨δ, hδ, ht⟩ := Metric.continuousAt_iff.mp hc r hr
  obtain ⟨N, hN⟩ := exists_nat_gt (Real.pi / δ)
  have hn : 0 < (N : ℝ) := (div_pos Real.pi_pos hδ).trans hN
  refine ⟨N, fun x ↦ ⟨Circle.exp (Complex.arg x / N), ?_, ?_⟩⟩
  · rw [mem_ball, ← Circle.exp_zero]
    apply ht
    rw [Real.dist_eq, sub_zero, abs_div, abs_of_pos hn, div_lt_iff₀ hn, mul_comm]
    exact (Complex.abs_arg_le_pi _).trans_lt ((div_lt_iff₀ hδ).mp hN)
  · rw [← Circle.exp_natCast_mul, mul_div_cancel₀ _ hn.ne', Circle.exp_arg]

end
end TopologyByExample.OpenI0

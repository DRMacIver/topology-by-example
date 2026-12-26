/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Bump
public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.FDeriv.Congr

/-!
# Producing differentiable bumps

A smooth cutoff on the real line turns any function comparable with the
norm and differentiable away from zero into a differentiable bump. In
particular an equivalent Fréchet-differentiable norm suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Filter Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A smooth bump family gives a differentiable bump. -/
theorem hasDifferentiableBump_of_hasContDiffBump (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [HasContDiffBump E] : HasDifferentiableBump E := by
  let b : ContDiffBump (0 : E) := ⟨1, 2, zero_lt_one, one_lt_two⟩
  exact ⟨b, (b.contDiff (n := 1)).differentiable (by simp),
    (b.pos_of_mem_ball (mem_ball_self b.rOut_pos)).ne', b.rOut,
    fun x hx ↦ b.zero_of_le_dist (by rw [dist_zero_right]; exact hx.le)⟩

/-- A function comparable with the norm and differentiable off zero yields
a differentiable bump. -/
theorem hasDifferentiableBump_of_differentiableAt_ne_zero {p : E → ℝ} {a b : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hl : ∀ x, a * ‖x‖ ≤ p x) (hu : ∀ x, p x ≤ b * ‖x‖)
    (hp : ∀ x, x ≠ 0 → DifferentiableAt ℝ p x) : HasDifferentiableBump E := by
  let g : ContDiffBump (0 : ℝ) := ⟨1, 2, zero_lt_one, one_lt_two⟩
  have hd : Differentiable ℝ g := (g.contDiff (n := 1)).differentiable (by simp)
  have hn (x : E) : 0 ≤ p x := (mul_nonneg ha.le (norm_nonneg x)).trans (hl x)
  have he : g ∘ p =ᶠ[𝓝 0] (fun _ ↦ 1) := by
    filter_upwards [ball_mem_nhds (0 : E) (div_pos g.rIn_pos hb)] with x hx
    rw [mem_ball_zero_iff, lt_div_iff₀ hb, mul_comm] at hx
    apply g.one_of_mem_closedBall
    rw [mem_closedBall_zero_iff, Real.norm_eq_abs, abs_of_nonneg (hn x)]
    exact (hu x).trans hx.le
  refine ⟨g ∘ p, fun x ↦ ?_, he.eq_of_nhds.trans_ne one_ne_zero,
    g.rOut / a, fun x hx ↦ ?_⟩
  · by_cases h : x = 0
    · subst x
      exact differentiableAt_const 1 |>.congr_of_eventuallyEq he
    · exact (hd (p x)).comp x (hp x h)
  · apply g.zero_of_le_dist
    rw [dist_zero_right, Real.norm_eq_abs, abs_of_nonneg (hn x)]
    rw [div_lt_iff₀ ha, mul_comm] at hx
    exact hx.le.trans (hl x)

end TopologyByExample.Banach

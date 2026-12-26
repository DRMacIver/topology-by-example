/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Convergence in a neighbourhood of an attracting fixed point

Only the distance to the given point has to contract. No bound on
distances between two other points and no completeness hypothesis
is needed. In particular a derivative at a single fixed point
suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Topology

namespace TopologyByExample

/-- A local linear bound on distance to a point gives convergence of
the iterates throughout a neighbourhood of that point. -/
theorem eventually_tendsto_iterate_of_dist_le {X : Type*} [PseudoMetricSpace X]
    {f : X → X} {y : X} {s : ℝ} (hs : 0 ≤ s) (hs' : s < 1)
    (h : ∀ᶠ z in 𝓝 y, dist (f z) y ≤ s * dist z y) :
    ∀ᶠ z in 𝓝 y, Tendsto (fun n : ℕ ↦ f^[n] z) atTop (𝓝 y) := by
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp h
  filter_upwards [ball_mem_nhds y hr] with z hz
  have he (n : ℕ) : dist (f^[n] z) y ≤ s ^ n * dist z y := by
    induction n with
    | zero => simp
    | succ n ih =>
      have hm : f^[n] z ∈ ball y r :=
        mem_ball.mpr (lt_of_le_of_lt (ih.trans
          (mul_le_of_le_one_left dist_nonneg (pow_le_one₀ hs hs'.le))) (mem_ball.mp hz))
      rw [iterate_succ_apply', pow_succ', mul_assoc]
      exact (hsub hm).trans (mul_le_mul_of_nonneg_left ih hs)
  rw [tendsto_iff_dist_tendsto_zero]
  exact squeeze_zero (fun _ ↦ dist_nonneg) he
    (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hs hs').mul_const (dist z y))

/-- An attracting fixed point attracts a neighbourhood, including
over an incomplete nontrivially normed field. -/
theorem eventually_tendsto_iterate_of_attracting
    {𝕜 : Type*} [NontriviallyNormedField 𝕜] {f : 𝕜 → 𝕜} {y d : 𝕜}
    (hf : HasDerivAt f d y) (hy : f y = y) (hd : ‖d‖ < 1) :
    ∀ᶠ z in 𝓝 y, Tendsto (fun n : ℕ ↦ f^[n] z) atTop (𝓝 y) := by
  obtain ⟨s, hs, hs'⟩ := exists_between hd
  apply eventually_tendsto_iterate_of_dist_le ((norm_nonneg _).trans hs.le) hs'
  have h := eventually_nhdsWithin_iff.mp (hf.tendsto_slope.norm.eventually (gt_mem_nhds hs))
  filter_upwards [h] with z hz
  by_cases hzy : z = y
  · simp [hzy, hy]
  have h' : ‖slope f y z‖ < s := hz hzy
  rw [slope_def_field, hy, norm_div, div_lt_iff₀ (norm_sub_pos_iff.mpr hzy)] at h'
  rw [dist_eq_norm, dist_eq_norm]
  exact h'.le

end TopologyByExample

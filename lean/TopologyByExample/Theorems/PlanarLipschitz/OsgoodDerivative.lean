/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Derivative
public import TopologyByExample.Theorems.PlanarLipschitz.IntegralCriterion

/-!
# A relative derivative bound satisfying the Osgood condition

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {K U : Set ℂ} {f : ℂ → ℂ} {ω : ℝ → ℝ}

/-- A derivative may exceed one near the invariant continuum, provided
the excess is controlled by an Osgood modulus of distance to it. -/
theorem fixed_derivative_osgood (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hu : IsOpen U) (hs : K ⊆ U)
    (hf : ∀ z ∈ U, DifferentiableAt ℝ f z)
    (hω : MonotoneOn ω (Icc 0 1)) (hp : ∀ t ∈ Ioc 0 1, 0 < ω t)
    (hd : ¬IntegrableOn (fun t ↦ (ω t)⁻¹) (Ioc 0 1))
    (h : ∀ z ∈ U, ‖fderiv ℝ f z‖ ≤ 1 + ω (infDist z K)) :
    ∃ x ∈ K, f x = x := by
  obtain ⟨ε, he, hsub⟩ := hk.exists_thickening_subset_open hu hs
  refine fixed_osgood hk hc ho hm (lt_min he zero_lt_one) (hω.mono Ioc_subset_Icc_self)
    hp hd ?_
  intro x hx y hy hxy
  let d := dist x y
  have hd₁ : d ≤ 1 := hxy.2.le.trans (min_le_right _ _)
  have hb : closedBall x d ⊆ U :=
    fun z hz ↦ hsub (mem_thickening_iff.mpr
      ⟨x, hx, (mem_closedBall.mp hz).trans_lt (hxy.2.trans_le (min_le_left _ _))⟩)
  have hnorm (z) (hz : z ∈ closedBall x d) : ‖fderiv ℝ f z‖ ≤ 1 + ω d := by
    have hle := (infDist_le_dist_of_mem hx).trans (mem_closedBall.mp hz)
    exact (h z (hb hz)).trans (add_le_add_right
      (hω ⟨infDist_nonneg, hle.trans hd₁⟩ ⟨dist_nonneg, hd₁⟩ hle) _)
  have hy' : y ∈ closedBall x d := mem_closedBall.mpr (dist_comm y x).le
  have hle := (convex_closedBall x d).norm_image_sub_le_of_norm_fderiv_le
    (fun z hz ↦ hf z (hb hz)) hnorm hy' (mem_closedBall_self dist_nonneg)
  rwa [← dist_eq_norm, ← dist_eq_norm] at hle

end TopologyByExample.PlanarLipschitz

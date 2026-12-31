/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Quadratic
public import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.Linarith

/-!
# Derivative bounds for maps preserving plane continua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open scoped NNReal

variable {K U : Set ℂ} {f : ℂ → ℂ} {M : ℝ} {L : ℝ≥0}

/-- A bound on the derivative by one plus a multiple of distance
to the continuum is enough. It is required only near the continuum. -/
theorem fixed_derivative_growth (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hu : IsOpen U) (hs : K ⊆ U)
    (hf : ∀ z ∈ U, DifferentiableAt ℝ f z) (hM : 0 ≤ M)
    (h : ∀ z ∈ U, ‖fderiv ℝ f z‖ ≤ 1 + M * infDist z K) :
    ∃ x ∈ K, f x = x := by
  obtain ⟨ε, he, hsub⟩ := hk.exists_thickening_subset_open hu hs
  refine fixed_of_quadratic_scales hk hc ho hm (show 0 < M + 1 by linarith) ?_
  intro R hR
  let r := min R ε
  have hr : 0 < r := lt_min hR he
  refine ⟨r, ⟨hr, min_le_left _ _⟩, ?_⟩
  intro x hx y hy hd
  have hb : ball x r ⊆ U :=
    fun z hz ↦ hsub (mem_thickening_iff.mpr
      ⟨x, hx, (mem_ball.mp hz).trans_le (min_le_right _ _)⟩)
  have hnorm (z) (hz : z ∈ ball x r) : ‖fderiv ℝ f z‖ ≤ 1 + M * r :=
    (h z (hb hz)).trans (add_le_add_right (mul_le_mul_of_nonneg_left
      ((infDist_le_dist_of_mem hx).trans (mem_ball.mp hz).le) hM) _)
  have hy' : y ∈ ball x r := mem_ball.mpr ((dist_comm y x).trans_lt hd)
  have hle := (convex_ball x r).norm_image_sub_le_of_norm_fderiv_le
    (fun z hz ↦ hf z (hb hz)) hnorm hy' (mem_ball_self hr)
  rw [← dist_eq_norm, ← dist_eq_norm] at hle
  linarith [mul_le_mul_of_nonneg_left hd.le (mul_nonneg hM hr.le), sq_nonneg r]

/-- In particular, a map with Lipschitz derivative near the continuum
needs a derivative bound of one only on the continuum itself. -/
theorem fixed_lipschitz_derivative (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hu : IsOpen U) (hs : K ⊆ U)
    (hf : ∀ z ∈ U, DifferentiableAt ℝ f z) (hl : LipschitzOnWith L (fderiv ℝ f) U)
    (h : ∀ x ∈ K, ‖fderiv ℝ f x‖ ≤ 1) :
    ∃ x ∈ K, f x = x := by
  refine fixed_derivative_growth hk hc ho hm hu hs hf L.coe_nonneg ?_
  intro z hz
  obtain ⟨x, hx, he⟩ := hk.exists_infDist_eq_dist hc.nonempty z
  rw [he]
  have hd := hl.dist_le_mul z hz x (hs hx)
  rw [dist_eq_norm] at hd
  linarith [norm_sub_norm_le (fderiv ℝ f z) (fderiv ℝ f x), h x hx]

end TopologyByExample.PlanarLipschitz

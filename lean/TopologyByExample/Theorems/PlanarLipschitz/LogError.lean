/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.LogSlope
public import TopologyByExample.Theorems.PlanarLipschitz.OsgoodDerivative
import Mathlib.Tactic.Ring

/-!
# Fixed points with a logarithmic enlargement of quadratic error

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K U : Set ℂ} {f : ℂ → ℂ} {M ε : ℝ}

/-- A self-map may increase small distances by a constant times
d²(1 + log(1/d)). -/
theorem fixed_log_error (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) {F : K → K} (hM : 0 < M) (hε : 0 < ε)
    (h : ∀ x y : K, dist x y ∈ Ioo 0 ε →
      dist (F x) (F y) ≤ dist x y + M * dist x y ^ 2 * (1 + Real.log (dist x y)⁻¹)) :
    ∃ x, F x = x := by
  refine subtype_fixed (fixed_osgood hk hc ho (ambient_maps F) hε
    ((monotone_logSlope hM).mono Ioc_subset_Icc_self) (logSlope_pos hM)
    (not_integrable_logSlope hM) ?_)
  intro x hx y hy hxy
  rw [ambient_apply F hx, ambient_apply F hy]
  refine (h ⟨x, hx⟩ ⟨y, hy⟩ hxy).trans ?_
  change dist x y + M * dist x y ^ 2 * (1 + Real.log (dist x y)⁻¹) ≤ _
  unfold logSlope
  exact le_of_eq (by ring)

/-- A derivative bound may have a logarithmically larger error than
a constant times the distance to the continuum. -/
theorem fixed_derivative_log (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hu : IsOpen U) (hs : K ⊆ U)
    (hf : ∀ z ∈ U, DifferentiableAt ℝ f z) (hM : 0 < M)
    (h : ∀ z ∈ U, ‖fderiv ℝ f z‖ ≤ 1 + M * (infDist z K * (1 + Real.log (infDist z K)⁻¹))) :
    ∃ x ∈ K, f x = x :=
  fixed_derivative_osgood hk hc ho hm hu hs hf (monotone_logSlope hM)
    (logSlope_pos hM) (not_integrable_logSlope hM) h

end TopologyByExample.PlanarLipschitz

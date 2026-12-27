/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExpandingRays
import TopologyByExample.Theorems.CompactSublevels
import TopologyByExample.Theorems.PlaneTopology.FrontierExterior
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Local connectivity from expansion on the frontier

Consider a compact subset of the plane with a continuous exterior
potential. Suppose a holomorphic map corresponds to a power map in
exterior coordinates. If the norm of its derivative is greater than
one at every frontier point, all exterior rays land uniformly and
the compact set is locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Bornology

namespace TopologyByExample

/-- A compact set with exterior power coordinates is locally connected
when the dynamics expands on its frontier. The coordinate need only
be defined on the exterior and the potential need only have one
compact positive sublevel set. -/
theorem locallyConnectedSpace_of_exterior_expansion {K : Set ℂ} (hK : IsCompact K)
    {P : ℂ → ℝ} (hP : Continuous P) (hz : ∀ z, z ∈ K ↔ P z ≤ 0)
    {r : ℝ} (hr : 0 < r) (hk : IsCompact {z | P z ≤ r})
    {φ : ℂ → ℂ} (hφ : DifferentiableOn ℂ φ {w | 1 < ‖w‖})
    (hb : BijOn φ {w | 1 < ‖w‖} Kᶜ) (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ))
    (hp : ∀ w : ℂ, 1 < ‖w‖ → P (φ w) = Real.log ‖w‖)
    {G : ℂ → ℂ} (hG : Differentiable ℂ G) {d : ℕ} (hd : 1 < d)
    (he : ∀ w : ℂ, 1 < ‖w‖ → G (φ w) = φ (w ^ d))
    (hexp : ∀ z ∈ frontier K, 1 < ‖deriv G z‖) : LocallyConnectedSpace K := by
  obtain ⟨B, hB, R, hR, h⟩ :=
    exists_lt_lowerBound_of_frontier hP hz hr hk hG.deriv.continuous.norm hexp
  apply (locallyConnectedSpace_iff_tendstoUniformlyOn_radial_exterior
    hK hφ hb.injOn hb.image_eq ht).mpr
  refine exists_tendstoUniformlyOn_of_expansion hφ hG hd he hB hR ?_
  intro w hw hw'
  apply h
  rw [hp w hw]
  exact ⟨Real.log_pos hw, hw'⟩

end TopologyByExample

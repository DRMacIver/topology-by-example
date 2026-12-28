/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.ExteriorCuts
public import TopologyByExample.Theorems.PlaneTopology.PeriodicAccess
public import TauCetiPlane.Topology.JordanCurve.Separation

/-!
# Conjugating boundary maps by external rays

On a Jordan frontier the landing map of an exterior chart is
a homeomorphism. Thus a power law in exterior coordinates
conjugates the dynamics on the frontier to a circle power map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Metric Set TauCeti

namespace TopologyByExample

variable {K : Set ℂ} {φ f : ℂ → ℂ} {d : ℕ}

/-- On a Jordan frontier the ray landing map is a homeomorphism. -/
theorem IsExteriorChart.exists_homeomorph_of_isJordanCurve (h : IsExteriorChart φ K)
    (hk : IsCompact K) (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K]
    (hj : IsJordanCurve (frontier K)) :
    ∃ e : sphere (0 : ℂ) 1 ≃ₜ frontier K, ∀ z, (e z : ℂ) = rayLimit φ z := by
  obtain ⟨g, hg, he⟩ := h.exists_quotient hk
  have hi : Function.Injective g := by
    intro x y hxy
    have hs := (h.isPreconnected_frontier_sdiff_singleton_iff hk hu (g x).property).mp
      (hj.isPathConnected_sdiff_singleton _).isConnected.isPreconnected
    apply Subtype.ext
    exact hs (show x.val ∈ landingDirections φ (g x) from
        ⟨x.property, by rw [he]; exact h.tendsto_ray hk x.property⟩)
      (show y.val ∈ landingDirections φ (g x) from
        ⟨y.property, by rw [hxy, he]; exact h.tendsto_ray hk y.property⟩)
  have : CompactSpace (sphere (0 : ℂ) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  exact ⟨(Equiv.ofBijective g ⟨hi, hg.surjective⟩).toHomeomorphOfContinuousClosed
    hg.continuous hg.continuous.isClosedMap, he⟩

/-- An exterior power law extends by radial limits to the circle. -/
theorem IsExteriorChart.map_rayLimit_pow (h : IsExteriorChart φ K)
    (hk : IsCompact K) [LocallyConnectedSpace K] (hd : 0 < d)
    (he : ∀ z : ℂ, 1 < ‖z‖ → f (φ z) = φ (z ^ d))
    {z : ℂ} (hz : z ∈ sphere (0 : ℂ) 1) (hp : ContinuousAt f (rayLimit φ z)) :
    rayLimit φ (z ^ d) = f (rayLimit φ z) :=
  (h.mapsTo_landingDirections_pow hk hd hp he
    (show z ∈ landingDirections φ (rayLimit φ z) from ⟨hz, h.tendsto_ray hk hz⟩)).2.limUnder_eq

/-- For degree two there is exactly one fixed point on a Jordan
frontier, at external angle zero. -/
theorem IsExteriorChart.fixed_iff_eq_rayLimit_one (h : IsExteriorChart φ K)
    (hk : IsCompact K) (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K]
    (hj : IsJordanCurve (frontier K)) (hf : Continuous f)
    (he : ∀ z : ℂ, 1 < ‖z‖ → f (φ z) = φ (z ^ 2))
    {p : ℂ} (hp : p ∈ frontier K) : f p = p ↔ p = rayLimit φ 1 := by
  constructor
  · intro hfix
    obtain ⟨z, hz⟩ := (h.nonempty_iff hk).mpr hp
    have hm := h.mapsTo_landingDirections_pow hk two_pos hf.continuousAt he hz
    rw [hfix] at hm
    have hs := (h.isPreconnected_frontier_sdiff_singleton_iff hk hu hp).mp
      (hj.isPathConnected_sdiff_singleton _).isConnected.isPreconnected
    have hn : z ≠ 0 := norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp hz.1).trans_ne one_ne_zero)
    have eq : z = 1 := mul_left_cancel₀ hn (by rw [mul_one, ← sq]; exact hs hm hz)
    rw [← eq]
    exact hz.2.limUnder_eq.symm
  · rintro rfl
    have h₁ : (1 : ℂ) ∈ sphere (0 : ℂ) 1 := mem_sphere_zero_iff_norm.mpr norm_one
    rw [← h.map_rayLimit_pow hk two_pos he h₁ hf.continuousAt, one_pow]

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.FiniteLength
public import TopologyByExample.Theorems.PlanarLipschitz.Orbit
public import TopologyByExample.Theorems.PlanarLipschitz.Subspaces
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Fixed point properties of nonseparating plane subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ}

/-- A linear bound for the collar area at arbitrarily small widths. -/
theorem property_of_linear_area (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) {M : ℝ}
    (h : ∃ᶠ δ in 𝓝[>] (0 : ℝ), volume.real (thickening δ K \ K) ≤ M * δ) :
    FixedPointProperty K :=
  property_of_ambient fun _ hf hm ↦ fixed_of_linear_area hk hc ho hf hm h

/-- Finiteness of the one-dimensional Hausdorff measure of the frontier. -/
theorem property_of_frontier_length (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hl : μH[1] (frontier K) ≠ ∞) :
    FixedPointProperty K :=
  property_of_ambient fun _ hf hm ↦ fixed_of_frontier_length hk hc ho hf hm hl

/-- Local connectedness gives relative connected neighbourhoods of every size. -/
theorem small_neighbourhoods [LocallyConnectedSpace K] {x : ℂ} (hx : x ∈ K)
    {a : ℝ} (ha : 0 < a) :
    ∃ S ∈ 𝓝[K] x, S ⊆ K ∩ ball x a ∧ IsPreconnected S := by
  let y : K := ⟨x, hx⟩
  have hn : (Subtype.val ⁻¹' ball x a : Set K) ∈ 𝓝 y :=
    continuous_subtypeVal.continuousAt (ball_mem_nhds _ ha)
  obtain ⟨V, hs, hv, hy, hc'⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace K) y _ hn
  refine ⟨Subtype.val '' V, ?_, ?_, hc'.isPreconnected.image _ continuous_subtypeVal.continuousOn⟩
  · rw [nhdsWithin_eq_map_subtypeVal hx]
    exact Filter.image_mem_map (hv.mem_nhds hy)
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨z.property, hs hz⟩

/-- Every locally connected nonseparating plane continuum has the fixed
point property. -/
theorem property_of_locallyConnected (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) [LocallyConnectedSpace K] :
    FixedPointProperty K := by
  refine property_of_ambient fun f hf hm ↦ fixed_of_orbits hk hc ho hf hm ?_
  intro x hx
  refine ⟨0, ?_⟩
  rw [iterate_zero_apply]
  exact fun _ ha ↦ small_neighbourhoods hx ha

end TopologyByExample.PlanarLipschitz

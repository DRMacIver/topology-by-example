/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.ExteriorLimits
import TopologyByExample.Theorems.CirclePowers
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# External rays at a fixed point

Suppose exterior coordinates express a continuous map as a power
map. At any fixed point where the map is locally injective, the
power map is injective on the landing directions. On a locally
connected compactum this makes the set of directions finite and
each direction periodic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Set Topology

namespace TopologyByExample

namespace IsExteriorChart

variable {φ f : ℂ → ℂ} {K : Set ℂ} {p : ℂ} {d : ℕ}

/-- Local connectedness makes the set of landing directions compact. -/
theorem isCompact_landingDirections (h : IsExteriorChart φ K)
    (hk : IsCompact K) [LocallyConnectedSpace K] (p : ℂ) :
    IsCompact (landingDirections φ p) := by
  have he : landingDirections φ p = sphere 0 1 ∩ rayLimit φ ⁻¹' {p} := by
    ext z
    refine ⟨fun hz ↦ ⟨hz.1, hz.2.limUnder_eq⟩, fun hz ↦ ?_⟩
    have he' : rayLimit φ z = p := hz.2
    exact ⟨hz.1, he' ▸ h.tendsto_ray hk hz.1⟩
  rw [he]
  exact (isCompact_sphere _ _).of_isClosed_subset
    ((h.boundary hk).2.1.preimage_isClosed_of_isClosed isClosed_sphere isClosed_singleton)
    inter_subset_left

private theorem ray_mem {z : ℂ} (hz : z ∈ sphere (0 : ℂ) 1) {r : ℝ} (hr : 1 < r) :
    1 < ‖r • z‖ := by
  rwa [norm_smul, Real.norm_of_nonneg (zero_le_one.trans hr.le),
    mem_sphere_zero_iff_norm.mp hz, mul_one]

/-- An exterior conjugacy to a power map extends to the radial limits. -/
theorem mapsTo_landingDirections_pow (h : IsExteriorChart φ K)
    (hk : IsCompact K) [LocallyConnectedSpace K] (hd : 0 < d)
    (hf : ContinuousAt f p) (he : ∀ z : ℂ, 1 < ‖z‖ → f (φ z) = φ (z ^ d)) :
    MapsTo (fun z ↦ z ^ d) (landingDirections φ p) (landingDirections φ (f p)) := by
  rintro z ⟨hz, hl⟩
  have hz' : z ^ d ∈ sphere (0 : ℂ) 1 := by
    rw [mem_sphere_zero_iff_norm, norm_pow, mem_sphere_zero_iff_norm.mp hz, one_pow]
  have ht : Tendsto (fun r : ℝ ↦ r ^ d) (𝓝[>] 1) (𝓝[>] 1) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have hlim : Tendsto (fun r : ℝ ↦ r) (𝓝[>] 1) (𝓝 1) := nhdsWithin_le_nhds
      simpa using hlim.pow d
    · filter_upwards [self_mem_nhdsWithin] with r hr using one_lt_pow₀ hr hd.ne'
  have hlim := h.tendsto_ray hk hz'
  have hlim' := hf.tendsto.comp hl
  have eq : f p = rayLimit φ (z ^ d) := by
    apply tendsto_nhds_unique hlim'
    refine (hlim.comp ht).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with r hr
    simp only [Function.comp_apply, he _ (ray_mem hz hr), smul_pow]
  exact ⟨hz', eq.symm ▸ hlim⟩

/-- A map injective near a landing point cannot identify two distinct
external rays at that point. Local connectedness is not needed here. -/
theorem injOn_landingDirections_pow (h : IsExteriorChart φ K)
    (hi : ∃ U ∈ 𝓝 p, InjOn f U)
    (he : ∀ z : ℂ, 1 < ‖z‖ → f (φ z) = φ (z ^ d)) :
    InjOn (fun z ↦ z ^ d) (landingDirections φ p) := by
  obtain ⟨U, hu, hi⟩ := hi
  rintro z ⟨hz, hl⟩ w ⟨hw, hl'⟩ (heq : z ^ d = w ^ d)
  obtain ⟨r, hr, hz', hw'⟩ :=
    ((eventually_mem_nhdsWithin.and ((hl.eventually hu).and (hl'.eventually hu)))).exists
  have hr' : 1 < r := hr
  have hs := h.bij.injOn (ray_mem hz hr') (ray_mem hw hr') (hi hz' hw' (by
    rw [he _ (ray_mem hz hr'), he _ (ray_mem hw hr'), smul_pow, smul_pow, heq]))
  rw [Complex.real_smul, Complex.real_smul] at hs
  exact mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr (zero_lt_one.trans hr').ne') hs

/-- At a fixed point at which a map is locally injective there are
finitely many external rays, all periodic. -/
theorem finite_periodic_landingDirections (h : IsExteriorChart φ K)
    (hk : IsCompact K) [LocallyConnectedSpace K] (hd : 1 < d)
    (hf : ContinuousAt f p) (hp : f p = p) (hi : ∃ U ∈ 𝓝 p, InjOn f U)
    (he : ∀ z : ℂ, 1 < ‖z‖ → f (φ z) = φ (z ^ d)) :
    (landingDirections φ p).Finite ∧
      ∀ z ∈ landingDirections φ p, ∃ n : ℕ, 0 < n ∧ z ^ (d ^ n) = z := by
  have hm := h.mapsTo_landingDirections_pow hk (zero_lt_one.trans hd) hf he
  rw [hp] at hm
  have hi' := h.injOn_landingDirections_pow hi he
  have ht := finite_of_injOn_circle_pow hd (h.isCompact_landingDirections hk p)
    (fun _ hz ↦ hz.1) hm hi'
  exact ⟨ht, fun _ hz ↦ exists_pow_eq_self_of_mem_periodicPts
    (mem_periodicPts_of_finite_invariant ht hm hi' hz)⟩

end IsExteriorChart

end TopologyByExample

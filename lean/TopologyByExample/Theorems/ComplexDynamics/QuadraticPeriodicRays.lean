/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExteriors
public import TopologyByExample.Theorems.PlaneTopology.PeriodicAccess
import TopologyByExample.Theorems.ComplexDynamics.QuadraticConnectivity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticRepulsion
import TopologyByExample.Theorems.ExpandingDerivatives
import MLC.FiniteOrbit

/-!
# Quadratic Julia sets at periodic points

For a locally connected Julia set, every periodic Julia point is
the landing point of finitely many rays of periodic angles. The
number of rays also counts the components which remain on removing
the periodic point from the filled Julia set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {c z : ℂ} {p : ℕ}

/-- Exterior coordinates for a connected filled Julia set. -/
theorem isExteriorChart_quadratic (hc : c ∈ mandelbrotSet) :
    IsExteriorChart (quadraticExteriorMap c) (filledJuliaSet c) :=
  ⟨differentiableOn_quadraticExteriorMap hc, bijOn_quadraticExteriorMap hc,
    tendsto_quadraticExteriorMap c⟩

/-- All iterates have nonzero derivative along a periodic Julia orbit. -/
theorem deriv_ne_zero_of_periodic_juliaSet (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p z) (hj : z ∈ juliaSet c) (n : ℕ) :
    deriv ((quadraticMap c)^[n]) z ≠ 0 := by
  change deriv ((MLC.f c)^[n]) z ≠ 0
  rw [(MLC.FinOrb.iter_deriv c z n).deriv]
  exact Finset.prod_ne_zero_iff.mpr fun j _ ↦ mul_ne_zero two_ne_zero
    (iterate_ne_zero_of_periodic_juliaSet hp hz hj j)

/-- Every periodic Julia point is a point
of local injectivity of the return map. -/
theorem injOn_nhds_of_periodic_juliaSet (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p z) (hj : z ∈ juliaSet c) (n : ℕ) :
    ∃ U ∈ 𝓝 z, InjOn ((quadraticMap c)^[n]) U := by
  have hd := ((differentiable_quadraticMap c).iterate n).analyticAt z
  obtain ⟨U, hu, hz', h⟩ := exists_dist_mul_lt_of_hasStrictDerivAt hd.hasStrictDerivAt
    (norm_pos_iff.mpr (deriv_ne_zero_of_periodic_juliaSet hp hz hj n))
  refine ⟨U, hu.mem_nhds hz', fun x hx y hy he ↦ ?_⟩
  by_contra hn
  have := h x hx y hy hn
  rw [mul_zero, he, dist_self] at this
  exact lt_irrefl _ this

variable [LocallyConnectedSpace (juliaSet c)]

/-- Finitely many external rays land at each periodic Julia point.
At least one lands there and all are periodic under angle doubling. -/
theorem periodic_rays_of_locallyConnectedSpace (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p z) (hj : z ∈ juliaSet c) :
    (landingDirections (quadraticExteriorMap c) z).Nonempty ∧
    (landingDirections (quadraticExteriorMap c) z).Finite ∧
    ∀ w ∈ landingDirections (quadraticExteriorMap c) z,
      ∃ n : ℕ, 0 < n ∧ w ^ (2 ^ (p * n)) = w := by
  have hk := isCompact_filledJuliaSet c
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  have hc := mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet (c := c)
  have h := isExteriorChart_quadratic hc
  have hd : 1 < (2 : ℕ) ^ p := one_lt_pow₀ (by decide) hp.ne'
  obtain ⟨hf, hper⟩ := h.finite_periodic_landingDirections hk hd
    ((continuous_quadraticMap c).iterate p).continuousAt hz
    (injOn_nhds_of_periodic_juliaSet hp hz hj p)
    (fun _ hw ↦ iterate_quadraticExteriorMap hc hw p)
  refine ⟨(h.nonempty_iff hk).mpr hj, hf, fun w hw ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := hper w hw
  exact ⟨n, hn, by rwa [pow_mul]⟩

/-- Deleting a periodic Julia point from the locally connected filled
Julia set leaves only finitely many connected components. -/
theorem finite_components_delete_periodic_juliaSet (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p z) (hj : z ∈ juliaSet c) :
    (connectedComponentIn (filledJuliaSet c \ {z}) '' (filledJuliaSet c \ {z})).Finite := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  have hc := mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet (c := c)
  exact (periodic_rays_of_locallyConnectedSpace hp hz hj).2.1.finite_of_encard_le
    ((isExteriorChart_quadratic hc).encard_landingDirections
      (isCompact_filledJuliaSet c) hj).ge

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFiniteOrbits
import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczInterior
import TopologyByExample.Theorems.ComplexDynamics.RepellingReturns
import TopologyByExample.Theorems.ComplexDynamics.UnramifiedPullbacks
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
import TopologyByExample.Theorems.RepellingCycles

/-!
# Repelling periodic orbits in finite critical dynamics

At a periodic point of the Julia set every inverse branch following
the cycle is regular. For a postcritically finite map these branches
have a common domain, so the cycle is repelling. This applies to
every cycle when the critical point is strictly preperiodic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology Bornology

namespace TopologyByExample

variable {c z : ℂ} {p : ℕ}

/-- A Julia cycle never meets the critical point. -/
theorem iterate_ne_zero_of_periodic_juliaSet (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z)
    (hj : z ∈ juliaSet c) (n : ℕ) : (quadraticMap c)^[n] z ≠ 0 := by
  intro h
  have h₀ : c ∈ quadraticCentres := ⟨p, hp, h ▸ hz.apply_iterate n⟩
  have hm : MapsTo (quadraticMap c) (juliaSet c) (juliaSet c) :=
    fun _ hw ↦ quadraticMap_mem_juliaSet_iff.mpr hw
  have h₁ := hm.iterate n hj
  rw [h] at h₁
  exact h₁.2 (zero_mem_interior_filledJuliaSet (quadraticCentres_subset_quadraticAttractors h₀))

/-- Every periodic point on the Julia set of a postcritically finite
quadratic is repelling. -/
theorem one_lt_norm_deriv_of_periodic_juliaSet (hc : (quadraticPostcriticalSet c).Finite)
    (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z) (hj : z ∈ juliaSet c) :
    1 < ‖deriv ((quadraticMap c)^[p]) z‖ := by
  obtain ⟨r, hr, h⟩ := exists_radius_inverse_iterate hc z
  refine one_lt_norm_deriv_of_regular_returns (differentiable_quadraticMap c) hp hz ?_ hr
    fun n ↦ h _ z (hz.mul_const n) fun j _ ↦ iterate_ne_zero_of_periodic_juliaSet hp hz hj j
  have he : {w | Tendsto (fun n : ℕ ↦ (quadraticMap c)^[n] w) atTop (cobounded ℂ)} =
      (filledJuliaSet c)ᶜ := Set.ext fun _ ↦ tendsto_quadraticMap_cobounded_iff
  rw [he]
  rw [juliaSet, frontier_eq_closure_inter_closure] at hj
  exact hj.2

/-- All cycles repel for a quadratic with strictly preperiodic critical point. -/
theorem one_lt_norm_deriv_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet)
    (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z) :
    1 < ‖deriv ((quadraticMap c)^[p]) z‖ := by
  refine one_lt_norm_deriv_of_periodic_juliaSet hc.1 hp hz ?_
  rw [juliaSet_eq_filledJuliaSet_of_misiurewicz hc]
  exact mem_boundedOrbitSet_of_periodic hp hz

end TopologyByExample

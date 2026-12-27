/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.CriticalVisits
public import TopologyByExample.Spaces.Mandelbrot.ResidualInterior
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPostcritical
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Generic density of critical orbits on the Mandelbrot boundary

For a residual set of parameters in the boundary the forward
orbit of zero is dense in the entire filled Julia set. Nearby
parameters with a prescribed orbit visit give the approximation,
and a countable basis lets us take all visits in a single fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter Topology

namespace TopologyByExample

/-- The whole critical orbit closure lies in the filled set at every
parameter with bounded critical orbit. -/
theorem quadraticCriticalClosure_subset_filledJuliaSet {c : ℂ} (hc : c ∈ mandelbrotSet) :
    quadraticCriticalClosure c ⊆ filledJuliaSet c := by
  apply closure_minimal _ (isCompact_filledJuliaSet c).isClosed
  rintro _ ⟨n, rfl⟩
  exact (iterate_mem_boundedOrbitSet_iff n).mpr hc

namespace MandelbrotBoundary

/-- For generic parameters on the boundary the Julia set is contained
in the closure of the critical orbit. -/
theorem residual_juliaSet_subset_quadraticCriticalClosure :
    ∀ᶠ c : MandelbrotBoundary in residual _, juliaSet c ⊆ quadraticCriticalClosure c := by
  let F (n : ℕ) (c : MandelbrotBoundary) := (quadraticMap c)^[n] 0
  have h (n) : Continuous (F n) :=
    (differentiable_quadraticMap_parameter 0 n).continuous.comp continuous_subtypeVal
  filter_upwards [eventually_approximation_in_range h,
    residual_notMem_of_countable (countable_singleton (1 / 4 : ℂ)),
    residual_notMem_of_countable countable_quadraticMisiurewiczSet] with c h₁ hq hm
  intro x hx
  exact h₁ x fun _ hw ↦ mem_closure_visit hq
    (fun hc ↦ hm (quadraticFixedLanding_subset_misiurewicz hc)) hx hw

/-- The critical orbit is generically dense in the whole filled set. -/
theorem residual_dense_critical_orbit :
    ∀ᶠ c : MandelbrotBoundary in residual _, quadraticCriticalClosure c = filledJuliaSet c := by
  filter_upwards [residual_juliaSet_subset_quadraticCriticalClosure,
    residual_juliaSet_eq_filledJuliaSet] with c hc he
  exact Subset.antisymm (quadraticCriticalClosure_subset_filledJuliaSet
    (isCompact_mandelbrotSet.isClosed.frontier_subset c.property)) (he ▸ hc)

/-- The Julia set itself generically coincides with the critical orbit closure. -/
theorem residual_critical_closure_eq_juliaSet :
    ∀ᶠ c : MandelbrotBoundary in residual _, quadraticCriticalClosure c = juliaSet c := by
  filter_upwards [residual_dense_critical_orbit, residual_juliaSet_eq_filledJuliaSet]
    with c hc he
  exact hc.trans he.symm

end TopologyByExample.MandelbrotBoundary

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDomains
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultipliers
import TopologyByExample.Theorems.ComplexDynamics.VitaliBasins
import TopologyByExample.Theorems.PlaneTopology.FullPlaneDomains
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.AttractingOrbits

/-!
# Interior components for higher-period attractors

Attractors of period greater than one force infinitely many bounded
Fatou components. Vitali separates points of the cycle and the
component preimage test rules out a finite number of components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {c z : ℂ} {p : ℕ}

/-- If an interior has just one component then every attracting
periodic point is fixed. -/
theorem isFixedPt_of_isPreconnected_interior_filledJuliaSet
    (hi : IsPreconnected (interior (filledJuliaSet c)))
    (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z)
    (hd : ‖deriv ((quadraticMap c)^[p]) z‖ < 1) : IsFixedPt (quadraticMap c) z := by
  have hm : z ∈ interior (filledJuliaSet c) :=
    mem_interior_boundedOrbitSet_of_attracting (continuous_quadraticMap c) hp hz
      (((differentiable_quadraticMap c).iterate p) z).hasDerivAt hd
  have hx : IsPeriodicPt (quadraticMap c) p (quadraticMap c z) := hz.apply_iterate 1
  refine eq_of_attracting_of_same_interior_component (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isBounded hz hd hx ?_
  change quadraticMap c z ∈ connectedComponentIn (interior (filledJuliaSet c)) z
  rw [hi.connectedComponentIn hm]
  exact quadraticMap_mem_interior_filledJuliaSet_iff.mpr hm

/-- An attracting cycle of period greater than one forces infinitely many
components of the interior of the filled Julia set. -/
theorem infinite_connectedComponents_interior_of_attracting
    (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z)
    (hd : ‖deriv ((quadraticMap c)^[p]) z‖ < 1) (hn : quadraticMap c z ≠ z) :
    Infinite (ConnectedComponents (interior (filledJuliaSet c))) := by
  by_contra! h
  exact hn (isFixedPt_of_isPreconnected_interior_filledJuliaSet
    isPreconnected_interior_filledJuliaSet_of_finite hp hz hd)

/-- The bounded Fatou components of a quadratic with a nontrivial
attracting cycle form a countably infinite disjoint union of planes. -/
theorem homeomorph_interior_filledJuliaSet_of_attracting
    (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z)
    (hd : ‖deriv ((quadraticMap c)^[p]) z‖ < 1) (hn : quadraticMap c z ≠ z) :
    Nonempty (interior (filledJuliaSet c) ≃ₜ ℕ × ℂ) := by
  have := infinite_connectedComponents_interior_of_attracting hp hz hd hn
  exact homeomorph_nat_prod_complex_of_isPreconnected_compl
    (isCompact_filledJuliaSet c).isBounded (isConnected_compl_filledJuliaSet c).isPreconnected

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDendrites
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFiniteLanding
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczInterior

/-!
# Which postcritically finite quadratics give dendrites?

Finite critical orbits give two complementary cases. With a strictly
preperiodic critical point the Julia set is a dendrite. A periodic
critical point lies in a bounded Fatou component. The obstruction in
the second case holds whenever there is an attracting cycle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {c : ℂ}

/-- A strictly preperiodic critical point gives a dendrite. -/
theorem dendriteSpace_juliaSet_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet) :
    DendriteSpace (juliaSet c) :=
  (dendriteSpace_juliaSet_iff c).mpr ⟨locallyConnectedSpace_juliaSet_of_finite hc.1,
    interior_filledJuliaSet_eq_empty_of_misiurewicz hc⟩

/-- The filled set is the same dendrite. -/
theorem dendriteSpace_filledJuliaSet_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet) :
    DendriteSpace (filledJuliaSet c) :=
  (dendriteSpace_juliaSet_iff_filledJuliaSet c).mp (dendriteSpace_juliaSet_of_misiurewicz hc)

/-- A quadratic with an attracting cycle has a Julia set admitting
a continuous map to itself without a fixed point. -/
theorem not_fixedPointProperty_juliaSet_of_attracting (hc : c ∈ quadraticAttractors) :
    ¬FixedPointProperty (juliaSet c) := by
  have := locallyConnectedSpace_juliaSet_of_attracting hc
  exact fun h ↦ (show (interior (filledJuliaSet c)).Nonempty from
    ⟨0, zero_mem_interior_filledJuliaSet hc⟩).ne_empty (fixedPointProperty_juliaSet_iff.mp h)

/-- For a finite critical orbit, the fixed-point property of the
Julia set detects whether the critical point is strictly preperiodic. -/
theorem fixedPointProperty_juliaSet_iff_misiurewicz (hc : (quadraticPostcriticalSet c).Finite) :
    FixedPointProperty (juliaSet c) ↔ c ∈ quadraticMisiurewiczSet := by
  refine ⟨fun hf ↦ ?_, fun h ↦ (dendriteSpace_juliaSet_of_misiurewicz h).fixedPointProperty⟩
  exact (finite_quadraticPostcriticalSet_iff_centre_or_misiurewicz.mp hc).resolve_left
    fun h ↦ not_fixedPointProperty_juliaSet_of_attracting
      (quadraticCentres_subset_quadraticAttractors h) hf

/-- The dendrites among postcritically finite Julia sets. -/
theorem dendriteSpace_juliaSet_iff_misiurewicz (hc : (quadraticPostcriticalSet c).Finite) :
    DendriteSpace (juliaSet c) ↔ c ∈ quadraticMisiurewiczSet :=
  ⟨fun h ↦ (fixedPointProperty_juliaSet_iff_misiurewicz hc).mp h.fixedPointProperty,
    dendriteSpace_juliaSet_of_misiurewicz⟩

end TopologyByExample

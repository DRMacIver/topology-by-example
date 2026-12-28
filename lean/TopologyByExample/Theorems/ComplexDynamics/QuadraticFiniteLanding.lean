/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFiniteOrbits
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticConnectivity
import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczLanding
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion

/-!
# Local connectedness for quadratics with finite critical orbit

If the critical point returns, it is on a superattracting cycle.
Otherwise the Julia set fills the whole set of bounded orbits and
connected inverse images shrink even over branch values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {c : ℂ}

/-- The filled Julia set of every postcritically finite quadratic is locally connected. -/
theorem locallyConnectedSpace_filledJuliaSet_of_finite (hc : (quadraticPostcriticalSet c).Finite) :
    LocallyConnectedSpace (filledJuliaSet c) := by
  rcases finite_quadraticPostcriticalSet_iff_centre_or_misiurewicz.mp hc with h | h
  · exact locallyConnectedSpace_filledJuliaSet_of_attracting
      (quadraticCentres_subset_quadraticAttractors h)
  · exact locallyConnectedSpace_filledJuliaSet_of_misiurewicz h

/-- Local connectedness of the Julia set for any finite critical orbit. -/
theorem locallyConnectedSpace_juliaSet_of_finite (hc : (quadraticPostcriticalSet c).Finite) :
    LocallyConnectedSpace (juliaSet c) :=
  (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mp
    (locallyConnectedSpace_filledJuliaSet_of_finite hc)

/-- The filled Julia set is locally contractible in the postcritically finite case. -/
theorem localContractible_filledJuliaSet_of_finite (hc : (quadraticPostcriticalSet c).Finite) :
    LocalHomotopy.LocalContractible (filledJuliaSet c) :=
  (localContractible_filledJuliaSet_iff c).mpr (locallyConnectedSpace_juliaSet_of_finite hc)

/-- Among the postcritically finite quadratics, exactly the centres have
bounded orbits filling a nonempty open set. -/
theorem interior_filledJuliaSet_nonempty_iff_centre (hc : (quadraticPostcriticalSet c).Finite) :
    (interior (filledJuliaSet c)).Nonempty ↔ c ∈ quadraticCentres := by
  refine ⟨fun h ↦ ?_, fun h ↦ ⟨0, zero_mem_interior_filledJuliaSet
    (quadraticCentres_subset_quadraticAttractors h)⟩⟩
  refine (finite_quadraticPostcriticalSet_iff_centre_or_misiurewicz.mp hc).resolve_right
    fun hm ↦ ?_
  exact h.ne_empty (interior_filledJuliaSet_eq_empty_of_misiurewicz hm)

end TopologyByExample

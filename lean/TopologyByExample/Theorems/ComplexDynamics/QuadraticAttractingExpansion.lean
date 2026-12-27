/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCycles
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPostcritical
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLanding
import TopologyByExample.Theorems.AttractingOrbits

/-!
# Julia sets of quadratics with an attracting cycle

The attracting cycle captures the critical point. The whole closure of
the critical orbit then lies inside the filled Julia set. Branches of
all inverse iterates on fixed-radius discs and expansion follow.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set MLC MLC.FinOrb MLC.Quad MLC.SatRoot

namespace TopologyByExample

variable {c : ℂ}

/-- If there is an attracting cycle, even the accumulation points
of the critical orbit lie in the interior of the filled set. -/
theorem quadraticCriticalClosure_subset_interior (hc : c ∈ quadraticAttractors) :
    quadraticCriticalClosure c ⊆ interior (filledJuliaSet c) := by
  obtain ⟨p, z, m, h, hm⟩ := mem_quadraticAttractors_iff.mp hc
  have : NeZero p := ⟨h.pos.ne'⟩
  obtain ⟨B, _, hB, _⟩ := cycle_of_isCycle h
  have hd : ‖B.mult‖ < 1 := by rwa [hB]
  obtain ⟨j, hj⟩ := attracts B hd
  exact closure_range_iterate_subset_interior_of_attracting
    (continuous_quadraticMap c) (isOpenMap_quadraticMap c) h.pos (B.iterate_period 0)
    (B.hasDerivAt_return 0) hd (j := j) hj

/-- The critical point belongs to the interior of the filled set. -/
theorem zero_mem_interior_filledJuliaSet (hc : c ∈ quadraticAttractors) :
    0 ∈ interior (filledJuliaSet c) :=
  quadraticCriticalClosure_subset_interior hc (zero_mem_quadraticCriticalClosure c)

/-- In the presence of an attracting cycle the Julia set is expanding. -/
theorem isExpandingQuadratic_of_attracting (hc : c ∈ quadraticAttractors) :
    IsExpandingQuadratic c := by
  apply isExpandingQuadratic_of_disjoint
  exact disjoint_left.mpr fun _ hz h ↦ hz.2 (quadraticCriticalClosure_subset_interior hc h)

/-- Local connectedness of the Julia set for every parameter admitting
an attracting cycle, of any period. -/
theorem locallyConnectedSpace_juliaSet_of_attracting (hc : c ∈ quadraticAttractors) :
    LocallyConnectedSpace (juliaSet c) :=
  (isExpandingQuadratic_of_attracting hc).locallyConnectedSpace_juliaSet
    (quadraticAttractors_subset_mandelbrotSet hc)

/-- Local connectedness of the filled Julia set for every parameter
admitting an attracting cycle, of any period. -/
theorem locallyConnectedSpace_filledJuliaSet_of_attracting (hc : c ∈ quadraticAttractors) :
    LocallyConnectedSpace (filledJuliaSet c) :=
  (isExpandingQuadratic_of_attracting hc).locallyConnectedSpace_filledJuliaSet
    (quadraticAttractors_subset_mandelbrotSet hc)

end TopologyByExample

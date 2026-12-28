/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMain
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLocalTopology
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Three topological tests for the main cardioid

On the attracting locus one can read off the main cardioid from
local contractibility of the Julia set, from its being a Jordan
curve or from the connectedness of the interior of the filled set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- On the attracting locus, the quadratic Julia set is a Jordan
curve exactly over the main cardioid. -/
theorem isJordanCurve_juliaSet_iff_mainCardioid (hc : c ∈ quadraticAttractors) :
    IsJordanCurve (juliaSet c) ↔ c ∈ mainCardioidMap '' ball 0 1 := by
  have := locallyConnectedSpace_filledJuliaSet_of_attracting hc
  exact (isJordanCurve_juliaSet_iff ⟨_, zero_mem_interior_filledJuliaSet hc⟩).trans
    (isPreconnected_interior_filledJuliaSet_iff_mainCardioid hc)

/-- Local contractibility of the Julia set also detects the main
cardioid among all parameters with an attracting cycle. -/
theorem localContractible_juliaSet_iff_mainCardioid (hc : c ∈ quadraticAttractors) :
    LocalHomotopy.LocalContractible (juliaSet c) ↔ c ∈ mainCardioidMap '' ball 0 1 := by
  rw [localContractible_juliaSet_iff,
    and_iff_right (locallyConnectedSpace_filledJuliaSet_of_attracting hc)]
  exact isPreconnected_interior_filledJuliaSet_iff_mainCardioid hc

/-- For any locally connected quadratic filled set the corresponding
Julia set is semilocally simply connected precisely when the interior
has at most one component. -/
theorem semiSimple_juliaSet_iff [LocallyConnectedSpace (filledJuliaSet c)] :
    LocalHomotopy.SemiSimple (juliaSet c) ↔ IsPreconnected (interior (filledJuliaSet c)) := by
  have := isPreconnected_iff_preconnectedSpace.mp
    (isConnected_compl_filledJuliaSet c).isPreconnected
  exact (semiSimple_frontier_iff_finite_connectedComponents_interior
    (isCompact_filledJuliaSet c)).trans (finite_connectedComponents_interior_filledJuliaSet_iff c)

/-- Semilocal simple connectivity provides the same test on the attracting locus. -/
theorem semiSimple_juliaSet_iff_mainCardioid (hc : c ∈ quadraticAttractors) :
    LocalHomotopy.SemiSimple (juliaSet c) ↔ c ∈ mainCardioidMap '' ball 0 1 := by
  have := locallyConnectedSpace_filledJuliaSet_of_attracting hc
  exact semiSimple_juliaSet_iff.trans
    (isPreconnected_interior_filledJuliaSet_iff_mainCardioid hc)

end TopologyByExample

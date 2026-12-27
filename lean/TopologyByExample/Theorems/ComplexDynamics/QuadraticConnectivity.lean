/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractCriteria
import TopologyByExample.Theorems.PlaneTopology.FrontierTorhorst
import TopologyByExample.Theorems.Connectedness

/-!
# Local connectivity and the connectedness locus

The Julia set and filled Julia set are locally connected for exactly the
same parameters. In that case the parameter belongs to the Mandelbrot set
and the filled Julia set is even locally contractible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {c : ℂ}

/-- Escaping parameters have Julia sets which fail local connectedness. -/
theorem not_locallyConnectedSpace_juliaSet_of_notMem (hc : c ∉ mandelbrotSet) :
    ¬LocallyConnectedSpace (juliaSet c) := by
  intro h
  obtain ⟨e⟩ := homeomorph_cantor_of_notMem hc
  have := e.symm.isOpenEmbedding.locallyConnectedSpace
  have := discreteTopology_of_locallyConnectedSpace (X := ℕ → Bool)
  have := finite_of_compact_of_discrete (X := ℕ → Bool)
  apply Infinite.not_finite (α := ℕ)
  apply Finite.of_injective (fun n k : ℕ ↦ decide (n = k))
  intro m n he
  simpa using congrFun he n

/-- Local connectedness of the Julia set implies membership in the
connectedness locus. -/
theorem mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet
    [LocallyConnectedSpace (juliaSet c)] : c ∈ mandelbrotSet := by
  by_contra hc
  exact not_locallyConnectedSpace_juliaSet_of_notMem hc inferInstance

/-- The two notions of local connectedness always agree. -/
theorem locallyConnectedSpace_filledJuliaSet_iff_juliaSet (c : ℂ) :
    LocallyConnectedSpace (filledJuliaSet c) ↔ LocallyConnectedSpace (juliaSet c) := by
  by_cases hc : c ∈ mandelbrotSet
  · exact locallyConnectedSpace_iff_frontier_of_isPreconnected_compl
      (isCompact_filledJuliaSet c) (isConnected_filledJuliaSet_of_mem hc).isPreconnected
      (isConnected_compl_filledJuliaSet c).isPreconnected
  · rw [juliaSet_eq_filledJuliaSet_of_notMem hc]

/-- A filled Julia set is locally contractible if and only if the
Julia set is locally connected. -/
theorem localContractible_filledJuliaSet_iff (c : ℂ) :
    LocalHomotopy.LocalContractible (filledJuliaSet c) ↔ LocallyConnectedSpace (juliaSet c) := by
  have := isPreconnected_iff_preconnectedSpace.mp
    (isConnected_compl_filledJuliaSet c).isPreconnected
  rw [localContractible_iff_locallyConnectedSpace_finite_compl (isCompact_filledJuliaSet c),
    and_iff_left (inferInstance : Finite (ConnectedComponents ↥((filledJuliaSet c)ᶜ))),
    locallyConnectedSpace_filledJuliaSet_iff_juliaSet]

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDomains
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractBoundary
public import TopologyByExample.Theorems.PlaneTopology.JordanFrontier
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.PlaneTopology.JordanComponents
import TopologyByExample.Theorems.OmittedDiscs

/-!
# Internal and boundary topology of quadratic filled Julia sets

Finiteness of the interior components is equivalent to having at
most one. This gives an intrinsic test for local contractibility
of the boundary. When the interior is nonempty its density also
detects exactly when the boundary is a Jordan curve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- A quadratic filled Julia set with nonempty interior is regular closed. -/
theorem closure_interior_filledJuliaSet (hn : (interior (filledJuliaSet c)).Nonempty) :
    closure (interior (filledJuliaSet c)) = filledJuliaSet c :=
  closure_interior_boundedOrbitSet (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isClosed hn

/-- A quadratic cannot have a finite number greater than one of bounded
Fatou components. This includes the case of empty interior. -/
theorem finite_connectedComponents_interior_filledJuliaSet_iff (c : ℂ) :
    Finite (ConnectedComponents (interior (filledJuliaSet c))) ↔
      IsPreconnected (interior (filledJuliaSet c)) := by
  constructor
  · intro h
    exact isPreconnected_interior_filledJuliaSet_of_finite
  · intro h
    have := isPreconnected_iff_preconnectedSpace.mp h
    infer_instance

/-- A test for local contractibility of a Julia set which does not
presuppose connectedness. -/
theorem localContractible_juliaSet_iff (c : ℂ) :
    LocalHomotopy.LocalContractible (juliaSet c) ↔
      LocallyConnectedSpace (filledJuliaSet c) ∧ IsPreconnected (interior (filledJuliaSet c)) := by
  have := isPreconnected_iff_preconnectedSpace.mp
    (isConnected_compl_filledJuliaSet c).isPreconnected
  rw [juliaSet, localContractible_frontier_iff (isCompact_filledJuliaSet c),
    localContractible_iff_locallyConnectedSpace_finite_compl (isCompact_filledJuliaSet c),
    and_iff_left (inferInstance : Finite (ConnectedComponents ↥((filledJuliaSet c)ᶜ))),
    finite_connectedComponents_interior_filledJuliaSet_iff]

/-- The same test for the relative notion of local contractibility. -/
theorem locallyContractibleSpace_juliaSet_iff (c : ℂ) :
    LocallyContractibleSpace (juliaSet c) ↔
      LocallyConnectedSpace (filledJuliaSet c) ∧ IsPreconnected (interior (filledJuliaSet c)) :=
  (localContractible_iff_locallyContractibleSpace (isCompact_juliaSet c)).symm.trans
    (localContractible_juliaSet_iff c)

/-- For a locally connected filled set with interior, having one
interior component is equivalent to having Jordan boundary. -/
theorem isJordanCurve_juliaSet_iff [LocallyConnectedSpace (filledJuliaSet c)]
    (hn : (interior (filledJuliaSet c)).Nonempty) :
    IsJordanCurve (juliaSet c) ↔ IsPreconnected (interior (filledJuliaSet c)) := by
  refine ⟨fun h ↦ (connected_interior_of_isJordanCurve
    (isCompact_filledJuliaSet c) hn h).1.isPreconnected, fun h ↦ ?_⟩
  have he := closure_interior_filledJuliaSet hn
  have hk : IsPreconnected (filledJuliaSet c) := he ▸ h.closure
  exact isJordanCurve_frontier_of_frontier_subset_closure (isCompact_filledJuliaSet c) hk
    (isConnected_compl_filledJuliaSet c).isPreconnected (nontrivial_filledJuliaSet c) h
    Subset.rfl ((isCompact_filledJuliaSet c).isClosed.frontier_subset.trans he.ge)

end TopologyByExample

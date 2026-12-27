/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractDomains
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Infinitely many interior components obstruct local contractibility

If a bounded subset of the plane has infinitely many interior
components, its boundary has no basis of contractible open sets. On a
locally path connected boundary even semilocal simple connectivity is
impossible. In particular there is a point at which arbitrarily small
based loops remain essential in the whole boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set Topology

namespace TopologyByExample

variable {K : Set ℂ}

/-- Finiteness of interior components follows from local connectedness
and the existence of common argument neighbourhoods on the boundary. -/
theorem finite_connectedComponents_interior_of_hasLocalArguments
    (hb : IsBounded K) [LocallyConnectedSpace (frontier K)]
    (h : HasLocalArguments (frontier K)) : Finite (ConnectedComponents (interior K)) :=
  h.finite_connectedComponents_of_open
    (isCompact_of_isClosed_isBounded isClosed_frontier
      (hb.closure.subset frontier_subset_closure))
    isOpen_interior (hb.subset interior_subset) (fun _ hx hf ↦ hf.2 hx) frontier_interior_subset

/-- Infinitely many interior components preclude semilocal simple
connectivity of a locally path connected boundary. -/
theorem not_semiSimple_frontier_of_infinite_connectedComponents_interior
    (hb : IsBounded K) [Infinite (ConnectedComponents (interior K))]
    [LocallyPathConnectedSpace (frontier K)] : ¬ LocalHomotopy.SemiSimple (frontier K) :=
  fun h ↦ @not_finite _ _ (finite_connectedComponents_interior_of_hasLocalArguments hb
    (hasLocalArguments_of_semiSimple h))

/-- Infinitely many interior components preclude semilocal
contractibility of a locally connected boundary. -/
theorem not_semiContractible_frontier_of_infinite_connectedComponents_interior
    (hb : IsBounded K) [Infinite (ConnectedComponents (interior K))]
    [LocallyConnectedSpace (frontier K)] : ¬ LocalHomotopy.SemiContractible (frontier K) :=
  fun h ↦ @not_finite _ _ (finite_connectedComponents_interior_of_hasLocalArguments hb
    (hasLocalArguments_of_semiContractible h))

/-- The boundary of a bounded set with infinitely many interior
components has no basis of contractible open neighbourhoods. -/
theorem not_localContractible_frontier_of_infinite_connectedComponents_interior
    (hb : IsBounded K) [Infinite (ConnectedComponents (interior K))] :
    ¬ LocalHomotopy.LocalContractible (frontier K) := by
  intro h
  have hs := LocalHomotopy.one_of_simple (LocalHomotopy.simple_of_local h)
  have := LocalHomotopy.local_of_one hs
  exact not_semiSimple_frontier_of_infinite_connectedComponents_interior hb
    (LocalHomotopy.semiSimple_of_one hs)

end TopologyByExample

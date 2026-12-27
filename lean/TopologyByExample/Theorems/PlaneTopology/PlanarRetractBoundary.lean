/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractComponents
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractCriteria
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# When is the boundary locally contractible?

For any compact subset of the plane, its boundary is locally
contractible if and only if the set itself is locally contractible and
the interior has finitely many components. The interior components are
exactly the additional complementary domains that appear when one
passes to the boundary.

Neither the original set nor its complement has to be connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {K : Set ℂ}

/-- Boundary local contractibility, in terms of a basis of open
contractible sets. -/
theorem localContractible_frontier_iff (hk : IsCompact K) :
    LocalHomotopy.LocalContractible (frontier K) ↔
      LocalHomotopy.LocalContractible K ∧ Finite (ConnectedComponents (interior K)) := by
  have hf := hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset
  rw [localContractible_iff_locallyConnectedSpace_finite_compl hf,
    localContractible_iff_locallyConnectedSpace_finite_compl hk,
    finite_connectedComponents_compl_frontier_iff hk.isClosed]
  constructor
  · rintro ⟨_, ho, hi⟩
    exact ⟨⟨locallyConnectedSpace_of_frontier hk.isClosed, ho⟩, hi⟩
  · rintro ⟨⟨_, ho⟩, hi⟩
    exact ⟨locallyConnectedSpace_frontier_of_finite_complementary_domains hk.isClosed
      hf.isBounded ((finite_image_connectedComponentIn_iff _).mpr ho), ho, hi⟩

/-- Boundary local contractibility, in terms of the nullhomotopy of
inclusions into larger neighbourhoods. -/
theorem locallyContractibleSpace_frontier_iff (hk : IsCompact K) :
    LocallyContractibleSpace (frontier K) ↔
      LocallyContractibleSpace K ∧ Finite (ConnectedComponents (interior K)) := by
  have hf := hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset
  rw [← localContractible_iff_locallyContractibleSpace hf,
    ← localContractible_iff_locallyContractibleSpace hk, localContractible_frontier_iff hk]

/-- If the compactum is locally connected and has finitely many
complementary components, semilocal simple connectivity of the boundary
is equivalent to finiteness of the interior components. -/
theorem semiSimple_frontier_iff_finite_connectedComponents_interior
    (hk : IsCompact K) [LocallyConnectedSpace K] [Finite (ConnectedComponents ↥(Kᶜ))] :
    LocalHomotopy.SemiSimple (frontier K) ↔ Finite (ConnectedComponents (interior K)) := by
  have hf := hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset
  have := locallyConnectedSpace_frontier_of_finite_complementary_domains hk.isClosed
    hf.isBounded ((finite_image_connectedComponentIn_iff _).mpr inferInstance)
  rw [semiSimple_iff_finite_connectedComponents_compl hf,
    finite_connectedComponents_compl_frontier_iff hk.isClosed]
  exact and_iff_right inferInstance

end TopologyByExample

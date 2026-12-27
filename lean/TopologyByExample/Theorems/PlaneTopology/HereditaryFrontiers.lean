/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FinitelySuslinianFrontiers
public import TopologyByExample.Theorems.FinitelySuslinianHereditary
import TopologyByExample.Theorems.PlaneTopology.FrontierTorhorst
import TopologyByExample.Theorems.PlaneTopology.FrontierCover

/-!
# Local connectedness of every connected part of the boundary

For a nonseparating plane continuum, local connectedness of the
continuum is equivalent both to finite Suslinianity of its boundary
and to local connectedness of every connected subset of the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {K : Set ℂ}

/-- For a full continuum, finite Suslinianity of the frontier
characterises local connectedness of the whole continuum. -/
theorem isFinitelySuslinian_frontier_iff (hk : IsCompact K) (hc : IsPreconnected K)
    (hu : IsPreconnected Kᶜ) : IsFinitelySuslinian (frontier K) ↔ LocallyConnectedSpace K := by
  refine ⟨fun h ↦ ?_, fun _ ↦ isFinitelySuslinian_frontier hk hc hu⟩
  exact (locallyConnectedSpace_iff_frontier_of_isPreconnected_compl hk hc hu).mpr
    (h.locallyConnectedSpace
      (hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset)
      (isPreconnected_frontier_of_isPreconnected_compl hk hc hu))

/-- A full planar continuum is locally connected precisely when every
connected subset of its frontier is locally connected. -/
theorem hereditarilyLocallyConnected_frontier_iff (hk : IsCompact K) (hc : IsPreconnected K)
    (hu : IsPreconnected Kᶜ) :
    (∀ A ⊆ frontier K, IsPreconnected A → LocallyConnectedSpace A) ↔
      LocallyConnectedSpace K := by
  refine ⟨fun h ↦ ?_, fun hl A ha hp ↦ ?_⟩
  · exact (locallyConnectedSpace_iff_frontier_of_isPreconnected_compl hk hc hu).mpr
      (h _ Subset.rfl (isPreconnected_frontier_of_isPreconnected_compl hk hc hu))
  · exact (isFinitelySuslinian_frontier hk hc hu).locallyConnectedSpace_of_subset
      (hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset) ha hp

/-- All subcontinua of the frontier of a locally connected full plane
continuum are decomposable or degenerate. -/
theorem hereditarilyDecomposableSpace_frontier (hk : IsCompact K) (hc : IsPreconnected K)
    (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K] :
    HereditarilyDecomposableSpace (frontier K) :=
  (isFinitelySuslinian_frontier hk hc hu).hereditarilyDecomposableSpace

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.PathToArc

/-!
# Arcs in locally connected completely metrisable spaces

Local connectedness gives small paths by completeness, and erasing
loops gives arcs. The same argument works in every connected open
set, including open sets which are not complete for the given metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
  [LocallyConnectedSpace X]

/-- Locally connected completely metrisable spaces are locally arc connected. -/
theorem locallyArcConnectedSpace_of_completelyMetrizable_locallyConnected :
    LocallyArcConnectedSpace X := by
  have := locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected (Y := X)
  exact locallyArcConnectedSpace_iff_locallyInjectivelyPathConnectedSpace.mpr
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- Global connectedness then gives an arc between any two distinct points. -/
theorem arcConnectedSpace_of_completelyMetrizable_locallyConnected [PreconnectedSpace X] :
    ArcConnectedSpace X := by
  have := locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected (Y := X)
  have : PathPreconnectedSpace X := pathPreconnectedSpace_of_locallyPathConnectedSpace
  exact arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- Arcs can be chosen within any given open connected neighbourhood. -/
theorem arcConnectedSpace_of_isOpen_isConnected {U : Set X} (hu : IsOpen U)
    (hc : IsConnected U) : ArcConnectedSpace U := by
  have := locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected (Y := X)
  have := isPathConnected_iff_pathConnectedSpace.mp (hu.isConnected_iff_isPathConnected.mp hc)
  exact arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected

end TopologyByExample

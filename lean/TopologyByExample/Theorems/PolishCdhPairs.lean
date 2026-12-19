/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhPairs
import TopologyByExample.Theorems.PolishCutLine
import TopologyByExample.Theorems.CdhQuasicomponents
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.TinyBundle039

/-!
# Ordered pairs in Polish countable dense homogeneous spaces

Homogeneous CDH spaces either have clopen nontrivial components, where we can
use strong 2-homogeneity, or are totally separated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [SeparableSpace X]

/-- Every homogeneous Polish CDH space is bihomogeneous. -/
public theorem homogeneous_polish_cdh_bihomogeneous [HomogeneousSpace X]
    [CountableDenseHomogeneousSpace X] : BihomogeneousSpace X := by
  by_cases ht : TotallyDisconnectedSpace X
  · have : TotallySeparatedSpace X := CdhStabilizer.totallySeparatedSpace
    have : StronglyTwoHomogeneousSpace X := stronglyTwoHomogeneous_of_totallySeparated
    exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  let _ := upgradeIsCompletelyMetrizable X
  have ho := homogeneous_cdh_components_open ht
  apply bihomogeneous_of_open_components ho
  intro x
  have := cdh_component_of_open ho x
  have : IsCompletelyMetrizableSpace (connectedComponent x) :=
    isClosed_connectedComponent.isCompletelyMetrizableSpace
  have : PreconnectedSpace (connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have : StronglyTwoHomogeneousSpace (connectedComponent x) :=
    connected_polish_cdh_stronglyTwoHomogeneous
  exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

end TopologyByExample.PolishSpaces

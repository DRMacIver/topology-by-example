/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishCutLine
public import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.CdhPairsComponents

/-!
# Swapping points in homogeneous Polish CDH spaces with open components

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

/-- A single nontrivial component forces all components to be open. -/
public theorem homogeneous_cdh_openComponents [SecondCountableTopology X] [HomogeneousSpace X]
    [CountableDenseHomogeneousSpace X] (ht : ¬ TotallyDisconnectedSpace X) :
    LocalHomotopy.OpenComponents X :=
  LocalHomotopy.components_iff.mpr (homogeneous_cdh_components_open ht)

/-- With open components the connected Polish CDH theorem gives point swaps everywhere. -/
public theorem homogeneous_polish_cdh_bihomogeneous_of_openComponents
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [HomogeneousSpace X]
    (ho : LocalHomotopy.OpenComponents X) [CountableDenseHomogeneousSpace X] :
    BihomogeneousSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  have hopen := LocalHomotopy.components_iff.mp ho
  apply bihomogeneous_of_open_components hopen
  intro x
  have hc : IsClopen (connectedComponent x) := ⟨isClosed_connectedComponent, hopen x⟩
  have := cdh_component_of_open hopen x
  have := hc.isClosed.isCompletelyMetrizableSpace
  have : PreconnectedSpace (connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have : StronglyTwoHomogeneousSpace (connectedComponent x) :=
    connected_polish_cdh_stronglyTwoHomogeneous
  exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

end TopologyByExample.PolishSpaces

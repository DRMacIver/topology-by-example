/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhPairs
import TopologyByExample.Theorems.CdhCutOrder
import TopologyByExample.Theorems.CdhQuasicomponents
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.TinyBundle039

/-!
# Ordered pairs in Polish countable dense homogeneous spaces

The cut-point case reduces to the real line. The no-cut-point case follows from
transitivity of the stabiliser on a connected puncture. For homogeneous spaces one can
also exchange points in different components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [SeparableSpace X]

/-- Every connected Polish CDH space is strongly 2-homogeneous. -/
public theorem connected_polish_cdh_stronglyTwoHomogeneous [PreconnectedSpace X]
    [CountableDenseHomogeneousSpace X] : StronglyTwoHomogeneousSpace X := by
  by_cases h : CutPointSpace X
  · have : HasCutPoint X := CutPointSpace.hasCutPoint
    obtain ⟨e⟩ := cdh_cutPoint_real (X := X)
    exact (Homeomorph.stronglyTwoHomogeneousSpace_iff e).mpr HomeoGroups.real_stronglyTwoHomogeneous
  exact connected_separable_cdh_stronglyTwoHomogeneous h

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

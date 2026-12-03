/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldNormal
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# The connectedness and separation profile of a controlled Good surface

An actual coherent family of plane stages with the specified surface controls
has six direct properties which determine all twenty-eight connectedness,
separation, and covering properties in the study. This module collects those
consequences. The existence of the stage family and its surface controls remains
an explicit hypothesis; no surface construction is asserted here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.SurfaceControl

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable {D : StageData} {P : OriginProfile G S} (H : SurfaceControl D P)

include H

/-- Six properties of an actual controlled surface suffice for its connectedness,
separation, and covering profile. -/
theorem study_facts :
    T2Space D.Space ∧ NormalSpace D.Space ∧ ¬CompletelyNormalSpace D.Space ∧
    ArcConnectedSpace D.Space ∧ LocallyArcConnectedSpace D.Space ∧
    ¬CountablyMetacompactSpace D.Space :=
  ⟨inferInstance, H.normalSpace, H.toOriginStageData.not_completelyNormalSpace,
    inferInstance, inferInstance, H.toOriginStageData.not_countablyMetacompactSpace⟩

/-- The complete twenty-eight-property profile of an actual controlled surface,
in the order of the connectedness, separation, and covering study. -/
theorem study_profile :
    T0Space D.Space ∧ T1Space D.Space ∧ T2Space D.Space ∧ T25Space D.Space ∧
    FunctionallyHausdorffSpace D.Space ∧ RegularSpace D.Space ∧
    CompletelyRegularSpace D.Space ∧ NormalSpace D.Space ∧
    ¬CompletelyNormalSpace D.Space ∧ ¬PerfectlyNormalSpace D.Space ∧
    PreconnectedSpace D.Space ∧ PathPreconnectedSpace D.Space ∧
    ArcConnectedSpace D.Space ∧ LocallyConnectedSpace D.Space ∧
    LocallyPathConnectedSpace D.Space ∧ LocallyArcConnectedSpace D.Space ∧
    ¬BiconnectedSpace D.Space ∧ ¬HasDispersionPoint D.Space ∧
    ¬StronglyConnectedSpace D.Space ∧ ¬TotallyPathDisconnectedSpace D.Space ∧
    ¬TotallyDisconnectedSpace D.Space ∧ ¬TotallySeparatedSpace D.Space ∧
    ¬ZeroDimensionalSpace D.Space ∧ ¬ScatteredSpace D.Space ∧
    ¬DiscreteTopology D.Space ∧ ¬MetrizableSpace D.Space ∧
    ¬IsCompletelyMetrizableSpace D.Space ∧ ¬CountablyMetacompactSpace D.Space := by
  let : NormalSpace D.Space := H.normalSpace
  have hcn := H.toOriginStageData.not_completelyNormalSpace
  have hnsub : ¬Subsingleton D.Space := by
    intro h
    exact hcn inferInstance
  have hbi : ¬BiconnectedSpace D.Space := by
    intro h
    exact hnsub BiconnectedSpace.subsingleton_of_arcConnectedSpace
  have hdisp : ¬HasDispersionPoint D.Space := by
    intro h
    exact hbi inferInstance
  have hstrong : ¬StronglyConnectedSpace D.Space := by
    intro h
    exact hnsub subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
  have htpath : ¬TotallyPathDisconnectedSpace D.Space := by
    intro h
    exact hnsub TotallyPathDisconnectedSpace.subsingleton
  have htot : ¬TotallyDisconnectedSpace D.Space := by
    intro h
    exact htpath inferInstance
  have hsep : ¬TotallySeparatedSpace D.Space := by
    intro h
    exact htot inferInstance
  have hzero : ¬ZeroDimensionalSpace D.Space := by
    intro h
    let : IndiscreteTopology D.Space := indiscreteTopology_of_preconnectedSpace
    exact hnsub subsingleton_of_preirreducibleSpace_of_t2Space
  have hscattered : ¬ScatteredSpace D.Space := by
    intro h
    exact hnsub subsingleton_of_arcConnectedSpace_of_scatteredSpace
  have hdiscrete : ¬DiscreteTopology D.Space := by
    intro h
    exact hcn inferInstance
  have hperfect : ¬PerfectlyNormalSpace D.Space := by
    intro h
    exact hcn inferInstance
  have hmetric : ¬MetrizableSpace D.Space := by
    intro h
    exact hperfect inferInstance
  have hcomplete : ¬IsCompletelyMetrizableSpace D.Space := by
    intro h
    exact hmetric inferInstance
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, hcn, hperfect, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    hbi, hdisp, hstrong, htpath, htot, hsep, hzero, hscattered, hdiscrete, hmetric,
    hcomplete, H.toOriginStageData.not_countablyMetacompactSpace⟩

end TopologyByExample.GoodManifold.SurfaceControl

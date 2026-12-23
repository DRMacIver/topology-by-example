/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PorcupineExamples
public import TopologyByExample.Spaces.SparseTwin012
public import TopologyByExample.Spaces.UltrafilterChain
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Completely normal spaces built from two pieces

A topological sum combines a space that is not σ-compact with one that is not sequentially
compact. A wedge combines a Polish space that is not σ-compact with a σ-compact space that is not
separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.CompletelyNormalUnions

/-- TBE-OP-11662: some completely normal countably compact space is neither σ-compact nor
sequentially compact. The example is constructed in ZFC, so no model of set theory excludes such
spaces. -/
theorem generalObstructionRowMUA11662 : FrontierMined.GeneralObstructionRowMUA11662 := by
  have := UltrafilterChain.completelyNormalSpace
  have := UltrafilterChain.countablyCompactSpace
  refine ⟨OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace ⊕ UltrafilterChain,
    inferInstance, completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩, fun h ↦ ?_,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ UltrafilterChain.not_seqCompactSpace (seqCompactSpace_sum_iff.1 h).2⟩
  have : SigmaCompactSpace OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    (sigmaCompactSpace_sum_iff.1 h).1
  have : CompactSpace OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    LindelofSpace.compactSpace
  exact OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc inferInstance

/-- The sequence porcupine over the real line fails the countable chain condition, so it is not
separable. -/
theorem not_separableSpace_porcupine : ¬ SeparableSpace Porcupine.Sequences := fun _ ↦
  Porcupine.not_ccc (countableChainCondition_of_separableSpace (X := Porcupine.Sequences))

/-- TBE-OP-11722: some regular, completely normal, path connected, first countable Lindelöf space
is neither separable nor σ-compact. The example is constructed in ZFC, so no model of set theory
excludes such spaces. -/
theorem generalObstructionRowMUA11722 : FrontierMined.GeneralObstructionRowMUA11722 := by
  have := Porcupine.firstSequences
  have := Porcupine.sigmaSequences
  have : HasClosedPoint IrrationalCoordinatePlane := hasClosedPoint_of_t1Space
  have : HasClosedPoint Porcupine.Sequences := hasClosedPoint_of_t1Space
  have : PathPreconnectedSpace Porcupine.Sequences :=
    pathPreconnectedSpace_of_locallyPathConnectedSpace
  exact ⟨ClosedPointWedge IrrationalCoordinatePlane Porcupine.Sequences, inferInstance,
    ClosedPointWedge.regularSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.completelyNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.firstCountableTopology_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_separableSpace_porcupine (ClosedPointWedge.separableSpace_iff.1 h).2,
    ClosedPointWedge.lindelofSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ IrrationalCoordinatePlane.not_sigmaCompactSpace
      (ClosedPointWedge.sigmaCompactSpace_iff.1 h).1⟩

end TopologyByExample.OpenProblems.Solutions.CompletelyNormalUnions

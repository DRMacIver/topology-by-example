/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5233: regular, completely normal, locally path connected, not 1st cnt, not Lindelöf, WLC

We prove the row using `LongRay ⊕ CompactUncountableStar`. Both summands are regular, completely
normal, locally arc connected (hence locally path connected), and weakly locally compact;
`LongRay` is not Lindelöf and `CompactUncountableStar` is not first countable. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5233

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5233 holds: `LongRay ⊕ CompactUncountableStar` is completely normal, not first
countable, not Lindelöf, locally path connected, regular, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x105RegularAndCompletelyNormalAndLocallyPathConnectHCEED2C := by
  have : LocallyInjectivelyPathConnectedSpace LongRay
      := LongRay.locallyInjectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace CompactUncountableStar :=
    CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  have : CompletelyNormalSpace CompactUncountableStar :=
    CompactUncountableStar.completelyNormalSpace
  refine ⟨LongRay ⊕ CompactUncountableStar, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    fun h ↦ by
      have : LindelofSpace LongRay := (lindelofSpace_sum_iff.1 h).1
      have : ParacompactSpace LongRay := paracompactSpace_of_regularSpace_of_lindelofSpace
      exact LongRay.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    regularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    weaklyLocallyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5233

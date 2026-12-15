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
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5196: completely regular, locally path connected, not 1st countable, not Lindelöf, seq comp

We prove the row using `LongRay ⊕ CompactUncountableStar`. Both summands are completely regular,
locally arc connected (hence locally path connected), and sequentially compact; `LongRay` is
countably compact and not compact (hence not Lindelöf), and `CompactUncountableStar` is not first
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5196

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5196 holds: `LongRay ⊕ CompactUncountableStar` is completely regular, not first
countable, not Lindelöf, locally path connected, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x059CompletelyRegularAndLocallyPathConnectedAndNotFH5E38E1 := by
  have : LocallyInjectivelyPathConnectedSpace LongRay
      := LongRay.locallyInjectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace CompactUncountableStar :=
    CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have : CompactSpace CompactUncountableStar := CompactUncountableStar.compactSpace
  have : T2Space CompactUncountableStar := CompactUncountableStar.t2Space
  have : EberleinCompactSpace CompactUncountableStar :=
    CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar := CompactHausdorff.corsonCompact_frechetUrysohn
  have hseqStar : SeqCompactSpace CompactUncountableStar :=
    CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace
  refine ⟨LongRay ⊕ CompactUncountableStar, inferInstance,
    completelyRegularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    fun h ↦ by
      have : LindelofSpace LongRay := (lindelofSpace_sum_iff.1 h).1
      have : ParacompactSpace LongRay := paracompactSpace_of_regularSpace_of_lindelofSpace
      exact LongRay.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, hseqStar⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5196

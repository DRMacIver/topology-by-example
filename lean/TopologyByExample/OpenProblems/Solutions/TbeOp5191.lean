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
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5191: regular, not completely normal, locally path connected, not 1st cnt, seq compact

We prove the row using `Helly.Space ⊕ CompactUncountableStar`. Both summands are regular, locally
arc connected (hence locally path connected), and sequentially compact (`Helly.Space` is compact
first countable; `CompactUncountableStar` is Eberlein compact, hence Fréchet–Urysohn, hence
sequentially compact); `Helly.Space` is not completely normal and `CompactUncountableStar` is not
first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5191

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5191 holds: `Helly.Space ⊕ CompactUncountableStar` is not completely normal, not first
countable, locally path connected, regular, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x053RegularAndNotCompletelyNormalAndLocallyPathConnHBD5457 := by
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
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
  refine ⟨Helly.Space ⊕ CompactUncountableStar, inferInstance,
    fun h ↦ Helly.not_completelyNormalSpace (completelyNormalSpace_sum_iff.1 h).1,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    regularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, hseqStar⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5191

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
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5224: regular, not connected, locally path connected, not first countable, seq compact

We prove the row using `PUnit ⊕ CompactUncountableStar`. Both summands are regular, locally path
connected, and sequentially compact; the disjoint sum is disconnected, and `CompactUncountableStar`
is not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5224

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5224 holds: `PUnit ⊕ CompactUncountableStar` is not connected, not first countable,
locally path connected, regular, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x095RegularAndNotConnectedAndLocallyPathConnectedAnH858FDA := by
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
  refine ⟨PUnit ⊕ CompactUncountableStar, inferInstance,
    not_preconnectedSpace_sum,
    fun h ↦ CompactHausdorff.compactUncountableStar_not_firstCountable
      (firstCountableTopology_sum_iff.1 h).2,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    regularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, hseqStar⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5224

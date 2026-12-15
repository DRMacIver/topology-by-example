/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.LongOrderArcs

/-!
# TBE-OP-5296: a non-compact, non-first-countable, LPC, regular, sequentially compact space

We prove the row using `LongRay ⊕ CompactUncountableStar`. Both summands are regular, locally path
connected, and sequentially compact (`CompactUncountableStar` is Eberlein compact, hence
sequentially compact); `LongRay` is not compact and `CompactUncountableStar` is not first
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5296

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5296 holds: `LongRay ⊕ CompactUncountableStar` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x175RegularAndLocallyPathConnectedAndNotFirstCountaHD6C27A := by
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have := LongRay.not_compactSpace
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar :=
    CompactHausdorff.corsonCompact_frechetUrysohn
  have : RadialSpace CompactUncountableStar := CompactHausdorff.frechetUrysohn_radial
  have : SeqCompactSpace CompactUncountableStar := CompactHausdorff.radial_compact_t2_seqCompact
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  refine ⟨LongRay ⊕ CompactUncountableStar, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5296

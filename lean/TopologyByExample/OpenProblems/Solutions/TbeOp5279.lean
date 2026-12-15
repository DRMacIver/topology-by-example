/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.LongOrderArcs

/-!
# TBE-OP-5279: a non-T₅, non-1st-ctbl, non-Lindelöf, LC, path-conn, reg, seq-compact, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay Helly.Space)
CompactUncountableStar`. All three summands are regular, path connected, locally connected,
sequentially compact, and weakly locally compact; `LongRay` is not Lindelöf, `Helly.Space` is not
completely normal, and `CompactUncountableStar` is not first countable. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5279

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5279 holds: the wedge of `LongRay`, `Helly.Space`, and `CompactUncountableStar`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x157RegularAndNotCompletelyNormalAndPathConnectedAnHF54334 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have := Helly.locallyInjectivelyPathConnectedSpace
  have := Helly.not_completelyNormalSpace
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_eberleinCompact
  have : CorsonCompactSpace CompactUncountableStar := CompactHausdorff.eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace CompactUncountableStar :=
    CompactHausdorff.corsonCompact_frechetUrysohn
  have : RadialSpace CompactUncountableStar := CompactHausdorff.frechetUrysohn_radial
  have : SeqCompactSpace CompactUncountableStar := CompactHausdorff.radial_compact_t2_seqCompact
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay Helly.Space) CompactUncountableStar,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5279

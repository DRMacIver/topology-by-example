/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffExamples

/-!
# TBE-OP-5262: a T₅, connected, non-1st-ctbl, non-Lindelöf, non-LC, T₁, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay CombSpace)
CompactUncountableStar`. All three summands are `T₁`, completely normal, connected, and weakly
locally compact; `LongRay` is not Lindelöf, `CombSpace` is not locally connected, and
`CompactUncountableStar` is not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5262

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5262 holds: the wedge of `LongRay`, `CombSpace`, and `CompactUncountableStar` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA7x140T1AndCompletelyNormalAndConnectedAndNotLocallyCHE8BB93 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have := CombSpace.injectivelyPathConnectedSpace
  have := CombSpace.metrizableSpace
  have := CombSpace.not_locallyConnectedSpace
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay CombSpace) CompactUncountableStar,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5262

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5276: a non-T₅, conn, non-1st-ctbl, non-Lindelöf, normal, non-PC, non-reg, non-sep space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
(OpenExtension ContinuumCube)`. All three summands are normal and connected; `LongRay` is neither
Lindelöf nor separable, `PseudoArcConstruction.Space` is not path connected, and
`OpenExtension ContinuumCube` is not regular, not completely normal, and not first countable. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5276

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5276 holds: the wedge of `LongRay`, `PseudoArcConstruction.Space`, and
`OpenExtension ContinuumCube` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x154NotRegularAndNormalAndNotCompletelyNormalAndConHAD8189 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace LongRay := fun _ ↦
    LongRay.not_countableChainCondition countableChainCondition_of_separableSpace
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := ContinuumCube.compactSpace
  have := ContinuumCube.not_completelyNormalSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have := OpenExtension.not_regularSpace (X := ContinuumCube)
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
    (OpenExtension ContinuumCube), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5276

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5300: a T₃.₅, non-T₅, PC, LC, non-LPC, non-1st-ctbl, non-σ-cmp, non-CC, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ClosedPointWedge ℝ LongRay)
ContinuumCube) (OnePoint OpenLongRay)`. All four summands are completely regular, path connected,
locally connected, and weakly locally compact; `ℝ` is not countably compact, `LongRay` is not
Lindelöf (hence not σ-compact), `ContinuumCube` is neither completely normal nor first countable,
and `OnePoint OpenLongRay` is not locally path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5300

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5300 holds: the wedge of `ℝ`, `LongRay`, `ContinuumCube`, and `OnePoint OpenLongRay`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x179CompletelyRegularAndNotCompletelyNormalAndPathCH8A822F := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotSigma : ¬SigmaCompactSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.not_completelyNormalSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : HasClosedPoint (OnePoint OpenLongRay) := hasClosedPoint_of_t1Space
  have := LongCircle.pathPreconnectedSpace
  have := LongCircle.locallyConnectedSpace
  have := LongCircle.not_locallyPathConnectedSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge (ClosedPointWedge ℝ LongRay) ContinuumCube)
    (OnePoint OpenLongRay), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5300

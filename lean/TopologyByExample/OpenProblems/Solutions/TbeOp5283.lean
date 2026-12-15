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
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.LongOrderArcs

/-!
# TBE-OP-5283: a reg, normal, non-T₅, path-conn, LC, non-LPC, non-1st-ctbl, non-Lindelöf, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay ContinuumCube)
(OnePoint OpenLongRay)`. All three summands are regular, normal, path connected, locally connected,
and weakly locally compact; `LongRay` is not Lindelöf, `ContinuumCube` is neither completely normal
nor first countable, and `OnePoint OpenLongRay` is not locally path connected. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5283

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5283 holds: the wedge of `LongRay`, `ContinuumCube`, and `OnePoint OpenLongRay`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x161RegularAndNormalAndNotCompletelyNormalAndPathCoH16DA35 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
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
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay ContinuumCube) (OnePoint OpenLongRay),
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5283

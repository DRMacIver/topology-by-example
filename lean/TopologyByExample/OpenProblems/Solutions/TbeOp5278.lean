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
# TBE-OP-5278: a CC, non-Lindelöf, LC, non-LPC, normal, path-conn, non-seq-compact, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay (OnePoint OpenLongRay))
ContinuumCube`. All three summands are normal, path connected, locally connected, countably
compact, and weakly locally compact; `LongRay` is not Lindelöf, `OnePoint OpenLongRay` is not
locally path connected, and `ContinuumCube` is not sequentially compact. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5278

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5278 holds: the wedge of `LongRay`, `OnePoint OpenLongRay`, and `ContinuumCube`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x156NormalAndPathConnectedAndLocallyConnectedAndNotH0A017D := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have := LongRay.locallyInjectivelyPathConnectedSpace
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : HasClosedPoint (OnePoint OpenLongRay) := hasClosedPoint_of_t1Space
  have := LongCircle.pathPreconnectedSpace
  have := LongCircle.locallyConnectedSpace
  have := LongCircle.not_locallyPathConnectedSpace
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.not_seqCompactSpace
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay (OnePoint OpenLongRay)) ContinuumCube,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5278

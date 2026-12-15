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
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5272: a connected, CC, non-Lindelöf, non-LC, normal, non-path-conn, non-seq-compact space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
ContinuumCube`. All three summands are normal, connected, and countably compact; `LongRay` is not
Lindelöf, `PseudoArcConstruction.Space` is neither locally connected nor path connected, and
`ContinuumCube` is not sequentially compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5272

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5272 holds: the wedge of `LongRay`, `PseudoArcConstruction.Space`, and `ContinuumCube`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x150NormalAndConnectedAndNotPathConnectedAndNotLocaH4A82E8 := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have := PseudoArcConstruction.not_locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.not_seqCompactSpace
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space) ContinuumCube,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5272

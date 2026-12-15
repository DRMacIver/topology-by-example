/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5318: a conn, non-1st-ctbl, Lindelöf, LC, non-PC, non-regular, separable, Urysohn space

We prove the row using `ClosedPointWedge (ClosedPointWedge ContinuumCube DeletedRadius)
BernsteinPlane.carrier`. All three summands are Urysohn (`T₂.₅`), connected, locally connected,
separable, and Lindelöf; `ContinuumCube` is not first countable, `DeletedRadius` is not
semiregular (hence not regular), and `BernsteinPlane.carrier` is nontrivial and totally path
disconnected (hence not path connected). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5318

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5318 holds: the wedge of `ContinuumCube`, `DeletedRadius`, and
`BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x204UrysohnAndNotRegularAndConnectedAndNotPathConneHDFFA3E := by
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have := ContinuumCube.separableSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have := DeletedRadius.submetrizableSpace
  have : FunctionallyHausdorffSpace DeletedRadius :=
    SubmetrizableSpace.functionallyHausdorffSpace
  have := DeletedRadius.pathPreconnectedSpace
  have := DeletedRadius.locallyInjectivelyPathConnectedSpace
  have := DeletedRadius.separableSpace
  have := DeletedRadius.hereditarilyLindelofSpace
  have hNotReg : ¬RegularSpace DeletedRadius := fun _ ↦
    DeletedRadius.not_semiregularSpace inferInstance
  have : HasClosedPoint DeletedRadius := hasClosedPoint_of_t1Space
  have := BernsteinPlane.locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have : Subsingleton BernsteinPlane.carrier := TotallyPathDisconnectedSpace.subsingleton
    exact BernsteinPlane.not_sigmaCompactSpace inferInstance
  have : HasClosedPoint BernsteinPlane.carrier := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge ContinuumCube DeletedRadius) BernsteinPlane.carrier,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5318

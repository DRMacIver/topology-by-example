/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.Separation

/-!
# TBE-OP-5255: a T₅, non-CC, LC, non-LPC, path-connected, non-2nd-ctbl, separable, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge ℝ (OpenExtension Butterfly))
(OpenExtension BernsteinPlane.carrier)`. All three summands are completely normal, path connected,
locally connected, separable, and weakly locally compact; `ℝ` is not countably compact,
`OpenExtension Butterfly` is not second countable, and `OpenExtension BernsteinPlane.carrier` is
not locally path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5255

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5255 holds: the wedge of `ℝ`, `OpenExtension Butterfly`, and
`OpenExtension BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x127CompletelyNormalAndPathConnectedAndLocallyConneH7861C5 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := Butterfly.regularSpace
  have := Butterfly.hereditarilyLindelofSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.locallyInjectivelyPathConnectedSpace
  have := Butterfly.separableSpace
  have := Butterfly.not_secondCountableTopology
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨ClosedPointWedge (ClosedPointWedge ℝ (OpenExtension Butterfly))
    (OpenExtension BernsteinPlane.carrier), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5255

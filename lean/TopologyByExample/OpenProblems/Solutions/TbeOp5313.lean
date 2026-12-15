/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5313: a T₀, non-T₁, compact, conn, non-PC, non-LC, non-sep, non-seq-compact space

We prove the row using `ClosedPointWedge (ClosedPointWedge PseudoArcConstruction.Space
ContinuumCube) (ClosedPointWedge CompactUncountableStar Prop)`. All four summands are `T₀`,
compact, and connected; `PseudoArcConstruction.Space` is neither locally connected nor path
connected, `ContinuumCube` is not sequentially compact, `CompactUncountableStar` fails CCC (hence
is not separable), and the Sierpiński space `Prop` is not `T₁`. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5313

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5313 holds: the wedge of `PseudoArcConstruction.Space`, `ContinuumCube`,
`CompactUncountableStar`, and `Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x199T0AndNotT1AndConnectedAndNotPathConnectedAndNotH9CDE57 := by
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
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.not_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge PseudoArcConstruction.Space ContinuumCube)
    (ClosedPointWedge CompactUncountableStar Prop), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5313

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5284: a T₀, non-T₁, conn, non-PC, non-LC, 1st-ctbl, non-sep, non-Lindelöf, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space)
Prop`. All three summands are `T₀`, connected, first countable, and weakly locally compact;
`LongRay` is neither Lindelöf nor separable, `PseudoArcConstruction.Space` is neither locally
connected nor path connected, and the Sierpiński space `Prop` is not `T₁`. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5284

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5284 holds: the wedge of `LongRay`, `PseudoArcConstruction.Space`, and `Prop` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA9x162T0AndNotT1AndConnectedAndNotPathConnectedAndNotH7DE5CC := by
  have : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
  have hNotLin : ¬LindelofSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace LongRay := fun _ ↦
    LongRay.not_countableChainCondition countableChainCondition_of_separableSpace
  have : HasClosedPoint PseudoArcConstruction.Space := hasClosedPoint_of_t1Space
  have := PseudoArcConstruction.not_locallyConnectedSpace
  have hNotPC : ¬PathPreconnectedSpace PseudoArcConstruction.Space := fun _ ↦ by
    have := PseudoArcConstruction.totallyPathDisconnectedSpace
    exact not_subsingleton PseudoArcConstruction.Space TotallyPathDisconnectedSpace.subsingleton
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.not_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LongRay PseudoArcConstruction.Space) Prop,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5284

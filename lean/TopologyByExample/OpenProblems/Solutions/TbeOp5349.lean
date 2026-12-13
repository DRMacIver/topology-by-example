/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5349: a conn, non-CC, 1st-ctbl, non-LC, non-PC, non-sep, σ-compact, T₁, non-T₂ space

We prove the row using `ClosedPointWedge (ClosedPointWedge ℝ ModifiedTelophase)
LexicographicSquare`. All three summands are `T₁`, connected, first countable, and σ-compact;
`ℝ` is not countably compact, `ModifiedTelophase` is not Hausdorff, not locally connected, and not
path connected, and `LexicographicSquare` fails CCC (hence is not separable). A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5349

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5349 holds: the wedge of `ℝ`, `ModifiedTelophase`, and `LexicographicSquare` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA9x238T1AndNotT2AndConnectedAndNotPathConnectedAndNotHA97F99 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := ModifiedTelophase.compactSpace
  have := ModifiedTelophase.preconnectedSpace
  have := ModifiedTelophase.secondCountableTopology
  have := ModifiedTelophase.t1Space
  have := ModifiedTelophase.not_locallyConnectedSpace
  have := ModifiedTelophase.not_pathPreconnectedSpace
  have hNotT2 : ¬T2Space ModifiedTelophase := fun _ ↦
    ModifiedTelophase.not_semiregularSpace inferInstance
  have : HasClosedPoint ModifiedTelophase := hasClosedPoint_of_t1Space
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge ℝ ModifiedTelophase) LexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5349

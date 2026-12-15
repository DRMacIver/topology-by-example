/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5338: a non-CC, 1st-ctbl, non-LC, path-conn, non-sep, σ-compact, T₁, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge ℝ CombSpace) ConeLexicographicSquare`.
All three summands are `T₁`, path connected, first countable, σ-compact, and weakly locally
compact; `ℝ` is not countably compact, `CombSpace` is not locally connected, and
`ConeLexicographicSquare` is not separable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5338

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5338 holds: the wedge of `ℝ`, `CombSpace`, and `ConeLexicographicSquare` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x224T1AndPathConnectedAndNotLocallyConnectedAndFirsH7E711D := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have := CombSpace.injectivelyPathConnectedSpace
  have := CombSpace.not_locallyConnectedSpace
  have : HasClosedPoint ConeLexicographicSquare := hasClosedPoint_of_t1Space
  have := ConeLexicographicSquare.not_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge ℝ CombSpace) ConeLexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5338

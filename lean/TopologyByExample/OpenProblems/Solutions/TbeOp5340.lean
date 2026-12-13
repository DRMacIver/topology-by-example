/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5340: a non-T₀, non-T₃.₅, normal, non-T₅, PC, LC, 1st-ctbl, non-sep, σ-cmp, non-CC, WLC

We prove the row using `PointBlowUp` of `ClosedPointWedge ℝ
(OpenExtension ConeLexicographicSquare)`. Both wedge summands are normal, path connected, locally
connected, first countable, σ-compact, and weakly locally compact; `ℝ` is not countably compact,
`OpenExtension ConeLexicographicSquare` is not completely regular, not completely normal, and not
separable, and `PointBlowUp` destroys `T₀` while preserving and reflecting the other properties.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5340

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5340 holds: a point blow-up of the wedge of `ℝ` and
`OpenExtension ConeLexicographicSquare` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA11x226NotT0AndNotCompletelyRegularAndNormalAndNotComH4FD19A := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := OpenExtension.not_completelyRegularSpace (X := ConeLexicographicSquare)
  have : Nonempty (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare)) :=
    nonempty_of_hasClosedPoint
  refine ⟨PointBlowUp (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare))
    (Classical.arbitrary _), inferInstance, ?_⟩
  repeat' apply And.intro
  all_goals first | exact PointBlowUp.not_t0Space | sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5340

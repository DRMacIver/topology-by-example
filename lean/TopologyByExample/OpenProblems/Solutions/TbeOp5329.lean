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

/-!
# TBE-OP-5329: a non-T₀, non-reg, normal, non-T₅, conn, LC, 1st-ctbl, non-sep, Lindelöf, WLC space

We prove the row using `PointBlowUp` of `ClosedPointWedge ℝ
(OpenExtension ConeLexicographicSquare)`. Both wedge summands are normal, connected, locally
connected, first countable, Lindelöf, and weakly locally compact; `ℝ` is not compact,
`OpenExtension ConeLexicographicSquare` is not regular, not completely normal, and not separable,
and `PointBlowUp` destroys `T₀` while preserving and reflecting the other properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5329

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5329 holds: a point blow-up of the wedge of `ℝ` and
`OpenExtension ConeLexicographicSquare` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA11x215NotT0AndNotRegularAndNormalAndNotCompletelyNorHE5D74C := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have := RealLine.not_compactSpace
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := OpenExtension.not_regularSpace (X := ConeLexicographicSquare)
  have : Nonempty (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare)) :=
    nonempty_of_hasClosedPoint
  refine ⟨PointBlowUp (ClosedPointWedge ℝ (OpenExtension ConeLexicographicSquare))
    (Classical.arbitrary _), inferInstance, ?_⟩
  repeat' apply And.intro
  all_goals first | exact PointBlowUp.not_t0Space | sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5329

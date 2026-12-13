/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# TBE-OP-5280: a non-compact, connected, 1st-ctbl, Lindelöf, non-LC, non-separable, T₁, WLC space

We prove the row using `ClosedPointWedge LexicographicSquare TopologistsSineCurveChain.Space`. Both
summands are `T₁`, connected, first countable, Lindelöf, and weakly locally compact;
`LexicographicSquare` fails CCC (hence is not separable), while `TopologistsSineCurveChain.Space`
is neither compact nor locally connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5280

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5280 holds: `ClosedPointWedge LexicographicSquare TopologistsSineCurveChain.Space`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x158T1AndConnectedAndNotLocallyConnectedAndFirstCouHFAA57D := by
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have := Spaces.TopologistsSineCurveChain.not_compact
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  refine ⟨ClosedPointWedge LexicographicSquare Spaces.TopologistsSineCurveChain.Space,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5280

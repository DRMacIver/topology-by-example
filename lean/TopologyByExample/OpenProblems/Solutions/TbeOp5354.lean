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
# TBE-OP-5354: a T₀, non-T₁, non-cmp, conn, 1st-ctbl, non-LC, non-PC, non-sep, WLC space

We prove the row using `ClosedPointWedge (ClosedPointWedge LexicographicSquare
TopologistsSineCurveChain.Space) Prop`. All three summands are `T₀`, connected, first countable,
and weakly locally compact; `LexicographicSquare` fails CCC (hence is not separable),
`TopologistsSineCurveChain.Space` is not compact, not locally connected, and not path connected,
and the Sierpiński space `Prop` is not `T₁`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5354

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5354 holds: the wedge of `LexicographicSquare`, `TopologistsSineCurveChain.Space`, and
`Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x244T0AndNotT1AndConnectedAndNotPathConnectedAndNotH3983AE := by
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
  have := Spaces.TopologistsSineCurveChain.not_pathPreconnectedSpace
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.not_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge LexicographicSquare
    Spaces.TopologistsSineCurveChain.Space) Prop, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5354

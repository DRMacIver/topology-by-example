/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# TBE-OP-5307: a conn, 1st-ctbl, Lindelöf, non-PC, non-sep, non-σ-compact, T₁, non-T₂ space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) ModifiedTelophase)
LexicographicSquare`. All three summands are `T₁`, connected, first countable, and Lindelöf;
`ℕ → ℝ` is not σ-compact, `ModifiedTelophase` is compact and non-semiregular (hence not Hausdorff)
and not path connected, and `LexicographicSquare` fails CCC (hence is not separable). A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5307

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5307 holds: the wedge of `ℕ → ℝ`, `ModifiedTelophase`, and `LexicographicSquare`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x192T1AndNotT2AndConnectedAndNotPathConnectedAndFirH5C03BB := by
  have : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have := ModifiedTelophase.compactSpace
  have := ModifiedTelophase.preconnectedSpace
  have := ModifiedTelophase.secondCountableTopology
  have := ModifiedTelophase.t1Space
  have := ModifiedTelophase.not_pathPreconnectedSpace
  have hNotT2 : ¬T2Space ModifiedTelophase := fun _ ↦
    ModifiedTelophase.not_semiregularSpace inferInstance
  have : HasClosedPoint ModifiedTelophase := hasClosedPoint_of_t1Space
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) ModifiedTelophase) LexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5307

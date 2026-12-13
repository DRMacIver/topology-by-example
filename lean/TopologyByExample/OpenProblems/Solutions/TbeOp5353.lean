/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5353: a conn, 1st-ctbl, Lindelöf, non-PC, non-sep, non-σ-compact, T₂, non-Urysohn space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace)
LexicographicSquare`. All three summands are Hausdorff, connected, first countable, and Lindelöf;
`ℕ → ℝ` is not σ-compact, `KirchSpace` is neither path connected nor Urysohn (`T₂.₅`), and
`LexicographicSquare` fails CCC (hence is not separable). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5353

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5353 holds: the wedge of `ℕ → ℝ`, `KirchSpace`, and `LexicographicSquare` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x242T2AndNotUrysohnAndConnectedAndNotPathConnectedAH6EA13B := by
  have : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have : HasClosedPoint KirchSpace := hasClosedPoint_of_t1Space
  have := KirchSpace.not_t25Space
  have hNotPC : ¬PathPreconnectedSpace KirchSpace := fun _ ↦ by
    have : TotallyPathDisconnectedSpace KirchSpace := TotallyPathDisconnectedSpace.of_countable
    have : Subsingleton KirchSpace := TotallyPathDisconnectedSpace.subsingleton
    exact KirchSpace.not_t25Space inferInstance
  have : HasClosedPoint LexicographicSquare := hasClosedPoint_of_t1Space
  have hNotSep : ¬TopologicalSpace.SeparableSpace LexicographicSquare := fun _ ↦
    LexicographicSquare.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace) LexicographicSquare,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5353

/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.Transfer
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.MakeFrame

/-!
# Covering dimension of t - equivalent Tychonoff spaces

This resolves Arhangel’skii’s Problem 20 in Chapter 31 of Open Problems in Topology (1990), p.
608. For every finite cover of the output Stone–Čech compactification, choose paired countable
coordinates detecting that cover while preserving the input dimension bound. Compact matchings
cover all actual output points. A finite shrinking on their union extends to the
compactification with its multiplicity bound unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.CoordinateDim0015
open Solutions.CompactLabels0015 Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0015

/-- A homeomorphism of pointwise function spaces preserves each bound on cozero covering
dimension. -/
theorem proved : CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDim := by
  rintro X Y _ _ n _ _ ⟨e⟩ hd
  apply sufficient_matchings (X := X)
  intro S hS
  obtain ⟨A, B, C, D, ca, cb, _, cd, ac, bd, sub, img, dc⟩ :=
    coordinate_families e hd S hS.countable
  exact ⟨C, D, cd, sub, dc, Solutions.NoncompactTransfer0015.from_frames ca cb ac bd e img
      (makeFrame A C ac) (makeFrame B D bd)
    rfl rfl rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0015

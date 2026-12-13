/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.BingPart02

/-!
# TBE-OP-5539: Complete Bernstein space over Bing's Example H is not first countable

`BingHBernsteinSpace` is `CompleteBernsteinSpace BingExampleH.Space`. Because `BingExampleH.Space`
is an infinite Hausdorff space, diagonalizing collar radii across edges from a vertex to an
infinite closed subset shows that vertex has no countable neighbourhood base. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5539

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5539: `BingHBernsteinSpace` is not first countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBingHBernsteinSpaceHasFirstCountable :=
  completeBernsteinSpace_not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.TbeOp5539

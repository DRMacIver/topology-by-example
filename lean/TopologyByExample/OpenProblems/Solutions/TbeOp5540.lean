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
# TBE-OP-5540: Complete Bernstein space over Bing's Example H is not weakly locally compact

`BingHBernsteinSpace` is `CompleteBernsteinSpace BingExampleH.Space`. Because `BingExampleH.Space`
is an infinite Hausdorff space, any neighbourhood of a vertex outside an infinite closed subset
contains an infinite closed discrete selection of edge points, so it cannot be compact. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5540

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5540: `BingHBernsteinSpace` is not weakly locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBingHBernsteinSpaceHasWeaklyLocallyCompact :=
  completeBernsteinSpace_not_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5540

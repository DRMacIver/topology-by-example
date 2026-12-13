/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces

/-!
# TBE-OP-5683: `ω₁` tail extension of the Bernstein connected set is separable

`OmegaOneTailBernstein` is `RightOrderOmegaOneTail BernsteinPlane.carrier`. Since
`BernsteinPlane.carrier` is nonempty and second countable (hence separable), the image of a
countable dense subset of `BernsteinPlane.carrier` under `inl` is dense in `OmegaOneTailBernstein`,
as every open set meeting the `ω₁` tail contains the entire base copy. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5683

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5683: `OmegaOneTailBernstein` is separable. -/
theorem proved : FrontierMined.PartialMatchOmegaOneTailBernsteinHasSeparable :=
  rightOrderOmegaOneTail_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5683

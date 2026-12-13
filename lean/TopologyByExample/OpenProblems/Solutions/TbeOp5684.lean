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
# TBE-OP-5684: `ω₁` tail extension of the comb space is separable

`OmegaOneTailComb` is `RightOrderOmegaOneTail CombSpace`. Since `CombSpace` is nonempty and
second countable (as a subspace of `ℝ × ℝ`), it is separable, and hence `OmegaOneTailComb` is
separable via `rightOrderOmegaOneTail_separableSpace`. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5684

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5684: `OmegaOneTailComb` is separable. -/
theorem proved : FrontierMined.PartialMatchOmegaOneTailCombHasSeparable :=
  rightOrderOmegaOneTail_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5684

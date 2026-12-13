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
# TBE-OP-5685: `ω₁` tail extension of the comb space is weakly locally compact

`OmegaOneTailComb` is `RightOrderOmegaOneTail CombSpace`. For every `α : OmegaOne`, the canonical
open set `RightOrderOmegaOneTail.upTo α` is compact (any open set containing `inr α` already
contains all of `upTo α`), giving a compact open neighbourhood of every point. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5685

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5685: `OmegaOneTailComb` is weakly locally compact. -/
theorem proved : FrontierMined.PartialMatchOmegaOneTailCombHasWeaklyLocallyCompact :=
  rightOrderOmegaOneTail_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5685

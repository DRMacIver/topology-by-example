/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim

/-!
# TBE-OP-5580: the countable metric hedgehog has covering dimension at most one

We prove `FrontierMined.PartialMatchCountableMetricHedgehogHasDimAtMostOne`.
The hedgehog is the union of two zero-dimensional subspaces: the countable set of points all of
whose coordinates are rational, and the set of points with an irrational (necessarily the unique
nonzero) coordinate. In the second set, a slab where that coordinate lies between two nearby
positive rationals is a small clopen neighbourhood. A separable metric space that is the union of
two zero-dimensional subspaces has covering dimension at most `1`. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5580

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5580 holds: the countable metric hedgehog has covering dimension at most `1`. -/
theorem proved : FrontierMined.PartialMatchCountableMetricHedgehogHasDimAtMostOne :=
  Sweep29CZeroDim.hedgehog_dimAtMostOne

end TopologyByExample.OpenProblems.Solutions.TbeOp5580

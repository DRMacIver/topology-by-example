/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5735: `ℝP³` with an attached interval has uncountably many autohomeomorphisms

The statement asks whether real projective 3-space with a closed interval attached at a point has
a countable homeomorphism group. It does not, and the same holds for any space with an interval
attached: each homeomorphism of `[0, 1]` fixing `0` reparametrizes the interval and, extended by
the identity on the rest, is an autohomeomorphism. The piecewise-linear homeomorphisms sending
`1/2` to `r`, for `r ∈ (0, 1)`, give uncountably many distinct ones. A short argument; not
claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5735

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5735 fails: real projective 3-space with an attached interval does not have a countable
homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchRp3StickHasCountableHomeomorphismGroup :=
  cwStick_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5735

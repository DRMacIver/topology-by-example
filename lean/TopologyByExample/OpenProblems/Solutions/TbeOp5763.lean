/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5763: the tadpole has uncountably many autohomeomorphisms

The statement asks whether the tadpole (a circle with a closed interval attached at one point) has
a countable homeomorphism group. It does not. Each homeomorphism of `[0, 1]` fixing `0`
reparametrizes the stem and, extended by the identity on the loop, is an autohomeomorphism; the
piecewise-linear homeomorphisms sending `1/2` to `r`, for `r ∈ (0, 1)`, give uncountably many
distinct ones. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5763

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5763 fails: the tadpole does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchTadpoleHasCountableHomeomorphismGroup :=
  tadpole_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5763

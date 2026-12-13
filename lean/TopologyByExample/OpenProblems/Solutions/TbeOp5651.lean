/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5651: the long ray has uncountably many autohomeomorphisms

The statement asks whether the long ray `ω₁ ×ₗ [0, 1)` has a countable homeomorphism group. It
does not. For each `s > 0`, `t ↦ t ^ s` is an order automorphism of `[0, 1)`; applying it in the
second coordinate of every point is an order automorphism of the lexicographic product, hence a
homeomorphism of its order topology. Distinct `s` move `(α, 1/2)` to distinct points, so there are
uncountably many. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5651

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5651 fails: the long ray does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasCountableHomeomorphismGroup :=
  longRay_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5651

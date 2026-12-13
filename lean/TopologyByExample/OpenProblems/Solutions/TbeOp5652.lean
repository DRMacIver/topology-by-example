/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5652: the long ray has infinitely many autohomeomorphisms

The statement asks whether the long ray `ω₁ ×ₗ [0, 1)` has a finite homeomorphism group. It does
not: applying the order automorphism `t ↦ t ^ s` of `[0, 1)` (for `s > 0`) in every segment gives
uncountably many distinct order automorphisms, hence homeomorphisms, of the long ray. A short
argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5652

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5652 fails: the long ray does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasFiniteHomeomorphismGroup :=
  not_finiteHomeomorphismGroup_of_not_countable longRay_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5652

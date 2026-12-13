/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# TBE-OP-5635: the integer broom is not homogeneous

We disprove `FrontierMined.PartialMatchIntegerBroomHasHomogeneous`. The integer broom is the
open extension of its spokes, the added point (the origin) having the whole space as its only
neighbourhood. That point is fixed by every homeomorphism, so it cannot be moved to any other point
(the library's `HomeoGroups.openExtension_not_homogeneous`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5635

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5635 fails: the integer broom is not homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchIntegerBroomHasHomogeneous :=
  HomeoGroups.openExtension_not_homogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5635

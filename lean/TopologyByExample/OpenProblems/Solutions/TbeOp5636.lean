/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# TBE-OP-5636: the integer broom does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchIntegerBroomHasOpenOrbits`. The integer broom is the open
extension of its spokes, the added point (the origin) having the whole space as its only
neighbourhood. That point is fixed by every homeomorphism, so its orbit is a singleton, which is
not open (the library's `HomeoGroups.openExtension_not_openOrbits`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5636

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5636 fails: the integer broom does not have open homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchIntegerBroomHasOpenOrbits :=
  HomeoGroups.openExtension_not_openOrbits

end TopologyByExample.OpenProblems.Solutions.TbeOp5636

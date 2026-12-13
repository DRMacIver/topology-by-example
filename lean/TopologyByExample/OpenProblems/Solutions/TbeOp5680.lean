/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

/-!
# TBE-OP-5680: the first uncountable ordinal does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchOmegaOneHasOpenOrbits`. A countable limit ordinal is
not isolated in `ω₁`, while each of its neighbourhoods contains isolated successor ordinals. A
homeomorphism maps isolated points to isolated points, so the orbit of the limit ordinal contains no
isolated point and therefore is not open. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5680

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5680 fails: `ω₁` does not have open homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchOmegaOneHasOpenOrbits :=
  Sweep29AOrbits.omegaOne_not_openOrbitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5680

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

/-!
# TBE-OP-5755: the cofinite-plus-generic spectrum does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchSpecRealsHasOpenOrbits`. The generic point is the only
point lying in every nonempty open set, so every homeomorphism fixes it and its orbit is the
singleton of the generic point. That singleton is not open, since a nonempty open set has finite
complement and there are infinitely many closed points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5755

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5755 fails: the cofinite-plus-generic spectrum of the reals does not have open
homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchSpecRealsHasOpenOrbits :=
  Sweep29AOrbits.specReal_not_openOrbitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5755

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

/-!
# TBE-OP-5754: the cofinite-plus-generic spectrum is not homogeneous

We disprove `FrontierMined.PartialMatchSpecRealsHasHomogeneous`. The generic point is the only
point lying in every nonempty open set, so every homeomorphism fixes it, and it cannot be moved to
a closed point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5754

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5754 fails: the cofinite-plus-generic spectrum of the reals is not homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchSpecRealsHasHomogeneous :=
  fun h ↦ Sweep29AOrbits.specReal_not_openOrbitsSpace (@HomeoGroups.homogeneous_openOrbits _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5754

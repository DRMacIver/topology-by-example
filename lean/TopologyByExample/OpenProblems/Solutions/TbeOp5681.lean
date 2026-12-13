/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

/-!
# TBE-OP-5681: the first uncountable ordinal is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchOmegaOneHasStronglyLocallyHomogeneous`. A strongly
locally homogeneous space has open homeomorphism orbits, and `ω₁` does not: a countable limit
ordinal is not isolated, each of its neighbourhoods contains isolated successor ordinals, and
homeomorphisms preserve isolated points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5681

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5681 fails: `ω₁` is not strongly locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchOmegaOneHasStronglyLocallyHomogeneous :=
  fun h ↦ Sweep29AOrbits.omegaOne_not_openOrbitsSpace (@HomeoGroups.slh_openOrbits _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5681

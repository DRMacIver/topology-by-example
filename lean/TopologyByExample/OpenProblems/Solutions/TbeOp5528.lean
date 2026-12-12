/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

/-!
# TBE-OP-5528: Arens space is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchArensSpaceHasStronglyLocallyHomogeneous`. A strongly
locally homogeneous space has open homeomorphism orbits, and Arens space does not: the point
`lim 0` is not isolated, each of its neighbourhoods contains isolated points, and homeomorphisms
preserve isolated points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5528

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5528 fails: Arens space is not strongly locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchArensSpaceHasStronglyLocallyHomogeneous :=
  fun h ↦ Sweep29AOrbits.arensSpace_not_openOrbitsSpace (@HomeoGroups.slh_openOrbits _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5528

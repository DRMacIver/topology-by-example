/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

/-!
# TBE-OP-5527: Arens space does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchArensSpaceHasOpenOrbits`. In Arens space the point
`lim 0` is not isolated, but each of its neighbourhoods contains isolated points `pt 0 n`. A
homeomorphism maps isolated points to isolated points, so the orbit of `lim 0` contains no isolated
point and therefore is not open. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5527

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5527 fails: Arens space does not have open homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchArensSpaceHasOpenOrbits :=
  Sweep29AOrbits.arensSpace_not_openOrbitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5527

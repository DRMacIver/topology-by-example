/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.SphereWithSpecializingPoint

/-!
# Solution wrapper for `TBE-OP-11017` and `TBE-OP-11018`

The space construction and property proofs live in
`TopologyByExample.Spaces.SphereWithSpecializingPoint`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.SphereWithSpecializingPoint
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11017And11018

/-- Resolution of `TBE-OP-11018`: `Option (EuclSphere 2)` with an open specializing point at
`basepoint` is simply connected, not arc-connected, and not aspherical. -/
theorem curated100Frontier11018 : Curated100Frontier11018 :=
  ⟨Space, topology, simplyConnectedSpace, not_arcConnectedSpace, not_asphericalSpace⟩

/-- Resolution of `TBE-OP-11017`: the same space is path-connected, not arc-connected, and not
aspherical. -/
theorem curated100Frontier11017 : Curated100Frontier11017 :=
  ⟨Space, topology, pathPreconnectedSpace, not_arcConnectedSpace, not_asphericalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11017And11018

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Spaces.IrrationalWindingLine
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03

/-!
# Solution to `TBE-OP-8172` via the irrational winding line

Resolves `TBE-OP-8172` in ZFC using `TopologyByExample.IrrationalWindingLine`: an arc-connected
homogeneous space (topological additive group) that is not locally path-connected.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions

/-- `TBE-OP-8172`: `IrrationalWindingLine` is arc-connected, homogeneous, and not locally
path-connected. -/
theorem tbe_op_8172 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8172 :=
  ⟨IrrationalWindingLine, inferInstance,
    IrrationalWindingLine.arcConnectedSpace,
    IrrationalWindingLine.homogeneousSpace,
    IrrationalWindingLine.not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions

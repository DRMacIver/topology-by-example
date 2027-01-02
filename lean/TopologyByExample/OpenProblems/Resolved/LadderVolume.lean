/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.RigidSplit.LadderVolume

/-!
# A disconnected homogeneous space all of whose homeomorphisms have fixed points

We use the space that consists of a copy of a rigid compact space for each countable ordinal and
of a point for each countable limit ordinal.

The space is homogeneous. Its homeomorphism group is a topological group in the compact-open
topology, because no homeomorphism maps a compact open set `C` onto a proper subset of `C`: the sum
of the measures of the parts of a compact open set in the copies of the rigid space is finite and is
preserved by all homeomorphisms.

Let `h` be a homeomorphism. Every compact set lies below a countable ordinal. Therefore there
is a countable limit ordinal `d` such that `h` maps the open set of all points with index less than
`d` onto itself. The boundary of this set consists of the point that belongs to `d`, and so `h`
fixes this point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.RigidLadder

open TopologyByExample.RigidLadder

/-- **A disconnected homogeneous space such that every homeomorphism has a fixed point and the
homeomorphism group is a topological group in the compact-open topology.** -/
public theorem op11528 : FrontierMined.HomeomorphismObstructionRowMUA11528 :=
  ⟨Pts, inferInstance, inferInstance, compactOpen, ⟨exists_homeomorph⟩, fixedPoint,
    not_preconnectedSpace⟩

end TopologyByExample.OpenProblems.Resolved.RigidLadder

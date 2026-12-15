/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.PointedCofiniteLeftRayOmegaOne

/-!
# A biconnected hereditarily separable space that is not Lindelöf (TBE-OP-9784)

The witness and its properties are in `TopologyByExample.Spaces.PointedCofiniteLeftRayOmegaOne`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.PointedCofiniteLeftRayOmegaOne

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9784

/-- Resolution of `TBE-OP-9784`: the countable ordinals with the topology of
`PointedCofiniteLeftRayOmegaOne.Space` are biconnected
and hereditarily separable and not hereditarily Lindelöf. -/
theorem curated100Frontier9784 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9784 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_hereditarilyLindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9784

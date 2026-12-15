/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.OmegaOneTailSpace

/-!
# A Noetherian P-space that is not locally path connected (TBE-OP-9770)

The countable ordinals with an extra point (`TopologyByExample.OmegaOneTailSpace`) form a
Noetherian P-space that is not locally path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9770

/-- `Curated100Frontier9770` holds: the countable ordinals with an extra point form a Noetherian
P-space that is not locally path connected. -/
theorem curated100Frontier9770 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9770 :=
  ⟨OmegaOneTailSpace, inferInstance, inferInstance, OmegaOneTailSpace.pSpace,
    OmegaOneTailSpace.not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9770

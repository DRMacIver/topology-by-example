/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.OmegaOneUpperPlusPoint

/-!
# A core-compact P-space that is not locally path-connected (TBE-OP-9904)

The ordinals below `ω₁` with the upper-set topology and one extra point whose neighbourhoods
are the sets with a nonempty upper-set ordinal part (`TopologyByExample.OmegaOneUpperPlusPoint`)
form a core-compact P-space that is not locally path-connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9904

/-- `TBE-OP-9904` has a positive answer. -/
theorem curated100Frontier9904 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9904 :=
  ⟨OmegaOneUpperPlusPoint, inferInstance, inferInstance, inferInstance,
    OmegaOneUpperPlusPoint.not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9904

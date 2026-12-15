/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaOneSuccTailSpace

/-!
# A Noetherian space with the fixed-point property that is not path connected (TBE-OP-10750)

The countable ordinals with an extra point and successor-tail open sets
(`TopologyByExample.OmegaOneSuccTailSpace`) form a Noetherian space with the fixed-point
property that is not path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10750

/-- `Curated100Frontier10750` holds: the countable ordinals with an extra point, with
successor-tail open sets, are Noetherian with the fixed-point property and not path connected. -/
theorem curated100Frontier10750 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10750 :=
  ⟨OmegaOneSuccTailSpace, inferInstance, OmegaOneSuccTailSpace.fixedPointProperty, inferInstance,
    OmegaOneSuccTailSpace.not_pathPreconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10750

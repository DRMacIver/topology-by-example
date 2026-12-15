/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.SeparablePSpaceLocallyPathConnected

/-!
# Every separable P-space is locally path connected (TBE-OP-8337)

Separable P-spaces are locally path connected
(`TopologyByExample.locallyPathConnectedSpace_of_pSpace_separable`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8337

/-- TBE-OP-8337 is false: every separable P-space is locally path connected. -/
theorem not_curated100Frontier8337 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8337 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyPathConnectedSpace_of_pSpace_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp8337

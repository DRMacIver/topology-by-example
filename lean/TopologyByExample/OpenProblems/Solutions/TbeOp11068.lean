/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.NoetherianLocallyPathConnected

/-!
# Every Noetherian well-filtered space is locally path connected (TBE-OP-11068)

Noetherian well-filtered spaces are locally path connected
(`TopologyByExample.locallyPathConnectedSpace_of_noetherian_wellFiltered`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11068

/-- TBE-OP-11068 is false: every Noetherian well-filtered space is locally path connected. -/
theorem not_curated100Frontier11068 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11068 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyPathConnectedSpace_of_noetherian_wellFiltered

end TopologyByExample.OpenProblems.Solutions.TbeOp11068

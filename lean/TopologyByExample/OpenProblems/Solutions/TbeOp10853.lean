/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.HereditarilyLindelofPSpaceLocallyConnected

/-!
# Every hereditarily Lindelöf P-space is locally connected (TBE-OP-10853)

Hereditarily Lindelöf P-spaces are locally connected
(`TopologyByExample.locallyConnectedSpace_of_hereditarilyLindelof_pSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10853

/-- TBE-OP-10853 is false: every hereditarily Lindelöf P-space is locally connected. -/
theorem not_curated100Frontier10853 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10853 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyConnectedSpace_of_hereditarilyLindelof_pSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10853

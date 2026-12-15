/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.CoreCompactPSpaceLocallyConnected

/-!
# Core-compact P-spaces are locally connected (TBE-OP-10311)

Every core-compact P-space is locally connected
(`TopologyByExample.CoreCompactPSpace.locallyConnectedSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10311

/-- TBE-OP-10311 has a negative answer. -/
theorem not_curated100Frontier10311 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10311 := by
  rintro ⟨X, _, hc, hp, hl⟩
  exact hl CoreCompactPSpace.locallyConnectedSpace


end TopologyByExample.OpenProblems.Solutions.TbeOp10311

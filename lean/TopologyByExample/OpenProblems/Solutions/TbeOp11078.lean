/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.ExtremallyDisconnectedLocallyConnected

/-!
# Every sequentially compact extremally disconnected space is locally connected (TBE-OP-11078)

Sequentially compact extremally disconnected spaces are locally connected
(`TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11078

/-- TBE-OP-11078 is false: every sequentially compact extremally disconnected space is locally
connected. -/
theorem not_curated100Frontier11078 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11078 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyConnectedSpace_of_extremallyDisconnected_seqCompact

end TopologyByExample.OpenProblems.Solutions.TbeOp11078

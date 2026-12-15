/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.ExtremallyDisconnectedChainCondition

/-!
# TBE-OP-11083

TBE-OP-11083 has a negative answer: no extremally disconnected sequentially compact space fails the
countable chain condition. The proof uses
`TopologyByExample.Theorems.ExtremallyDisconnectedChainCondition`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11083

open TopologyByExample.ExtremallyDisconnectedChainCondition

/-- TBE-OP-11083 has a negative answer: no extremally disconnected sequentially compact space
fails the countable chain condition. -/
theorem not_curated100Frontier11083 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11083 := by
  rintro ⟨X, _, hED, hSC, hccc⟩
  exact hccc fun S hS hd ↦ countable_of_pairwiseDisjoint S hS hd

end TopologyByExample.OpenProblems.Solutions.TbeOp11083

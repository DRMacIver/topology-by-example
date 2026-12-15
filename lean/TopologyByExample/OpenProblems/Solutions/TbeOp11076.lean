/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# Coherent totally disconnected spaces have unique sequential limits (TBE-OP-11076)

Every coherent totally disconnected space has unique sequential limits
(`TopologyByExample.CoherentTotallyDisconnected.uniqueSequentialLimitsSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11076

/-- TBE-OP-11076 has a negative answer. -/
theorem not_curated100Frontier11076 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11076 := by
  rintro ⟨X, _, hc, ht, hu⟩
  exact hu CoherentTotallyDisconnected.uniqueSequentialLimitsSpace


end TopologyByExample.OpenProblems.Solutions.TbeOp11076

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.HereditarilyParacompactSober

/-!
# Hereditarily paracompact spaces with unique sequential limits are sober (TBE-OP-10226)

Every hereditarily paracompact space with unique sequential limits is sober
(`TopologyByExample.HereditarilyParacompactSober.soberSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10226

/-- TBE-OP-10226 has a negative answer. -/
theorem not_curated100Frontier10226 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10226 := by
  rintro ⟨X, _, hp, hu, hs⟩
  exact hs HereditarilyParacompactSober.soberSpace


end TopologyByExample.OpenProblems.Solutions.TbeOp10226

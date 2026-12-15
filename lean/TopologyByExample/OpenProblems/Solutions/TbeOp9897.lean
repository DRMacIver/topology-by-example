/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.OrderableGroupParacompact

/-!
# Every orderable topological group is hereditarily paracompact (TBE-OP-9897)

A topological group whose topology is the order topology of a linear order is hereditarily
paracompact (`TopologyByExample.OrderableGroup.hereditarilyParacompactSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9897

open TopologyByExample.OpenProblems.FrontierMined

/-- **TBE-OP-9897** fails: an orderable topological group is hereditarily paracompact. -/
theorem not_curated100Frontier9897 : ¬ Curated100Frontier9897 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, ⟨_, _⟩, hX⟩
  exact hX OrderableGroup.hereditarilyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9897

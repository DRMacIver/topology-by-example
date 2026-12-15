/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.HereditarilyParacompactCompactSets

/-!
# TBE-OP-10041

TBE-OP-10041: every hereditarily paracompact space with no nontrivial convergent sequence is
coherent. The proof uses `TopologyByExample.Theorems.HereditarilyParacompactCompactSets`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10041

open TopologyByExample.HereditarilyParacompactCompactSets

/-- TBE-OP-10041: every hereditarily paracompact space with no nontrivial convergent sequence is
coherent. -/
theorem not_curated100Frontier10041 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10041 := by
  rintro ⟨X, _, ⟨hpc⟩, hnc, hns⟩
  exact hnc ⟨fun K₁ K₂ h₁ _ _ _ ↦
    ((finite_of_isCompact_of_hereditarilyParacompact hpc hns h₁).subset
      inter_subset_left).isCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10041

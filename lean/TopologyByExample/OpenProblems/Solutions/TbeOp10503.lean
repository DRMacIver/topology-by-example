/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact

/-!
# Separable hereditarily paracompact spaces are hereditarily Lindelöf (TBE-OP-10503)

Every separable hereditarily paracompact space is hereditarily Lindelöf
(`TopologyByExample.hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10503

/-- TBE-OP-10503 has a negative answer: every separable hereditarily paracompact space is
hereditarily Lindelöf. -/
theorem not_curated100Frontier10503 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10503 := by
  rintro ⟨X, _, hP, hS, hL⟩
  exact hL hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact


end TopologyByExample.OpenProblems.Solutions.TbeOp10503

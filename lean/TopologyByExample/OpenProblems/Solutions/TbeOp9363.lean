/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.UncountableRealPowerGDelta

/-!
# TBE-OP-9363

TBE-OP-9363 has a positive answer: the product `ℝ → ℝ` admits a topological group structure, is
contractible, and is not perfectly normal. The proof uses
`TopologyByExample.Theorems.UncountableRealPowerGDelta`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9363

open TopologyByExample.UncountableRealPowerGDelta

/-- TBE-OP-9363 has a positive answer: the product `ℝ → ℝ` admits a topological group structure,
is contractible, and is not perfectly normal. -/
theorem curated100Frontier9363 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9363 :=
  ⟨ℝ → ℝ, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup, inferInstance,
    fun h ↦ not_isGδ_zero (h.closed_gdelta isClosed_singleton)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9363

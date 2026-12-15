/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.SmallSetTopology
public import TopologyByExample.Theorems.LowerSetWellOrder

/-!
# TBE-OP-10468

An uncountable well-order with the co-small topology is
hereditarily separable and sequentially discrete, and has no countable dispersion set.

The witness and lemmas are in `TopologyByExample.SmallSetTopology`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SmallSetTopology TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10468

/-- `Curated100Frontier10468` holds: an uncountable well-order with the co-small topology is
hereditarily separable and sequentially discrete, and has no countable dispersion set. -/
theorem curated100Frontier10468 : OpenProblems.FrontierMined.Curated100Frontier10468 := by
  let _ : TopologicalSpace Big := coSmallTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ (U = ∅ ∨ IsSmall Uᶜ) := fun _ ↦ Iff.rfl
  exact ⟨Big, _, hereditarilySeparableSpace_coSmall hX, sequentiallyDiscreteSpace_coSmall hX,
    not_hasCountableDispersionSet_coSmall hX not_countable_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10468

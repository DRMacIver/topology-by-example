/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.SmallSetTopology
public import TopologyByExample.Theorems.LowerSetWellOrder

/-!
# TBE-OP-7958

A large well-order with the co-small topology is hereditarily
separable, uncountable, and has no nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.SmallSetTopology`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SmallSetTopology TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7958

/-- `Curated100Frontier7958` holds: a large well-order with the co-small topology is hereditarily
separable, uncountable, and has no nontrivial convergent sequence. -/
theorem curated100Frontier7958 : OpenProblems.FrontierMined.Curated100Frontier7958 := by
  let _ : TopologicalSpace Big := coSmallTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ (U = ∅ ∨ IsSmall Uᶜ) := fun _ ↦ Iff.rfl
  have := sequentiallyDiscreteSpace_coSmall hX
  exact ⟨Big, _, hereditarilySeparableSpace_coSmall hX, not_countable_big,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp7958

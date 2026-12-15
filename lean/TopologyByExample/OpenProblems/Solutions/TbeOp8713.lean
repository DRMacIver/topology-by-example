/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.SmallSetTopology
public import TopologyByExample.Theorems.LowerSetWellOrder

/-!
# TBE-OP-8713

A well-order of cardinality `2 ^ 2 ^ 𝔠` with the co-small
topology is hereditarily separable and sequentially discrete.

The witness and lemmas are in `TopologyByExample.SmallSetTopology`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SmallSetTopology TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8713

/-- `Curated100Frontier8713` holds: a well-order of cardinality `2 ^ 2 ^ 𝔠` with the co-small
topology is hereditarily separable and sequentially discrete. -/
theorem curated100Frontier8713 : OpenProblems.FrontierMined.Curated100Frontier8713 := by
  let _ : TopologicalSpace Big := coSmallTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ (U = ∅ ∨ IsSmall Uᶜ) := fun _ ↦ Iff.rfl
  exact ⟨Big, _, hereditarilySeparableSpace_coSmall hX, sequentiallyDiscreteSpace_coSmall hX,
    not_le.2 two_pow_continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8713

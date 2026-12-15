/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.LowerSetWellOrder

/-!
# TBE-OP-10772

The lower-set topology on a well-order of cardinality
`2 ^ 2 ^ 𝔠` is hereditarily separable and rigid.

The witness and lemmas are in `TopologyByExample.LowerSetWellOrder`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10772

/-- `Curated100Frontier10772` holds: the lower-set topology on a well-order of cardinality
`2 ^ 2 ^ 𝔠` is hereditarily separable and rigid. -/
theorem curated100Frontier10772 : OpenProblems.FrontierMined.Curated100Frontier10772 := by
  let _ : TopologicalSpace Big := lowerTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ IsLowerSet U := fun _ ↦ Iff.rfl
  exact ⟨Big, _, hereditarilySeparableSpace hX, rigidSpace hX,
    not_le.2 two_pow_continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10772

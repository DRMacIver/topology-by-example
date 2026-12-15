/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.LowerSetWellOrder

/-!
# TBE-OP-8562

The upper-set topology on a large well-order (the lower-set
topology on its dual) is completely normal, hereditarily Lindelöf, and of weight above `𝔠`.

The witness and lemmas are in `TopologyByExample.LowerSetWellOrder`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8562

/-- `Curated100Frontier8562` holds: the upper-set topology on a large well-order (the lower-set
topology on its dual) is completely normal, hereditarily Lindelöf, and of weight above `𝔠`. -/
theorem curated100Frontier8562 : OpenProblems.FrontierMined.Curated100Frontier8562 := by
  let _ : TopologicalSpace Bigᵒᵈ := lowerTop Bigᵒᵈ
  have hX : ∀ U : Set Bigᵒᵈ, IsOpen U ↔ IsLowerSet U := fun _ ↦ Iff.rfl
  exact ⟨Bigᵒᵈ, _, completelyNormalSpace hX, hereditarilyLindelofSpace hX,
    not_weightAtMostContinuum hX continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8562

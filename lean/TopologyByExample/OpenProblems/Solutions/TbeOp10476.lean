/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.LowerSetWellOrder

/-!
# TBE-OP-10476

The lower-set topology on a large well-order is completely
normal, separable, and of weight above `𝔠`.

The witness and lemmas are in `TopologyByExample.LowerSetWellOrder`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10476

/-- `Curated100Frontier10476` holds: the lower-set topology on a large well-order is completely
normal, separable, and of weight above `𝔠`. -/
theorem curated100Frontier10476 : OpenProblems.FrontierMined.Curated100Frontier10476 := by
  let _ : TopologicalSpace Big := lowerTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ IsLowerSet U := fun _ ↦ Iff.rfl
  exact ⟨Big, _, completelyNormalSpace hX, separableSpace hX,
    not_weightAtMostContinuum hX continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10476

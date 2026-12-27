/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductLines
public import TopologyByExample.Spaces.WeakProductOperation
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# An H-space structure with the given centre as strict identity

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [MulOneClass G] [TopologicalSpace G] [ContinuousMul G] {L : Set I}

theorem h_space : AdmitsHSpaceStructure (Mixed G L) := by
  let : MulOneClass (Mixed G L) :=
    { one := centre G L
      mul := times
      one_mul := fun x ↦ Subtype.ext (funext fun i ↦ combine_left i (x.val i))
      mul_one := fun x ↦ Subtype.ext (funext fun i ↦ combine_right i (x.val i)) }
  have : ContinuousMul (Mixed G L) := ⟨times_continuous⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace (Mixed G L)⟩⟩

end Switch

end TopologyByExample.WeakProduct

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Bases

/-!
# A separable subspace from a countable set dense in it

* `TopologyByExample.separableSpace_of_subset_closure`: a set that contains a countable set
  whose closure contains it is separable as a subspace.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A set `S` with a countable subset `D` such that `S ⊆ closure D` is separable as a
subspace. -/
theorem separableSpace_of_subset_closure {S D : Set X} (hD : D.Countable) (hDS : D ⊆ S)
    (h : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff, Subtype.image_preimage_coe, inter_eq_right.2 hDS]
  exact h

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

/-!
# Monotone normality of disjoint sums

The neighbourhood operators for monotone normality can be chosen separately
in each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Sum Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem meet_of_images {α β : Type*} {f : α → β} (hf : Function.Injective f) {U V : Set α}
    (h : (f '' U ∩ f '' V).Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨_, ⟨x, hx, rfl⟩, hy⟩ := h
  exact ⟨x, hx, hf.mem_set_image.mp hy⟩

/-- A disjoint sum is monotonically normal if and only if both summands are. -/
theorem monotonicallyNormal_sum_iff :
    MonotonicallyNormalSpace (X ⊕ Y) ↔
      MonotonicallyNormalSpace X ∧ MonotonicallyNormalSpace Y := by
  constructor
  · intro h
    exact ⟨monotoneNormal_of_embedding (IsEmbedding.inl (Y := Y)),
      monotoneNormal_of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨hx, hy⟩
  obtain ⟨m, hm, hm'⟩ := hx.operator
  obtain ⟨n, hn, hn'⟩ := hy.operator
  let op : X ⊕ Y → Set (X ⊕ Y) → Set (X ⊕ Y)
    | .inl x, U => inl '' m x (inl ⁻¹' U)
    | .inr y, U => inr '' n y (inr ⁻¹' U)
  refine ⟨op, ?_, ?_⟩
  · rintro (x | x) U ho hu
    · obtain ⟨ha, hb⟩ := hm x _ (ho.preimage continuous_inl) hu
      exact ⟨isOpenMap_inl _ ha, mem_image_of_mem _ hb⟩
    · obtain ⟨ha, hb⟩ := hn x _ (ho.preimage continuous_inr) hu
      exact ⟨isOpenMap_inr _ ha, mem_image_of_mem _ hb⟩
  · rintro (x | x) U hu hx (y | y) V hv hy h
    · exact hm' x _ (hu.preimage continuous_inl) hx y _ (hv.preimage continuous_inl) hy
        (meet_of_images inl_injective h)
    · obtain ⟨_, ⟨_, _, rfl⟩, ⟨_, _, he⟩⟩ := h
      cases he
    · obtain ⟨_, ⟨_, _, rfl⟩, ⟨_, _, he⟩⟩ := h
      cases he
    · exact hn' x _ (hu.preimage continuous_inr) hx y _ (hv.preimage continuous_inr) hy
        (meet_of_images inr_injective h)

end TopologyByExample

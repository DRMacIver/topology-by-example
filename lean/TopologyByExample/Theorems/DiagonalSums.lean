/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

/-!
# Strong collectionwise normality of closed subspaces and sums

Extend a diagonal neighbourhood of a closed subspace by every pair
outside its square. In the other direction, assemble square roots in
the two summands without adding any pairs between them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem DiagonalNeighbourhood.pullback {R : Y → Y → Prop}
    (h : DiagonalNeighbourhood R) {f : X → Y} (hf : Continuous f) :
    DiagonalNeighbourhood (fun x y ↦ R (f x) (f y)) := by
  intro x
  obtain ⟨U, hu, hx, hr⟩ := h (f x)
  exact ⟨_, hu.preimage hf, hx, fun a ha b hb ↦ hr (f a) ha (f b) hb⟩

/-- Strong collectionwise normality is inherited by closed subspaces. -/
theorem StronglyCollectionwiseNormalSpace.of_closedEmbedding [StronglyCollectionwiseNormalSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hr
  let T (y z : Y) := ∀ a b, f a = y → f b = z → R a b
  have ht : DiagonalNeighbourhood T := by
    intro y
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨U, hu, hx, hs⟩ := hr x
      obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
      refine ⟨V, hv, hx, ?_⟩
      rintro _ ha _ hb a b rfl rfl
      exact hs a ha b hb
    refine ⟨_, hf.isClosed_range.isOpen_compl, hy, ?_⟩
    rintro _ ha _ _ a _ rfl _
    exact (ha (mem_range_self a)).elim
  obtain ⟨S, hs, h⟩ := StronglyCollectionwiseNormalSpace.root T ht
  exact ⟨_, hs.pullback hf.continuous,
    fun x y z hx hy ↦ h _ _ _ hx hy x z rfl rfl⟩

/-- Strong collectionwise normality of a sum is equivalent to that of both summands. -/
theorem stronglyCollectionwiseNormalSpace_sum_iff :
    StronglyCollectionwiseNormalSpace (X ⊕ Y) ↔
      StronglyCollectionwiseNormalSpace X ∧ StronglyCollectionwiseNormalSpace Y := by
  constructor
  · intro h
    exact ⟨.of_closedEmbedding (IsClosedEmbedding.inl (Y := Y)),
      .of_closedEmbedding (IsClosedEmbedding.inr (X := X))⟩
  rintro ⟨hx, hy⟩
  constructor
  intro R hr
  obtain ⟨S, hs, hs'⟩ := StronglyCollectionwiseNormalSpace.root _ (hr.pullback continuous_inl)
  obtain ⟨T, ht, ht'⟩ := StronglyCollectionwiseNormalSpace.root _ (hr.pullback continuous_inr)
  let W : X ⊕ Y → X ⊕ Y → Prop
    | .inl x, .inl y => S x y
    | .inr x, .inr y => T x y
    | _, _ => False
  refine ⟨W, ?_, ?_⟩
  · rintro (x | y)
    · obtain ⟨U, hu, hx, hr⟩ := hs x
      refine ⟨_, IsOpenEmbedding.inl.isOpenMap U hu, mem_image_of_mem _ hx, ?_⟩
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      exact hr a ha b hb
    obtain ⟨U, hu, hy, hr⟩ := ht y
    refine ⟨_, IsOpenEmbedding.inr.isOpenMap U hu, mem_image_of_mem _ hy, ?_⟩
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    exact hr a ha b hb
  rintro (x | x) (y | y) (z | z) h k <;> simp only [W] at h k
  · exact hs' x y z h k
  exact ht' x y z h k

end TopologyByExample

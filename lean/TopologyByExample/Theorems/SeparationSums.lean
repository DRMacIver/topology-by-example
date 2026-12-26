/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

/-!
# Strong collectionwise normality and monotone normality of disjoint sums

Both the square roots of diagonal neighbourhoods and the neighbourhood
operators for monotone normality can be chosen separately in each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Sum Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def disjointRel (A : X → X → Prop) (B : Y → Y → Prop) : X ⊕ Y → X ⊕ Y → Prop
  | .inl x, .inl y => A x y
  | .inr x, .inr y => B x y
  | _, _ => False

private theorem diagonal_sum {A : X → X → Prop} {B : Y → Y → Prop}
    (ha : DiagonalNeighbourhood A) (hb : DiagonalNeighbourhood B) :
    DiagonalNeighbourhood (disjointRel A B) := by
  rintro (x | x)
  · obtain ⟨U, ho, hx, h⟩ := ha x
    refine ⟨inl '' U, isOpenMap_inl _ ho, mem_image_of_mem _ hx, ?_⟩
    rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
    exact h y hy z hz
  · obtain ⟨U, ho, hx, h⟩ := hb x
    refine ⟨inr '' U, isOpenMap_inr _ ho, mem_image_of_mem _ hx, ?_⟩
    rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
    exact h y hy z hz

private theorem diagonal_preimage {f : X → Y} (hf : Continuous f) {R : Y → Y → Prop}
    (hr : DiagonalNeighbourhood R) : DiagonalNeighbourhood (fun x y ↦ R (f x) (f y)) := by
  intro x
  obtain ⟨U, ho, hx, h⟩ := hr (f x)
  exact ⟨f ⁻¹' U, ho.preimage hf, hx, fun _ hy _ hz ↦ h _ hy _ hz⟩

private theorem diagonal_all : DiagonalNeighbourhood (fun _ _ : X ↦ True) :=
  fun _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ _ _ ↦ trivial⟩

/-- A disjoint sum is strongly collectionwise normal if and only if both summands are. -/
theorem stronglyCollectionwiseNormal_sum_iff :
    StronglyCollectionwiseNormalSpace (X ⊕ Y) ↔
      StronglyCollectionwiseNormalSpace X ∧ StronglyCollectionwiseNormalSpace Y := by
  constructor
  · intro h
    constructor
    · refine ⟨fun R hr ↦ ?_⟩
      obtain ⟨S, hs, ht⟩ := h.root _ (diagonal_sum hr (diagonal_all (X := Y)))
      exact ⟨_, diagonal_preimage continuous_inl hs,
        fun x y z hxy hyz ↦ ht (.inl x) (.inl y) (.inl z) hxy hyz⟩
    · refine ⟨fun R hr ↦ ?_⟩
      obtain ⟨S, hs, ht⟩ := h.root _ (diagonal_sum (diagonal_all (X := X)) hr)
      exact ⟨_, diagonal_preimage continuous_inr hs,
        fun x y z hxy hyz ↦ ht (.inr x) (.inr y) (.inr z) hxy hyz⟩
  rintro ⟨hx, hy⟩
  refine ⟨fun R hr ↦ ?_⟩
  obtain ⟨A, ha, ha'⟩ := hx.root _ (diagonal_preimage continuous_inl hr)
  obtain ⟨B, hb, hb'⟩ := hy.root _ (diagonal_preimage continuous_inr hr)
  refine ⟨_, diagonal_sum ha hb, ?_⟩
  rintro (x | x) (y | y) (z | z) hxy hyz
  · exact ha' x y z hxy hyz
  · exact False.elim hyz
  · exact False.elim hxy
  · exact False.elim hxy
  · exact False.elim hxy
  · exact False.elim hxy
  · exact False.elim hyz
  · exact hb' x y z hxy hyz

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

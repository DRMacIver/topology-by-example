/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingExampleHCone
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.UniformConeTransfers
import Mathlib.Tactic.TypeStar

/-!
# Restricting square roots of diagonal neighbourhoods

Strong collectionwise normality passes to closed subspaces and retracts.
A failure of collectionwise normality on the base also persists on
the cone and on its product with a nonempty space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DiagonalRoots

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem pull {f : X → Y} (hf : Continuous f) {R : Y → Y → Prop}
    (hr : DiagonalNeighbourhood R) : DiagonalNeighbourhood (fun x y ↦ R (f x) (f y)) := by
  intro x
  obtain ⟨U, ho, hx, hu⟩ := hr (f x)
  exact ⟨_, ho.preimage hf, hx, fun _ hy _ hz ↦ hu _ hy _ hz⟩

/-- Closed subspaces inherit strong collectionwise normality. -/
theorem of_closedEmbedding [h : StronglyCollectionwiseNormalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) : StronglyCollectionwiseNormalSpace X := by
  refine ⟨fun R hr ↦ ?_⟩
  let T : Y → Y → Prop := fun a b ↦ ∀ x y, f x = a → f y = b → R x y
  have hT : DiagonalNeighbourhood T := by
    intro a
    by_cases ha : a ∈ range f
    · obtain ⟨x, rfl⟩ := ha
      obtain ⟨U, ho, hx, hu⟩ := hr x
      obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp ho
      refine ⟨V, hv, hx, ?_⟩
      rintro _ hy _ hz y z rfl rfl
      exact hu y hy z hz
    · refine ⟨_, hf.isClosed_range.isOpen_compl, ha, ?_⟩
      rintro _ hy _ _ y z rfl _
      exact (hy (mem_range_self y)).elim
  obtain ⟨S, hs, ht⟩ := h.root T hT
  exact ⟨_, pull hf.continuous hs, fun x y z hxy hyz ↦ ht _ _ _ hxy hyz x z rfl rfl⟩

/-- Retracts inherit strong collectionwise normality. -/
theorem of_retract [h : StronglyCollectionwiseNormalSpace Y] {i : X → Y} {r : Y → X}
    (hi : Continuous i) (hr : Continuous r) (he : Function.LeftInverse r i) :
    StronglyCollectionwiseNormalSpace X := by
  refine ⟨fun R hR ↦ ?_⟩
  obtain ⟨S, hs, ht⟩ := h.root _ (pull hr hR)
  refine ⟨_, pull hi hs, fun x y z hxy hyz ↦ ?_⟩
  simpa only [he x, he z] using ht (i x) (i y) (i z) hxy hyz

/-- Strong collectionwise normality passes from the cone to its base. -/
theorem cone [StronglyCollectionwiseNormalSpace (UniformCone X)] :
    StronglyCollectionwiseNormalSpace X :=
  of_closedEmbedding UniformCone.isClosedEmbedding_base

/-- The first factor is a retract when the second is nonempty. -/
theorem left [Nonempty Y] [StronglyCollectionwiseNormalSpace (X × Y)] :
    StronglyCollectionwiseNormalSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact of_retract (i := fun x ↦ (x, y)) (continuous_id.prodMk continuous_const)
    continuous_fst (fun _ ↦ rfl)

/-- The second factor is a retract when the first is nonempty. -/
theorem right [Nonempty X] [StronglyCollectionwiseNormalSpace (X × Y)] :
    StronglyCollectionwiseNormalSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact of_retract (i := fun y ↦ (x, y)) (continuous_const.prodMk continuous_id)
    continuous_snd (fun _ ↦ rfl)

/-- Without closed points every uncountable set has an accumulation point. -/
theorem extent (h : ¬ HasClosedPoint X) (s : Set X) (hs : ¬ s.Countable) :
    ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨x, hx⟩ := (show s.Infinite from fun hf ↦ hs hf.countable).nonempty
  by_contra! hn
  exact h ⟨x, isClosed_iff_accPt.mpr fun y hy ↦
    (hn y (hy.mono (principal_mono.mpr (singleton_subset_iff.mpr hx)))).elim⟩

/-- A family on a retract can be expanded in the ambient space. -/
theorem collectionwise_retract [CollectionwiseNormalSpace Y] {i : X → Y} {r : Y → X}
    (hi : Continuous i) (hr : Continuous r) (he : Function.LeftInverse r i) :
    CollectionwiseNormalSpace X := by
  constructor
  intro A hc hd
  let F (s : A) := r ⁻¹' (s : Set X)
  have hf : IsDiscreteFamily F := by
    intro y
    obtain ⟨U, ho, hx, hu⟩ := hd (r y)
    refine ⟨_, ho.preimage hr, hx, ?_⟩
    rintro a b ⟨u, h₁, h₂⟩ ⟨v, h₃, h₄⟩
    exact hu a b ⟨r u, h₁, h₂⟩ ⟨r v, h₃, h₄⟩
  obtain ⟨V, ho, hv, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F
    (fun s ↦ (hc _ s.property).preimage hr) hf
  refine ⟨fun s ↦ i ⁻¹' V s, fun s ↦ (ho s).preimage hi, ?_, fun _ _ h ↦ (hp h).preimage _⟩
  intro s x hx
  exact hv s (show r (i x) ∈ s.val by rwa [he x])

/-- The base of a collectionwise normal cone is collectionwise normal. -/
theorem collectionwise_cone [CollectionwiseNormalSpace (UniformCone X)] :
    CollectionwiseNormalSpace X :=
  collectionwise_of_closedEmbedding UniformCone.isClosedEmbedding_base

/-- Collectionwise normality of the product gives it on the first factor. -/
theorem collectionwise_left [Nonempty Y] [CollectionwiseNormalSpace (X × Y)] :
    CollectionwiseNormalSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact collectionwise_retract (i := fun x ↦ (x, y)) (continuous_id.prodMk continuous_const)
    continuous_fst (fun _ ↦ rfl)

/-- Collectionwise normality of the product gives it on the second factor. -/
theorem collectionwise_right [Nonempty X] [CollectionwiseNormalSpace (X × Y)] :
    CollectionwiseNormalSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact collectionwise_retract (i := fun y ↦ (x, y)) (continuous_const.prodMk continuous_id)
    continuous_snd (fun _ ↦ rfl)

end TopologyByExample.DiagonalRoots

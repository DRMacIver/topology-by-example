/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Small

/-!
# Strong collectionwise normality by cocountable squares

The intersection condition on closed sets lets us detect the
strong collectionwise normality of a space with countable clopen
neighbourhoods for all countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- Strong collectionwise normality puts a cocountable square in each
diagonal neighbourhood when uncountable closed sets meet. -/
theorem ClosedIntersection.diagonal (h : ClosedIntersection X)
    [StronglyCollectionwiseNormalSpace X] (R : X → X → Prop)
    (hr : DiagonalNeighbourhood R) :
    ∃ D : Set X, D.Countable ∧ ∀ x ∉ D, ∀ y ∉ D, R x y := by
  obtain ⟨S,hs,hs'⟩ := StronglyCollectionwiseNormalSpace.root R hr
  obtain ⟨T,ht,ht'⟩ := StronglyCollectionwiseNormalSpace.root S hs
  exact h.square ht ht' hs'

/-- A strongly collectionwise normal T₁ space where any two uncountable
closed sets meet can only have a small diagonal if it is countable. -/
theorem ClosedIntersection.countable_of_roots (h : ClosedIntersection X)
    [StronglyCollectionwiseNormalSpace X] (hd : SmallDiagonal X) : Countable X := by
  by_contra hn
  have : Uncountable X := not_countable_iff.mp hn
  obtain ⟨a,ha⟩ := enumeration (X := X)
  obtain ⟨R,hr,he⟩ := diagonal_escape ha hd
  obtain ⟨D,hD,ht⟩ := h.diagonal R hr
  obtain ⟨b,hb⟩ := exists_bound_of_countable (hD.preimage ha)
  obtain ⟨z,hz,hnz⟩ := he b
  exact hnz (ht _ (fun h ↦ hz.not_ge (show z < b from hb h).le) _
    (fun h ↦ (lt_trans hz (lt_next z)).not_ge (show next z < b from hb h).le))

variable [NormalSpace X]

private theorem root_on_clopen {K : Set X} (hk : IsClopen K) (hc : K.Countable)
    {R : X → X → Prop} (hr : DiagonalNeighbourhood R)
    (he : ∀ x ∉ K, ∀ y ∉ K, R x y) :
    ∃ T, DiagonalNeighbourhood T ∧ ∀ x y z, T x y → T y z → R x z := by
  have : Countable K := countable_coe_iff.mpr hc
  have : NormalSpace K := hk.isClosed.isClosedEmbedding_subtypeVal.normalSpace
  have : FullyT4Space K := fullyT4Space_of_normalSpace_of_paracompactSpace
  have : StronglyCollectionwiseNormalSpace K := strongCollectionwise_of_fullyT4
  have hr' : DiagonalNeighbourhood (fun x y : K ↦ R x y) := by
    intro x
    obtain ⟨U,ho,hx,hu⟩ := hr x
    exact ⟨_, ho.preimage continuous_subtypeVal, hx, fun _ hy _ hz ↦ hu _ hy _ hz⟩
  obtain ⟨S,hs,hs'⟩ := StronglyCollectionwiseNormalSpace.root _ hr'
  let T (x y : X) := (∃ hx hy, S ⟨x,hx⟩ ⟨y,hy⟩) ∨ (x ∉ K ∧ y ∉ K)
  refine ⟨T,fun x ↦ ?_,fun x y z hxy hyz ↦ ?_⟩
  · by_cases hx : x ∈ K
    · obtain ⟨U,ho,hu,hU⟩ := hs ⟨x,hx⟩
      refine ⟨_,hk.isOpen.isOpenMap_subtypeVal U ho,⟨_,hu,rfl⟩,?_⟩
      rintro _ ⟨y,hy,rfl⟩ _ ⟨z,hz,rfl⟩
      exact Or.inl ⟨y.property,z.property,hU _ hy _ hz⟩
    exact ⟨Kᶜ,hk.isClosed.isOpen_compl,hx,fun _ hy _ hz ↦ Or.inr ⟨hy,hz⟩⟩
  rcases hxy with ⟨hx,hy,h₁⟩ | ⟨hx,hy⟩ <;> rcases hyz with ⟨hy',hz,h₂⟩ | ⟨hy',hz⟩
  · exact hs' _ _ _ h₁ h₂
  · exact (hy' hy).elim
  · exact (hy hy').elim
  exact he _ hx _ hz

/-- The cocountable square condition also suffices if each countable
set has a countable clopen neighbourhood. -/
theorem ClosedIntersection.strong_iff (h : ClosedIntersection X)
    (cover : ∀ A : Set X, A.Countable → ∃ K : Set X, K.Countable ∧ IsClopen K ∧ A ⊆ K) :
    StronglyCollectionwiseNormalSpace X ↔
      ∀ R, DiagonalNeighbourhood R →
        ∃ D : Set X, D.Countable ∧ ∀ x ∉ D, ∀ y ∉ D, R x y := by
  refine ⟨fun _ ↦ h.diagonal,fun he ↦ ⟨fun R hr ↦ ?_⟩⟩
  obtain ⟨D,hd,ht⟩ := he R hr
  obtain ⟨K,hc,hk,hs⟩ := cover D hd
  exact root_on_clopen hk hc hr (fun x hx y hy ↦
    ht x (mt (@hs x) hx) y (mt (@hs y) hy))

end TopologyByExample.ChartOrdinal

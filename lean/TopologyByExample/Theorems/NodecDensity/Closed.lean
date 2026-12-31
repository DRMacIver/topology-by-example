/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensity.Classes
public import TopologyByExample.Theorems.NodecDensity.Extent
import TopologyByExample.Theorems.TinyBundle026

/-!
# Closed points in separable nodec spaces of countable extent

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]

/-- Separability passes to closed subspaces here because their
boundaries are countable. -/
theorem closed_separable (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D))
    {F : Set X} (hf : IsClosed F) : SeparableSpace F := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  have hh : (frontier F).Countable := RigidTraces.small_preimage hn .id hc _
    (isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hf))
  refine ⟨⟨_, (hd.union hh).preimage (Subtype.val_injective (p := (· ∈ F))),
    dense_iff_inter_open.mpr ?_⟩⟩
  rintro V hv ⟨x, hx⟩
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  by_cases h : x.val ∈ interior F
  · obtain ⟨y, ⟨hy, hy'⟩, hm⟩ := dense_iff_inter_open.mp he _
      (hu.inter isOpen_interior) ⟨x.val, hx, h⟩
    exact ⟨⟨y, interior_subset hy'⟩, hy, .inl hm⟩
  exact ⟨x, hx, .inr ⟨subset_closure x.property, h⟩⟩

/-- The closed points form a countable set when the bounding number
exceeds the first uncountable cardinal. -/
theorem few_closed (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) (hs : Separates X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    (closedPoints X).Countable := by
  have := hausdorff hs
  have h := closed hn hs
  have := closed_separable hn hc h
  exact countable_coe_iff.mp (countable hb (hn.of_isEmbedding .subtypeVal)
    (countableExtent_of_isClosedEmbedding h.isClosedEmbedding_subtypeVal hc))

/-- All nonclosed classes are open, so a countable dense set
accounts for them. -/
theorem few_classes (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) (hs : Separates X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    Countable (SeparationQuotient X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  apply countable_univ_iff.mp
  apply ((hd.union (few_closed hb hn hs hc)).image SeparationQuotient.mk).mono
  intro z _
  obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
  by_cases hx : x ∈ closedPoints X
  · exact mem_image_of_mem _ (.inr hx)
  obtain ⟨U, ho, hu, -, hi⟩ := local_class hn hs hx
  obtain ⟨y, hy, hy'⟩ := dense_iff_inter_open.mp he _ ho ⟨x, hu⟩
  exact ⟨y, .inl hy', SeparationQuotient.mk_eq_mk.mpr (hi y hy).symm⟩

theorem separated_countable [T0Space X] (hb : ¬ boundingNumber = ℵ₁)
    (hn : NodecSpace X) (hs : Separates X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : Countable X := by
  have := few_classes hb hn hs hc
  have hi : Injective (SeparationQuotient.mk (X := X)) := fun _ _ h ↦
    (SeparationQuotient.mk_eq_mk.mp h).eq
  exact hi.countable

end TopologyByExample.NodecDensity

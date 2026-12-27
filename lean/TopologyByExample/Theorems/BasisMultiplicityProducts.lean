/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Bounded bases in sums and products

Put the families on separate summands or take products of two families.
Both arguments work at a point and on neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BasisMultiplicity

variable {α β ι κ : Type*} {b : Bound} {t : Test}

/-- Products respect all three size bounds. -/
theorem Bound.Holds.prod {S : Set α} {T : Set β} (h : b.Holds S) (k : b.Holds T) :
    b.Holds (S ×ˢ T) := by
  cases b with
  | one => exact Set.Subsingleton.prod h k
  | finite => exact Set.Finite.prod h k
  | countable => exact Set.Countable.prod h k

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {B : Set (Set X)} {C : Set (Set Y)}

/-- A pair of families with the same bound gives a rectangular family with that bound. -/
theorem Limited.prod (h : Limited t b B) (k : Limited t b C) :
    Limited t b (image2 (· ×ˢ ·) B C) := by
  rintro ⟨x, y⟩
  obtain ⟨U, hu, hm⟩ := h x
  obtain ⟨V, hv, hn⟩ := k y
  refine ⟨U ×ˢ V, ?_, (hm.prod hn).image_subset (fun p ↦ p.1 ×ˢ p.2) ?_⟩
  · cases t with
    | point => exact (show (x, y) ∈ U ×ˢ V from ⟨hu, hv⟩)
    | neighbourhood => exact prod_mem_nhds hu hv
  · rintro _ ⟨⟨A, ha, D, hd, rfl⟩, ⟨a, d⟩, ⟨hA, hD⟩, hU, hV⟩
    exact ⟨(A, D), ⟨⟨ha, a, hA, hU⟩, hd, d, hD, hV⟩, rfl⟩

/-- Repetition or reordering of the families has no effect on existence. -/
theorem HasBase.reindex (h : HasBase ι t b X) {f : κ → ι} (hf : Function.Surjective f) :
    HasBase κ t b X := by
  obtain ⟨B, hb, h⟩ := h
  exact ⟨B ∘ f, by simpa only [Function.comp_def, hf.iUnion_comp] using hb, fun i ↦ h (f i)⟩

/-- Take one rectangular family per pair of indices. -/
theorem HasBase.rectangles (h : HasBase ι t b X) (k : HasBase κ t b Y) :
    HasBase (ι × κ) t b (X × Y) := by
  obtain ⟨B, hb, h⟩ := h
  obtain ⟨C, hc, k⟩ := k
  refine ⟨fun p ↦ image2 (· ×ˢ ·) (B p.1) (C p.2), ?_, fun p ↦ (h p.1).prod (k p.2)⟩
  convert hb.prod hc using 1
  ext U
  constructor
  · intro hu
    obtain ⟨⟨i, j⟩, A, ha, D, hd, rfl⟩ := mem_iUnion.mp hu
    exact ⟨A, mem_iUnion.mpr ⟨i, ha⟩, D, mem_iUnion.mpr ⟨j, hd⟩, rfl⟩
  · rintro ⟨A, ha, D, hd, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp ha
    obtain ⟨j, hj⟩ := mem_iUnion.mp hd
    exact mem_iUnion.mpr ⟨(i, j), A, hi, D, hj, rfl⟩

/-- Countably many paired layers can be renumbered by the natural numbers. -/
theorem HasBase.prod_nat (h : HasBase ℕ t b X) (k : HasBase ℕ t b Y) :
    HasBase ℕ t b (X × Y) :=
  (h.rectangles k).reindex (f := Nat.unpair)
    (by rintro ⟨i, j⟩; exact ⟨Nat.pair i j, Nat.unpair_pair i j⟩)

/-- A single family in each factor gives a single family in the product. -/
theorem HasBase.prod_unit (h : HasBase Unit t b X) (k : HasBase Unit t b Y) :
    HasBase Unit t b (X × Y) :=
  (h.rectangles k).reindex (f := fun _ ↦ ((), ()))
    (by rintro ⟨⟨⟩, ⟨⟩⟩; exact ⟨(), rfl⟩)

/-- Factor embeddings give the converse whenever both factors are nonempty. -/
theorem prod_iff [Nonempty X] [Nonempty Y]
    (hp : HasBase ι t b X → HasBase ι t b Y → HasBase ι t b (X × Y)) :
    HasBase ι t b (X × Y) ↔ HasBase ι t b X ∧ HasBase ι t b Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨fun h ↦ ⟨h.of_isInducing (isInducing_prodMkLeft y),
    h.of_isInducing (isInducing_prodMkRight x)⟩, fun h ↦ hp h.1 h.2⟩

private theorem test_image {f : X → Y} (hf : IsOpenMap f) {x : X} {U : Set X}
    (hu : U ∈ t.filter x) : f '' U ∈ t.filter (f x) := by
  cases t with
  | point => exact mem_image_of_mem f (show x ∈ U from hu)
  | neighbourhood => exact hf.image_mem_nhds hu

/-- On a sum, each point sees only its own summand. -/
theorem Limited.sum (h : Limited t b B) (k : Limited t b C) :
    Limited t b ((Set.image Sum.inl '' B) ∪ (Set.image Sum.inr '' C)) := by
  rintro (x | y)
  · obtain ⟨U, hu, hm⟩ := h x
    refine ⟨_, test_image isOpenMap_inl hu, hm.image_subset (Set.image Sum.inl) ?_⟩
    rintro _ ⟨(⟨A, ha, rfl⟩ | ⟨A, ha, rfl⟩), _, ⟨a, hA, rfl⟩, u, hU, e⟩
    · exact ⟨A, ⟨ha, a, hA, Sum.inl_injective e ▸ hU⟩, rfl⟩
    · cases e
  · obtain ⟨V, hv, hm⟩ := k y
    refine ⟨_, test_image isOpenMap_inr hv, hm.image_subset (Set.image Sum.inr) ?_⟩
    rintro _ ⟨(⟨A, ha, rfl⟩ | ⟨A, ha, rfl⟩), _, ⟨a, hA, rfl⟩, v, hV, e⟩
    · cases e
    · exact ⟨A, ⟨ha, a, hA, Sum.inr_injective e ▸ hV⟩, rfl⟩

/-- Sum bases may be joined one family at a time. -/
theorem sum_iff : HasBase ι t b (X ⊕ Y) ↔ HasBase ι t b X ∧ HasBase ι t b Y := by
  refine ⟨fun h ↦ ⟨h.of_isInducing IsEmbedding.inl.isInducing,
    h.of_isInducing IsEmbedding.inr.isInducing⟩, ?_⟩
  rintro ⟨⟨B, hb, h⟩, ⟨C, hc, k⟩⟩
  refine ⟨fun i ↦ Set.image Sum.inl '' B i ∪ Set.image Sum.inr '' C i, ?_,
    fun i ↦ (h i).sum (k i)⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hu
    obtain ⟨i, ⟨V, hv, rfl⟩ | ⟨V, hv, rfl⟩⟩ := mem_iUnion.mp hu
    · exact isOpenMap_inl _ (hb.isOpen (mem_iUnion.mpr ⟨i, hv⟩))
    · exact isOpenMap_inr _ (hc.isOpen (mem_iUnion.mpr ⟨i, hv⟩))
  · rintro (x | y) U hx hu
    · obtain ⟨V, hv, hV, hs⟩ :=
        hb.exists_subset_of_mem_open (show x ∈ Sum.inl ⁻¹' U from hx) (hu.preimage continuous_inl)
      obtain ⟨i, hi⟩ := mem_iUnion.mp hv
      exact ⟨_, mem_iUnion.mpr ⟨i, Or.inl (mem_image_of_mem _ hi)⟩,
        mem_image_of_mem _ hV, image_subset_iff.mpr hs⟩
    · obtain ⟨V, hv, hV, hs⟩ :=
        hc.exists_subset_of_mem_open (show y ∈ Sum.inr ⁻¹' U from hx) (hu.preimage continuous_inr)
      obtain ⟨i, hi⟩ := mem_iUnion.mp hv
      exact ⟨_, mem_iUnion.mpr ⟨i, Or.inr (mem_image_of_mem _ hi)⟩,
        mem_image_of_mem _ hV, image_subset_iff.mpr hs⟩

end TopologyByExample.BasisMultiplicity

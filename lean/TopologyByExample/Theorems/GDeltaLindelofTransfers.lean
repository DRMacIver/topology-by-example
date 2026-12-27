/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterRothberger
public import TopologyByExample.Theorems.ClosedLindelof
public import TopologyByExample.Theorems.GDeltaClosed
import TopologyByExample.Theorems.SparseTwin058

/-!
# Transfer of Lindelöfness of Gδ modifications

The property pulls back under closed maps with suitable fibres
and under inducing maps with Fσ range. It is preserved by products,
countable unions and continuous images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.LindelofGDeltaModification

open GDeltaModification GDeltaCover

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closed maps with compact fibres of Lindelöf Gδ modification
pull back the same covering property. -/
theorem of_closedMap (h : LindelofGDeltaModification Y) {f : X → Y} (hf : IsClosedMap f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y})) (hl : ∀ y, LindelofGDeltaModification (f ⁻¹' {y})) :
    LindelofGDeltaModification X :=
  lindelofSpace_of_closedMap (closedMap hf hk hl) fun _ ↦ isLindelof_fibre (hl _)

/-- A countable-to-one proper map suffices. -/
theorem of_proper (h : LindelofGDeltaModification Y) {f : X → Y} (hf : IsProperMap f)
    (hc : ∀ y, (f ⁻¹' {y}).Countable) : LindelofGDeltaModification X := by
  refine of_closedMap h hf.isClosedMap (fun _ ↦ hf.isCompact_preimage isCompact_singleton)
    fun y ↦ ?_
  have := (hc y).to_subtype
  exact of_countable

/-- The image of the inducing map need only be Fσ. -/
theorem of_inducing (h : LindelofGDeltaModification Y) {f : X → Y} (hf : IsInducing f)
    (hs : IsGδ (range f)ᶜ) : LindelofGDeltaModification X := by
  have he : range (liftMap f) = val ⁻¹' range f := by
    ext y
    exact ⟨by rintro ⟨x, rfl⟩; exact mem_range_self x.val,
      by rintro ⟨x, hx⟩; exact ⟨mk x, injective hx⟩⟩
  rw [← operator_iff, ← isLindelof_univ_iff, (inducing hf).isLindelof_iff, image_univ, he]
  exact isLindelof_univ.of_isClosed_subset (isOpen_compl_iff.mp (isOpen_preimage hs))
    (subset_univ _)

/-- An inducing surjection preserves and reflects the condition. -/
theorem induced_iff {f : X → Y} (hf : IsInducing f) (hs : Surjective f) :
    LindelofGDeltaModification X ↔ LindelofGDeltaModification Y :=
  ⟨fun h ↦ image h hf.continuous hs, fun h ↦
    of_inducing h hf (by rw [hs.range_eq]; exact isClosed_univ.isOpen_compl.isGδ)⟩

/-- Closed subspaces inherit the covering property. -/
theorem of_closedEmbedding (h : LindelofGDeltaModification Y) {f : X → Y}
    (hf : IsClosedEmbedding f) : LindelofGDeltaModification X :=
  of_inducing h hf.isInducing hf.isClosed_range.isOpen_compl.isGδ

/-- Countably many continuous images suffice. -/
theorem of_images {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, LindelofGDeltaModification (A i)) (f : ∀ i, A i → X)
    (hf : ∀ i, Continuous (f i)) (hs : ∀ x, ∃ i y, f i y = x) :
    LindelofGDeltaModification X := by
  refine iff_countablyCovered.mpr fun G ho he ↦
    (CountablyCovered.iUnion fun i ↦ countablyCovered (h i) ho he (hf i)).mono ?_
  exact fun x _ ↦ mem_iUnion.mpr (hs x)

/-- Disjoint sums test the condition separately on the two summands. -/
theorem sum_iff : LindelofGDeltaModification (X ⊕ Y) ↔
    LindelofGDeltaModification X ∧ LindelofGDeltaModification Y := by
  refine ⟨fun h ↦ ⟨of_closedEmbedding h IsClosedEmbedding.inl,
    of_closedEmbedding h IsClosedEmbedding.inr⟩, ?_⟩
  rintro ⟨hx, hy⟩
  refine iff_countablyCovered.mpr fun G ho he ↦
    ((countablyCovered hx ho he continuous_inl).union
      (countablyCovered hy ho he continuous_inr)).mono ?_
  rintro (x | y) _
  · exact Or.inl (mem_range_self x)
  exact Or.inr (mem_range_self y)

/-- A product of two spaces with Lindelöf Gδ modifications also has one. -/
theorem prod (h : LindelofGDeltaModification X) (k : LindelofGDeltaModification Y) :
    LindelofGDeltaModification (X × Y) := by
  have : LindelofSpace (GDeltaModification X × GDeltaModification Y) :=
    PSpace.lindelofSpace_prod
  exact LindelofSpace.of_continuous_surjective (prodHomeomorph X Y).symm.continuous
    (prodHomeomorph X Y).symm.surjective

/-- For nonempty products each factor is a continuous image. -/
theorem prod_iff [Nonempty X] [Nonempty Y] : LindelofGDeltaModification (X × Y) ↔
    LindelofGDeltaModification X ∧ LindelofGDeltaModification Y :=
  ⟨fun h ↦ ⟨image h continuous_fst Prod.fst_surjective,
    image h continuous_snd Prod.snd_surjective⟩, fun h ↦ prod h.1 h.2⟩

end TopologyByExample.LindelofGDeltaModification

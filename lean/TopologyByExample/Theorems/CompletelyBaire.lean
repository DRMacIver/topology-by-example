/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.EngelkingIntegration
import Mathlib.Topology.LocalAtTarget

/-!
# Completely Baire spaces

Every closed subspace must be Baire. This condition passes
to arbitrary Gδ subspaces and to open continuous images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

/-- Every closed subspace is Baire. -/
abbrev CompletelyBaire (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → BaireSpace F

namespace CompletelyBaire

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed embedding into a completely Baire space gives a Baire domain. -/
theorem baire_of_closedEmbedding (h : CompletelyBaire Y) {f : X → Y}
    (hf : IsClosedEmbedding f) : BaireSpace X := by
  have := h _ hf.isClosed_range
  exact hf.isEmbedding.toHomeomorph.isOpenEmbedding.baireSpace

/-- In particular the space itself is Baire. -/
theorem baire (h : CompletelyBaire X) : BaireSpace X :=
  h.baire_of_closedEmbedding IsClosedEmbedding.id

/-- Complete Baireness passes to closed subspaces. -/
theorem of_closedEmbedding (h : CompletelyBaire Y) {f : X → Y}
    (hf : IsClosedEmbedding f) : CompletelyBaire X :=
  fun _ hs ↦ h.baire_of_closedEmbedding (hf.comp hs.isClosedEmbedding_subtypeVal)

/-- Homeomorphism invariance of complete Baireness. -/
theorem invariant (e : X ≃ₜ Y) : CompletelyBaire X ↔ CompletelyBaire Y :=
  ⟨fun h ↦ of_closedEmbedding h e.symm.isClosedEmbedding,
    fun h ↦ of_closedEmbedding h e.isClosedEmbedding⟩

/-- An open continuous surjection preserves complete Baireness. -/
theorem image (h : CompletelyBaire X) {f : X → Y}
    (hf : IsOpenQuotientMap f) : CompletelyBaire Y := by
  intro F hs
  have := h _ (hs.preimage hf.continuous)
  exact (hf.restrictPreimage F).baireSpace

/-- If a subspace is relatively closed in a Gδ set, its trace
in its closure is dense Gδ and therefore Baire. -/
theorem of_gdelta (h : CompletelyBaire Y) {f : X → Y} (hf : IsEmbedding f)
    (hg : IsGδ (range f)) : CompletelyBaire X := by
  intro F hs
  let K := closure (f '' F)
  let g : F → K := fun x ↦ ⟨f x.val, subset_closure (mem_image_of_mem _ x.property)⟩
  have he : IsEmbedding g :=
    IsEmbedding.subtypeVal.of_comp_iff.mp (hf.comp IsEmbedding.subtypeVal)
  have hd : Dense (range g) := by
    intro p
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    change p.val ∈ closure (range (f ∘ (Subtype.val : F → X)))
    rw [range_comp, Subtype.range_val]
    exact p.property
  have hrg : range g = Subtype.val ⁻¹' range f := by
    ext p
    constructor
    · rintro ⟨q, rfl⟩
      exact mem_range_self _
    rintro ⟨x, hx⟩
    have hfx : x ∈ F := hf.isInducing.isClosed_iff'.mp hs x (hx.symm ▸ p.property)
    exact ⟨⟨x, hfx⟩, Subtype.ext hx⟩
  have hk : BaireSpace K := h _ isClosed_closure
  have hr : IsGδ (range g) := hrg.symm ▸ hg.preimage continuous_subtypeVal
  have := hr.baireSpace_of_dense hd
  exact he.toHomeomorph.isOpenEmbedding.baireSpace

/-- In particular the condition is open hereditary. -/
theorem of_openEmbedding (h : CompletelyBaire Y) {f : X → Y}
    (hf : IsOpenEmbedding f) : CompletelyBaire X :=
  of_gdelta h hf.isEmbedding hf.isOpen_range.isGδ

/-- A completely metrizable space is completely Baire. -/
theorem of_complete [IsCompletelyMetrizableSpace X] : CompletelyBaire X := by
  intro F hf
  have := hf.isCompletelyMetrizableSpace
  exact baireSpace_of_isCompletelyMetrizableSpace

/-- Every regular countably compact space is completely Baire. -/
theorem of_countablyCompact [RegularSpace X] [CountablyCompactSpace X] :
    CompletelyBaire X := by
  intro F hf
  have := hf.isClosedEmbedding_subtypeVal.countablyCompactSpace
  exact baireSpace_of_countablyCompactSpace_of_regularSpace

/-- Every regular weakly locally compact space is completely Baire. -/
theorem of_weaklyLocallyCompact [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyBaire X := by
  intro F hf
  have := hf.isClosedEmbedding_subtypeVal.weaklyLocallyCompactSpace
  exact baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- Every scattered space is completely Baire. -/
theorem of_scattered [ScatteredSpace X] : CompletelyBaire X := by
  intro F _
  have : ScatteredSpace F := ScatteredSpace.of_injective Subtype.val_injective
    continuous_subtypeVal
  exact baireSpace_of_scatteredSpace

end CompletelyBaire

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrategicSelectionSums

/-!
# Products and disjoint sums for selection properties stable under finite powers

The product of two nonempty spaces is a continuous image of the square
of their sum. Conversely, the sum is the union of the images of two
continuous maps on their product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem sum_square_map [Nonempty X] [Nonempty Y] :
    ∃ f : (Bool → X ⊕ Y) → X × Y, Continuous f ∧ Surjective f := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  let l : X ⊕ Y → X := Sum.elim id (fun _ ↦ x)
  let r : X ⊕ Y → Y := Sum.elim (fun _ ↦ y) id
  refine ⟨fun u ↦ (l (u false), r (u true)), ?_, fun z ↦ ?_⟩
  · exact ((continuous_id.sumElim continuous_const).comp (continuous_apply false)).prodMk
      ((continuous_const.sumElim continuous_id).comp (continuous_apply true))
  exact ⟨fun b ↦ if b then .inr z.2 else .inl z.1, rfl⟩

private theorem product_maps [Nonempty X] [Nonempty Y] :
    ∃ f : Bool → X × Y → X ⊕ Y, (∀ i, Continuous (f i)) ∧ ∀ z, ∃ i w, f i w = z := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun i z ↦ if i then .inr z.2 else .inl z.1, ?_, ?_⟩
  · rintro (_ | _)
    · exact continuous_inl.comp continuous_fst
    · exact continuous_inr.comp continuous_snd
  rintro (a | b)
  · exact ⟨false, (a, y), rfl⟩
  · exact ⟨true, (x, b), rfl⟩

/-- The γ property of a product is equivalent to that of the sum. -/
theorem OmegaGamma.prod_iff_sum [Nonempty X] [Nonempty Y] :
    OmegaGamma (X × Y) ↔ OmegaGamma (X ⊕ Y) := by
  obtain ⟨f, hf, hs⟩ := product_maps (X := X) (Y := Y)
  obtain ⟨g, hg, ht⟩ := sum_square_map (X := X) (Y := Y)
  exact ⟨fun h ↦ h.of_countable_images f hf hs, fun h ↦ h.pi.of_surjective hg ht⟩

/-- The δ property of a product is equivalent to that of the sum. -/
theorem GerlitsNagyDelta.prod_iff_sum [Nonempty X] [Nonempty Y] :
    GerlitsNagyDelta (X × Y) ↔ GerlitsNagyDelta (X ⊕ Y) := by
  obtain ⟨f, hf, hs⟩ := product_maps (X := X) (Y := Y)
  obtain ⟨g, hg, ht⟩ := sum_square_map (X := X) (Y := Y)
  exact ⟨fun h ↦ h.of_countable_images f hf hs, fun h ↦ (h.pi Bool).image hg ht⟩

/-- The Hurewicz property in all finite powers agrees for a product and the sum. -/
theorem OmegaHurewicz.prod_iff_sum [Nonempty X] [Nonempty Y] :
    OmegaHurewicz (X × Y) ↔ OmegaHurewicz (X ⊕ Y) := by
  obtain ⟨f, hf, hs⟩ := product_maps (X := X) (Y := Y)
  obtain ⟨g, hg, ht⟩ := sum_square_map (X := X) (Y := Y)
  exact ⟨fun h ↦ h.of_countable_images f hf hs, fun h ↦ (h.pi Bool).image hg ht⟩

/-- A strategically Rothberger factor preserves the γ property. -/
theorem OmegaGamma.prod_strategic (h : OmegaGamma X) (hy : Wins .point .one .history Y) :
    OmegaGamma (X × Y) := by
  rcases isEmpty_or_nonempty X with he | he
  · exact of_countable
  rcases isEmpty_or_nonempty Y with he | he
  · exact of_countable
  exact prod_iff_sum.mpr (h.sum_strategic hy)

/-- A strategically Rothberger factor preserves the δ property. -/
theorem GerlitsNagyDelta.prod_strategic (h : GerlitsNagyDelta X)
    (hy : Wins .point .one .history Y) : GerlitsNagyDelta (X × Y) := by
  rcases isEmpty_or_nonempty X with he | he
  · exact OmegaGamma.of_countable.delta
  rcases isEmpty_or_nonempty Y with he | he
  · exact OmegaGamma.of_countable.delta
  exact prod_iff_sum.mpr (h.sum_strategic hy)

/-- A strategically Menger factor preserves the Hurewicz property in all finite powers. -/
theorem OmegaHurewicz.prod_strategic (h : OmegaHurewicz X)
    (hy : Wins .point .fin .history Y) : OmegaHurewicz (X × Y) := by
  rcases isEmpty_or_nonempty X with he | he
  · exact OmegaGamma.of_countable.omegaHurewicz
  rcases isEmpty_or_nonempty Y with he | he
  · exact OmegaGamma.of_countable.omegaHurewicz
  exact prod_iff_sum.mpr (h.sum_strategic hy)

end TopologyByExample.SelectionPrinciples

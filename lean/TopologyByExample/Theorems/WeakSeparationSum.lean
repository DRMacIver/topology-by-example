/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare

/-!
# Anticompactness and the KC square property of a disjoint sum

The diagonal of a compact set in a sum splits into the diagonals of its two compact parts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A sum is anticompact exactly when both summands are anticompact. -/
theorem anticompactSpace_sum_iff :
    AnticompactSpace (X ⊕ Y) ↔ AnticompactSpace X ∧ AnticompactSpace Y := by
  constructor
  · intro h
    exact ⟨⟨fun s hs ↦ (finite_image_iff Sum.inl_injective.injOn).mp
      (h.finite_of_isCompact _ (hs.image continuous_inl))⟩,
      ⟨fun s hs ↦ (finite_image_iff Sum.inr_injective.injOn).mp
      (h.finite_of_isCompact _ (hs.image continuous_inr))⟩⟩
  · rintro ⟨hX, hY⟩
    exact ⟨fun s hs ↦ finite_preimage_inl_and_inr.mp
      ⟨hX.finite_of_isCompact _ (IsClosedEmbedding.inl.isCompact_preimage hs),
       hY.finite_of_isCompact _ (IsClosedEmbedding.inr.isCompact_preimage hs)⟩⟩

/-- Testing only the diagonals of compact sets suffices to test the KC square property. -/
theorem kcSquare_iff_isClosed_diag :
    KCSquare X ↔ ∀ s : Set X, IsCompact s → IsClosed (Function.diag '' s) := by
  constructor
  · intro h s hs
    exact KCSpace.isClosed_of_isCompact (self := h.kc) _
      (hs.image (continuous_id.prodMk continuous_id))
  · intro h
    apply kcSquare_iff.mpr
    intro s hs
    have hc := h s hs
    constructor
    · have hd : Continuous (Function.diag : X → X × X) := continuous_id.prodMk continuous_id
      simpa only [preimage_image_eq _ Function.diag_injective] using hc.preimage hd
    · rw [t2_iff_isClosed_diagonal]
      have he : Prod.map (Subtype.val : s → X) (Subtype.val : s → X) ⁻¹'
          (Function.diag '' s) = diagonal s := by
        ext ⟨⟨x, hx⟩, ⟨y, hy⟩⟩
        simp [diag_image, hx, hy]
      rw [← he]
      exact hc.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)

private theorem kcSquare_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    (h : KCSquare Y) : KCSquare X := by
  have he := hf.prodMap hf
  refine ⟨⟨fun s hs ↦ he.isClosed_iff_image_isClosed.mpr ?_⟩⟩
  exact KCSpace.isClosed_of_isCompact (self := h.kc) _ (hs.image he.continuous)

/-- A sum has KC square exactly when both summands have KC square. -/
theorem kcSquare_sum_iff : KCSquare (X ⊕ Y) ↔ KCSquare X ∧ KCSquare Y := by
  constructor
  · intro h
    exact ⟨kcSquare_of_isClosedEmbedding .inl h, kcSquare_of_isClosedEmbedding .inr h⟩
  · rintro ⟨hX, hY⟩
    apply kcSquare_iff_isClosed_diag.mpr
    intro s hs
    have h₁ := kcSquare_iff_isClosed_diag.mp hX _ (IsClosedEmbedding.inl.isCompact_preimage hs)
    have h₂ := kcSquare_iff_isClosed_diag.mp hY _ (IsClosedEmbedding.inr.isCompact_preimage hs)
    have el : IsClosedEmbedding (Sum.inl : X → X ⊕ Y) := .inl
    have er : IsClosedEmbedding (Sum.inr : Y → X ⊕ Y) := .inr
    have hl := (el.prodMap el).isClosedMap _ h₁
    have hr := (er.prodMap er).isClosedMap _ h₂
    rw [← image_preimage_inl_union_image_preimage_inr s, image_union, image_image, image_image]
    rw [image_image] at hl hr
    exact hl.union hr

end TopologyByExample

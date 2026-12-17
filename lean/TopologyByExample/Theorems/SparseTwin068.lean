/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin068`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.KCSquareLocal
section _Consolidated_001

/-!
# Weak local compactness and the KC square property

The diagonal image of a compact neighbourhood of one point is closed in the square.
Its complement gives disjoint neighbourhoods of this point and any other point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A weakly locally compact space with KC square is Hausdorff. -/
theorem t2Space_of_weaklyLocallyCompactSpace_of_kcSquare {X : Type*} [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] [h : KCSquare X] : T2Space X := by
  apply t2Space_iff_nhds.mpr
  intro x y hxy
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  have hd : IsClosed (Function.diag '' K) :=
    KCSpace.isClosed_of_isCompact (self := h.kc) _ (hK.image (continuous_id.prodMk continuous_id))
  have hmem : (x, y) ∈ (Function.diag '' K)ᶜ := by
    rintro ⟨z, _, he⟩
    exact hxy ((congrArg Prod.fst he).symm.trans (congrArg Prod.snd he))
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp (hd.isOpen_compl.mem_nhds hmem)
  refine ⟨U ∩ K, Filter.inter_mem hU hx, V, hV, Set.disjoint_left.mpr ?_⟩
  exact fun z hz hzV ↦ hUV (a := (z, z)) ⟨hz.1, hzV⟩ ⟨z, hz.2, rfl⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.WeakSeparationSum
section _Consolidated_002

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

end
end _Consolidated_002

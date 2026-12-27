/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle008

/-!
# Nesting inside the image of a compactum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open Set Topology TopologicalSpace Filter

/-- The image of an embedding of a hereditarily indecomposable compactum
inherits nesting for subcontinua of the ambient space lying in that image. -/
theorem HasNestedSubcontinua.in_range {P X : Type*} [TopologicalSpace P] [CompactSpace P]
    [TopologicalSpace X] [T2Space X] {f : P → X} (hn : HasNestedSubcontinua P)
    (hf : Continuous f) (hi : Function.Injective f) {A B : Set X}
    (ha : A ⊆ Set.range f) (hb : B ⊆ Set.range f)
    (hac : IsCompact A) (hap : IsPreconnected A) (hbc : IsCompact B)
    (hbp : IsPreconnected B) (h : (A ∩ B).Nonempty) : A ⊆ B ∨ B ⊆ A := by
  have h' {D : Set X} (hs : D ⊆ Set.range f) (hp : IsPreconnected D) :
      IsPreconnected (f ⁻¹' D) := by
    rw [← (hf.isClosedEmbedding hi).isEmbedding.isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hs]
    exact hp
  obtain ⟨x, hx, hx'⟩ := h
  obtain ⟨p, rfl⟩ := ha hx
  have he := hn _ _ (hac.isClosed.preimage hf).isCompact (h' ha hap)
    (hbc.isClosed.preimage hf).isCompact (h' hb hbp) ⟨p, hx, hx'⟩
  have hm := he.imp (image_mono (f := f)) (image_mono (f := f))
  rwa [image_preimage_eq_of_subset ha, image_preimage_eq_of_subset hb] at hm

end TopologyByExample

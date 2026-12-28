/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoPointExtension.Pair

/-!
# The compact sum associated to a clopen subset

Points of each side and the corresponding new point constitute a
closed summand. Within that summand a closed subset of the old side
becomes closed after adjoining its point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwoPointExtension

open Set Filter Topology TopologicalSpace
open scoped _root_.OnePoint

universe u

variable {X : Type u} [TopologicalSpace X] {U : Set X} (hu : IsClopen U)

/-- Split the space at a clopen set. -/
def split : U ⊕ ↥(Uᶜ) ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl U).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hu.isOpen.isOpenMap_subtypeVal.sumElim hu.compl.isOpen.isOpenMap_subtypeVal)

/-- The canonical map into the sum of the two extensions. -/
def embed : X → Pair U ↥(Uᶜ) := add ∘ (split hu).symm

theorem embed_left (x : U) : embed hu x.val = Sum.inl (OnePoint.some x) := by
  change add ((split hu).symm (split hu (Sum.inl x))) = _
  rw [Homeomorph.symm_apply_apply]
  rfl

theorem embed_right (x : ↥(Uᶜ)) : embed hu x.val = Sum.inr (OnePoint.some x) := by
  change add ((split hu).symm (split hu (Sum.inr x))) = _
  rw [Homeomorph.symm_apply_apply]
  rfl

theorem embed_open : IsOpenEmbedding (embed hu) := open_add.comp (split hu).symm.isOpenEmbedding

theorem embed_range : range (embed hu) = ({Sum.inl ∞, Sum.inr ∞} : Set (Pair U ↥(Uᶜ)))ᶜ := by
  rw [embed, range_comp, (split hu).symm.surjective.range_eq, image_univ, remainder]

theorem embed_dense [NoncompactSpace U] [NoncompactSpace ↥(Uᶜ)] :
    DenseRange (embed hu) := by
  intro y
  rw [embed, range_comp, (split hu).symm.surjective.range_eq, image_univ]
  exact dense y

theorem left_closed {H : Set X} (hh : IsClosed H) (hs : H ⊆ U) :
    IsClosed (insert (Sum.inl ∞) (embed hu '' H)) := by
  have he : embed hu '' H = Sum.inl '' (OnePoint.some '' ((Subtype.val : U → X) ⁻¹' H)) := by
    rw [← image_comp, ← show embed hu ∘ (Subtype.val : U → X) = Sum.inl ∘ OnePoint.some from
      funext (embed_left hu), image_comp]
    rw [image_preimage_eq_of_subset (by rwa [Subtype.range_val])]
  rw [he, ← image_insert_eq]
  exact isClosedMap_inl _ (closed_insert (hh.preimage continuous_subtypeVal))

theorem right_closed {K : Set X} (hk : IsClosed K) (hs : K ⊆ Uᶜ) :
    IsClosed (insert (Sum.inr ∞) (embed hu '' K)) := by
  have he : embed hu '' K = Sum.inr '' (OnePoint.some '' ((Subtype.val : ↥(Uᶜ) → X) ⁻¹' K)) := by
    rw [← image_comp, ← show embed hu ∘ (Subtype.val : ↥(Uᶜ) → X) = Sum.inr ∘ OnePoint.some from
      funext (embed_right hu), image_comp]
    rw [image_preimage_eq_of_subset (by rwa [Subtype.range_val])]
  rw [he, ← image_insert_eq]
  exact isClosedMap_inr _ (closed_insert (hk.preimage continuous_subtypeVal))

end TopologyByExample.TwoPointExtension

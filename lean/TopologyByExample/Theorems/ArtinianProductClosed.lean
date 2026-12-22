/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianProductCovers
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.LeafBundle025
import Mathlib.Tactic.TypeStar

/-!
# Reflection of separation properties by products

A closed point gives a closed copy of the other factor. Countable closed
sets play a similar role for pseudonormality. Thus when one factor lacks
the separation property, the exact criterion on the other factor is
absence of the relevant kind of small closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Collectionwise Hausdorffness restricts to any closed embedded copy. -/
theorem CollectionwiseHausdorffSpace.of_closedEmbedding [h : CollectionwiseHausdorffSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : CollectionwiseHausdorffSpace X := by
  refine ⟨fun D hd hs ↦ ?_⟩
  obtain ⟨U, ho, hm, hp⟩ := h.expand _ (hf.isClosedMap D hd) (hs.image hf.isInducing)
  let j (d : D) : f '' D := ⟨f d, mem_image_of_mem _ d.property⟩
  have hj : Function.Injective j := fun _ _ he ↦
    Subtype.ext (hf.injective (congrArg Subtype.val he))
  exact ⟨fun d ↦ f ⁻¹' U (j d), fun d ↦ (ho _).preimage hf.continuous,
    fun d ↦ hm _, fun _ _ hn ↦ (hp (hj.ne hn)).preimage f⟩

namespace ProductSeparation

/-- A closed point in the other factor reflects collectionwise Hausdorffness. -/
theorem collectionwise_reflect [HasClosedPoint Y] [CollectionwiseHausdorffSpace (X × Y)] :
    CollectionwiseHausdorffSpace X := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  have hf : IsClosedEmbedding (fun x : X ↦ (x, y)) := by
    refine ⟨isEmbedding_prodMkLeft y, ?_⟩
    rw [show range (fun x : X ↦ (x, y)) = Prod.snd ⁻¹' {y} by ext ⟨x, z⟩; simp [eq_comm]]
    exact hy.preimage continuous_snd
  exact CollectionwiseHausdorffSpace.of_closedEmbedding hf

/-- With one non-collectionwise-Hausdorff factor, the exact criterion for
the product is that the other factor has no closed point. -/
theorem collectionwise_iff (h : ¬CollectionwiseHausdorffSpace X) :
    CollectionwiseHausdorffSpace (X × Y) ↔ ¬HasClosedPoint Y := by
  refine ⟨fun _ _ ↦ h (collectionwise_reflect (Y := Y)), fun hn ↦
    collectionwiseHausdorff_of_no_closed_point ?_⟩
  intro hc
  obtain ⟨⟨x, y⟩, hp⟩ := HasClosedPoint.exists_isClosed (X := X × Y)
  have hm := hp.preimage (show Continuous (fun z : Y ↦ (x, z)) from
    continuous_const.prodMk continuous_id)
  rw [show (fun z : Y ↦ (x, z)) ⁻¹' {(x, y)} = {y} by ext; simp] at hm
  exact hn ⟨y, hm⟩

/-- With one non-pseudonormal factor, the exact criterion for the product
is that all nonempty closed subsets of the other factor are uncountable. -/
theorem pseudonormal_iff (h : ¬PseudonormalSpace X) :
    PseudonormalSpace (X × Y) ↔ ∀ S : Set Y, IsClosed S → S.Nonempty → ¬S.Countable :=
  ⟨fun _ _ hc hn hs ↦ h (UltraconnectedProduct.reflect hc hn hs),
    UltraconnectedProduct.no_countable_closed⟩

end ProductSeparation

end TopologyByExample

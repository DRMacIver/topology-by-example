/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction
import TopologyByExample.Theorems.SparseTwin053

/-!
# Passing closed-core hypotheses to subspaces

For a Polish subspace, a relatively Polish subspace is Polish in the
ambient space. The inclusion also preserves smallness, connectedness
and closed countable dispersion sets. This lets the obstruction to
closed countable cores be applied inside the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Kernels

open Conj5Restoration Conj5ClosedCoreObstruction

variable {X : Type*} [TopologicalSpace X] {Y : Set X} {C : Set Y}

theorem small_image_iff :
    Conj5Restoration.Small (Subtype.val '' C : Set X) ↔ Conj5Restoration.Small C := by
  constructor
  · rintro ⟨F, hf, ht⟩
    refine ⟨Subtype.val ⁻¹' F, hf.preimage Subtype.val_injective.injOn, ?_⟩
    apply IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
    rw [image_sdiff_preimage]
    exact ht
  rintro ⟨F, hf, ht⟩
  refine ⟨Subtype.val '' F, hf.image _, ?_⟩
  rw [← image_sdiff Subtype.val_injective]
  exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr ht

theorem good_univ (h : Good Y) : Good (univ : Set Y) := by
  refine ⟨isOpen_univ.isGδ, isPreconnected_iff_preconnectedSpace.mp h.2.1
    |>.isPreconnected_univ, ?_⟩
  rw [← small_image_iff, image_univ, Subtype.range_coe]
  exact h.2.2

theorem good_image [PolishSpace X] (hY : Good Y) (hC : Good C) :
    Good (Subtype.val '' C : Set X) := by
  have := hY.1.polishSpace
  have := hC.1.polishSpace
  refine ⟨?_, hC.2.1.image _ continuous_subtypeVal.continuousOn,
    fun h ↦ hC.2.2 (small_image_iff.mp h)⟩
  have he : IsEmbedding ((Subtype.val : Y → X) ∘ (Subtype.val : C → Y)) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hg := isGδ_range_of_isEmbedding he
  rwa [range_comp, Subtype.range_coe] at hg

theorem closed_core_image (hC : HasClosedCountableCore C) :
    HasClosedCountableCore (Subtype.val '' C : Set X) := by
  obtain ⟨S, hs, hc, hn, ht⟩ := hC
  refine ⟨Subtype.val '' S, image_mono hs, ?_, hn.image _, ?_⟩
  · obtain ⟨F, hf, he⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range hc
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr hs, Subtype.range_coe] at he
    obtain ⟨G, hg, he'⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range hf
    have hi : Subtype.val '' C ⊆ Y := by
      rintro _ ⟨y, _, rfl⟩
      exact y.property
    have heq : (Subtype.val '' S : Set X) = G ∩ Subtype.val '' C := by
      rw [he, image_inter Subtype.val_injective, he', Subtype.range_coe, inter_assoc,
        inter_eq_right.mpr hi]
    rw [heq, preimage_inter, Subtype.coe_preimage_self, inter_univ]
    exact hg.preimage continuous_subtypeVal
  rw [← image_sdiff Subtype.val_injective]
  exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr ht

/-- No good subspace in the ambient space has a closed countable dispersion set. -/
def NoCore (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, Good C → ¬ HasClosedCountableCore C

theorem NoCore.subspace [PolishSpace X] (h : NoCore X) (hY : Good Y) : NoCore Y :=
  fun _ hc hs ↦ h _ (good_image hY hc) (closed_core_image hs)

end Kernels

end TopologyByExample.ConnectedCuts

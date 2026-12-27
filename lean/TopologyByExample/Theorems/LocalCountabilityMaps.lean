/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountabilityImplications
import Mathlib.Tactic.TypeStar

/-!
# Neighbourhoods under embeddings and open surjections

A restriction to a neighbourhood of the image pulls back the three
network and base conditions. Open subspaces preserve separability and
the countable chain condition. Closed embeddings preserve the two
covering conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Local second countability is inherited by all subspaces. -/
theorem LocallySecondCountableSpace.of_embedding (hf : IsEmbedding f)
    [h : LocallySecondCountableSpace Y] : LocallySecondCountableSpace X :=
  h.preimage hf.continuous fun S _ ↦
    (hf.restrict (mapsTo_preimage f S)).secondCountableTopology

/-- Subspaces inherit local countable networks. -/
theorem LocallyCountableNetwork.of_embedding (hf : IsEmbedding f)
    [h : LocallyCountableNetwork Y] : LocallyCountableNetwork X :=
  h.preimage hf.continuous fun S _ ↦ CountableNetwork.of_isInducing
    (hf.restrict (mapsTo_preimage f S)).isInducing

/-- Subspaces inherit local countable k-networks. -/
theorem LocallyCountableKNetwork.of_embedding (hf : IsEmbedding f)
    [h : LocallyCountableKNetwork Y] : LocallyCountableKNetwork X :=
  h.preimage hf.continuous fun S _ ↦ CountableKNetwork.of_isInducing
    (hf.restrict (mapsTo_preimage f S)).isInducing

private theorem open_restrict_preimage (hf : IsOpenEmbedding f) (S : Set Y) :
    IsOpenEmbedding (mapsTo_preimage f S).restrict := by
  refine ⟨hf.isEmbedding.restrict _, ?_⟩
  rw [MapsTo.range_restrict, image_preimage_eq_inter_range, preimage_inter,
    show (Subtype.val ⁻¹' S : Set S) = univ from eq_univ_of_forall Subtype.property, univ_inter]
  exact hf.isOpen_range.preimage continuous_subtypeVal

/-- Open subspaces of locally separable spaces are locally separable. -/
theorem LocallySeparableSpace.of_openEmbedding (hf : IsOpenEmbedding f)
    [h : LocallySeparableSpace Y] : LocallySeparableSpace X :=
  h.preimage hf.continuous fun S _ ↦ (open_restrict_preimage hf S).separableSpace

/-- The local countable chain condition is open hereditary. -/
theorem LocallyCCCSpace.of_openEmbedding (hf : IsOpenEmbedding f)
    [h : LocallyCCCSpace Y] : LocallyCCCSpace X :=
  h.preimage hf.continuous fun S ↦ ccc_of_isOpenEmbedding (open_restrict_preimage hf S)

/-- Closed subspaces of locally Lindelöf spaces are locally Lindelöf. -/
theorem LocallyLindelofSpace.of_closedEmbedding (hf : IsClosedEmbedding f)
    [h : LocallyLindelofSpace Y] : LocallyLindelofSpace X :=
  h.preimage hf.continuous fun _ ↦ hf.isLindelof_preimage

/-- Closed subspaces of locally σ-compact spaces are locally σ-compact. -/
theorem LocallySigmaCompactSpace.of_closedEmbedding (hf : IsClosedEmbedding f)
    [h : LocallySigmaCompactSpace Y] : LocallySigmaCompactSpace X := by
  refine h.preimage hf.continuous fun S hs ↦ ?_
  obtain ⟨K, hk, he⟩ := hs
  rw [← he, preimage_iUnion]
  exact isSigmaCompact_iUnion_of_isCompact _ fun i ↦ hf.isCompact_preimage (hk i)

/-- The image of an open second countable neighbourhood is second countable
under an open continuous map. -/
theorem LocallySecondCountableSpace.image (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) [h : LocallySecondCountableSpace X] :
    LocallySecondCountableSpace Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨S, hn, hp⟩ := h.out x
  have := (IsEmbedding.inclusion (interior_subset (s := S))).secondCountableTopology
  refine ⟨_, ho.image_mem_nhds (interior_mem_nhds.mpr hn), ?_⟩
  have hq : IsOpenQuotientMap (mapsTo_image f (interior S)).restrict :=
    ⟨surjective_mapsTo_image_restrict _ _, hf.restrict _,
      ho.mapsToRestrict isOpen_interior _⟩
  exact hq.secondCountableTopology

/-- A continuous open image of a locally separable space is locally separable. -/
theorem LocallySeparableSpace.image (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) [h : LocallySeparableSpace X] : LocallySeparableSpace Y :=
  HasNeighbourhoods.image h ho hs fun S _ ↦
    (surjective_mapsTo_image_restrict f S).denseRange.separableSpace (hf.restrict _)

/-- An open continuous image inherits the local countable chain condition. -/
theorem LocallyCCCSpace.image (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) [h : LocallyCCCSpace X] : LocallyCCCSpace Y :=
  HasNeighbourhoods.image h ho hs fun S ↦ ccc_of_continuous_surjective (hf.restrict _)
    (surjective_mapsTo_image_restrict f S)

/-- An open continuous image inherits local countable networks. -/
theorem LocallyCountableNetwork.image (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) [h : LocallyCountableNetwork X] :
    LocallyCountableNetwork Y := by
  refine HasNeighbourhoods.image h ho hs fun S hp ↦ ?_
  obtain ⟨N, hc, hn⟩ := hp.out
  let g := (mapsTo_image f S).restrict
  have hg : Continuous g := hf.restrict _
  refine ⟨⟨_, hc.image (g '' ·), ?_⟩⟩
  intro y U hu hy
  obtain ⟨x, rfl⟩ := (show Function.Surjective g from surjective_mapsTo_image_restrict _ _) y
  obtain ⟨B, hb, hx, hbu⟩ := hn x _ (hu.preimage hg) hy
  exact ⟨_, ⟨_, hb, rfl⟩, mem_image_of_mem g hx, image_subset_iff.mpr hbu⟩

/-- Continuous open maps preserve local Lindelöfness. -/
theorem LocallyLindelofSpace.image (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) [h : LocallyLindelofSpace X] : LocallyLindelofSpace Y :=
  HasNeighbourhoods.image h ho hs fun _ hS ↦ hS.image hf

/-- Continuous open maps preserve local σ-compactness. -/
theorem LocallySigmaCompactSpace.image (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) [h : LocallySigmaCompactSpace X] :
    LocallySigmaCompactSpace Y :=
  HasNeighbourhoods.image h ho hs fun _ ↦ IsSigmaCompact.image hf

end TopologyByExample

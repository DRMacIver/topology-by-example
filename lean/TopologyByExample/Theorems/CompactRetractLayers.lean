/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOpenSaturatedCover
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Compact tests on two layers related by specialization

The second layer projects injectively onto part of the first. Saturation
makes its trace on a compact set recoverable from the compact projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample

/-- A closed layer and its complement, each compact Hausdorff. Each point of
the second layer specializes to a distinct point of the first. -/
theorem coherent_compactOpen_of_layers {Z A B : Type} [TopologicalSpace Z]
    [TopologicalSpace A] [TopologicalSpace B] [CompactSpace A] [T2Space A]
    [CompactSpace B] [T2Space B] {i : A → Z} {j : B → Z} {r : Z → A}
    (hi : IsClosedEmbedding i) (hj : IsEmbedding j) (hc : range j = (range i)ᶜ)
    (hr : Continuous r) (hl : LeftInverse r i) (hinj : Injective (r ∘ j))
    (hs : ∀ z, z ⤳ i (r z)) : CoherentSpace Z ∧ CompactOpenHomeoGroup Z := by
  have cover : range i ∪ range j = univ := by rw [hc, union_compl_self]
  have trace {K : Set Z} (hk : IsCompact K) (sk : IsSaturated K) :
      IsCompact (j ⁻¹' K) := by
    have eq : j ⁻¹' K = (r ∘ j) ⁻¹' (r '' K) := by
      ext b
      refine ⟨fun h ↦ ⟨j b, h, rfl⟩, ?_⟩
      rintro ⟨z, hz, he⟩
      have h : z ∈ range i ∪ range j := by rw [cover]; trivial
      rcases h with ⟨a, rfl⟩ | ⟨b', rfl⟩
      · have ha : a = r (j b) := (hl a).symm.trans he
        subst a
        exact isSaturated_iff_forall_specLE.mp sk _ hz _ (specLE_iff_specializes.mpr (hs _))
      · have hbb : b' = b := hinj he
        subst b'
        exact hz
    rw [eq]
    exact ((hk.image hr).isClosed.preimage (hr.comp hj.continuous)).isCompact
  constructor
  · constructor
    intro K L hk sk hl' sl
    have ha := (hi.isCompact_preimage hk).inter (hi.isCompact_preimage hl')
    have hb := (trace hk sk).inter (trace hl' sl)
    rw [← preimage_inter] at ha hb
    have h := (ha.image hi.continuous).union (hb.image hj.continuous)
    rwa [image_preimage_eq_inter_range, image_preimage_eq_inter_range, ← inter_union_distrib_left,
      cover, inter_univ] at h
  have closed (z : Z) : IsClosed {z} ↔ z ∈ range i := by
    refine ⟨fun h ↦ ⟨r z, (hs z).mem_closed h (mem_singleton z)⟩, ?_⟩
    rintro ⟨a, rfl⟩
    simpa only [image_singleton] using hi.isClosedMap {a} isClosed_singleton
  have inv (e : Z ≃ₜ Z) (z : Z) : e z ∈ range i ↔ z ∈ range i := by
    rw [← closed, ← closed, ← image_singleton, e.isClosed_image]
  have : CompactOpenHomeoGroup A := HomeoGroups.compact_t2_compactOpenHomeoGroup
  have : CompactOpenHomeoGroup B := HomeoGroups.compact_t2_compactOpenHomeoGroup
  refine HomeoGroups.compactOpenHomeoGroup_of_saturated_cover hi.isEmbedding hj cover
    (fun hk _ ↦ hi.isCompact_preimage hk) trace inv ?_
  intro e z
  rw [hc, mem_compl_iff, mem_compl_iff, inv]

end TopologyByExample

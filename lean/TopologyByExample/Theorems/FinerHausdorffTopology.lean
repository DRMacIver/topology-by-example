/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Topologies with the same compact sets as a finer Hausdorff topology

Let `e : Y ≃ X` be a continuous bijection from a Hausdorff space such that preimages of compact
sets are compact. Then `X` is coherent and well-filtered. If `X` is a T₁ space, every continuous
map from a compact Hausdorff space to `X` lifts to a continuous map to `Y`. So `X` is compactly
generated only if `e` is a closed map, and continuous self-maps of `X` are continuous on `Y` when
`Y` is compactly coherent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FinerHausdorff

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y] {e : Y ≃ X}

/-- Intersections of compact sets are compact in both topologies. -/
theorem coherentSpace (he : Continuous e) (hc : ∀ K, IsCompact K → IsCompact (e ⁻¹' K)) :
    CoherentSpace X where
  isCompact_inter K L hK _ hL _ := by
    have h := ((hc K hK).inter (hc L hL)).image he
    rwa [← preimage_inter, e.image_preimage] at h

/-- Filtered families of compact sets have the finite intersection property in the finer
topology. -/
theorem wellFilteredSpace (he : Continuous e) (hc : ∀ K, IsCompact K → IsCompact (e ⁻¹' K)) :
    WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 hn hd hk U hU hs := by
    by_contra! h
    have := hn.to_subtype
    have hcl (K : 𝒦) : IsCompact (e ⁻¹' K.val \ e ⁻¹' U) :=
      (hc _ (hk _ K.property).1).diff (hU.preimage he)
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun K : 𝒦 ↦ e ⁻¹' K.val \ e ⁻¹' U) (fun K L ↦ by
        obtain ⟨M, hM, h1, h2⟩ := hd _ K.property _ L.property
        exact ⟨⟨M, hM⟩, sdiff_subset_sdiff_left (preimage_mono h1),
          sdiff_subset_sdiff_left (preimage_mono h2)⟩)
      (fun K ↦ by
        obtain ⟨x, hx, hxu⟩ := not_subset.mp (h _ K.property)
        exact ⟨e.symm x, by simpa using hx, by simpa using hxu⟩)
      hcl (fun K ↦ (hcl K).isClosed)
    rw [mem_iInter] at hy
    obtain ⟨K, hK⟩ := hn
    exact (hy ⟨K, hK⟩).2 (hs fun L hL ↦ (hy ⟨L, hL⟩).1)

/-- Maps from compact Hausdorff spaces lift to the finer topology. -/
theorem continuous_lift [T1Space X] (hc : ∀ K, IsCompact K → IsCompact (e ⁻¹' K))
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] {f : K → X}
    (hf : Continuous f) : Continuous (e.symm ∘ f) := by
  refine continuous_iff_isClosed.mpr fun A hA ↦ isClosed_of_closure_subset fun z hz ↦ ?_
  let ι := {W : Set K // W ∈ 𝓝 z ∧ IsClosed W}
  have : Nonempty ι := ⟨⟨univ, univ_mem, isClosed_univ⟩⟩
  have hcl (W : ι) : IsCompact (e ⁻¹' (f '' W.val) ∩ A) :=
    (hc _ (W.property.2.isCompact.image hf)).inter_right hA
  obtain ⟨b, hb⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun W : ι ↦ e ⁻¹' (f '' W.val) ∩ A) (fun V W ↦
      ⟨⟨V.val ∩ W.val, inter_mem V.property.1 W.property.1, V.property.2.inter W.property.2⟩,
        inter_subset_inter_left _ (preimage_mono (image_mono inter_subset_left)),
        inter_subset_inter_left _ (preimage_mono (image_mono inter_subset_right))⟩)
    (fun W ↦ by
      obtain ⟨k, hk, hkA⟩ := mem_closure_iff_nhds.mp hz _ W.property.1
      exact ⟨e.symm (f k), by simpa using mem_image_of_mem f hk, hkA⟩)
    hcl (fun W ↦ (hcl W).isClosed)
  rw [mem_iInter] at hb
  suffices h : f z = e b by
    change e.symm (f z) ∈ A
    rw [h, e.symm_apply_apply]
    exact (hb (Classical.arbitrary ι)).2
  by_contra h
  have ho : {k | f k ≠ e b} ∈ 𝓝 z := (isOpen_ne.preimage hf).mem_nhds h
  obtain ⟨W, hW, hWc, hWs⟩ := exists_mem_nhds_isClosed_subset ho
  obtain ⟨k, hk, hkb⟩ := (hb ⟨W, hW, hWc⟩).1
  exact hWs hk hkb

/-- If the coarser topology is compactly generated, the two topologies agree. -/
theorem isClosedMap [T1Space X] [CompactlyGeneratedSpace X]
    (hc : ∀ K, IsCompact K → IsCompact (e ⁻¹' K)) : IsClosedMap e := by
  intro A hA
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
  rw [e.image_eq_preimage_symm, ← preimage_comp]
  exact hA.preimage (continuous_lift hc hf)

/-- Continuous self-maps are continuous for the finer topology. -/
theorem continuous_conj [T1Space X] [CompactlyCoherentSpace Y] (he : Continuous e)
    (hc : ∀ K, IsCompact K → IsCompact (e ⁻¹' K)) {r : X → X} (hr : Continuous r) :
    Continuous (e.symm ∘ r ∘ e) := by
  refine continuous_iff_isClosed.mpr fun A hA ↦
    (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
  have := isCompact_iff_compactSpace.mp hK
  exact hA.preimage (continuous_lift hc (hr.comp (he.comp continuous_subtypeVal)))

/-- The consequences of a finer Hausdorff topology with the same compact sets together. -/
theorem same_compact_sets (he : Continuous e) (hc : ∀ K, IsCompact K → IsCompact (e ⁻¹' K)) :
    (CoherentSpace X ∧ WellFilteredSpace X) ∧
    (T1Space X → ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K] (f : K → X),
      Continuous f → Continuous (e.symm ∘ f)) ∧
    (T1Space X → CompactlyGeneratedSpace X → IsClosedMap e) ∧
    (T1Space X → CompactlyCoherentSpace Y → ∀ r : X → X, Continuous r →
      Continuous (e.symm ∘ r ∘ e)) :=
  ⟨⟨coherentSpace he hc, wellFilteredSpace he hc⟩, fun _ _ _ _ _ _ hf ↦ continuous_lift hc hf,
    fun _ _ ↦ isClosedMap hc, fun _ _ _ hr ↦ continuous_conj he hc hr⟩

end TopologyByExample.FinerHausdorff

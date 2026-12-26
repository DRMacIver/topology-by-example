/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossedExtension

/-!
# Well-filteredness and Scott openness after attaching crossed columns

A closed subspace and its open complement suffice to test well-filteredness.
In the extension this also gives Scott openness of every open set. Conversely,
a Scott-open set has open traces on both pieces, and saturation gives the
condition at the roots.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem trace_saturated {f : X → Y} (hf : Continuous f) {K : Set Y}
    (h : IsSaturated K) : IsSaturated (f ⁻¹' K) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
    isSaturated_iff_forall_specLE.mp h _ hx _ (hxy.map hf)

/-- A space covered by a closed well-filtered subspace and a well-filtered subspace
containing its complement is well-filtered. -/
theorem wellFilteredSpace_of_closed_cover {f : X → Y} {g : Z → Y}
    (hf : IsClosedEmbedding f) (hg : IsEmbedding g) (hcover : (range f)ᶜ ⊆ range g)
    [WellFilteredSpace X] [WellFilteredSpace Z] : WellFilteredSpace Y where
  exists_subset_of_sInter_subset 𝒦 hn hd hk U hu hs := by
    let A (K : Set Y) := f ⁻¹' K
    have ha : DirectedOn (· ⊇ ·) (A '' 𝒦) := by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
      obtain ⟨M, hM, hm, hm'⟩ := hd K hK L hL
      exact ⟨_, mem_image_of_mem A hM, preimage_mono hm, preimage_mono hm'⟩
    have hac : ∀ K ∈ A '' 𝒦, IsCompact K ∧ IsSaturated K := by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨hf.isInducing.isCompact_preimage hf.isClosed_range (hk K hK).1,
        trace_saturated hf.continuous (hk K hK).2⟩
    obtain ⟨_, ⟨L, hL, rfl⟩, hL'⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      _ (hn.image A) ha hac _ (hu.preimage hf.continuous)
      (fun _ h ↦ hs (mem_sInter.mpr fun K hK ↦ mem_sInter.mp h _ (mem_image_of_mem A hK)))
    let 𝒥 := {K ∈ 𝒦 | K ⊆ L}
    have hj : 𝒥.Nonempty := ⟨L, hL, subset_rfl⟩
    let B (K : Set Y) := saturation (g ⁻¹' (K \ U))
    have hb : Monotone B := by
      intro K M hKM z hz
      obtain ⟨w, ⟨hw, hu'⟩, hwz⟩ := mem_saturation_iff.mp hz
      exact mem_saturation_iff.mpr ⟨w, ⟨hKM hw, hu'⟩, hwz⟩
    have hbdir : DirectedOn (· ⊇ ·) (B '' 𝒥) := by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨M, hM, rfl⟩
      obtain ⟨N, hN, hn₁, hn₂⟩ := hd K hK.1 M hM.1
      have he : N ∈ 𝒥 := ⟨hN, Subset.trans hn₁ hK.2⟩
      exact ⟨_, mem_image_of_mem B he, hb hn₁, hb hn₂⟩
    have hsub (K : Set Y) (hK : K ∈ 𝒥) : K \ U ⊆ range g := by
      rintro y ⟨hy, hy'⟩
      apply hcover
      rintro ⟨x, rfl⟩
      exact hy' (hL' (show x ∈ A L from hK.2 hy))
    have hbc : ∀ T ∈ B '' 𝒥, IsCompact T ∧ IsSaturated T := by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨IsCompact.saturation
        ((hg.isInducing.isCompact_preimage_iff (hsub K hK)).mpr ((hk K hK.1).1.diff hu)),
        isSaturated_saturation _⟩
    have hi : ⋂₀ (B '' 𝒥) ⊆ g ⁻¹' U := by
      intro z hz
      apply hs
      refine mem_sInter.mpr fun K hK ↦ ?_
      obtain ⟨M, hM, hm, hm'⟩ := hd K hK L hL
      have he : M ∈ 𝒥 := ⟨hM, hm'⟩
      have hz' : z ∈ B M := mem_sInter.mp hz _ (mem_image_of_mem _ he)
      obtain ⟨w, hw, hwz⟩ := mem_saturation_iff.mp hz'
      exact isSaturated_iff_forall_specLE.mp (hk K hK).2 _ (hm hw.1) _ (hwz.map hg.continuous)
    obtain ⟨_, ⟨K, hK, rfl⟩, hKU⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      _ (hj.image B) hbdir hbc _ (hu.preimage hg.continuous) hi
    refine ⟨K, hK.1, fun y hy ↦ ?_⟩
    by_contra h
    obtain ⟨z, rfl⟩ := hsub K hK ⟨hy, h⟩
    exact h (hKU (subset_saturation _ (show z ∈ g ⁻¹' (K \ U) from ⟨hy, h⟩)))

/-- A continuous map from a Scott space pulls back Scott-open sets to open sets. -/
theorem IsScottOpenSpec.isOpen_preimage [ScottTopologySpace X] {f : X → Y}
    (hf : Continuous f) {U : Set Y} (hu : IsScottOpenSpec U) : IsOpen (f ⁻¹' U) := by
  rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨trace_saturated hf hu.1, ?_⟩
  intro D hn hd s hs hm
  have hdir : DirectedOn SpecLE (f '' D) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hd a ha b hb
    exact ⟨_, mem_image_of_mem _ hc, hac.map hf, hbc.map hf⟩
  have hlub : IsSpecLUB (f '' D) (f s) := by
    constructor
    · rintro _ ⟨d, hd', rfl⟩
      exact (hs.1 d hd').map hf
    · intro y hy
      rw [specLE_iff_forall_isOpen]
      intro V hv hfs
      have ht := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mp (hv.preimage hf)
      obtain ⟨d, hd', hdv⟩ := ht.2 D hn hd s hs hfs
      exact specLE_iff_forall_isOpen.mp (hy _ (mem_image_of_mem _ hd')) V hv hdv
  obtain ⟨_, ⟨d, hd', rfl⟩, hdu⟩ := hu.2 _ (hn.image f) hdir _ hlub hm
  exact ⟨d, hd', hdu⟩

namespace CrossedExtension

/-- Attaching the columns preserves well-filteredness. -/
theorem wellFiltered [WellFilteredSpace X] : WellFilteredSpace (CrossedExtension X) := by
  have := CrossedColumns.wellFilteredSpace (R := X)
  refine wellFilteredSpace_of_closed_cover original columns.isEmbedding ?_
  rintro (x | z) h
  · exact (h (mem_range_self x)).elim
  · exact mem_range_self _

/-- The Scott topology is preserved when the original space is well-filtered. -/
theorem scott [WellFilteredSpace X] [ScottTopologySpace X] :
    ScottTopologySpace (CrossedExtension X) where
  isOpen_iff_isScottOpenSpec U := by
    have := wellFiltered (X := X)
    refine ⟨WellFilteredSpace.isScottOpenSpec, fun h ↦
      ⟨h.isOpen_preimage original.continuous, h.isOpen_preimage columns.continuous, ?_⟩⟩
    intro x hx
    exact isSaturated_iff_forall_specLE.mp h.1 (base x) hx _
      (specLE_iff_forall_isOpen.mpr fun _ hV ↦ hV.2.2 x)

end CrossedExtension

end TopologyByExample

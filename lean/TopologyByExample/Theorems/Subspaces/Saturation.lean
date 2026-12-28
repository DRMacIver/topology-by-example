/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Specialisation and locally closed subspaces

For a locally closed image, saturating an image subset in the ambient space and
intersecting with the closure of the image gives exactly its relative saturation.
This permits the compact saturated sets of the subspace to be tested in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

private theorem reflect (hf : IsEmbedding f) {y z : Y} (h : SpecLE (f y) (f z)) : SpecLE y z :=
  specLE_iff_specializes.mpr (hf.isInducing.specializes_iff.mp (specLE_iff_specializes.mp h))

omit [TopologicalSpace Y] in
private theorem mem_image (hl : IsLocallyClosed (range f)) {y : Y} {x : X}
    (h : SpecLE (f y) x) (hc : x ∈ closure (range f)) : x ∈ range f :=
  mem_coborder_iff_imp.mp (specLE_iff_forall_isOpen.mp h _ hl.isOpen_coborder
    (subset_coborder (mem_range_self y))) hc

/-- A directed supremum in the closure of the directed set stays in a locally closed image. -/
theorem dSpace [h : DSpace X] (hf : IsEmbedding f) (hl : IsLocallyClosed (range f)) : DSpace Y := by
  have := h.t0
  refine ⟨hf.t0Space, fun D hn hd ↦ ?_⟩
  have hd' : DirectedOn SpecLE (f '' D) := by
    rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
    obtain ⟨w, hw, hyw, hzw⟩ := hd y hy z hz
    exact ⟨_, mem_image_of_mem f hw, hyw.map hf.continuous, hzw.map hf.continuous⟩
  obtain ⟨x, ⟨hub, hleast⟩, hx⟩ := h.exists_lub_and_mem_closure _ (hn.image f) hd'
  obtain ⟨y, hy⟩ := hn
  obtain ⟨z, rfl⟩ := mem_image hl (hub _ (mem_image_of_mem f hy))
    (closure_mono (image_subset_range _ _) hx)
  refine ⟨z, ⟨fun w hw ↦ reflect hf (hub _ (mem_image_of_mem f hw)), fun w hw ↦ ?_⟩, ?_⟩
  · apply reflect hf
    apply hleast
    rintro _ ⟨v, hv, rfl⟩
    exact (hw v hv).map hf.continuous
  · rw [hf.closure_eq_preimage_closure_image]
    exact hx

private theorem trace_saturation (hf : IsEmbedding f) (hl : IsLocallyClosed (range f))
    {K : Set Y} (hk : IsSaturated K) :
    saturation (f '' K) ∩ closure (range f) = f '' K := by
  refine Subset.antisymm ?_
    (subset_inter (subset_saturation _) ((image_subset_range _ _).trans subset_closure))
  rintro x ⟨hx, hc⟩
  obtain ⟨_, ⟨y, hy, rfl⟩, hs⟩ := mem_saturation_iff.mp hx
  obtain ⟨z, rfl⟩ := mem_image hl hs hc
  exact mem_image_of_mem f (isSaturated_iff_forall_specLE.mp hk _ hy _ (reflect hf hs))

/-- Intersect the two ambient saturations and then cut down by a closed set. -/
theorem coherent [h : CoherentSpace X] (hf : IsEmbedding f) (hl : IsLocallyClosed (range f)) :
    CoherentSpace Y := by
  constructor
  intro A B ha sa hb sb
  have hc := h.isCompact_inter _ _ (IsCompact.saturation (ha.image hf.continuous))
    (isSaturated_saturation _) (IsCompact.saturation (hb.image hf.continuous))
    (isSaturated_saturation _)
  rw [hf.isCompact_iff, image_inter hf.injective, ← trace_saturation hf hl sa,
    ← trace_saturation hf hl sb, inter_inter_inter_comm, inter_self]
  exact hc.inter_right isClosed_closure

/-- Test the ambient saturations against an open set enlarged by the exterior of the image. -/
theorem wellFiltered [h : WellFilteredSpace X] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) : WellFilteredSpace Y := by
  constructor
  intro 𝒦 hn hd hk U hu hs
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  let g (K : Set Y) := saturation (f '' K)
  have hg : Monotone g := fun _ _ hab _ hx W hw ↦ hx W ⟨hw.1, (image_mono hab).trans hw.2⟩
  have hdir : DirectedOn (· ⊇ ·) (g '' 𝒦) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
    exact ⟨_, mem_image_of_mem g hc, hg hca, hg hcb⟩
  have hsat : ∀ K ∈ g '' 𝒦, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨IsCompact.saturation ((hk _ hK).1.image hf.continuous), isSaturated_saturation _⟩
  have hsub : ⋂₀ (g '' 𝒦) ⊆ V ∪ (closure (range f))ᶜ := by
    intro x hx
    by_cases hc : x ∈ closure (range f)
    · have hm (K) (hK : K ∈ 𝒦) : x ∈ f '' K := by
        rw [← trace_saturation hf hl (hk _ hK).2]
        exact ⟨mem_sInter.mp hx _ (mem_image_of_mem g hK), hc⟩
      obtain ⟨K, hK⟩ := hn
      obtain ⟨y, -, rfl⟩ := hm K hK
      exact Or.inl (hs (mem_sInter.mpr fun L hL ↦ hf.injective.mem_set_image.mp (hm L hL)))
    exact Or.inr hc
  obtain ⟨_, ⟨K, hK, rfl⟩, hsub⟩ := h.exists_subset_of_sInter_subset _ (hn.image g) hdir hsat _
    (hv.union isClosed_closure.isOpen_compl) hsub
  exact ⟨_, hK, fun y hy ↦ (hsub (subset_saturation _ (mem_image_of_mem f hy))).resolve_right
    (fun he ↦ he (subset_closure (mem_range_self y)))⟩

/-- To test a way-below neighbourhood, lift the open cover and allow each lift to cover
the exterior of the image as well. -/
theorem coreCompact [h : CoreCompactSpace X] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) : CoreCompactSpace Y := by
  constructor
  intro U hu y hy
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨W, hw, hm, hsub, hfin⟩ := h.exists_wayBelowOpen _ (hv.inter hl.isOpen_coborder) (f y)
    ⟨hy, subset_coborder (mem_range_self y)⟩
  refine ⟨_, hw.preimage hf.continuous, hm, preimage_mono (hsub.trans inter_subset_left), ?_⟩
  intro 𝒰 ho hcov
  let 𝒱 := {O : Set X | IsOpen O ∧ f ⁻¹' O ∈ 𝒰}
  have lift' (z : Y) (hz : f z ∈ V) : ∃ O ∈ 𝒱, f z ∈ O ∧ (closure (range f))ᶜ ⊆ O := by
    obtain ⟨A, ha, hzA⟩ := mem_sUnion.mp (hcov hz)
    obtain ⟨O, hO, rfl⟩ := hf.isOpen_iff.mp (ho _ ha)
    refine ⟨O ∪ (closure (range f))ᶜ, ⟨hO.union isClosed_closure.isOpen_compl, ?_⟩,
      Or.inl hzA, subset_union_right⟩
    have he : f ⁻¹' (O ∪ (closure (range f))ᶜ) = f ⁻¹' O := by
      ext w
      exact ⟨fun hw ↦ hw.resolve_right (fun hn ↦ hn (subset_closure (mem_range_self w))), Or.inl⟩
    rwa [he]
  have hc : V ∩ coborder (range f) ⊆ ⋃₀ 𝒱 := by
    rintro x ⟨hx, hc⟩
    by_cases he : x ∈ closure (range f)
    · obtain ⟨z, rfl⟩ := mem_coborder_iff_imp.mp hc he
      obtain ⟨O, ho, hz, -⟩ := lift' z hx
      exact mem_sUnion.mpr ⟨O, ho, hz⟩
    obtain ⟨O, ho, -, hs⟩ := lift' y hy
    exact mem_sUnion.mpr ⟨O, ho, hs he⟩
  obtain ⟨𝒲, h𝒲, hf', hW⟩ := hfin 𝒱 (fun _ h ↦ h.1) hc
  refine ⟨_, image_subset_iff.mpr (fun _ h ↦ (h𝒲 h).2), hf'.image (preimage f), fun z hz ↦ ?_⟩
  obtain ⟨O, hO, hzO⟩ := mem_sUnion.mp (hW hz)
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem (preimage f) hO, hzO⟩

end TopologyByExample.Subspaces

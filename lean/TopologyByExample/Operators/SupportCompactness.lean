/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.TinyBundle048

/-!
# Compactness and neighbourhoods in finite support extensions

A neighbourhood of a set must contain its saturation. The remaining condition is
that its trace on the original space be a neighbourhood of the union of supports.
This describes outer character even for noncompact sets, and gives transfers of
countable type and core compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

private theorem support_subset_trace {U : Set (FiniteSupportExtension X)} (ho : IsOpen U)
    {z : FiniteSupportExtension X} (hz : z ∈ U) : (support z : Set X) ⊆ base ⁻¹' U := by
  cases z with
  | base x => simpa using hz
  | vertex A =>
    exact fun x hx ↦ (isOpen_iff.mp ho).2 A hz (base x) (Finset.singleton_subset_iff.mpr hx)

/-- Traces of neighbourhoods of a set generate the neighbourhood filter of its supports. -/
theorem comap_base_nhdsSet (K : Set (FiniteSupportExtension X)) :
    comap base (𝓝ˢ K) = 𝓝ˢ (⋃ z ∈ K, (support z : Set X)) := by
  ext U
  rw [mem_comap]
  constructor
  · rintro ⟨V, hv, hs⟩
    obtain ⟨W, hw, hkw, hwv⟩ := mem_nhdsSet_iff_exists.mp hv
    exact mem_nhdsSet_iff_exists.mpr ⟨_, hw.preimage continuous_base,
      iUnion₂_subset fun _ hz ↦ support_subset_trace hw (hkw hz), (preimage_mono hwv).trans hs⟩
  intro hu
  obtain ⟨V, hv, hkv, hvu⟩ := mem_nhdsSet_iff_exists.mp hu
  refine ⟨_, (isOpen_support_subset hv).mem_nhdsSet.mpr ?_, ?_⟩
  · exact fun _ hz ↦ (subset_biUnion_of_mem hz).trans hkv
  exact fun x hx ↦ hvu (hx (Finset.mem_singleton_self x))

private theorem isOpen_range_union_saturation (K : Set (FiniteSupportExtension X)) :
    IsOpen (range base ∪ saturation K) := by
  refine isOpen_iff.mpr ⟨?_, ?_⟩
  · rw [show base ⁻¹' (range base ∪ saturation K) = univ from
      eq_univ_of_forall fun x ↦ Or.inl (mem_range_self x)]
    exact isOpen_univ
  rintro A (⟨x, hx⟩ | h) z hz
  · cases hx
  exact Or.inr fun U hu ↦ (isOpen_iff.mp hu.1).2 A (h U hu) z hz

/-- A neighbourhood must contain the saturation and have a trace around all supports. -/
theorem nhdsSet_eq (K : Set (FiniteSupportExtension X)) :
    𝓝ˢ K = map base (𝓝ˢ (⋃ z ∈ K, (support z : Set X))) ⊔ 𝓟 (saturation K) := by
  rw [← comap_base_nhdsSet]
  ext U
  rw [mem_sup, mem_map, mem_comap, mem_principal]
  constructor
  · intro hu
    obtain ⟨V, hv, hkv, hvu⟩ := mem_nhdsSet_iff_exists.mp hu
    exact ⟨⟨U, hu, Subset.rfl⟩, fun _ hz ↦ hvu (hz V ⟨hv, hkv⟩)⟩
  rintro ⟨⟨V, hv, hs⟩, hu⟩
  have h := (isOpen_range_union_saturation K).mem_nhdsSet.mpr
    ((subset_saturation K).trans subset_union_right)
  refine mem_of_superset (inter_mem hv h) ?_
  rintro _ ⟨hz, ⟨x, rfl⟩ | ht⟩
  · exact hs hz
  exact hu ht

/-- A set has countable outer character exactly when the union of its supports does. -/
theorem countableCharacter_iff (K : Set (FiniteSupportExtension X)) :
    (𝓝ˢ K).IsCountablyGenerated ↔ (𝓝ˢ (⋃ z ∈ K, (support z : Set X))).IsCountablyGenerated := by
  constructor
  · intro h
    rw [← comap_base_nhdsSet]
    infer_instance
  intro h
  rw [nhdsSet_eq]
  infer_instance

omit [TopologicalSpace X] in
private theorem supports_union_image {K : Set (FiniteSupportExtension X)} {L : Set X}
    (h : (⋃ z ∈ K, (support z : Set X)) ⊆ L) :
    (⋃ z ∈ K ∪ base '' L, (support z : Set X)) = L := by
  refine Subset.antisymm (iUnion₂_subset ?_) ?_
  · rintro z (hz | ⟨x, hx, rfl⟩)
    · exact (subset_biUnion_of_mem hz).trans h
    simpa using hx
  exact fun x hx ↦ mem_iUnion₂.mpr ⟨base x, Or.inr (mem_image_of_mem base hx), by simp⟩

/-- A finite support extension has countable type exactly when the original space does. -/
theorem countableType_iff :
    CountableTypeSpace (FiniteSupportExtension X) ↔ CountableTypeSpace X := by
  constructor
  · intro h K hk
    obtain ⟨M, hs, hm, hc⟩ := h _ (hk.image continuous_base)
    exact ⟨_, fun x hx ↦ mem_iUnion₂.mpr ⟨base x, hs (mem_image_of_mem base hx), by simp⟩,
      isCompact_supports hm, (countableCharacter_iff M).mp hc⟩
  intro h K hk
  obtain ⟨L, hs, hl, hc⟩ := h _ (isCompact_supports hk)
  refine ⟨_, subset_union_left, hk.union (hl.image continuous_base), ?_⟩
  rwa [countableCharacter_iff, supports_union_image hs]

private theorem support_wayBelow {U : Set (FiniteSupportExtension X)} (ho : IsOpen U)
    {z : FiniteSupportExtension X} (hz : z ∈ U) :
    WayBelowOpen (support z : Set X) (base ⁻¹' U) := by
  have hs := support_subset_trace ho hz
  refine ⟨hs, fun 𝒰 hu hcov ↦ ?_⟩
  rw [sUnion_eq_biUnion] at hcov
  obtain ⟨F, hf, hfin, hsub⟩ :=
    (support z).finite_toSet.isCompact.elim_finite_subcover_image (c := id) hu (hs.trans hcov)
  exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hsub⟩

/-- Core compactness passes both ways across the finite support extension. -/
theorem coreCompact_iff :
    CoreCompactSpace (FiniteSupportExtension X) ↔ CoreCompactSpace X := by
  constructor
  · intro h
    exact coreCompactSpace_of_isOpenEmbedding isOpenEmbedding_base
  intro h
  constructor
  intro U ho z hz
  obtain ⟨V, hv, hs, hw⟩ := CoreCompactSpace.interpolate (ho.preimage continuous_base)
    (support_wayBelow ho hz)
  let W := base '' V ∪ saturation {z}
  have hn : W ∈ 𝓝 z := by
    rw [← nhdsSet_singleton, nhdsSet_eq, mem_sup, mem_map, mem_principal]
    refine ⟨mem_of_superset (hv.mem_nhdsSet.mpr ?_) ?_, subset_union_right⟩
    · simpa using hs.1
    exact fun x hx ↦ Or.inl (mem_image_of_mem base hx)
  have he := WayBelowOpen.mono subset_rfl (hw.image continuous_base)
    (image_preimage_subset base U)
  refine ⟨interior W, isOpen_interior, mem_interior_iff_mem_nhds.mpr hn,
    WayBelowOpen.mono interior_subset ?_ subset_rfl⟩
  refine ⟨union_subset he.1 (fun _ ht ↦ ht U ⟨ho, singleton_subset_iff.mpr hz⟩), ?_⟩
  intro 𝒰 hu hcov
  obtain ⟨F, hf, hfin, hsF⟩ := he.2 𝒰 hu hcov
  obtain ⟨A, ha, hza⟩ := mem_sUnion.mp (hcov hz)
  refine ⟨insert A F, insert_subset ha hf, hfin.insert _, union_subset ?_ ?_⟩
  · exact hsF.trans (sUnion_mono (subset_insert _ _))
  exact fun _ ht ↦ mem_sUnion.mpr
    ⟨A, mem_insert _ _, ht A ⟨hu A ha, singleton_subset_iff.mpr hza⟩⟩

end TopologyByExample.FiniteSupportExtension

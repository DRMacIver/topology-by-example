/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# Coincidences and compact saturated sets in coherent well-filtered spaces

Intersect the saturated images of closed neighbourhoods of a point under two
continuous maps from a compact Hausdorff space. If every neighbourhood meets
the coincidence set, these intersections form a filtered family of nonempty
compact saturated sets. Their common points specialise to both values of the maps.
Replacing the second image by a fixed compact saturated set gives a closedness test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]

private theorem specializes_of_mem_saturated_images [RegularSpace K]
    {t : K} {z : X} {f : K → X} (hf : Continuous f)
    (hz : ∀ N ∈ 𝓝 t, IsClosed N → z ∈ saturation (f '' N)) : z ⤳ f t := by
  refine specializes_iff_forall_open.mpr fun U hu ht ↦ ?_
  obtain ⟨N, hn, hc, hsub⟩ := exists_mem_nhds_isClosed_subset ((hu.preimage hf).mem_nhds ht)
  exact hz N hn hc U ⟨hu, image_subset_iff.mpr hsub⟩

variable [CoherentSpace X] [WellFilteredSpace X]

-- The two families will be images under continuous maps or constant compact sets.
private theorem exists_common_point_of_closed_nhds (t : K) (F G : Set K → Set X)
    (hf : Monotone F) (hg : Monotone G) (hfc : ∀ N, IsClosed N → IsCompact (F N))
    (hgc : ∀ N, IsClosed N → IsCompact (G N))
    (h : ∀ N ∈ 𝓝 t, (F N ∩ G N).Nonempty) :
    ∃ z, ∀ N ∈ 𝓝 t, IsClosed N → z ∈ saturation (F N) ∩ saturation (G N) := by
  let A (N : Set K) := saturation (F N) ∩ saturation (G N)
  have hs : Monotone (saturation (X := X)) :=
    fun _ _ hsub _ hz U hu ↦ hz U ⟨hu.1, hsub.trans hu.2⟩
  have hm : Monotone A := fun _ _ hsub ↦ inter_subset_inter (hs (hf hsub)) (hs (hg hsub))
  let 𝒞 := {C | ∃ N ∈ 𝓝 t, IsClosed N ∧ A N = C}
  have hne : 𝒞.Nonempty := ⟨A univ, univ, univ_mem, isClosed_univ, rfl⟩
  have hd : DirectedOn (· ⊇ ·) 𝒞 := by
    rintro _ ⟨N, hn, hc, rfl⟩ _ ⟨M, hm', hc', rfl⟩
    exact ⟨A (N ∩ M), ⟨_, inter_mem hn hm', hc.inter hc', rfl⟩,
      hm inter_subset_left, hm inter_subset_right⟩
  have hcs : ∀ C ∈ 𝒞, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨N, _, hc, rfl⟩
    have hF := isSaturated_saturation (F N)
    have hG := isSaturated_saturation (G N)
    exact ⟨CoherentSpace.isCompact_inter _ _ (IsCompact.saturation (hfc N hc)) hF
      (IsCompact.saturation (hgc N hc)) hG, hF.inter hG⟩
  have hint : (⋂₀ 𝒞).Nonempty := by
    by_contra hno
    obtain ⟨_, ⟨N, hn, _, rfl⟩, hem⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      𝒞 hne hd hcs ∅ isOpen_empty (fun z hz ↦ (hno ⟨z, hz⟩).elim)
    obtain ⟨z, hx, hy⟩ := h N hn
    exact hem (show z ∈ A N from ⟨subset_saturation _ hx, subset_saturation _ hy⟩)
  obtain ⟨z, hz⟩ := hint
  exact ⟨z, fun N hn hc ↦ hz _ ⟨N, hn, hc, rfl⟩⟩

/-- At each point in the closure of the coincidence set the two values have
a common generalisation. -/
theorem exists_specializes_of_mem_closure_coincidences [CompactSpace K] [RegularSpace K]
    {f g : K → X} (hf : Continuous f) (hg : Continuous g)
    {t : K} (ht : t ∈ closure {x | f x = g x}) : ∃ z, z ⤳ f t ∧ z ⤳ g t := by
  obtain ⟨z, hz⟩ := exists_common_point_of_closed_nhds t (Set.image f) (Set.image g)
    (fun _ _ h ↦ image_mono h) (fun _ _ h ↦ image_mono h)
    (fun _ hc ↦ hc.isCompact.image hf) (fun _ hc ↦ hc.isCompact.image hg) fun N hn ↦ by
      obtain ⟨x, hx, he⟩ := mem_closure_iff_nhds.mp ht N hn
      exact ⟨f x, mem_image_of_mem _ hx, x, hx, Eq.symm he⟩
  exact ⟨z, specializes_of_mem_saturated_images hf fun N hn hc ↦ (hz N hn hc).1,
    specializes_of_mem_saturated_images hg fun N hn hc ↦ (hz N hn hc).2⟩

/-- Coincidence sets on compact Hausdorff domains are closed for coherent
well-filtered T₁ targets. -/
theorem kTwoHausdorff_of_t1_coherent_wellFiltered [T1Space X] :
    CompactTests.KTwoHausdorff X where
  out _ _ _ _ _ _ hf hg := isClosed_of_closure_subset fun _ ht ↦ by
    obtain ⟨_, hf', hg'⟩ := exists_specializes_of_mem_closure_coincidences hf hg ht
    exact hf'.eq.symm.trans hg'.eq

/-- Compact saturated sets pull back to closed sets on compact regular domains
when the target is R₀, coherent and well-filtered. -/
theorem isClosed_preimage_of_compact_saturated_of_r0_coherent_wellFiltered
    [R0Space X] [CompactSpace K] [RegularSpace K] {f : K → X} (hf : Continuous f)
    {C : Set X} (hc : IsCompact C) (hs : IsSaturated C) : IsClosed (f ⁻¹' C) := by
  refine isClosed_of_closure_subset fun t ht ↦ ?_
  obtain ⟨z, hz⟩ := exists_common_point_of_closed_nhds t (Set.image f) (fun _ ↦ C)
    (fun _ _ h ↦ image_mono h) monotone_const (fun _ h ↦ h.isCompact.image hf)
    (fun _ _ ↦ hc) fun N hn ↦ by
      obtain ⟨x, hx, hxc⟩ := mem_closure_iff_nhds.mp ht N hn
      exact ⟨f x, mem_image_of_mem _ hx, hxc⟩
  have hzt : z ⤳ f t := specializes_of_mem_saturated_images hf fun N hn hN ↦ (hz N hn hN).1
  have hzc : z ∈ C := hs ▸ (hz univ univ_mem isClosed_univ).2
  exact isSaturated_iff_forall_specLE.mp hs z hzc (f t) (specLE_iff_specializes.mpr hzt.symm)

/-- Compact saturated subsets of a compactly generated, coherent, well-filtered R₀
space are closed. -/
theorem isClosed_of_compact_saturated_of_r0_coherent_wellFiltered_compactlyGenerated
    [R0Space X] [CompactlyGeneratedSpace X] {C : Set X} (hc : IsCompact C) (hs : IsSaturated C) :
    IsClosed C :=
  CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦
    isClosed_preimage_of_compact_saturated_of_r0_coherent_wellFiltered hf hc hs

/-- In a compactly generated, coherent, well-filtered T₁ space all compact sets are closed. -/
theorem kcSpace_of_t1_coherent_wellFiltered_compactlyGenerated [T1Space X]
    [CompactlyGeneratedSpace X] : KCSpace X where
  isClosed_of_isCompact C hc :=
    isClosed_of_compact_saturated_of_r0_coherent_wellFiltered_compactlyGenerated hc
      (CoherentTotallyDisconnected.isSaturated_of_t1 C)

end TopologyByExample

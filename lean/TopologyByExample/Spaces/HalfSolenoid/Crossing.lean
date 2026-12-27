/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Band
public import TopologyByExample.Theorems.Consolidated.DoubleMidset

/-!
# Every continuum projecting to more than one point is saturated

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

variable {K : Set Space}

theorem saturates (hk : IsCompact K) (hp : IsPreconnected K) {x y : Space}
    (hx : x ∈ K) (hy : y ∈ K) (hne : proj x ≠ proj y) : proj ⁻¹' {proj x} ⊆ K := by
  by_cases h : charAt 0 (proj x) = 1
  · intro z hz
    rwa [fibre_single h hz (show x ∈ proj ⁻¹' {proj x} from rfl)]
  let A := charAt 0 ⁻¹' {1}ᶜ ∩ {proj y}ᶜ
  have ha : IsOpen A := (isClosed_singleton.isOpen_compl.preimage
    (charAt 0).continuous).inter isClosed_singleton.isOpen_compl
  obtain ⟨V, hv, hvx, hv', -⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton ha (singleton_subset_iff.mpr (show proj x ∈ A from ⟨h, hne⟩))
  have hV : proj x ∈ V := hvx (mem_singleton _)
  let g : K → S := fun z ↦ proj z.val
  have hg : Continuous g := continuous_proj.comp continuous_subtypeVal
  let U := g ⁻¹' V
  have hU : U ≠ univ := by
    intro he
    have h' : proj y ∈ V := show (⟨y, hy⟩ : K) ∈ U from he.symm ▸ mem_univ _
    exact (hv' (subset_closure h')).2 (mem_singleton _)
  let _ := isCompact_iff_compactSpace.mp hk
  let _ := isConnected_iff_connectedSpace.mp (show IsConnected K from ⟨⟨x, hx⟩, hp⟩)
  have hx' : (⟨x, hx⟩ : K) ∈ closure U := subset_closure hV
  obtain ⟨z, hz, -, hn⟩ := DoubleMidset.boundary_bumping (hv.preimage hg) hU hx'
  let D := connectedComponentIn (closure U) (⟨x, hx⟩ : K)
  have hD : IsCompact D := (isClosed_connectedComponentIn_of_isClosed isClosed_closure _).isCompact
  have hs : ∀ a ∈ Subtype.val '' D, charAt 0 (proj a) ≠ 1 := by
    rintro _ ⟨w, hw, rfl⟩
    have hu := connectedComponentIn_subset _ _ hw
    exact (hv' (image_closure_subset_closure_image hg (mem_image_of_mem _ hu) |>
      closure_mono (image_preimage_subset g V))).1
  have hne' : proj x ≠ proj z.val := fun e ↦ hn (show proj z.val ∈ V by rwa [← e])
  exact (band (hD.image continuous_subtypeVal)
    (isPreconnected_connectedComponentIn.image _ continuous_subtypeVal.continuousOn) hs
    (mem_image_of_mem _ (mem_connectedComponentIn hx')) (mem_image_of_mem _ hz) hne').trans
    (by rintro _ ⟨w, -, rfl⟩; exact w.property)

theorem saturated (hk : IsCompact K) (hp : IsPreconnected K)
    (hn : (proj '' K).Nontrivial) : proj ⁻¹' (proj '' K) = K := by
  refine Subset.antisymm ?_ (subset_preimage_image _ _)
  rintro x ⟨y, hy, he⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, hne⟩ := hn.exists_ne (proj y)
  exact saturates hk hp hy hz hne.symm (show proj x = proj y from he.symm)

theorem full (hk : IsCompact K) (hp : IsPreconnected K) (he : proj '' K = univ) : K = univ := by
  have h := saturated hk hp (he.symm ▸ nontrivial_univ)
  rw [he, preimage_univ] at h
  exact h.symm

end TopologyByExample.HalfSolenoid

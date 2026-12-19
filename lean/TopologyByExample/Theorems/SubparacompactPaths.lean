/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentPaths
public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Theorems.FilteredCoincidences
import Mathlib.Tactic.TypeStar

/-!
# Splicing paths at pairs with a common generalisation

In a coherent well-filtered space, the relation of having a common
generalisation is closed on compact Hausdorff tests. Subparacompactness
ensures that a common generalisation also gives a common specialisation,
which can be inserted as the value at the splice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a subparacompact space the specialisations of any one point are
downward directed in the specialisation preorder. -/
theorem SubparacompactSpace.common_specialisation [h : SubparacompactSpace X]
    {x y z : X} (hx : z ⤳ x) (hy : z ⤳ y) : (closure {x} ∩ closure {y}).Nonempty := by
  by_contra hn
  let U : Set (Set X) := {(closure {x})ᶜ, (closure {y})ᶜ}
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | rfl) <;> exact isClosed_closure.isOpen_compl
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun t ↦ mem_sUnion.mpr ?_
    by_cases ht : t ∈ closure ({x} : Set X)
    · exact ⟨_, Or.inr rfl, fun hy ↦ hn ⟨t, ht, hy⟩⟩
    exact ⟨_, Or.inl rfl, ht⟩
  obtain ⟨V, hv, hs⟩ := h.refineCover U ho hc
  obtain ⟨n, hn⟩ := hs z
  obtain ⟨v, hm, hxv⟩ := Refinements.member (hv n).cover x
  obtain ⟨w, hmw, hyw⟩ := Refinements.member (hv n).cover y
  have he : v = w :=
    hn ⟨hm, hx.mem_open ((hv n).isOpen _ hm) hxv⟩ ⟨hmw, hy.mem_open ((hv n).isOpen _ hmw) hyw⟩
  subst w
  obtain ⟨u, (rfl | rfl), hsub⟩ := (hv n).refines v hm
  · exact hsub hxv (subset_closure rfl)
  · exact hsub hyw (subset_closure rfl)

variable [CoherentSpace X] [WellFilteredSpace X]

/-- Having a common generalisation is a closed condition along two continuous
maps from a compact Hausdorff space to a coherent well-filtered space. -/
theorem isClosed_common_generalisation {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [RegularSpace K] {f g : K → X} (hf : Continuous f) (hg : Continuous g) :
    IsClosed {t | ∃ z, z ⤳ f t ∧ z ⤳ g t} := by
  refine isClosed_of_closure_subset fun t ht ↦ ?_
  have hm (h : K → X) : Monotone fun N ↦ saturation (h '' N) :=
    fun _ _ hsub _ hz U hu ↦ hz U ⟨hu.1, (image_mono hsub).trans hu.2⟩
  obtain ⟨z, hz⟩ := exists_common_point_of_closed_nhds t _ _ (hm f) (hm g)
    (fun _ hc ↦ IsCompact.saturation (hc.isCompact.image hf))
    (fun _ hc ↦ IsCompact.saturation (hc.isCompact.image hg)) fun N hn ↦ by
      obtain ⟨q, hq, w, hwf, hwg⟩ := mem_closure_iff_nhds.mp ht N hn
      exact ⟨w, mem_saturation_iff.mpr ⟨_, mem_image_of_mem f hq, specLE_iff_specializes.mpr hwf⟩,
        mem_saturation_iff.mpr ⟨_, mem_image_of_mem g hq, specLE_iff_specializes.mpr hwg⟩⟩
  refine ⟨z, specializes_of_mem_saturated_images hf fun N hn hc ↦ ?_,
    specializes_of_mem_saturated_images hg fun N hn hc ↦ ?_⟩
  · exact isSaturated_saturation (f '' N) ▸ (hz N hn hc).1
  · exact isSaturated_saturation (g '' N) ▸ (hz N hn hc).2

/-- Compact generation gives closed sections, making common generalisations a
splicing relation in the subparacompact case. -/
theorem isSplicingRelation_common_generalisation [SubparacompactSpace X]
    [CompactlyGeneratedSpace X] : IsSplicingRelation (fun x y : X ↦ ∃ z, z ⤳ x ∧ z ⤳ y) where
  of_left h := ⟨_, specializes_iff_mem_closure.mpr h, specializes_rfl⟩
  of_right h := ⟨_, specializes_rfl, specializes_iff_mem_closure.mpr h⟩
  inter := fun ⟨_, hx, hy⟩ ↦ SubparacompactSpace.common_specialisation hx hy
  closed_left _ := CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦
    isClosed_common_generalisation continuous_const hf
  closed_right _ := CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦
    isClosed_common_generalisation hf continuous_const
  closed_paths hf hg := isClosed_common_generalisation
    (hf.comp continuous_fst) (hg.comp continuous_snd)

/-- Local injective path connectedness globalises on connected, compactly
generated, subparacompact coherent well-filtered spaces. -/
theorem injectivelyPathConnected_of_subpara_coherent_wellFiltered [SubparacompactSpace X]
    [CompactlyGeneratedSpace X] [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X :=
  isSplicingRelation_common_generalisation.injectivelyPathConnected

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sober
import Mathlib.Order.Zorn

/-!
# Maximal and generic points in well-filtered spaces

Every point in a closed set lies below a maximal point of that set for the
specialisation preorder. If an irreducible closed set has a dense Noetherian
subspace, a second use of well-filteredness gives a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WellFilteredSpace

variable {X : Type*} [TopologicalSpace X] [h : WellFilteredSpace X] {F : Set X}

private theorem exists_common_point {ι : Type*} {S : Set ι} (hF : IsClosed F) (hs : S.Nonempty)
    (K : ι → Set X) (hk : ∀ i ∈ S, IsCompact (K i) ∧ IsSaturated (K i) ∧ (F ∩ K i).Nonempty)
    (hd : ∀ i ∈ S, ∀ j ∈ S, ∃ k ∈ S, K k ⊆ K i ∧ K k ⊆ K j) :
    ∃ x ∈ F, ∀ i ∈ S, x ∈ K i := by
  have hd' : DirectedOn (· ⊇ ·) (K '' S) := by
    rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
    obtain ⟨k, hk', hki, hkj⟩ := hd i hi j hj
    exact ⟨K k, mem_image_of_mem _ hk', hki, hkj⟩
  have hc : ∀ V ∈ K '' S, IsCompact V ∧ IsSaturated V := by
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨(hk i hi).1, (hk i hi).2.1⟩
  by_contra hn
  have hsub : ⋂₀ (K '' S) ⊆ Fᶜ :=
    fun x hx hxF ↦ hn ⟨x, hxF, fun i hi ↦ mem_sInter.mp hx _ (mem_image_of_mem K hi)⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, hi'⟩ :=
    h.exists_subset_of_sInter_subset _ (hs.image K) hd' hc _ hF.isOpen_compl hsub
  obtain ⟨x, hx, hx'⟩ := (hk i hi).2.2
  exact hi' hx' hx

/-- A point of a closed set lies below a maximal point of that set for specialisation. -/
theorem exists_maximal_above (hF : IsClosed F) {x : X} (hx : x ∈ F) :
    ∃ y ∈ F, y ⤳ x ∧ ∀ z ∈ F, z ⤳ y → y ⤳ z := by
  let := specializationPreorder X
  let K (y : X) := saturation ({y} : Set X)
  have hK (y z : X) : z ∈ K y ↔ y ≤ z := by
    rw [show K y = {w : X | SpecLE y w} from saturation_singleton_eq y]
    exact specLE_iff_specializes
  have hm {y z : X} (hyz : y ≤ z) : K z ⊆ K y :=
    fun w hw ↦ (hK y w).mpr (hyz.trans ((hK z w).mp hw))
  have hb : ∀ c ⊆ F, IsChain (· ≤ ·) c → ∀ y ∈ c, ∃ z ∈ F, ∀ w ∈ c, w ≤ z := by
    intro c hc hchain y hy
    have hd : ∀ i ∈ c, ∀ j ∈ c, ∃ k ∈ c, K k ⊆ K i ∧ K k ⊆ K j := by
      intro i hi j hj
      obtain ⟨k, hk, hik, hjk⟩ := hchain.directedOn i hi j hj
      exact ⟨k, hk, hm hik, hm hjk⟩
    obtain ⟨z, hz, hz'⟩ := exists_common_point hF ⟨y, hy⟩ K (fun i hi ↦
      ⟨isCompact_saturation_singleton i, isSaturated_saturation _,
        i, hc hi, mem_saturation_singleton i⟩) hd
    exact ⟨z, hz, fun w hw ↦ (hK w z).mp (hz' w hw)⟩
  obtain ⟨y, hxy, hy, hmax⟩ := zorn_le_nonempty₀ F hb x hx
  exact ⟨y, hy, hxy, fun z hz hzy ↦ hmax hz hzy⟩

/-- An irreducible closed set with a dense Noetherian subspace has a generic point. -/
theorem genericPoint_of_dense_noetherian (hirr : IsIrreducible F) (hF : IsClosed F)
    {M : Set X} [NoetherianSpace M] (hm : M ⊆ F) (hd : F ⊆ closure M) :
    ∃ x, IsGenericPoint x F := by
  let S := {U : Set X | IsOpen U ∧ (F ∩ U).Nonempty}
  let K (U : Set X) := saturation (U ∩ M)
  have hk : ∀ U ∈ S, IsCompact (K U) ∧ IsSaturated (K U) ∧ (F ∩ K U).Nonempty := by
    rintro U ⟨ho, x, hx, hx'⟩
    have hc : IsCompact (U ∩ M) := by
      have hpre := (NoetherianSpace.isCompact ((Subtype.val : M → X) ⁻¹' U)).image
        continuous_subtypeVal
      rwa [image_preimage_eq_inter_range, Subtype.range_coe] at hpre
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hd hx) U ho hx'
    exact ⟨IsCompact.saturation hc, isSaturated_saturation _, y, hm hy',
      subset_saturation _ ⟨hy, hy'⟩⟩
  have hmono {U V : Set X} (h : U ⊆ V) : K U ⊆ K V := by
    intro y hy W hw
    exact mem_sInter.mp hy W ⟨hw.1, (inter_subset_inter h Subset.rfl).trans hw.2⟩
  have hf : ∀ U ∈ S, ∀ V ∈ S, ∃ W ∈ S, K W ⊆ K U ∧ K W ⊆ K V := by
    rintro U ⟨ho, hu⟩ V ⟨ho', hv⟩
    exact ⟨U ∩ V, ⟨ho.inter ho', hirr.2 U V ho ho' hu hv⟩,
      hmono inter_subset_left, hmono inter_subset_right⟩
  have hs : S.Nonempty := ⟨univ, isOpen_univ, by simpa using hirr.1⟩
  obtain ⟨x, hx, hx'⟩ := exists_common_point hF hs K hk hf
  refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hF) ?_⟩
  intro y hy
  refine specializes_iff_mem_closure.mp (specializes_iff_forall_open.mpr fun U ho hu ↦ ?_)
  exact mem_sInter.mp (hx' U ⟨ho, y, hy, hu⟩) U ⟨ho, inter_subset_left⟩

end TopologyByExample.WellFilteredSpace

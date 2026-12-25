/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.TinyBundle020

/-!
# Subspaces of biconnected spaces

A failure of well-filteredness is already visible on an irreducible closed subspace.
If there is a dispersion point, every irreducible subspace has a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SubspaceExperiment

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- It suffices to test well-filteredness on the irreducible closed subspaces. -/
theorem wellFiltered_of_irreducible
    (h : ∀ A : Set Y, IsIrreducible A → IsClosed A → WellFilteredSpace A) :
    WellFilteredSpace Y where
  exists_subset_of_sInter_subset 𝒦 hne hdir hK U ho hsub := by
    by_contra! hbad
    have hmeet : ∀ K ∈ 𝒦, (K ∩ Uᶜ).Nonempty :=
      fun K hk ↦ Set.not_subset.mp (hbad K hk)
    obtain ⟨A, ha, hc, hi, hit⟩ :=
      exists_irreducible_closed_inter_nonempty hne hdir hK ho.isClosed_compl hmeet
    let trace : Set Y → Set A := fun K ↦ Subtype.val ⁻¹' K
    have hd : DirectedOn (· ⊇ ·) (trace '' 𝒦) := by
      rintro _ ⟨K, hk, rfl⟩ _ ⟨L, hl, rfl⟩
      obtain ⟨M, hm, hmk, hml⟩ := hdir _ hk _ hl
      exact ⟨trace M, mem_image_of_mem _ hm, preimage_mono hmk, preimage_mono hml⟩
    have ht : ∀ L ∈ trace '' 𝒦, IsCompact L ∧ IsSaturated L := by
      rintro _ ⟨K, hk, rfl⟩
      refine ⟨hc.isClosedEmbedding_subtypeVal.isCompact_preimage (hK _ hk).1,
        isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦ ?_⟩
      exact isSaturated_iff_forall_specLE.mp (hK _ hk).2 x hx y
        (specLE_iff_specializes.mpr ((specLE_iff_specializes.mp hxy).map continuous_subtypeVal))
    have hempty : ⋂₀ (trace '' 𝒦) ⊆ ∅ := by
      intro x hx
      exact (ha x.property (hsub fun K hk ↦ hx (trace K) (mem_image_of_mem _ hk))).elim
    obtain ⟨_, ⟨K, hk, rfl⟩, hs⟩ := (h A hi hc).exists_subset_of_sInter_subset
      _ (hne.image trace) hd ht _ isOpen_empty hempty
    obtain ⟨x, hx, hy⟩ := hit K hk
    exact hs (show (⟨x, hy⟩ : A) ∈ trace K from hx)

/-- Every subspace of a biconnected space is well-filtered. -/
theorem wellFiltered_of_biconnected [BiconnectedSpace X] (hf : IsEmbedding f) :
    WellFilteredSpace Y := by
  apply wellFiltered_of_irreducible
  intro A hi _
  let g := hf.comp (IsEmbedding.subtypeVal (p := (· ∈ A)))
  let : PreconnectedSpace A := isPreconnected_iff_preconnectedSpace.mp hi.2.isPreconnected
  let : BiconnectedSpace A := (Homeomorph.biconnectedSpace_iff g.toHomeomorph).mpr
    (biconnectedSpace_of_isPreconnected (isPreconnected_range g.continuous))
  exact BiconnectedSpace.wellFilteredSpace

/-- A nonempty connected subspace still has a dispersion point. -/
theorem dispersion_of_connected [HasDispersionPoint X] [PreconnectedSpace Y] [Nonempty Y]
    (hf : IsEmbedding f) : HasDispersionPoint Y := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases h : p ∈ range f
  · obtain ⟨y, rfl⟩ := h
    refine { exists_point := ⟨y, fun S hs hS a ha b hb ↦ ?_⟩ }
    have hsub : f '' S ⊆ ({f y}ᶜ : Set X) := by
      rintro _ ⟨z, hz, rfl⟩ heq
      exact hs hz (hf.injective heq)
    exact hf.injective (hp _ hsub (hS.image f hf.continuous.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  · have hs := hp (range f) (subset_compl_singleton_iff.mpr h) (isPreconnected_range hf.continuous)
    let : Subsingleton Y := ⟨fun y z ↦ hf.injective (hs (mem_range_self y) (mem_range_self z))⟩
    infer_instance

/-- Every subspace of a space with a dispersion point is quasi-sober. -/
theorem quasiSober_of_dispersion [HasDispersionPoint X] (hf : IsEmbedding f) :
    QuasiSober Y where
  sober {A} hi hc := by
    obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
    by_cases h : ∀ U : Set Y, IsOpen U → (A ∩ U).Nonempty → p ∈ f '' (A ∩ U)
    · obtain ⟨y, ⟨hy, -⟩, rfl⟩ := h univ isOpen_univ (by simpa using hi.1)
      refine ⟨y, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hy) hc) ?_⟩
      intro z hz
      apply mem_closure_iff.mpr
      intro U ho hu
      obtain ⟨x, hx, he⟩ := h U ho ⟨z, hz, hu⟩
      exact ⟨x, hx.2, hf.injective he⟩
    · push Not at h
      obtain ⟨U, ho, hne, hmiss⟩ := h
      have ht : IsPreirreducible (A ∩ U) := by
        rintro V W hv hw ⟨x, hx, hxv⟩ ⟨y, hy, hyw⟩
        obtain ⟨z, hz, hzv, hzw⟩ := hi.2 (V ∩ U) (W ∩ U) (hv.inter ho) (hw.inter ho)
          ⟨x, hx.1, hxv, hx.2⟩ ⟨y, hy.1, hyw, hy.2⟩
        exact ⟨z, ⟨hz, hzv.2⟩, hzv.1, hzw.1⟩
      have hs := hp (f '' (A ∩ U)) (subset_compl_singleton_iff.mpr hmiss)
        (ht.isPreconnected.image f hf.continuous.continuousOn)
      obtain ⟨y, hy⟩ := hne
      have hsing : A ∩ U ⊆ {y} :=
        fun _ hz ↦ hf.injective (hs (mem_image_of_mem _ hz) (mem_image_of_mem _ hy))
      exact ⟨y, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hy.1) hc)
        ((subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 ho ⟨y, hy⟩).trans
          (closure_mono hsing))⟩

end TopologyByExample.SubspaceExperiment

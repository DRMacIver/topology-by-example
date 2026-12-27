/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# `R`-closed spaces and regular filters

A filter on a space is regular if each of its members contains the closure of an open member. A
regular `T₁` space is `R`-closed, that is, closed in every regular `T₁` space containing it, if and
only if every regular filter has an adherent point. The product of a compact Hausdorff space and an
`R`-closed space has this property too. These facts are well known.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RClosedFilters

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every member contains the closure of an open member. -/
@[expose] def RegularFilter (ℱ : Filter X) : Prop :=
  ∀ F ∈ ℱ, ∃ U ∈ ℱ, IsOpen U ∧ closure U ⊆ F

theorem RegularFilter.comap {ℱ : Filter X} (h : RegularFilter ℱ) {f : Y → X} (hf : Continuous f) :
    RegularFilter (ℱ.comap f) := by
  rintro F ⟨F', hF', hF⟩
  obtain ⟨U, hU, hUo, hUF⟩ := h F' hF'
  exact ⟨f ⁻¹' U, preimage_mem_comap hU, hUo.preimage hf,
    (hf.closure_preimage_subset U).trans ((preimage_mono hUF).trans hF)⟩

/-- The space with one more point whose neighbourhoods are given by a filter. -/
@[instance_reducible]
private def ext (ℱ : Filter X) : TopologicalSpace (Option X) where
  IsOpen U := IsOpen (some ⁻¹' U) ∧ (none ∈ U → some ⁻¹' U ∈ ℱ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter _ _ hU hV := ⟨hU.1.inter hV.1, fun h ↦ inter_mem (hU.2 h.1) (hV.2 h.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨U, hU, h⟩ ↦ mem_of_superset ((hS U hU).2 h) fun x hx ↦ ⟨U, hU, hx⟩⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1

/-- In an `R`-closed space regular filters have adherent points. -/
theorem exists_adherent (hX : PearlTopologyProceedings1.IsRClosedSpace X) {ℱ : Filter X} [NeBot ℱ]
    (hℱ : RegularFilter ℱ) : ∃ x, ∀ F ∈ ℱ, x ∈ closure F := by
  obtain ⟨hr, ht, hX⟩ := hX
  by_contra! hn
  let _ := ext ℱ
  have hopen {U : Set (Option X)} : IsOpen U ↔ IsOpen (some ⁻¹' U) ∧ (none ∈ U → some ⁻¹' U ∈ ℱ) :=
    Iff.rfl
  have hsome {U : Set X} (hU : IsOpen U) : IsOpen (some '' U) :=
    hopen.2 ⟨by rwa [preimage_image_eq _ (Option.some_injective X)], fun h ↦ by simp at h⟩
  have he : IsOpenEmbedding (some : X → Option X) :=
    .of_continuous_injective_isOpenMap ⟨fun U hU ↦ (hopen.1 hU).1⟩ (Option.some_injective X)
      fun U hU ↦ hsome hU
  have hreg : RegularSpace (Option X) := by
    refine .of_exists_mem_nhds_isClosed_subset fun p s hs ↦ ?_
    obtain ⟨U, hUs, hU, hpU⟩ := mem_nhds_iff.1 hs
    cases p with
    | none =>
      obtain ⟨W, hW, hWo, hWU⟩ := hℱ _ (hU.2 hpU)
      refine ⟨insert none (some '' closure W), mem_nhds_iff.2 ⟨insert none (some '' W), ?_, ?_, ?_⟩,
        ?_, ?_⟩
      · exact insert_subset_insert (image_mono subset_closure)
      · have h : some ⁻¹' insert none (some '' W) = W := by ext; simp
        exact hopen.2 ⟨by rwa [h], fun _ ↦ by rwa [h]⟩
      · exact mem_insert _ _
      · refine isOpen_compl_iff.1 (hopen.2 ⟨?_, fun h ↦ (h (mem_insert _ _)).elim⟩)
        have h : some ⁻¹' (insert none (some '' closure W))ᶜ = (closure W)ᶜ := by ext; simp
        rw [h]
        exact isClosed_closure.isOpen_compl
      · rintro _ (rfl | ⟨x, hx, rfl⟩)
        · exact hUs hpU
        · exact hUs (hWU hx)
    | some x =>
      obtain ⟨F, hF, hxF⟩ := hn x
      obtain ⟨W, hW, hWo, hWF⟩ := hℱ F hF
      obtain ⟨T, hT, hTc, hTU⟩ := exists_mem_nhds_isClosed_subset
        ((hU.1.inter isClosed_closure.isOpen_compl).mem_nhds ⟨hpU, hxF⟩)
      refine ⟨some '' T, he.isOpenMap.image_mem_nhds hT, isOpen_compl_iff.1 (hopen.2 ⟨?_, ?_⟩), ?_⟩
      · rw [preimage_compl, preimage_image_eq _ (Option.some_injective X)]
        exact hTc.isOpen_compl
      · refine fun _ ↦ mem_of_superset hW fun y hy ⟨z, hz, h⟩ ↦ (hTU hz).2 ?_
        rw [Option.some_injective X h]
        exact subset_closure (hWF (subset_closure hy))
      · rintro _ ⟨z, hz, rfl⟩
        exact hUs (hTU hz).1
  have hT1 : T1Space (Option X) := by
    refine ⟨fun p ↦ isOpen_compl_iff.1 (hopen.2 ⟨?_, fun h ↦ ?_⟩)⟩
    · cases p with
      | none => convert isOpen_univ; ext; simp
      | some x =>
        have h : some ⁻¹' ({some x}ᶜ : Set (Option X)) = {x}ᶜ := by ext; simp
        rw [h]
        exact isOpen_compl_singleton
    · cases p with
      | none => simp at h
      | some x =>
        obtain ⟨F, hF, hxF⟩ := hn x
        refine mem_of_superset hF fun y hy h ↦ hxF ?_
        obtain rfl : y = x := by simpa using h
        exact subset_closure hy
  have h1 := (hX (Option X) some hreg hT1 he.isEmbedding).isOpen_compl.2 (by simp)
  have h2 : some ⁻¹' (range (some : X → Option X))ᶜ = ∅ := by ext; simp
  exact empty_notMem ℱ (h2 ▸ h1)

/-- A regular `T₁` space in which regular filters have adherent points is `R`-closed. -/
theorem isRClosedSpace_of_forall [RegularSpace X] [T1Space X]
    (h : ∀ ℱ : Filter X, NeBot ℱ → RegularFilter ℱ → ∃ x, ∀ F ∈ ℱ, x ∈ closure F) :
    PearlTopologyProceedings1.IsRClosedSpace X := by
  refine ⟨inferInstance, inferInstance, fun Y _ e hr ht he ↦ ?_⟩
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  have h1 : RegularFilter (𝓝 y) := fun F hF ↦ by
    obtain ⟨T, hT, hTc, hTF⟩ := exists_mem_nhds_isClosed_subset hF
    exact ⟨interior T, interior_mem_nhds.2 hT, isOpen_interior,
      (closure_minimal interior_subset hTc).trans hTF⟩
  have h2 : NeBot (comap e (𝓝 y)) := comap_neBot_iff.2 fun S hS ↦ by
    obtain ⟨_, hz, a, rfl⟩ := mem_closure_iff_nhds.1 hy S hS
    exact ⟨a, hz⟩
  obtain ⟨x, hx⟩ := h _ h2 (h1.comap he.continuous)
  refine ⟨x, by_contra fun hxy ↦ ?_⟩
  obtain ⟨T, hT, hTc, hTF⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds (Ne.symm hxy : y ∈ ({e x}ᶜ : Set Y)))
  exact hTF (closure_minimal (Subset.refl _) (hTc.preimage he.continuous)
    (hx _ (preimage_mem_comap hT))) rfl

/-- Regular filters on the product of a compact space and an `R`-closed space have adherent
points. -/
theorem exists_adherent_prod {K : Type} [TopologicalSpace K] [CompactSpace K]
    (hX : PearlTopologyProceedings1.IsRClosedSpace X) {ℱ : Filter (K × X)} [NeBot ℱ]
    (hℱ : RegularFilter ℱ) : ∃ p, ∀ F ∈ ℱ, p ∈ closure F := by
  have h1 {U : Set (K × X)} : closure (Prod.snd '' U) ⊆ Prod.snd '' closure U :=
    closure_minimal (image_mono subset_closure)
      (isClosedMap_snd_of_compactSpace _ isClosed_closure)
  have h2 : RegularFilter (ℱ.map Prod.snd) := fun F hF ↦ by
    obtain ⟨U, hU, hUo, hUF⟩ := hℱ _ hF
    refine ⟨_, image_mem_map hU, isOpenMap_snd _ hUo, h1.trans ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    exact hUF hp
  obtain ⟨x, hx⟩ := exists_adherent hX h2
  have h3 : NeBot (ℱ.lift' closure ⊓ 𝓟 (univ ×ˢ {x})) := by
    refine inf_principal_neBot_iff.2 fun S hS ↦ ?_
    obtain ⟨F, hF, hFS⟩ := (mem_lift'_sets (monotone_closure _)).1 hS
    obtain ⟨p, hp, rfl⟩ := h1 (hx _ (image_mem_map hF))
    exact ⟨p, hFS hp, mem_univ _, rfl⟩
  have h4 : IsCompact (univ ×ˢ {x} : Set (K × X)) := isCompact_univ.prod isCompact_singleton
  obtain ⟨p, -, hp⟩ := h4.exists_clusterPt (f := ℱ.lift' closure ⊓ 𝓟 _) inf_le_right
  refine ⟨p, fun F hF ↦ ?_⟩
  have := mem_closure_iff_clusterPt.2 (hp.mono (inf_le_left.trans (le_principal_iff.2
    (mem_lift' hF))))
  rwa [closure_closure] at this

end TopologyByExample.OpenProblems.Resolved.RClosedFilters

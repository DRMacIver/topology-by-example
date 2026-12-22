/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableCoarsening
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PairPointed
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.TypeStar

/-!
# Local homotopy transfers for open extensions and arc obstructions for cocountable coarsenings

1. **Open extensions (`OpenExtension X`):** Both `LC¹` (`LocalHomotopy.LCOne`) and `LC`
   (`LocallyContractibleSpace`) transfer in both directions between `X` and `OpenExtension X`.
   Combined with `HawaiianEarring`, this yields a contractible, weakly locally contractible,
   locally path connected space failing both `LC¹` and `LC`.
2. **Cocountable coarsenings (`CocountableAt X p`):** Every open neighbourhood of the
   coarsened point `p` has countable complement, whereas every point of `[0, 1]` has an open
   neighbourhood with uncountable complement. Hence no topological embedding `[0, 1] ↪ X'`
   can pass through `p`. Consequently `CocountableCoarsening X` is never arc connected when
   `X` is nontrivial, and never locally arc connected when `X` is uncountable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample

namespace OpenExtension

variable {X : Type*} [TopologicalSpace X]

/-- `OpenExtension X` is `LC¹` iff `X` is `LC¹`. -/
theorem lcOne_iff : LocalHomotopy.LCOne (OpenExtension X) ↔ LocalHomotopy.LCOne X := by
  constructor
  · intro h x u hu
    obtain ⟨s, hsu, hs, hspc, hkills⟩ :=
      h (some x) (some '' u) (isOpenMap_some.image_mem_nhds hu)
    have hpre_img : some '' (some ⁻¹' s) = s :=
      image_preimage_eq_of_subset (hsu.trans (image_subset_range _ _))
    have hpre_sub : some ⁻¹' s ⊆ u := by
      intro y hy
      obtain ⟨z, hz, hzy⟩ := hsu hy
      exact Option.some_injective _ hzy ▸ hz
    refine ⟨some ⁻¹' s, hpre_sub, continuous_some.continuousAt.preimage_mem_nhds hs, ?_, ?_⟩
    · have e := isEmbedding_some.homeomorphImage (some ⁻¹' s)
      have hs' : IsPathConnected (some '' (some ⁻¹' s)) := hpre_img.symm ▸ hspc
      have := isPathConnected_iff_pathConnectedSpace.mp hs'
      exact isPathConnected_iff_pathConnectedSpace.mpr
        (e.symm.surjective.pathConnectedSpace e.symm.continuous)
    · let e_s : ↥(some ⁻¹' s) ≃ₜ s :=
        (isEmbedding_some.homeomorphImage (some ⁻¹' s)).trans (Homeomorph.setCongr hpre_img)
      let e_u : u ≃ₜ ↥(some '' u) := isEmbedding_some.homeomorphImage u
      convert! hkills.comp e_s.toContinuousMap e_u.symm.toContinuousMap using 1
      ext y
      exact (congrArg Subtype.val (e_u.symm_apply_apply ⟨y.val, hpre_sub y.property⟩)).symm
  · intro h x u hu
    cases x with
    | point =>
      have : ContractibleSpace (OpenExtension X) := GapTransfers.contractibleSpace_openExtension
      rw [mem_nhds_point.mp hu]
      refine ⟨univ, Subset.rfl, Filter.univ_mem, ?_, ?_⟩
      · exact isPathConnected_iff_pathConnectedSpace.mpr
          ((Homeomorph.Set.univ _).symm.surjective.pathConnectedSpace
            (Homeomorph.Set.univ _).symm.continuous)
      · intro a b p q
        have : SimplyConnectedSpace (univ : Set (OpenExtension X)) :=
          (Homeomorph.Set.univ _).toHomotopyEquiv.simplyConnectedSpace_iff.mpr inferInstance
        exact (SimplyConnectedSpace.paths_homotopic p q).map (ContinuousMap.inclusion Subset.rfl)
    | coe y =>
      obtain ⟨s, hsu, hs, hspc, hkills⟩ :=
        h y (some ⁻¹' u) (continuous_some.continuousAt.preimage_mem_nhds hu)
      have himg_sub : some '' s ⊆ u := image_subset_iff.mpr hsu
      refine ⟨some '' s, himg_sub, isOpenMap_some.image_mem_nhds hs,
        hspc.image continuous_some, ?_⟩
      let e_s : s ≃ₜ ↥(some '' s) := isEmbedding_some.homeomorphImage s
      let inc : C(↥(some ⁻¹' u), u) :=
        ⟨fun z ↦ ⟨some z.val, z.property⟩,
          (continuous_some.comp continuous_subtypeVal).subtype_mk _⟩
      convert! hkills.comp e_s.symm.toContinuousMap inc using 1
      ext z
      exact (congrArg Subtype.val (e_s.apply_symm_apply z)).symm

/-- `OpenExtension X` is locally contractible (`LC`) iff `X` is. -/
theorem locallyContractibleSpace_iff :
    LocallyContractibleSpace (OpenExtension X) ↔ LocallyContractibleSpace X := by
  constructor
  · intro h x u hu
    obtain ⟨s, hsu, hs, hnull⟩ :=
      h (some x) (some '' u) (isOpenMap_some.image_mem_nhds hu)
    have hpre_img : some '' (some ⁻¹' s) = s :=
      image_preimage_eq_of_subset (hsu.trans (image_subset_range _ _))
    have hpre_sub : some ⁻¹' s ⊆ u := by
      intro y hy
      obtain ⟨z, hz, hzy⟩ := hsu hy
      exact Option.some_injective _ hzy ▸ hz
    refine ⟨some ⁻¹' s, hpre_sub, continuous_some.continuousAt.preimage_mem_nhds hs, ?_⟩
    let e_s : ↥(some ⁻¹' s) ≃ₜ s :=
      (isEmbedding_some.homeomorphImage (some ⁻¹' s)).trans (Homeomorph.setCongr hpre_img)
    let e_u : u ≃ₜ ↥(some '' u) := isEmbedding_some.homeomorphImage u
    have hcomp := (hnull.comp_right e_u.symm.toContinuousMap).comp_left e_s.toContinuousMap
    convert hcomp using 1
    ext y
    exact (congrArg Subtype.val (e_u.symm_apply_apply ⟨y.val, hpre_sub y.property⟩)).symm
  · intro h x u hu
    cases x with
    | point =>
      have : ContractibleSpace (OpenExtension X) := GapTransfers.contractibleSpace_openExtension
      rw [mem_nhds_point.mp hu]
      refine ⟨univ, Subset.rfl, Filter.univ_mem, ?_⟩
      have hnull : (ContinuousMap.id (univ : Set (OpenExtension X))).Nullhomotopic := by
        have : ContractibleSpace (univ : Set (OpenExtension X)) :=
          (Homeomorph.Set.univ _).contractibleSpace
        obtain ⟨e⟩ := (inferInstance : ContractibleSpace (univ : Set (OpenExtension X))).hequiv_unit
        exact ⟨e.invFun (), e.left_inv.symm⟩
      exact hnull.comp_right (ContinuousMap.inclusion Subset.rfl)
    | coe y =>
      obtain ⟨s, hsu, hs, hnull⟩ :=
        h y (some ⁻¹' u) (continuous_some.continuousAt.preimage_mem_nhds hu)
      have himg_sub : some '' s ⊆ u := image_subset_iff.mpr hsu
      refine ⟨some '' s, himg_sub, isOpenMap_some.image_mem_nhds hs, ?_⟩
      let e_s : s ≃ₜ ↥(some '' s) := isEmbedding_some.homeomorphImage s
      let inc : C(↥(some ⁻¹' u), u) :=
        ⟨fun z ↦ ⟨some z.val, z.property⟩,
          (continuous_some.comp continuous_subtypeVal).subtype_mk _⟩
      have hcomp := (hnull.comp_right inc).comp_left e_s.symm.toContinuousMap
      convert hcomp using 1
      ext z
      exact (congrArg Subtype.val (e_s.apply_symm_apply z)).symm

end OpenExtension

namespace CocountableAt

universe u

variable {X : Type u} [TopologicalSpace X] {p : Nonempty X → X}

/-- No topological embedding `[0, 1] ↪ CocountableAt X p` can hit the coarsened point `p`. -/
theorem not_mem_range_of_isEmbedding [a : Nonempty X] {f : I → CocountableAt X p}
    (hf : IsEmbedding f) (t₀ : I) : f t₀ ≠ mk (p a) := by
  intro ht₀
  have hI_unc : ¬ Countable (I : Set ℝ) := by
    intro hc
    have hcard : #(Icc (0 : ℝ) 1) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1)] at hcard
    exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum
  let W : Set I := if (t₀ : ℝ) < 1 / 2 then {t : I | (t : ℝ) < 3 / 4} else {t : I | (1 : ℝ) / 4 < t}
  have hWo : IsOpen W := by
    dsimp only [W]
    split
    · exact isOpen_lt continuous_subtypeVal continuous_const
    · exact isOpen_lt continuous_const continuous_subtypeVal
  have ht₀W : t₀ ∈ W := by
    change t₀ ∈ if (t₀ : ℝ) < 1 / 2 then {t : I | (t : ℝ) < 3 / 4} else {t : I | (1 : ℝ) / 4 < t}
    split_ifs with hlt
    · exact lt_trans hlt (by norm_num)
    · exact lt_of_lt_of_le (by norm_num) (not_lt.mp hlt)
  obtain ⟨U, hUo, hUW⟩ := hf.isInducing.isOpen_iff.mp hWo
  have hpU : mk (p a) ∈ U := by
    have : t₀ ∈ f ⁻¹' U := hUW.symm ▸ ht₀W
    exact ht₀ ▸ this
  have hUc : (mk ⁻¹' U)ᶜ.Countable := hUo.2 a hpU
  have hWc : Wᶜ.Countable := by
    have hsub : Wᶜ ⊆ (fun t : I ↦ (f t).val) ⁻¹' (mk ⁻¹' U)ᶜ := by
      intro t ht hmem
      apply ht
      rw [← hUW]
      exact hmem
    have hinj : Injective (fun t : I ↦ (f t).val) :=
      fun _ _ h ↦ hf.injective (congrArg mk h)
    exact (hUc.preimage hinj).mono hsub
  have hunc : ¬ Wᶜ.Countable := by
    dsimp only [W]
    split
    · intro hc
      have hsub : Icc (3 / 4 : ℝ) 1 ⊆ Subtype.val '' ({t : I | (t : ℝ) < 3 / 4}ᶜ : Set I) := by
        intro r hr
        refine ⟨⟨r, by linarith [hr.1], hr.2⟩, ?_, rfl⟩
        simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
        exact hr.1
      have hcard : #(Icc (3 / 4 : ℝ) 1) ≤ ℵ₀ :=
        Cardinal.mk_le_aleph0_iff.mpr ((hc.image Subtype.val).mono hsub).to_subtype
      rw [Cardinal.mk_Icc_real (by norm_num : (3 / 4 : ℝ) < 1)] at hcard
      exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum
    · intro hc
      have hsub : Icc (0 : ℝ) (1 / 4) ⊆ Subtype.val '' ({t : I | (1 : ℝ) / 4 < t}ᶜ : Set I) := by
        intro r hr
        refine ⟨⟨r, hr.1, by linarith [hr.2]⟩, ?_, rfl⟩
        simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
        exact hr.2
      have hcard : #(Icc (0 : ℝ) (1 / 4)) ≤ ℵ₀ :=
        Cardinal.mk_le_aleph0_iff.mpr ((hc.image Subtype.val).mono hsub).to_subtype
      rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1 / 4)] at hcard
      exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum
  exact hunc hWc

/-- For any nontrivial space `X`, `CocountableAt X p` is not arc connected. -/
theorem not_arcConnectedSpace [Nontrivial X] : ¬ ArcConnectedSpace (CocountableAt X p) := by
  intro h
  have a : Nonempty X := inferInstance
  obtain ⟨y, hy⟩ := exists_ne (p a)
  obtain ⟨γ, hγ⟩ := h.exists_arc (mk (p a)) (mk y) (fun he ↦ hy (congrArg val he).symm)
  exact not_mem_range_of_isEmbedding hγ 0 γ.source

/-- For any uncountable space `X`, `CocountableAt X p` is not locally arc connected. -/
theorem not_locallyArcConnectedSpace (hX : ¬ Countable X) :
    ¬ LocallyArcConnectedSpace (CocountableAt X p) := by
  intro h
  have a : Nonempty X := by
    by_contra hemp
    exact hX (by have : IsEmpty X := not_nonempty_iff.mp hemp; infer_instance)
  obtain ⟨V, hVo, hpV, -, hVarc⟩ := h.exists_open (mk (p a)) univ isOpen_univ trivial
  have hVc : (mk ⁻¹' V)ᶜ.Countable := hVo.2 a hpV
  have hex : ∃ y : X, y ≠ p a ∧ mk y ∈ V := by
    by_contra! hall
    have hsub : (univ : Set X) ⊆ insert (p a) (mk ⁻¹' V)ᶜ := by
      intro y _
      by_cases hy : y = p a
      · exact Or.inl hy
      · exact Or.inr (hall y hy)
    exact hX (countable_univ_iff.mp ((hVc.insert (p a)).mono hsub))
  obtain ⟨y, hyne, hyV⟩ := hex
  obtain ⟨γ, hγ⟩ := hVarc.exists_arc ⟨mk (p a), hpV⟩ ⟨mk y, hyV⟩
    (fun he ↦ hyne (congrArg (fun z : V ↦ z.val.val) he).symm)
  exact not_mem_range_of_isEmbedding (IsEmbedding.subtypeVal.comp hγ) 0
    (congrArg Subtype.val γ.source)

/-- Clause form for `CocountableCoarsening` not being arc connected when `X` is nontrivial. -/
theorem not_arcConnectedSpace_clause :
    Subsingleton X ∨ ¬ ArcConnectedSpace (CocountableCoarsening X) := by
  by_cases h : Subsingleton X
  · exact Or.inl h
  · have : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
    exact Or.inr not_arcConnectedSpace

/-- Clause form for `CocountableCoarsening` not being locally arc connected when `X` is
uncountable. -/
theorem not_locallyArcConnectedSpace_clause :
    Countable X ∨ ¬ LocallyArcConnectedSpace (CocountableCoarsening X) := by
  by_cases h : Countable X
  · exact Or.inl h
  · exact Or.inr (not_locallyArcConnectedSpace h)

end CocountableAt

end TopologyByExample

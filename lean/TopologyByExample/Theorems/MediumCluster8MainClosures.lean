/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CorkscrewDispersionTreeIrregularLatticeRudin
public import TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohnRudin
public import TopologyByExample.Spaces.DispersionTailSolomonScattered
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.HewittStarIndiscreteLoop
public import TopologyByExample.Spaces.KnasterDeletedCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.KnasterTychonoffCorkscrewBouquet
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for medium cluster 8 base spaces

This file closes unknown main-property cells for the 13 base spaces in:
`OpenNatBernsteinIndiscrete`, `OpenNatCantorIndiscrete`,
`KnasterDeletedCorkscrewBouquet`, `KnasterDeletedPlankBouquet`,
`KnasterTychonoffCorkscrewBouquet`, `CorkscrewDispersionTreeIrregularLatticeRudin`,
`CorkscrewDispersionTreeNonUrysohnRudin`, `DispersionTailSolomonScattered`,
`HewittStarIndiscreteLoop`, `CollapsedBernstein`, `CoWeakPPointDeletion`,
`CollapsedSpine`, and `DoubleNovak`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.MediumCluster8MainClosures

/-! ## Shared helpers -/

private theorem not_countablyTightSpace_of_isInducing {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f)
    (hX : ¬CountablyTightSpace X) : ¬CountablyTightSpace Y := by
  intro hY
  apply hX
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : f x ∈ closure (f '' A) := by
    rw [mem_closure_iff]
    intro U hUo hfxU
    obtain ⟨a, haU, haA⟩ := mem_closure_iff.mp hx (f ⁻¹' U) (hUo.preimage hf.continuous) hfxU
    exact ⟨f a, haU, mem_image_of_mem f haA⟩
  obtain ⟨C, hCA, hCc, hxC⟩ := hY.out (f '' A) (f x) hx'
  have hpick : ∀ y ∈ C, ∃ a ∈ A, f a = y := fun y hy ↦ hCA hy
  choose g hgA hgf using hpick
  refine ⟨range (fun c : C ↦ g c.val c.property), ?_,
    ((countable_univ_iff.mpr hCc.to_subtype).image _).mono
      (by rintro _ ⟨c, rfl⟩; exact ⟨c, trivial, rfl⟩), ?_⟩
  · rintro _ ⟨c, rfl⟩
    exact hgA c.val c.property
  · rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨V, hVo, rfl⟩ := hf.isOpen_iff.mp hUo
    obtain ⟨y, hyV, hyC⟩ := mem_closure_iff.mp hxC V hVo hxU
    refine ⟨g y hyC, ?_, ⟨⟨y, hyC⟩, rfl⟩⟩
    change f (g y hyC) ∈ V
    rwa [hgf y hyC]

private theorem deletedTychonoffPlank_not_countablyTightSpace :
    ¬CountablyTightSpace DeletedTychonoffPlank := by
  intro h
  let p : DeletedTychonoffPlank := DeletedTychonoffPlank.mkNat OnePoint.infty 0
  let A : Set DeletedTychonoffPlank :=
    range (fun α : OmegaOne ↦ DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ))
  have hp : p ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpU
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    obtain ⟨W₁, W₂, hW₁o, hW₂o, h1, h2, hsub⟩ :=
      isOpen_prod_iff.mp hVo OnePoint.infty ((0 : ℕ) : OnePoint ℕ) hpU
    have hK : IsCompact (W₁ᶜ : Set (OnePoint OmegaOne)) :=
      (isClosed_compl_iff.mpr hW₁o).isCompact
    have hnotinfty : (OnePoint.infty : OnePoint OmegaOne) ∉ W₁ᶜ := not_not.mpr h1
    have hbdd : ∃ α : OmegaOne, (α : OnePoint OmegaOne) ∈ W₁ := by
      by_contra hall
      push Not at hall
      have hsub' : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆ W₁ᶜ := by
        rintro _ ⟨α, rfl⟩; exact hall α
      have hW₁eq : W₁ = {OnePoint.infty} := by
        ext z
        cases z with
        | infty => simp only [h1, mem_singleton_iff]
        | coe α => simp only [hall α, mem_singleton_iff, OnePoint.coe_ne_infty]
      rw [hW₁eq] at hW₁o
      have hcomp_O : IsCompact (univ : Set OmegaOne) := by
        have hcomp_c : IsCompact (({OnePoint.infty} : Set (OnePoint OmegaOne))ᶜ) :=
          (isClosed_compl_iff.mpr hW₁o).isCompact
        have heq : ((↑) : OmegaOne → OnePoint OmegaOne) '' univ =
            ({OnePoint.infty} : Set (OnePoint OmegaOne))ᶜ := by
          ext z; cases z <;> simp
        rw [← heq] at hcomp_c
        exact OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff.mpr hcomp_c
      exact OmegaOne.not_compactSpace ⟨hcomp_O⟩
    obtain ⟨α, hα⟩ := hbdd
    exact ⟨DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ), hsub ⟨hα, h2⟩, ⟨α, rfl⟩⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := h.out A p hp
  have hS : (Prod.fst ∘ Subtype.val '' C : Set (OnePoint OmegaOne)).Countable := hCc.image _
  let S₀ : Set OmegaOne := ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' (Prod.fst ∘ Subtype.val '' C)
  have hS₀c : S₀.Countable := hS.preimage OnePoint.coe_injective
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hS₀c
  let W : Set DeletedTychonoffPlank :=
    Subtype.val ⁻¹'
      (((((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β)ᶜ : Set (OnePoint OmegaOne)) ×ˢ univ)
  have hWo : IsOpen W := by
    refine IsOpen.preimage continuous_subtypeVal ?_
    refine IsOpen.prod ?_ isOpen_univ
    have hcomp : IsCompact (Iic β : Set OmegaOne) := by
      rw [← Icc_bot]
      exact isCompact_Icc
    exact (hcomp.image OnePoint.continuous_coe).isClosed.isOpen_compl
  have hpW : p ∈ W := by
    refine ⟨?_, trivial⟩
    rintro ⟨α, -, hEq⟩
    exact OnePoint.coe_ne_infty α hEq
  obtain ⟨z, hzW, hzC⟩ := mem_closure_iff.mp hpC W hWo hpW
  obtain ⟨α, rfl⟩ := hCA hzC
  have hαS₀ : α ∈ S₀ := ⟨DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ), hzC, rfl⟩
  exact hzW.1 ⟨α, hβ hαS₀, rfl⟩

section OpenNatHelpers

variable {B : Type*} [TopologicalSpace B]

private theorem openNat_isCompact_upTo (n : ℕ) :
    IsCompact (OpenNatExtension.upTo (B := B) n) := by
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  have hmem : OpenNatExtension.inr n ∈ ⋃ i, U i := hcov (le_refl n)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
  refine ⟨{i}, fun z hz ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  rcases z with b | k
  · exact (hUo i).2.2 ⟨n, hi⟩ b
  · exact (hUo i).2.1 n k hz hi

private theorem openNat_not_semiregularSpace : ¬SemiregularSpace (OpenNatExtension B) := by
  intro h
  obtain ⟨V, hVreg, hVmem, hVsub⟩ := h.isTopologicalBasis.isOpen_iff.mp
    (OpenNatExtension.isOpen_upTo 0) (OpenNatExtension.inr 0) (le_refl 0)
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hcl : closure V = univ := by
    ext z
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff]
    intro W hWo hzW
    rcases z with b | k
    · exact ⟨OpenNatExtension.inl b, hzW, hVo.2.2 ⟨0, hVmem⟩ b⟩
    · exact ⟨OpenNatExtension.inr 0, hWo.2.1 k 0 (Nat.zero_le k) hzW, hVmem⟩
  have hVuniv : V = univ := by rw [← hVreg, hcl, interior_univ]
  have h1 : OpenNatExtension.inr (1 : ℕ) ∈ OpenNatExtension.upTo (B := B) 0 :=
    hVsub (hVuniv.symm ▸ mem_univ _)
  exact Nat.not_succ_le_zero 0 h1

private theorem openNat_not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace (OpenNatExtension B) := by
  intro h
  obtain ⟨V, hVo, hV0, hKcomp⟩ := h.exists_isOpen_isCompact_closure (OpenNatExtension.inr 0)
  have hclV : closure V = univ := by
    ext z
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff]
    intro W hWo hzW
    rcases z with b | k
    · exact ⟨OpenNatExtension.inl b, hzW, hVo.2.2 ⟨0, hV0⟩ b⟩
    · exact ⟨OpenNatExtension.inr 0, hWo.2.1 k 0 (Nat.zero_le k) hzW, hV0⟩
  have hcomp : IsCompact (univ : Set (OpenNatExtension B)) := hclV ▸ hKcomp
  obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover OpenNatExtension.upTo
    OpenNatExtension.isOpen_upTo (fun z _ ↦ by
      rcases z with b | k
      · exact mem_iUnion.mpr ⟨0, trivial⟩
      · exact mem_iUnion.mpr ⟨k, le_refl k⟩)
  let N := F.sup id + 1
  have hmem := hF (mem_univ (OpenNatExtension.inr N))
  simp only [mem_iUnion] at hmem
  obtain ⟨m, hmF, hNm⟩ := hmem
  have hmN : m < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hmF)
  exact Nat.not_le_of_gt hmN hNm

private theorem openNat_coherentSpace [CoherentSpace B] : CoherentSpace (OpenNatExtension B) := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hchar (K : Set (OpenNatExtension B)) (hK : IsCompact K) (hS : IsSaturated K) :
      (∃ n : ℕ, K = OpenNatExtension.upTo n) ∨
        (K ⊆ range OpenNatExtension.inl ∧
          IsCompact (OpenNatExtension.inl ⁻¹' K) ∧
          IsSaturated (OpenNatExtension.inl ⁻¹' K)) := by
    by_cases hhit : ∃ n : ℕ, OpenNatExtension.inr n ∈ K
    · left
      have hbdd : ∃ N : ℕ, ∀ m : ℕ, OpenNatExtension.inr m ∈ K → m ≤ N := by
        obtain ⟨F, hF⟩ := hK.elim_finite_subcover OpenNatExtension.upTo
          OpenNatExtension.isOpen_upTo (fun z _ ↦ by
            rcases z with b | k
            · exact mem_iUnion.mpr ⟨0, trivial⟩
            · exact mem_iUnion.mpr ⟨k, le_refl k⟩)
        refine ⟨F.sup id, fun m hm ↦ ?_⟩
        obtain ⟨k, hk⟩ := mem_iUnion.mp (hF hm)
        obtain ⟨hkF, hmk⟩ := mem_iUnion.mp hk
        exact hmk.trans (Finset.le_sup (f := id) hkF)
      obtain ⟨N, hN⟩ := hbdd
      let S : Set ℕ := {m | OpenNatExtension.inr m ∈ K}
      have hSfin : S.Finite := (finite_le_nat N).subset hN
      have hSne : S.Nonempty := hhit
      let n := hSfin.toFinset.max' (hSfin.toFinset_nonempty.mpr hSne)
      have hnK : OpenNatExtension.inr n ∈ K :=
        (hSfin.mem_toFinset).mp (Finset.max'_mem _ _)
      refine ⟨n, Subset.antisymm ?_ ?_⟩
      · intro z hz
        rcases z with b | k
        · trivial
        · exact Finset.le_max' _ k (hSfin.mem_toFinset.mpr hz)
      · intro z hz
        refine isSaturated_iff_forall_specLE.mp hS _ hnK z ?_
        rw [specLE_iff_forall_isOpen]
        intro U hUo hnU
        rcases z with b | k
        · exact hUo.2.2 ⟨n, hnU⟩ b
        · exact hUo.2.1 n k hz hnU
    · right
      push Not at hhit
      have hsub : K ⊆ range OpenNatExtension.inl := by
        intro z hz
        rcases z with b | k
        · exact ⟨b, rfl⟩
        · exact (hhit k hz).elim
      have hemb : IsOpenEmbedding (OpenNatExtension.inl : B → OpenNatExtension B) :=
        OpenNatExtension.isOpenEmbedding_inl
      have hKcomp : IsCompact (OpenNatExtension.inl ⁻¹' K) := by
        rw [hemb.isInducing.isCompact_iff, image_preimage_eq_iff.mpr hsub]
        exact hK
      have hKsat : IsSaturated (OpenNatExtension.inl ⁻¹' K) := by
        rw [isSaturated_iff_forall_specLE]
        intro b hb c hbc
        refine isSaturated_iff_forall_specLE.mp hS (OpenNatExtension.inl b) hb
          (OpenNatExtension.inl c) ?_
        rw [specLE_iff_forall_isOpen] at hbc ⊢
        intro U hUo hbU
        exact hbc (OpenNatExtension.inl ⁻¹' U) hUo.1 hbU
      exact ⟨hsub, hKcomp, hKsat⟩
  rcases hchar K₁ hK₁ hS₁ with ⟨n₁, rfl⟩ | ⟨hsub₁, hcomp₁, hsat₁⟩
  · rcases hchar K₂ hK₂ hS₂ with ⟨n₂, rfl⟩ | ⟨hsub₂, hcomp₂, _⟩
    · have heq : OpenNatExtension.upTo (B := B) n₁ ∩ OpenNatExtension.upTo n₂ =
          OpenNatExtension.upTo (min n₁ n₂) := by
        ext z
        rcases z with b | k
        · change (True ∧ True) ↔ True; simp only [and_self]
        · change (k ≤ n₁ ∧ k ≤ n₂) ↔ k ≤ min n₁ n₂; simp only [le_min_iff]
      rw [heq]
      exact openNat_isCompact_upTo (min n₁ n₂)
    · have heq : OpenNatExtension.upTo (B := B) n₁ ∩ K₂ = K₂ :=
        inter_eq_right.mpr fun z hz ↦ by
          obtain ⟨b, rfl⟩ := hsub₂ hz
          trivial
      rw [heq]
      exact hK₂
  · rcases hchar K₂ hK₂ hS₂ with ⟨n₂, rfl⟩ | ⟨hsub₂, hcomp₂, hsat₂⟩
    · have heq : K₁ ∩ OpenNatExtension.upTo (B := B) n₂ = K₁ :=
        inter_eq_left.mpr fun z hz ↦ by
          obtain ⟨b, rfl⟩ := hsub₁ hz
          trivial
      rw [heq]
      exact hK₁
    · have hci : IsCompact (OpenNatExtension.inl ⁻¹' K₁ ∩ OpenNatExtension.inl ⁻¹' K₂) :=
        CoherentSpace.isCompact_inter _ _ hcomp₁ hsat₁ hcomp₂ hsat₂
      have heq :
          OpenNatExtension.inl '' (OpenNatExtension.inl ⁻¹' K₁ ∩ OpenNatExtension.inl ⁻¹' K₂) =
            K₁ ∩ K₂ := by
        rw [← preimage_inter, image_preimage_eq_iff]
        exact inter_subset_left.trans hsub₁
      rw [← heq]
      exact hci.image OpenNatExtension.continuous_inl

private theorem openNat_locallyCompactSpace [LocallyCompactSpace B] :
    LocallyCompactSpace (OpenNatExtension B) := by
  refine ⟨fun z U hU ↦ ?_⟩
  rcases z with b | k
  · have hUb : OpenNatExtension.inl ⁻¹' U ∈ 𝓝 b :=
      OpenNatExtension.continuous_inl.continuousAt.preimage_mem_nhds hU
    obtain ⟨K, hKmem, hKsub, hKcomp⟩ :=
      LocallyCompactSpace.local_compact_nhds b (OpenNatExtension.inl ⁻¹' U) hUb
    refine ⟨OpenNatExtension.inl '' K, ?_, image_subset_iff.mpr hKsub,
      hKcomp.image OpenNatExtension.continuous_inl⟩
    change OpenNatExtension.inl '' K ∈ 𝓝 (OpenNatExtension.inl b)
    rw [← OpenNatExtension.isOpenEmbedding_inl.map_nhds_eq b]
    exact image_mem_map hKmem
  · obtain ⟨V, hVU, hVo, hkV⟩ := mem_nhds_iff.mp hU
    refine ⟨OpenNatExtension.upTo k, (OpenNatExtension.isOpen_upTo k).mem_nhds (le_refl k),
      fun w hw ↦ hVU ?_, openNat_isCompact_upTo k⟩
    rcases w with b | m
    · exact hVo.2.2 ⟨k, hkV⟩ b
    · exact hVo.2.1 k m hw hkV

private theorem openNat_not_locallyCompactSpace (hB : ¬LocallyCompactSpace B) :
    ¬LocallyCompactSpace (OpenNatExtension B) := fun _ ↦
  hB OpenNatExtension.isOpenEmbedding_inl.locallyCompactSpace

private theorem openNat_secondCountableTopology [SecondCountableTopology B] :
    SecondCountableTopology (OpenNatExtension B) := by
  obtain ⟨ℬ, hℬc, -, hℬb⟩ := exists_countable_basis B
  let 𝒞 : Set (Set (OpenNatExtension B)) :=
    ((fun U ↦ OpenNatExtension.inl '' U) '' ℬ) ∪ range OpenNatExtension.upTo
  refine IsTopologicalBasis.secondCountableTopology (b := 𝒞) ?_
    ((hℬc.image _).union (countable_range _))
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨U, hU, rfl⟩ | ⟨n, rfl⟩)
    · exact OpenNatExtension.isOpenEmbedding_inl.isOpenMap U (hℬb.isOpen hU)
    · exact OpenNatExtension.isOpen_upTo n
  · intro z U hzU hUo
    rcases z with b | k
    · obtain ⟨V, hVℬ, hbV, hVU⟩ := hℬb.isOpen_iff.mp hUo.1 b hzU
      exact ⟨OpenNatExtension.inl '' V, Or.inl ⟨V, hVℬ, rfl⟩, ⟨b, hbV, rfl⟩,
        image_subset_iff.mpr hVU⟩
    · refine ⟨OpenNatExtension.upTo k, Or.inr ⟨k, rfl⟩, le_refl k, fun w hw ↦ ?_⟩
      rcases w with b | m
      · exact hUo.2.2 ⟨k, hzU⟩ b
      · exact hUo.2.1 k m hw hzU

private theorem openNat_not_hasCountableDispersionSet
    (hB : ¬HasCountableDispersionSet B) :
    ¬HasCountableDispersionSet (OpenNatExtension B) := by
  intro ⟨S, hSc, htd⟩
  apply hB
  refine ⟨OpenNatExtension.inl ⁻¹' S,
    hSc.preimage OpenNatExtension.inl_injective, fun t ht hpre ↦ ?_⟩
  have himg : (OpenNatExtension.inl '' t).Subsingleton :=
    htd (OpenNatExtension.inl '' t) (by rintro _ ⟨b, hb, rfl⟩; exact ht hb)
      (hpre.image _ OpenNatExtension.continuous_inl.continuousOn)
  intro x hx y hy
  exact OpenNatExtension.inl_injective (himg (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

private theorem isNowhereDense_of_closed_interior_empty {X : Type*} [TopologicalSpace X]
    {F : Set X} (hF : IsClosed F) (hint : interior F = ∅) : IsNowhereDense F := by
  rw [IsNowhereDense, hF.closure_eq, hint]

private theorem not_isMeagre_univ_of_isOpenEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsOpenEmbedding f)
    (hX : ¬IsMeagre (univ : Set X)) : ¬IsMeagre (univ : Set Y) := by
  intro hY
  apply hX
  rw [isMeagre_iff_countable_union_isNowhereDense] at hY ⊢
  obtain ⟨S, hSnwd, hScnt, hScov⟩ := hY
  refine ⟨(fun F ↦ f ⁻¹' F) '' S, ?_, hScnt.image _, ?_⟩
  · rintro _ ⟨F, hFS, rfl⟩
    rw [IsNowhereDense]
    apply eq_empty_of_forall_notMem
    intro x hx
    have hsub : f '' interior (closure (f ⁻¹' F)) ⊆ closure F := by
      rintro _ ⟨y, hy, rfl⟩
      exact hf.continuous.closure_preimage_subset F (interior_subset hy)
    have hopen : IsOpen (f '' interior (closure (f ⁻¹' F))) :=
      hf.isOpenMap _ isOpen_interior
    have hmem : f x ∈ interior (closure F) := interior_maximal hsub hopen ⟨x, hx, rfl⟩
    rw [hSnwd F hFS] at hmem
    exact hmem
  · intro x _
    obtain ⟨F, hFS, hfxF⟩ := mem_sUnion.mp (hScov (mem_univ (f x)))
    exact mem_sUnion.mpr ⟨f ⁻¹' F, ⟨F, hFS, rfl⟩, hfxF⟩

private theorem openNat_secondCategory (hB : ¬IsMeagre (univ : Set B)) :
    ¬IsMeagre (univ : Set (OpenNatExtension B)) :=
  not_isMeagre_univ_of_isOpenEmbedding OpenNatExtension.isOpenEmbedding_inl hB

private theorem openNat_not_secondCategory [Nonempty B] (hB : IsMeagre (univ : Set B)) :
    ¬¬IsMeagre (univ : Set (OpenNatExtension B)) := by
  rw [not_not]
  have hcompl : (range (OpenNatExtension.inr : ℕ → OpenNatExtension B))ᶜ =
      range OpenNatExtension.inl := by
    ext z
    rcases z with b | k
    · exact ⟨fun _ ↦ ⟨b, rfl⟩, fun _ ⟨m, hm⟩ ↦ OpenNatExtension.inl_ne_inr b m hm.symm⟩
    · exact ⟨fun h ↦ (h ⟨k, rfl⟩).elim, fun ⟨b, hb⟩ ↦ (OpenNatExtension.inl_ne_inr b k hb).elim⟩
  have hinr_closed : IsClosed (range (OpenNatExtension.inr : ℕ → OpenNatExtension B)) := by
    rw [← isOpen_compl_iff, hcompl]
    exact OpenNatExtension.isOpenEmbedding_inl.isOpen_range
  have hinr_nwd : IsNowhereDense (range (OpenNatExtension.inr : ℕ → OpenNatExtension B)) := by
    refine isNowhereDense_of_closed_interior_empty hinr_closed ?_
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨b⟩ := ‹Nonempty B›
    obtain ⟨k, hk⟩ := interior_subset hz
    have hb : OpenNatExtension.inl b ∈
        interior (range (OpenNatExtension.inr : ℕ → OpenNatExtension B)) :=
      (OpenNatExtension.isOpen_iff.mp isOpen_interior).2.2 ⟨k, hk ▸ hz⟩ b
    obtain ⟨m, hm⟩ := interior_subset hb
    exact OpenNatExtension.inl_ne_inr b m hm.symm
  have hinl_meagre : IsMeagre (range (OpenNatExtension.inl : B → OpenNatExtension B)) := by
    rw [← image_univ]
    exact OpenNatExtension.isOpenEmbedding_inl.isInducing.isMeagre_image hB
  have hunion : (univ : Set (OpenNatExtension B)) =
      range OpenNatExtension.inl ∪ range OpenNatExtension.inr := by
    rw [← hcompl, compl_union_self]
  rw [hunion]
  exact hinl_meagre.union hinr_nwd.isMeagre

end OpenNatHelpers

section IndiscreteProdHelpers

variable {X : Type*} [TopologicalSpace X]

private theorem isOpen_prod_indiscrete_iff (U : Set (X × WithTopology Bool ⊤)) :
    IsOpen U ↔ ∃ V : Set X, IsOpen V ∧ U = Prod.fst ⁻¹' V := by
  constructor
  · intro hU
    refine ⟨Prod.fst '' U, ?_, ?_⟩
    · rw [isOpen_iff_mem_nhds]
      rintro _ ⟨⟨x, y⟩, hxy, rfl⟩
      obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hU x y hxy
      exact Filter.mem_of_superset (hu.mem_nhds hxu) fun x' hx' ↦ ⟨(x', y), huv ⟨hx', hyv⟩, rfl⟩
    · ext ⟨x, y⟩
      constructor
      · intro hxy
        exact ⟨(x, y), hxy, rfl⟩
      · rintro ⟨⟨x', y'⟩, hmem, hx'⟩
        change x' = x at hx'
        subst hx'
        obtain ⟨u, v, _, hv, hxu, hy'v, huv⟩ := isOpen_prod_iff.1 hU x' y' hmem
        rcases (IndiscretePair.isOpen_iff v).1 hv with rfl | rfl
        · exact False.elim hy'v
        · exact huv ⟨hxu, trivial⟩
  · rintro ⟨V, hV, rfl⟩
    exact hV.preimage continuous_fst

private theorem coherentSpace_prod_indiscrete [T2Space X] :
    CoherentSpace (X × WithTopology Bool ⊤) := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hsat (K : Set (X × WithTopology Bool ⊤)) (hS : IsSaturated K) :
      K = Prod.fst ⁻¹' (Prod.fst '' K) := by
    ext ⟨x, y⟩
    constructor
    · intro hxy; exact ⟨(x, y), hxy, rfl⟩
    · rintro ⟨⟨x', y'⟩, hmem, hx'⟩
      change x' = x at hx'
      subst hx'
      refine isSaturated_iff_forall_specLE.mp hS (x', y') hmem (x', y) ?_
      rw [specLE_iff_forall_isOpen]
      intro U hUo hUmem
      obtain ⟨V, _, rfl⟩ := (isOpen_prod_indiscrete_iff U).mp hUo
      exact hUmem
  have h1 : IsCompact (Prod.fst '' K₁) := hK₁.image continuous_fst
  have h2 : IsCompact (Prod.fst '' K₂) := hK₂.image continuous_fst
  have hinter : K₁ ∩ K₂ =
      (Prod.fst '' K₁ ∩ Prod.fst '' K₂) ×ˢ (univ : Set (WithTopology Bool ⊤)) := by
    rw [hsat K₁ hS₁, hsat K₂ hS₂]
    ext ⟨x, y⟩
    simp only [mem_inter_iff, mem_preimage, mem_image, Prod.exists, exists_and_right,
        exists_eq_right, mem_prod, exists_const, mem_univ, and_true]
  rw [hinter]
  have hcomp_ind : IsCompact (univ : Set (WithTopology Bool ⊤)) := isCompact_univ
  exact (h1.inter h2).prod hcomp_ind

private theorem locallyCompactSpace_indiscrete : LocallyCompactSpace (WithTopology Bool ⊤) := by
  refine ⟨fun b U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hbV⟩ := mem_nhds_iff.mp hU
  rcases (IndiscretePair.isOpen_iff V).1 hVo with rfl | rfl
  · exact hbV.elim
  · exact ⟨univ, univ_mem, hVU, isCompact_univ⟩

private theorem not_locallyCompactSpace_prod_indiscrete
    (hX : ¬LocallyCompactSpace X) : ¬LocallyCompactSpace (X × WithTopology Bool ⊤) := by
  intro h
  apply hX
  refine ⟨fun x U hU ↦ ?_⟩
  obtain ⟨b₀⟩ := (inferInstance : Nonempty (WithTopology Bool ⊤))
  have hU' : Prod.fst ⁻¹' U ∈ 𝓝 (x, b₀) :=
    continuous_fst.continuousAt.preimage_mem_nhds hU
  obtain ⟨K, hKmem, hKsub, hKcomp⟩ :=
    h.local_compact_nhds (x, b₀) _ hU'
  refine ⟨Prod.fst '' K, ?_, image_subset_iff.mpr hKsub, hKcomp.image continuous_fst⟩
  obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.mp hKmem
  obtain ⟨V, hVo, rfl⟩ := (isOpen_prod_indiscrete_iff W).mp hWo
  exact mem_of_superset (hVo.mem_nhds hxW) fun y hy ↦ ⟨(y, b₀), hWK hy, rfl⟩

private theorem closure_prod_indiscrete (F : Set (X × WithTopology Bool ⊤)) :
    closure F = Prod.fst ⁻¹' closure (Prod.fst '' F) := by
  ext ⟨x, y⟩
  simp only [mem_closure_iff, mem_preimage]
  constructor
  · intro h U hUo hxU
    obtain ⟨⟨x', y'⟩, hx'U, hx'F⟩ := h (Prod.fst ⁻¹' U) (hUo.preimage continuous_fst) hxU
    exact ⟨x', hx'U, ⟨(x', y'), hx'F, rfl⟩⟩
  · intro h W hWo hxW
    obtain ⟨V, hVo, rfl⟩ := (isOpen_prod_indiscrete_iff W).mp hWo
    obtain ⟨x', hx'V, ⟨⟨x'', y''⟩, hmem, heq⟩⟩ := h V hVo hxW
    change x'' = x' at heq
    subst heq
    exact ⟨(x'', y''), hx'V, hmem⟩

private theorem isNowhereDense_prod_indiscrete_iff (F : Set (X × WithTopology Bool ⊤)) :
    IsNowhereDense F ↔ IsNowhereDense (Prod.fst '' F) := by
  rw [IsNowhereDense, IsNowhereDense, closure_prod_indiscrete]
  constructor
  · intro h
    apply eq_empty_of_forall_notMem
    intro x hx
    have hopen : IsOpen (Prod.fst ⁻¹' interior (closure (Prod.fst '' F)) :
        Set (X × WithTopology Bool ⊤)) := isOpen_interior.preimage continuous_fst
    have hsub : (Prod.fst ⁻¹' interior (closure (Prod.fst '' F)) :
        Set (X × WithTopology Bool ⊤)) ⊆ Prod.fst ⁻¹' closure (Prod.fst '' F) :=
      preimage_mono interior_subset
    obtain ⟨b₀⟩ := (inferInstance : Nonempty (WithTopology Bool ⊤))
    let S : Set (X × WithTopology Bool ⊤) := Prod.fst ⁻¹' closure (Prod.fst '' F)
    have hmem : (x, b₀) ∈ interior S := interior_maximal hsub hopen hx
    change interior S = ∅ at h
    rw [h] at hmem
    exact hmem
  · intro h
    apply eq_empty_of_forall_notMem
    rintro ⟨x, y⟩ hx
    let S : Set (X × WithTopology Bool ⊤) := Prod.fst ⁻¹' closure (Prod.fst '' F)
    obtain ⟨V, hVo, hVeq⟩ := (isOpen_prod_indiscrete_iff (interior S)).mp isOpen_interior
    have hxV : x ∈ V := by
      have : (x, y) ∈ Prod.fst ⁻¹' V := hVeq ▸ hx
      exact this
    have hVsub : V ⊆ closure (Prod.fst '' F) := fun z hz ↦ by
      have hmem : (z, y) ∈ interior S := hVeq.symm ▸ hz
      exact interior_subset (s := S) hmem
    have : x ∈ interior (closure (Prod.fst '' F)) := interior_maximal hVsub hVo hxV
    rw [h] at this
    exact this

private theorem isMeagre_univ_prod_indiscrete_iff :
    IsMeagre (univ : Set (X × WithTopology Bool ⊤)) ↔ IsMeagre (univ : Set X) := by
  rw [isMeagre_iff_countable_union_isNowhereDense, isMeagre_iff_countable_union_isNowhereDense]
  constructor
  · rintro ⟨S, hSnwd, hScnt, hScov⟩
    refine ⟨(fun F ↦ Prod.fst '' F) '' S, ?_, hScnt.image _, ?_⟩
    · rintro _ ⟨F, hFS, rfl⟩
      exact (isNowhereDense_prod_indiscrete_iff F).mp (hSnwd F hFS)
    · intro x _
      obtain ⟨b₀⟩ := (inferInstance : Nonempty (WithTopology Bool ⊤))
      obtain ⟨F, hFS, hmem⟩ := mem_sUnion.mp (hScov (mem_univ (x, b₀)))
      exact mem_sUnion.mpr ⟨Prod.fst '' F, ⟨F, hFS, rfl⟩, ⟨(x, b₀), hmem, rfl⟩⟩
  · rintro ⟨S, hSnwd, hScnt, hScov⟩
    refine ⟨(fun A ↦ Prod.fst ⁻¹' A) '' S, ?_, hScnt.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      rw [isNowhereDense_prod_indiscrete_iff]
      have hsub : Prod.fst '' (Prod.fst ⁻¹' A : Set (X × WithTopology Bool ⊤)) ⊆ A :=
        image_preimage_subset _ _
      exact (hSnwd A hAS).mono hsub
    · rintro ⟨x, y⟩ _
      obtain ⟨A, hAS, hxA⟩ := mem_sUnion.mp (hScov (mem_univ x))
      exact mem_sUnion.mpr ⟨Prod.fst ⁻¹' A, ⟨A, hAS, rfl⟩, hxA⟩

private theorem not_hasCountableDispersionSet_prod_indiscrete (hX : ¬Countable X) :
    ¬HasCountableDispersionSet (X × WithTopology Bool ⊤) := by
  rintro ⟨S, hScnt, htd⟩
  apply hX
  have hsub : (univ : Set X) ⊆ Prod.fst '' S := by
    intro x _
    by_contra hx
    let P : Set (X × WithTopology Bool ⊤) := {p | p.1 = x}
    have hPsub : P ⊆ Sᶜ := by
      rintro ⟨a, b⟩ hab hmem
      exact hx ⟨(a, b), hmem, hab⟩
    have hPconn : IsPreconnected P := by
      rintro U V hUo hVo hPcov ⟨p₁, hp₁P, hp₁U⟩ ⟨p₂, hp₂P, hp₂V⟩
      obtain ⟨U₀, _, rfl⟩ := (isOpen_prod_indiscrete_iff U).mp hUo
      obtain ⟨V₀, _, rfl⟩ := (isOpen_prod_indiscrete_iff V).mp hVo
      have hxU : x ∈ U₀ := by change p₁.1 ∈ U₀ at hp₁U; rwa [hp₁P] at hp₁U
      have hxV : x ∈ V₀ := by change p₂.1 ∈ V₀ at hp₂V; rwa [hp₂P] at hp₂V
      obtain ⟨b₀⟩ := (inferInstance : Nonempty (WithTopology Bool ⊤))
      exact ⟨(x, b₀), rfl, hxU, hxV⟩
    have hsubsing := htd P hPsub hPconn
    obtain ⟨b₀, b₁, hne⟩ := exists_pair_ne (WithTopology Bool ⊤)
    have heq : (x, b₀) = (x, b₁) := hsubsing rfl rfl
    exact hne (congrArg Prod.snd heq)
  exact countable_univ_iff.mp ((hScnt.image Prod.fst).mono hsub)

end IndiscreteProdHelpers

/-! ## 1. `OpenNatBernsteinIndiscrete` -/

namespace OpenNatBernsteinIndiscrete

private abbrev Base := BernsteinPlane.carrier × WithTopology Bool ⊤

private instance : Nonempty BernsteinPlane.carrier :=
  BernsteinPlane.isConnected_carrier.nonempty.to_subtype

private instance : Nonempty Base := inferInstance

/-- `OpenNatBernsteinIndiscrete` is second countable. -/
theorem secondCountableTopology :
    SecondCountableTopology TopologyByExample.OpenNatBernsteinIndiscrete :=
  openNat_secondCountableTopology

/-- `OpenNatBernsteinIndiscrete` is not semiregular. -/
theorem not_semiregularSpace :
    ¬SemiregularSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
  openNat_not_semiregularSpace

/-- `OpenNatBernsteinIndiscrete` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
  openNat_not_locallyRelativelyCompactSpace

/-- `OpenNatBernsteinIndiscrete` is coherent. -/
theorem coherentSpace : CoherentSpace TopologyByExample.OpenNatBernsteinIndiscrete := by
  let _ : CoherentSpace Base := coherentSpace_prod_indiscrete
  exact openNat_coherentSpace

/-- `OpenNatBernsteinIndiscrete` is not locally compact. -/
theorem not_locallyCompactSpace :
    ¬LocallyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete := by
  refine openNat_not_locallyCompactSpace ?_
  refine not_locallyCompactSpace_prod_indiscrete fun hlc ↦ ?_
  have : BaireSpace BernsteinPlane.carrier := BaireSpace.of_t2Space_locallyCompactSpace
  exact BernsteinPlane.not_secondCategory not_isMeagre_univ_of_baireSpace

/-- `OpenNatBernsteinIndiscrete` is meagre (not second category). -/
theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.OpenNatBernsteinIndiscrete) := by
  have hm : IsMeagre (univ : Set BernsteinPlane.carrier) :=
    not_not.mp BernsteinPlane.not_secondCategory
  exact openNat_not_secondCategory (isMeagre_univ_prod_indiscrete_iff.mpr hm)

/-- `OpenNatBernsteinIndiscrete` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.OpenNatBernsteinIndiscrete := by
  refine openNat_not_hasCountableDispersionSet ?_
  refine not_hasCountableDispersionSet_prod_indiscrete fun hcnt ↦ ?_
  have hle : #BernsteinPlane.carrier ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [BernsteinPlane.cardinal_carrier] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

end OpenNatBernsteinIndiscrete

/-! ## 2. `OpenNatCantorIndiscrete` -/

namespace OpenNatCantorIndiscrete

private abbrev Base := (ℕ → Bool) × WithTopology Bool ⊤

/-- `OpenNatCantorIndiscrete` is second countable. -/
theorem secondCountableTopology :
    SecondCountableTopology TopologyByExample.OpenNatCantorIndiscrete :=
  openNat_secondCountableTopology

/-- `OpenNatCantorIndiscrete` is not semiregular. -/
theorem not_semiregularSpace :
    ¬SemiregularSpace TopologyByExample.OpenNatCantorIndiscrete :=
  openNat_not_semiregularSpace

/-- `OpenNatCantorIndiscrete` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace TopologyByExample.OpenNatCantorIndiscrete :=
  openNat_not_locallyRelativelyCompactSpace

/-- `OpenNatCantorIndiscrete` is coherent. -/
theorem coherentSpace : CoherentSpace TopologyByExample.OpenNatCantorIndiscrete := by
  let _ : CoherentSpace Base := coherentSpace_prod_indiscrete
  exact openNat_coherentSpace

/-- `OpenNatCantorIndiscrete` is locally compact. -/
theorem locallyCompactSpace :
    LocallyCompactSpace TopologyByExample.OpenNatCantorIndiscrete := by
  let _ : LocallyCompactSpace (WithTopology Bool ⊤) := locallyCompactSpace_indiscrete
  exact openNat_locallyCompactSpace

/-- `OpenNatCantorIndiscrete` is of second category. -/
theorem secondCategory :
    ¬IsMeagre (univ : Set TopologyByExample.OpenNatCantorIndiscrete) := by
  refine openNat_secondCategory ?_
  rw [isMeagre_univ_prod_indiscrete_iff]
  have : BaireSpace (ℕ → Bool) := BaireSpace.of_t2Space_locallyCompactSpace
  exact not_isMeagre_univ_of_baireSpace

/-- `OpenNatCantorIndiscrete` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.OpenNatCantorIndiscrete := by
  refine openNat_not_hasCountableDispersionSet ?_
  refine not_hasCountableDispersionSet_prod_indiscrete fun hcnt ↦ ?_
  have hle : #(ℕ → Bool) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have hcard : #(ℕ → Bool) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
    simp only [Cardinal.lift_uzero, Cardinal.two_power_aleph0]
  rw [hcard] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

end OpenNatCantorIndiscrete

/-! ## Shared helpers for `KnasterDowkerBouquet` -/

section KnasterBouquetHelpers

open KnasterDowkerBouquet (K KInner kApex kBase apex base petal apexBall baseNbhd
  isOpenEmbedding_petal isClosedEmbedding_base witnessInner)

private theorem cardinal_kInner : #KInner = 𝔠 := by
  apply le_antisymm
  · calc #KInner ≤ #K := Cardinal.mk_subtype_le _
      _ ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Subtype.val_injective
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  · -- Inject `cantorSet` into `KInner` by taking height `1/4` on endpoints and `√2/4` elsewhere.
    have hcantor : #cantorSet = 𝔠 := by
      have he : (ℕ → Bool) ≃ cantorSet :=
        cantorSetHomeomorphNatToBool.symm.toEquiv
      rw [← Cardinal.mk_congr he, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simp only [Cardinal.lift_uzero, Cardinal.two_power_aleph0]
    rw [← hcantor]
    have hsq1 : (1 : ℝ) < Real.sqrt 2 := by rw [Real.lt_sqrt zero_le_one]; norm_num
    have hsq2 : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    let f : cantorSet → KInner := fun c ↦ by
      classical
      let y : ℝ := if c.val ∈ KnasterKuratowski.endpoints then 1 / 4 else Real.sqrt 2 / 4
      have hy : y ∈ Ico (0 : ℝ) (1 / 2) := by
        dsimp only [y]; split_ifs <;> constructor <;> linarith
      have hrat : c.val ∈ KnasterKuratowski.endpoints ↔ ∃ q : ℚ, (q : ℝ) = y := by
        dsimp only [y]
        split_ifs with hc
        · exact iff_of_true hc ⟨1 / 4, by norm_num⟩
        · refine iff_of_false hc ?_
          rintro ⟨q, hq⟩
          exact irrational_sqrt_two ⟨4 * q, by push_cast; linarith⟩
      let p : KnasterKuratowski.params := ⟨(c.val, y), c.property, hy, hrat⟩
      refine ⟨KnasterKuratowski.toFan p, ?_, ?_⟩
      · have h : KnasterKuratowski.toFan p ∈ range KnasterKuratowski.toFan := ⟨p, rfl⟩
        rw [KnasterKuratowski.range_toFan] at h
        exact h
      · intro h
        have heq := KnasterKuratowski.isEmbedding_toFan.injective h
        have h2 := congrArg (fun u : KnasterKuratowski.params ↦ u.val.2) heq
        dsimp only [p, y, KnasterKuratowski.baseParam] at h2
        split_ifs at h2 <;> linarith
    refine Cardinal.mk_le_of_injective (f := f) fun a b hab ↦ ?_
    have hval := congrArg Subtype.val hab
    have hp := KnasterKuratowski.isEmbedding_toFan.injective hval
    exact Subtype.ext (congrArg (fun u : KnasterKuratowski.params ↦ u.val.1) hp)

private theorem knasterBouquet_cardinal_eq_continuum {D : Type}
    [Nonempty D] (hD : #D ≤ 𝔠) :
    #(KnasterDowkerBouquet D) = 𝔠 := by
  let e : KnasterDowkerBouquet D ≃ Unit ⊕ D ⊕ (D × KInner) :=
    { toFun := fun
        | .apex => Sum.inl ()
        | .base d => Sum.inr (Sum.inl d)
        | .petal d z => Sum.inr (Sum.inr (d, z))
      invFun := fun
        | Sum.inl () => .apex
        | Sum.inr (Sum.inl d) => .base d
        | Sum.inr (Sum.inr (d, z)) => .petal d z
      left_inv := fun
        | .apex => rfl
        | .base _ => rfl
        | .petal _ _ => rfl
      right_inv := fun
        | Sum.inl () => rfl
        | Sum.inr (Sum.inl _) => rfl
        | Sum.inr (Sum.inr (_, _)) => rfl }
  apply le_antisymm
  · rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_sum, Cardinal.mk_prod, cardinal_kInner]
    simp only [Cardinal.lift_uzero, Cardinal.mk_fintype, Fintype.card_unit, Nat.cast_one]
    have h1 : (1 : Cardinal.{0}) ≤ 𝔠 := Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
    calc 1 + (#D + #D * 𝔠)
        ≤ 𝔠 + (𝔠 + 𝔠 * 𝔠) := add_le_add h1 (add_le_add hD (mul_le_mul' hD le_rfl))
      _ = 𝔠 := by
          rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl]
  · obtain ⟨d₀⟩ := ‹Nonempty D›
    rw [← cardinal_kInner]
    exact Cardinal.mk_le_of_injective (f := petal d₀) (fun _ _ h ↦ by cases h; rfl)

private theorem knasterBouquet_not_ccc {D : Type} [TopologicalSpace D] (hD : ¬Countable D) :
    ¬∀ S : Set (Set (KnasterDowkerBouquet D)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let U : D → Set (KnasterDowkerBouquet D) := fun d ↦ range (petal d)
  have hU_inj : Function.Injective U := by
    intro a b heq
    have hmem : petal a witnessInner ∈ U b := heq ▸ mem_range_self witnessInner
    obtain ⟨z, hz⟩ := hmem
    cases hz
    rfl
  have hSc : (range U).Countable := by
    apply hccc (range U)
    · rintro _ ⟨d, rfl⟩
      exact ⟨(isOpenEmbedding_petal d).isOpen_range, ⟨_, mem_range_self witnessInner⟩⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq, Set.disjoint_left]
      rintro _ ⟨z₁, rfl⟩ ⟨z₂, hz₂⟩
      cases hz₂
      exact hne rfl
  exact hD (countable_univ_iff.mp (by
    have hpre := hSc.preimage hU_inj
    rwa [preimage_range] at hpre))

private theorem knasterBouquet_secondCategory {D : Type} [TopologicalSpace D] [Nonempty D] :
    ¬IsMeagre (univ : Set (KnasterDowkerBouquet D)) := by
  obtain ⟨d₀⟩ := ‹Nonempty D›
  refine not_isMeagre_univ_of_isOpenEmbedding (isOpenEmbedding_petal d₀) ?_
  have hK : BaireSpace K := KnasterKuratowskiFan.baireSpace
  have hopen : IsOpen ({z : K | z ≠ kApex ∧ z ≠ kBase} : Set K) := by
    have heq : {z : K | z ≠ kApex ∧ z ≠ kBase} = ({kApex, kBase} : Set K)ᶜ := by
      ext z; simp only [ne_eq, mem_ofPred_eq, mem_compl_iff, mem_insert_iff, mem_singleton_iff,
          not_or]
    rw [heq]
    exact ((isClosed_singleton (x := kApex)).union (isClosed_singleton (x := kBase))).isOpen_compl
  have : BaireSpace KInner := hopen.baireSpace
  have : Nonempty KInner := ⟨witnessInner⟩
  exact not_isMeagre_univ_of_baireSpace

private theorem knasterBouquet_not_sequentiallyDiscreteSpace {D : Type} [TopologicalSpace D]
    [Nonempty D] : ¬SequentiallyDiscreteSpace (KnasterDowkerBouquet D) := by
  intro hsd
  obtain ⟨d₀⟩ := ‹Nonempty D›
  let param (n : ℕ) : KnasterKuratowski.params :=
    ⟨(KnasterKuratowski.someEndpoint, (1 / 2 - 1 / ((n : ℝ) + 4))),
      KnasterKuratowski.someEndpoint_mem.1,
      ⟨by
        have h4 : (1 : ℝ) / ((n : ℝ) + 4) ≤ 1 / 4 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith)
        linarith,
       by
        have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
        linarith⟩,
      iff_of_true KnasterKuratowski.someEndpoint_mem
        ⟨(1 : ℚ) / 2 - 1 / ((n : ℚ) + 4), by push_cast; ring⟩⟩
  let z (n : ℕ) : KInner :=
    ⟨KnasterKuratowski.toFan (param n), by
      refine ⟨?_, ?_⟩
      · have h : KnasterKuratowski.toFan (param n) ∈ range KnasterKuratowski.toFan := ⟨param n, rfl⟩
        rw [KnasterKuratowski.range_toFan] at h
        exact h
      · intro h
        have heq := KnasterKuratowski.isEmbedding_toFan.injective h
        have h2 := congrArg (fun p : KnasterKuratowski.params ↦ p.val.2) heq
        dsimp only [param, KnasterKuratowski.baseParam] at h2
        have h4 : (1 : ℝ) / ((n : ℝ) + 4) ≤ 1 / 4 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith)
        linarith⟩
  have htend : Tendsto (fun n ↦ petal d₀ (z n)) atTop (𝓝 (apex : KnasterDowkerBouquet D)) := by
    rw [tendsto_nhds]
    intro U hUo haU
    obtain ⟨r, hr, hball⟩ := (KnasterDowkerBouquet.isOpen_iff.mp hUo).1 haU
    have hinv : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 4)) atTop (𝓝 0) := by
      have h1 : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 4)) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      exact (tendsto_inv_atTop_zero.comp h1).congr fun n ↦ (one_div _).symm
    have hdist : Tendsto (fun n ↦ dist (z n).val kApex) atTop (𝓝 0) := by
      have hsub : Tendsto (fun n ↦ (z n).val.val) atTop (𝓝 kApex.val) := by
        have hy : Tendsto (fun n : ℕ ↦ (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)) atTop (𝓝 (1 / 2)) := by
          simpa only [one_div, sub_zero] using tendsto_const_nhds.sub hinv
        have hx : Tendsto (fun n : ℕ ↦
            (1 - 2 * ((1 / 2 : ℝ) - 1 / ((n : ℝ) + 4))) * KnasterKuratowski.someEndpoint +
            2 * ((1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)) * (1 / 2)) atTop (𝓝 (1 / 2)) := by
          have h1 : Tendsto (fun n : ℕ ↦
              (1 - 2 * ((1 / 2 : ℝ) - 1 / ((n : ℝ) + 4))) * KnasterKuratowski.someEndpoint)
              atTop (𝓝 ((1 - 2 * (1 / 2 : ℝ)) * KnasterKuratowski.someEndpoint)) :=
            (tendsto_const_nhds.sub (tendsto_const_nhds.mul hy)).mul tendsto_const_nhds
          have h2 : Tendsto (fun n : ℕ ↦
              2 * ((1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)) * (1 / 2))
              atTop (𝓝 (2 * (1 / 2 : ℝ) * (1 / 2))) :=
            (tendsto_const_nhds.mul hy).mul tendsto_const_nhds
          have h := h1.add h2
          convert h using 2
          ring
        have hpair : Tendsto (fun n : ℕ ↦ (z n).val.val) atTop (𝓝 ((1 / 2 : ℝ), (1 / 2 : ℝ))) := by
          refine (hx.prodMk_nhds hy).congr fun n ↦ ?_
          dsimp only [z, param, KnasterKuratowski.toFan, KnasterKuratowski.legPoint]
          ext <;> ring
        exact hpair
      have hdist' : Tendsto (fun n ↦ dist (z n).val.val kApex.val) atTop
          (𝓝 (dist kApex.val kApex.val)) := hsub.dist tendsto_const_nhds
      simpa only [ne_eq, Subtype.dist_eq, dist_self] using hdist'
    filter_upwards [hdist.eventually (gt_mem_nhds hr)] with n hn
    exact hball d₀ (z n) hn
  have hev := hsd.eventually_eq_of_tendsto _ _ htend
  obtain ⟨n, hn⟩ := hev.exists
  cases hn

private theorem knasterBouquet_not_pseudocompactSpace {D : Type} [TopologicalSpace D]
    [Nonempty D] : ¬PseudocompactSpace (KnasterDowkerBouquet D) := by
  intro hpc
  obtain ⟨d₀⟩ := ‹Nonempty D›
  let y₀ : ℝ := Real.sqrt 2 / 4
  let p₀ : ℝ × ℝ :=
    ((1 - 2 * y₀) * KnasterKuratowski.someEndpoint + 2 * y₀ * (1 / 2), y₀)
  have hp₀_ne : ∀ z : KInner, z.val.val ≠ p₀ := by
    intro z hz
    have hw_range : z.val ∈ range KnasterKuratowski.toFan := by
      rw [KnasterKuratowski.range_toFan]
      exact z.property.1
    obtain ⟨p, hp⟩ := hw_range
    have hp2 : p.val.2 = y₀ := by
      have := congrArg Prod.snd ((congrArg Subtype.val hp).trans hz)
      simpa only [KnasterKuratowski.toFan, KnasterKuratowski.legPoint_snd] using this
    have hp1 : p.val.1 = KnasterKuratowski.someEndpoint := by
      have := congrArg Prod.fst ((congrArg Subtype.val hp).trans hz)
      have hsq2 : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
      dsimp only [KnasterKuratowski.toFan, KnasterKuratowski.legPoint, p₀, y₀] at this hp2
      rw [hp2] at this
      nlinarith
    have hrat : ∃ r : ℚ, (r : ℝ) = y₀ := by
      have := p.property.2.2.mp (hp1 ▸ KnasterKuratowski.someEndpoint_mem)
      rwa [hp2] at this
    obtain ⟨r, hr⟩ := hrat
    exact irrational_sqrt_two ⟨4 * r, by push_cast; dsimp only [y₀] at hr; linarith⟩
  let bump (y : ℝ) : ℝ := max 0 (1 / 8 - |y - 1 / 4|)
  have hbump_cont : Continuous bump :=
    continuous_const.max (continuous_const.sub (continuous_id.sub continuous_const).abs)
  have hbump_zero : ∀ y : ℝ, (y ≤ 1 / 8 ∨ 3 / 8 ≤ y) → bump y = 0 := by
    intro y hy
    dsimp only [bump]
    apply max_eq_left
    rcases hy with h | h <;> linarith [le_abs_self (y - 1 / 4), neg_le_abs (y - 1 / 4)]
  let g : KInner → ℝ := fun z ↦ bump z.val.val.2 / dist z.val.val p₀
  have hg_cont : Continuous g := by
    refine (hbump_cont.comp
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))).div
      ((continuous_subtypeVal.comp continuous_subtypeVal).dist continuous_const) ?_
    intro z
    exact dist_ne_zero.mpr (hp₀_ne z)
  let f : KnasterDowkerBouquet D → ℝ := fun x ↦ by
    classical
    exact match x with
      | .apex => 0
      | .base _ => 0
      | .petal d z => if d = d₀ then g z else 0
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | apex =>
      refine ContinuousAt.congr (f := fun _ ↦ (0 : ℝ)) continuousAt_const ?_
      filter_upwards [(KnasterDowkerBouquet.isOpen_apexBall
        (by norm_num : (0 : ℝ) < 1 / 8)).mem_nhds trivial] with w hw
      cases w with
      | apex => rfl
      | base _ => exact hw.elim
      | petal d z =>
        dsimp only [f]
        split_ifs
        · have hle : |z.val.val.2 - kApex.val.2| ≤ dist z.val kApex :=
            Real.dist_eq _ _ ▸ le_max_right _ _
          have ha : kApex.val.2 = 1 / 2 := rfl
          rw [ha] at hle
          have hdist : dist z.val kApex < 1 / 8 := hw
          have hy : 3 / 8 ≤ z.val.val.2 := by linarith [(abs_le.mp hle).1]
          simp only [ne_eq, hbump_zero _ (Or.inr hy), zero_div, g]
        · rfl
    | base d =>
      refine ContinuousAt.congr (f := fun _ ↦ (0 : ℝ)) continuousAt_const ?_
      filter_upwards [(KnasterDowkerBouquet.isOpen_baseNbhd isOpen_univ
        (by norm_num : (0 : ℝ) < 1 / 8)).mem_nhds trivial] with w hw
      cases w with
      | apex => exact hw.elim
      | base _ => rfl
      | petal d' z =>
        dsimp only [f]
        split_ifs
        · have hle : |z.val.val.2 - kBase.val.2| ≤ dist z.val kBase :=
            Real.dist_eq _ _ ▸ le_max_right _ _
          have hb : kBase.val.2 = 0 := rfl
          rw [hb] at hle
          have hdist : dist z.val kBase < 1 / 8 := hw.2
          have hy : z.val.val.2 ≤ 1 / 8 := by linarith [(abs_le.mp hle).2]
          simp only [ne_eq, hbump_zero _ (Or.inl hy), zero_div, g]
        · rfl
    | petal d z =>
      have hopen : IsOpen (range (petal d)) := (isOpenEmbedding_petal d).isOpen_range
      by_cases hd : d = d₀
      · subst hd
        rw [ContinuousAt, ← (isOpenEmbedding_petal d).map_nhds_eq z, tendsto_map'_iff]
        have hcomp : f ∘ petal d = g := by ext w; simp only [Function.comp_apply, ↓reduceIte, f]
        have hval : f (petal d z) = g z := by simp only [↓reduceIte, f]
        rw [hcomp, hval]
        exact hg_cont.continuousAt
      · refine ContinuousAt.congr (f := fun _ ↦ (0 : ℝ)) continuousAt_const ?_
        filter_upwards [hopen.mem_nhds (mem_range_self z)] with w hw
        obtain ⟨z', rfl⟩ := hw
        simp only [hd, ↓reduceIte, f]
  obtain ⟨M, hM⟩ := (hpc.bddAbove_and_bddBelow_range ⟨f, hf_cont⟩).1
  have hsq1 : (1 : ℝ) < Real.sqrt 2 := by rw [Real.lt_sqrt zero_le_one]; norm_num
  have hsq2 : Real.sqrt 2 < 3 / 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hbump_y0 : 0 < bump y₀ := by
    dsimp only [bump, y₀]
    apply lt_max_of_lt_right
    rw [sub_pos, abs_lt]
    constructor <;> linarith
  have hpos_M : 0 < (|M| + 1) := by positivity
  let δ : ℝ := min (1 / 100) (bump y₀ / (8 * (|M| + 1)))
  have hδ : 0 < δ := lt_min (by norm_num) (by positivity)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right y₀ hδ)
  have hqmem : (q : ℝ) ∈ Ico (0 : ℝ) (1 / 2) := by
    have hδle : δ ≤ 1 / 100 := min_le_left _ _
    dsimp only [y₀] at hq1 hq2
    constructor <;> linarith
  let param : KnasterKuratowski.params :=
    ⟨(KnasterKuratowski.someEndpoint, (q : ℝ)), KnasterKuratowski.someEndpoint_mem.1, hqmem,
      iff_of_true KnasterKuratowski.someEndpoint_mem ⟨q, rfl⟩⟩
  let zq : KInner :=
    ⟨KnasterKuratowski.toFan param, by
      refine ⟨?_, ?_⟩
      · have h : KnasterKuratowski.toFan param ∈ range KnasterKuratowski.toFan := ⟨param, rfl⟩
        rw [KnasterKuratowski.range_toFan] at h
        exact h
      · intro h
        have heq := KnasterKuratowski.isEmbedding_toFan.injective h
        have h2 := congrArg (fun p : KnasterKuratowski.params ↦ p.val.2) heq
        dsimp only [param, KnasterKuratowski.baseParam, y₀] at h2 hq1
        linarith⟩
  have hdist_le : dist zq.val.val p₀ ≤ 2 * δ := by
    rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    apply max_le
    · have he : 0 ≤ KnasterKuratowski.someEndpoint ∧ KnasterKuratowski.someEndpoint ≤ 1 :=
        cantorSet_subset_unitInterval KnasterKuratowski.someEndpoint_mem.1
      have hdiff : zq.val.val.1 - p₀.1 =
          (1 - 2 * KnasterKuratowski.someEndpoint) * ((q : ℝ) - y₀) := by
        dsimp only [zq, param, KnasterKuratowski.toFan, KnasterKuratowski.legPoint, p₀]
        ring
      rw [hdiff, abs_mul]
      have h1 : |1 - 2 * KnasterKuratowski.someEndpoint| ≤ 1 := by
        rw [abs_le]; constructor <;> linarith
      have h2 : |(q : ℝ) - y₀| ≤ δ := by
        rw [abs_of_pos (by linarith)]; linarith
      calc |1 - 2 * KnasterKuratowski.someEndpoint| * |(q : ℝ) - y₀|
          ≤ 1 * δ := mul_le_mul h1 h2 (abs_nonneg _) zero_le_one
        _ ≤ 2 * δ := by linarith
    · rw [show zq.val.val.2 = (q : ℝ) from rfl, show p₀.2 = y₀ from rfl, abs_of_pos (by linarith)]
      linarith
  have hbump_zq : bump y₀ / 2 ≤ bump (q : ℝ) := by
    have hδle : δ ≤ 1 / 100 := min_le_left _ _
    have hy0_gt : 1 / 4 < y₀ := by dsimp only [y₀]; linarith
    have hq_gt : 1 / 4 < (q : ℝ) := by linarith
    have hby0 : bump y₀ = 3 / 8 - y₀ := by
      dsimp only [bump]
      rw [abs_of_pos (by linarith), max_eq_right (by dsimp only [y₀]; linarith)]
      ring
    have hbq : bump (q : ℝ) ≥ 3 / 8 - (q : ℝ) := by
      dsimp only [bump]
      rw [abs_of_pos (by linarith)]
      linarith [le_max_right (0 : ℝ) (1 / 8 - ((q : ℝ) - 1 / 4))]
    have hby0_ge : 1 / 50 ≤ bump y₀ := by
      rw [hby0]; dsimp only [y₀]
      have hsq3 : Real.sqrt 2 < 142 / 100 := by
        rw [Real.sqrt_lt' (by norm_num)]; norm_num
      linarith
    linarith
  have hdist_pos : 0 < dist zq.val.val p₀ := dist_pos.mpr (hp₀_ne zq)
  have hfzq : |M| + 1 < f (petal d₀ zq) := by
    simp only [f, ↓reduceIte, g]
    rw [show zq.val.val.2 = (q : ℝ) from rfl]
    have hδ2 : δ ≤ bump y₀ / (8 * (|M| + 1)) := min_le_right _ _
    have hden : dist zq.val.val p₀ ≤ bump y₀ / (4 * (|M| + 1)) := by
      calc dist zq.val.val p₀ ≤ 2 * δ := hdist_le
        _ ≤ 2 * (bump y₀ / (8 * (|M| + 1))) := by linarith
        _ = bump y₀ / (4 * (|M| + 1)) := by field_simp; ring
    have h1 : (|M| + 1) * dist zq.val.val p₀ ≤ bump y₀ / 4 := by
      calc (|M| + 1) * dist zq.val.val p₀
          ≤ (|M| + 1) * (bump y₀ / (4 * (|M| + 1))) :=
            mul_le_mul_of_nonneg_left hden hpos_M.le
        _ = bump y₀ / 4 := by field_simp
    rw [lt_div_iff₀ hdist_pos]
    linarith
  have hbound : f (petal d₀ zq) ≤ M := hM ⟨petal d₀ zq, rfl⟩
  linarith [le_abs_self M]

private theorem knasterBouquet_not_countablyTightSpace {D : Type} [TopologicalSpace D]
    (hD : ¬CountablyTightSpace D) : ¬CountablyTightSpace (KnasterDowkerBouquet D) :=
  not_countablyTightSpace_of_isInducing isClosedEmbedding_base.isInducing hD

private theorem knasterBouquet_not_countablyParacompactSpace {D : Type} [TopologicalSpace D]
    (hD : ¬CountablyParacompactSpace D) : ¬CountablyParacompactSpace (KnasterDowkerBouquet D) :=
  fun _ ↦ hD isClosedEmbedding_base.countablyParacompactSpace

private theorem knasterBouquet_not_metacompactSpace {D : Type} [TopologicalSpace D]
    (hD : ¬MetacompactSpace D) : ¬MetacompactSpace (KnasterDowkerBouquet D) :=
  fun _ ↦ hD isClosedEmbedding_base.metacompactSpace

end KnasterBouquetHelpers

/-! ## 3. `KnasterDeletedCorkscrewBouquet` -/

namespace KnasterDeletedCorkscrewBouquet

private theorem card_base_le : #DeletedTychonoffCorkscrew.Space ≤ 𝔠 := by
  rw [DeletedTychonoffCorkscrew.cardinality]
  exact Cardinal.aleph_one_le_continuum

private theorem not_countable_base : ¬Countable DeletedTychonoffCorkscrew.Space := by
  intro h
  have hle : #DeletedTychonoffCorkscrew.Space ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [DeletedTychonoffCorkscrew.cardinality] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- `KnasterDeletedCorkscrewBouquet` has cardinality continuum. -/
theorem cardinal_eq_continuum :
    #TopologyByExample.KnasterDeletedCorkscrewBouquet = 𝔠 :=
  knasterBouquet_cardinal_eq_continuum card_base_le

/-- `KnasterDeletedCorkscrewBouquet` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.KnasterDeletedCorkscrewBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  knasterBouquet_not_ccc not_countable_base

/-- `KnasterDeletedCorkscrewBouquet` is of second category. -/
theorem secondCategory :
    ¬IsMeagre (univ : Set TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
  knasterBouquet_secondCategory

/-- `KnasterDeletedCorkscrewBouquet` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
  knasterBouquet_not_sequentiallyDiscreteSpace

/-- `KnasterDeletedCorkscrewBouquet` is not pseudocompact. -/
theorem not_pseudocompactSpace :
    ¬PseudocompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
  knasterBouquet_not_pseudocompactSpace

/-- `KnasterDeletedCorkscrewBouquet` does not have countable tightness. -/
theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
  knasterBouquet_not_countablyTightSpace
    (not_countablyTightSpace_of_isInducing
      (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isInducing
      deletedTychonoffPlank_not_countablyTightSpace)

/-- `KnasterDeletedCorkscrewBouquet` is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
  knasterBouquet_not_countablyParacompactSpace
    DeletedTychonoffCorkscrew.not_countablyParacompactSpace

/-- `KnasterDeletedCorkscrewBouquet` is not metacompact. -/
theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
  knasterBouquet_not_metacompactSpace
    DeletedTychonoffCorkscrew.not_metacompactSpace

end KnasterDeletedCorkscrewBouquet

/-! ## 4. `KnasterDeletedPlankBouquet` -/

namespace KnasterDeletedPlankBouquet

private theorem card_base_le : #DeletedTychonoffPlank ≤ 𝔠 := by
  calc #DeletedTychonoffPlank ≤ #TychonoffCorkscrew.Space :=
        Cardinal.mk_le_of_injective (TychonoffCorkscrew.closedEmbedding_chart 0).injective
    _ = Cardinal.aleph 1 := TychonoffCorkscrew.cardinality
    _ ≤ 𝔠 := Cardinal.aleph_one_le_continuum

private theorem not_countable_base : ¬Countable DeletedTychonoffPlank := by
  intro h
  have hle : #OmegaOne ≤ ℵ₀ := by
    have hinj : Function.Injective (fun α : OmegaOne ↦
        DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ)) := fun a b hab ↦
      OnePoint.coe_injective (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) hab)
    exact (Cardinal.mk_le_of_injective hinj).trans Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- `KnasterDeletedPlankBouquet` has cardinality continuum. -/
theorem cardinal_eq_continuum :
    #TopologyByExample.KnasterDeletedPlankBouquet = 𝔠 :=
  knasterBouquet_cardinal_eq_continuum card_base_le

/-- `KnasterDeletedPlankBouquet` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.KnasterDeletedPlankBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  knasterBouquet_not_ccc not_countable_base

/-- `KnasterDeletedPlankBouquet` is of second category. -/
theorem secondCategory :
    ¬IsMeagre (univ : Set TopologyByExample.KnasterDeletedPlankBouquet) :=
  knasterBouquet_secondCategory

/-- `KnasterDeletedPlankBouquet` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.KnasterDeletedPlankBouquet :=
  knasterBouquet_not_sequentiallyDiscreteSpace

/-- `KnasterDeletedPlankBouquet` is not pseudocompact. -/
theorem not_pseudocompactSpace :
    ¬PseudocompactSpace TopologyByExample.KnasterDeletedPlankBouquet :=
  knasterBouquet_not_pseudocompactSpace

/-- `KnasterDeletedPlankBouquet` does not have countable tightness. -/
theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.KnasterDeletedPlankBouquet :=
  knasterBouquet_not_countablyTightSpace deletedTychonoffPlank_not_countablyTightSpace

/-- `KnasterDeletedPlankBouquet` is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.KnasterDeletedPlankBouquet :=
  knasterBouquet_not_countablyParacompactSpace
    DeletedTychonoffPlank.not_countablyParacompactSpace

/-- `KnasterDeletedPlankBouquet` is not metacompact. -/
theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.KnasterDeletedPlankBouquet :=
  knasterBouquet_not_metacompactSpace
    DeletedTychonoffPlank.not_metacompactSpace

end KnasterDeletedPlankBouquet

/-! ## 5. `KnasterTychonoffCorkscrewBouquet` -/

namespace KnasterTychonoffCorkscrewBouquet

private theorem card_base_le : #TychonoffCorkscrew.Space ≤ 𝔠 := by
  rw [TychonoffCorkscrew.cardinality]
  exact Cardinal.aleph_one_le_continuum

private theorem not_countable_base : ¬Countable TychonoffCorkscrew.Space := by
  intro h
  have hle : #TychonoffCorkscrew.Space ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [TychonoffCorkscrew.cardinality] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- `KnasterTychonoffCorkscrewBouquet` has cardinality continuum. -/
theorem cardinal_eq_continuum :
    #TopologyByExample.KnasterTychonoffCorkscrewBouquet = 𝔠 :=
  knasterBouquet_cardinal_eq_continuum card_base_le

/-- `KnasterTychonoffCorkscrewBouquet` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.KnasterTychonoffCorkscrewBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  knasterBouquet_not_ccc not_countable_base

/-- `KnasterTychonoffCorkscrewBouquet` is of second category. -/
theorem secondCategory :
    ¬IsMeagre (univ : Set TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
  knasterBouquet_secondCategory

/-- `KnasterTychonoffCorkscrewBouquet` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
  knasterBouquet_not_sequentiallyDiscreteSpace

/-- `KnasterTychonoffCorkscrewBouquet` is not pseudocompact. -/
theorem not_pseudocompactSpace :
    ¬PseudocompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
  knasterBouquet_not_pseudocompactSpace

/-- `KnasterTychonoffCorkscrewBouquet` does not have countable tightness. -/
theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
  knasterBouquet_not_countablyTightSpace
    (not_countablyTightSpace_of_isInducing
      (TychonoffCorkscrew.closedEmbedding_chart 0).isInducing
      deletedTychonoffPlank_not_countablyTightSpace)

/-- `KnasterTychonoffCorkscrewBouquet` is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
  knasterBouquet_not_countablyParacompactSpace
    TychonoffCorkscrew.not_countablyParacompactSpace

/-- `KnasterTychonoffCorkscrewBouquet` is not metacompact. -/
theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
  knasterBouquet_not_metacompactSpace
    TychonoffCorkscrew.not_metacompactSpace

end KnasterTychonoffCorkscrewBouquet

/-! ## Shared helpers for `CorkscrewDispersionTree` -/

section CorkscrewDispersionTreeHelpers

open CorkscrewDispersionTree (Node Cork base copy bandMap closedEmbedding_bandMap isClopen_nodeHull
  nodeHull isClosedEmbedding_base isOpen_iff grow isOpen_grow isClosed_grow grow_mono grow_subset
  Reached)

private theorem cdt_closedEmbedding_plank {B : Type} [TopologicalSpace B] (b₀ : B) :
    IsClosedEmbedding (fun y : DeletedTychonoffPlank ↦
      bandMap (B := B) 0 ⟨Node.base b₀, y⟩) :=
  (closedEmbedding_bandMap 0).comp
    (IsClosedEmbedding.sigmaMk
      (σ := fun _ : Node B ↦ DeletedTychonoffPlank) (i := Node.base b₀))

private theorem cdt_not_countablyTightSpace {B : Type} [TopologicalSpace B] (b₀ : B) :
    ¬CountablyTightSpace (CorkscrewDispersionTree B) :=
  not_countablyTightSpace_of_isInducing (cdt_closedEmbedding_plank b₀).isInducing
    deletedTychonoffPlank_not_countablyTightSpace

private theorem cdt_not_sequentiallyDiscreteSpace {B : Type} [TopologicalSpace B] (b₀ : B) :
    ¬SequentiallyDiscreteSpace (CorkscrewDispersionTree B) := by
  intro hsd
  let f := fun y : DeletedTychonoffPlank ↦ bandMap (B := B) 0 ⟨Node.base b₀, y⟩
  have hf : IsClosedEmbedding f := cdt_closedEmbedding_plank b₀
  let u : ℕ → DeletedTychonoffPlank :=
    fun n ↦ DeletedTychonoffPlank.mkCoe (⊥ : OmegaOne) (n : OnePoint ℕ)
  let limPt : DeletedTychonoffPlank := DeletedTychonoffPlank.mkCoe (⊥ : OmegaOne) OnePoint.infty
  have hu : Tendsto u atTop (𝓝 limPt) := by
    rw [tendsto_subtype_rng]
    have h1 : Tendsto (fun _ : ℕ ↦ ((⊥ : OmegaOne) : OnePoint OmegaOne)) atTop
        (𝓝 ((⊥ : OmegaOne) : OnePoint OmegaOne)) := tendsto_const_nhds
    have h2 : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 (OnePoint.infty : OnePoint ℕ)) := by
      rw [tendsto_nhds]
      intro U hUo hU
      have hKc : IsCompact (Uᶜ : Set (OnePoint ℕ)) := hUo.isClosed_compl.isCompact
      have hsub : Uᶜ ⊆ range ((↑) : ℕ → OnePoint ℕ) := by
        intro z hz
        cases z with
        | infty => exact (hz hU).elim
        | coe n => exact ⟨n, rfl⟩
      have hK : IsCompact (((↑) : ℕ → OnePoint ℕ) ⁻¹' Uᶜ) :=
        (OnePoint.isOpenEmbedding_coe.isInducing.isCompact_preimage_iff hsub).mpr hKc
      have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' Uᶜ).Finite := hK.finite_of_discrete
      obtain ⟨N, hN⟩ := hfin.bddAbove
      filter_upwards [eventually_gt_atTop N] with n hn
      by_contra hnot
      exact hn.not_ge (hN hnot)
    exact h1.prodMk_nhds h2
  have hev := hsd.eventually_eq_of_tendsto (fun n ↦ f (u n)) (f limPt)
    ((hf.continuous.tendsto limPt).comp hu)
  obtain ⟨n, hn⟩ := hev.exists
  have hEq := hf.injective hn
  exact OnePoint.coe_ne_infty n (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) hEq)

private theorem cdt_not_lindelofSpace {B : Type} [TopologicalSpace B] (b₀ : B) :
    ¬LindelofSpace (CorkscrewDispersionTree B) := by
  intro hL
  have hf := cdt_closedEmbedding_plank b₀
  have hP : LindelofSpace DeletedTychonoffPlank := by
    refine ⟨?_⟩
    have h1 : IsLindelof (range fun y : DeletedTychonoffPlank ↦
        bandMap (B := B) 0 ⟨Node.base b₀, y⟩) :=
      isLindelof_univ.of_isClosed_subset hf.isClosed_range (subset_univ _)
    rw [← image_univ] at h1
    exact hf.isEmbedding.isInducing.isLindelof_iff.mpr h1
  let S : Set DeletedTychonoffPlank :=
    range (fun α : OmegaOne ↦ DeletedTychonoffPlank.mkCoe α OnePoint.infty)
  have hScl : IsClosed S := by
    have heq : S = Subtype.val ⁻¹' (univ ×ˢ {OnePoint.infty}) := by
      ext ⟨⟨x, y⟩, hxy⟩
      simp only [S, mem_range, mem_preimage, mem_prod, mem_univ, mem_singleton_iff, true_and]
      constructor
      · rintro ⟨α, hα⟩; exact (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) hα).symm
      · intro hy
        cases x with
        | infty => exact (hxy (Prod.ext rfl hy)).elim
        | coe α => exact ⟨α, Subtype.ext (Prod.ext rfl hy.symm)⟩
    rw [heq]
    exact (isClosed_univ.prod isClosed_singleton).preimage continuous_subtypeVal
  have hSL : IsLindelof S := isLindelof_univ.of_isClosed_subset hScl (subset_univ _)
  let U : OmegaOne → Set DeletedTychonoffPlank :=
    fun α ↦ Subtype.val ⁻¹' ((((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α) ×ˢ univ)
  have hUo (α : OmegaOne) : IsOpen (U α) := by
    refine IsOpen.preimage continuous_subtypeVal (IsOpen.prod ?_ isOpen_univ)
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic α)
  have hScov : S ⊆ ⋃ α, U α := by
    rintro _ ⟨α, rfl⟩
    exact mem_iUnion.mpr ⟨α, ⟨α, le_rfl (a := α), rfl⟩, trivial⟩
  obtain ⟨t, htcnt, htcov⟩ := hSL.elim_countable_subcover U hUo hScov
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable htcnt
  obtain ⟨α, hαt, hmem⟩ := mem_iUnion₂.mp
    (htcov (show DeletedTychonoffPlank.mkCoe (Order.succ β) OnePoint.infty ∈ S from
      ⟨Order.succ β, rfl⟩))
  obtain ⟨γ, hγα, hEq⟩ := hmem.1
  have hle : Order.succ β ≤ β := (OnePoint.coe_injective hEq ▸ hγα).trans (hβ hαt)
  exact (Order.lt_succ β).not_ge hle

private theorem cdt_not_ccc {B : Type} [TopologicalSpace B] (b₀ : B) :
    ¬∀ S : Set (Set (CorkscrewDispersionTree B)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let z0 : OnePoint ℕ := ((0 : ℕ) : OnePoint ℕ)
  let pt (α : OmegaOne) : DeletedTychonoffPlank := DeletedTychonoffPlank.mkCoe (Order.succ α) z0
  let W (α : OmegaOne) : Set Cork := {TychonoffCorkscrew.gluing.chart 0 (pt α)}
  have hWclopen (α : OmegaOne) : IsClopen (W α) := by
    refine ⟨isClosed_singleton, ?_⟩
    have hso : IsOpen ({Order.succ α} : Set OmegaOne) := by
      have heq : ({Order.succ α} : Set OmegaOne) = Ioo α (Order.succ (Order.succ α)) := by
        ext β
        simp only [mem_singleton_iff, mem_Ioo]
        exact ⟨by rintro rfl; exact ⟨Order.lt_succ α, Order.lt_succ _⟩,
          fun ⟨h1, h2⟩ ↦ le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)⟩
      rw [heq]
      exact isOpen_Ioo
    have heq : W α = (TychonoffCorkscrew.gluing.chart 0 ∘
        fun a : OmegaOne ↦ DeletedTychonoffPlank.mkCoe a z0) '' {Order.succ α} := by
      simp only [Function.comp_apply, image_singleton, W, pt]
    rw [heq]
    exact TychonoffCorkscrew.openEmbedding_ordinals.isOpenMap _ hso
  let U (α : OmegaOne) : Set (CorkscrewDispersionTree B) := nodeHull (Node.base b₀) (W α)
  have hUo (α : OmegaOne) : IsOpen (U α) := by
    have hcl := isClopen_nodeHull (Node.base b₀) (hWclopen α)
      (fun h ↦ by cases h) (fun h ↦ by cases h)
    have hapex : IsOpen ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) := by
      have hcl_ap : IsClosed ({.apex} : Set (CorkscrewDispersionTree B)) := by
        rw [← isOpen_compl_iff, isOpen_iff]
        refine ⟨?_, fun w ↦ ?_⟩
        · have heq : base ⁻¹' ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) = univ := by
            ext b; simp only [preimage_compl, mem_compl_iff, mem_preimage, base, mem_singleton_iff,
                reduceCtorEq, not_false_eq_true, mem_univ]
          rw [heq]; exact isOpen_univ
        · have heq : copy w ⁻¹' ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) =
              ({DoubleJones.Space.pos} : Set Cork)ᶜ := by
            ext z; cases z <;> simp [copy]
          rw [heq]; exact isClosed_singleton.isOpen_compl
      exact hcl_ap.isOpen_compl
    have heq : U α = Subtype.val '' ((Subtype.val : ({.apex}ᶜ : Set _) → _) ⁻¹' U α) := by
      ext x
      cases x with
      | apex => simp only [nodeHull, Subtype.exists, mem_compl_iff, mem_singleton_iff, Prod.exists,
          Prod.mk.injEq, not_and, mem_ofPred_eq, preimage_ofPred_eq, mem_image, exists_and_left,
          exists_prop, not_and_self, and_false, exists_const, U]
      | node w => simp only [Subtype.image_preimage_coe, mem_inter_iff, mem_compl_iff,
          mem_singleton_iff, reduceCtorEq, not_false_eq_true, true_and, U]
    rw [heq]
    exact hapex.isOpenMap_subtypeVal _ hcl.isOpen
  have hUne (α : OmegaOne) : (U α).Nonempty :=
    ⟨.node (.child (Node.base b₀) (TychonoffCorkscrew.gluing.slot 0 (pt α)) (pt α)),
      TychonoffCorkscrew.gluing.slot 0 (pt α), pt α, by simp [CorkscrewDispersionTree.childStep],
      rfl⟩
  have hUdisj : Pairwise fun α β ↦ Disjoint (U α) (U β) := by
    intro α β hne
    refine disjoint_left.2 fun x hxα hxβ ↦ ?_
    cases x with
    | apex => exact hxα
    | node u =>
      rcases hxα with ⟨k₁, y₁, hs₁, hW₁⟩
      rcases hxβ with ⟨k₂, y₂, hs₂, hW₂⟩
      rw [hs₁] at hs₂
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj hs₂)
      have h1 : y₁ = pt α := (DoubleJones.Space.point.inj hW₁).2
      have h2 : y₁ = pt β := (DoubleJones.Space.point.inj hW₂).2
      have h3 : Order.succ α = Order.succ β :=
        OnePoint.coe_injective (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1)
          (h1.symm.trans h2))
      exact hne (Order.succ_injective h3)
  have hUinj : Function.Injective U := fun α β h ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne α
    exact disjoint_left.1 (hUdisj hne) hx (h ▸ hx)
  have hScnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨α, rfl⟩; exact ⟨hUo α, hUne α⟩)
    (by rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne; exact hUdisj fun h ↦ hne (congrArg U h))
  have hcnt : Countable OmegaOne :=
    countable_univ_iff.1 ((hScnt.preimage hUinj).mono (show (univ : Set OmegaOne) ⊆ U ⁻¹' range U
      from fun α _ ↦ mem_range_self α))
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

private theorem cdt_not_secondCategory {B : Type} [TopologicalSpace B] [T1Space B] (b₀ : B) :
    ¬¬IsMeagre (univ : Set (CorkscrewDispersionTree B)) := by
  apply not_not_intro
  have huniv : (univ : Set (CorkscrewDispersionTree B)) =
      {.apex} ∪ range (base (B := B)) ∪ ⋃ n : ℤ, range (bandMap (B := B) n) := by
    ext z
    simp only [mem_univ, mem_union, mem_singleton_iff, mem_range, mem_iUnion, true_iff]
    cases z with
    | apex => exact Or.inl (Or.inl rfl)
    | node w =>
      cases w with
      | base u => exact Or.inl (Or.inr ⟨u, rfl⟩)
      | child p k y =>
        obtain ⟨m, hm⟩ : ∃ m : ℤ, TychonoffCorkscrew.gluing.slot m y = k := by
          by_cases hH : y ∈ TychonoffCorkscrew.gluing.H
          · exact ⟨2 * k, by simp [DoubleJones.Data.slot, hH]⟩
          · by_cases hK : y ∈ TychonoffCorkscrew.gluing.K
            · exact ⟨2 * k, by simp only [DoubleJones.Data.slot, hH, ↓reduceIte, hK]; omega⟩
            · exact ⟨k, by simp only [DoubleJones.Data.slot, hH, ↓reduceIte, hK]⟩
        exact Or.inr ⟨m, ⟨p, y⟩, by simp only [bandMap, copy, DoubleJones.Data.chart, hm]⟩
  rw [huniv]
  let hy0 : DeletedTychonoffPlank :=
    DeletedTychonoffPlank.mkCoe (⊥ : OmegaOne) ((0 : ℕ) : OnePoint ℕ)
  have hnot_open_apex : interior ({.apex} : Set (CorkscrewDispersionTree B)) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    have hxap : x = .apex := interior_subset hx
    subst hxap
    have hpos :
        IsOpen (copy (Node.base b₀) ⁻¹' interior ({.apex} : Set (CorkscrewDispersionTree B))) :=
      (isOpen_iff.mp isOpen_interior).2 (Node.base b₀)
    have hpre : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
        (copy (Node.base b₀) ⁻¹' interior ({.apex} : Set (CorkscrewDispersionTree B)))) :=
      hpos.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
    obtain ⟨M, hM⟩ := hpre.2.2 hx
    have hmem : copy (Node.base b₀) (TychonoffCorkscrew.gluing.chart M hy0) ∈
        ({.apex} : Set (CorkscrewDispersionTree B)) :=
      interior_subset (hM M le_rfl hy0)
    simp only [copy, DoubleJones.Data.chart, mem_singleton_iff, reduceCtorEq] at hmem
  have hbase_int : interior (range (base (B := B))) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨b, rfl⟩ := interior_subset hx
    have hneg : IsOpen (copy (Node.base b) ⁻¹' interior (range (base (B := B)))) :=
      (isOpen_iff.mp isOpen_interior).2 (Node.base b)
    have hpre : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
        (copy (Node.base b) ⁻¹' interior (range (base (B := B))))) :=
      hneg.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
    obtain ⟨M, hM⟩ := hpre.2.1 hx
    have hmem : copy (Node.base b) (TychonoffCorkscrew.gluing.chart M hy0) ∈
        range (base (B := B)) :=
      interior_subset (hM M le_rfl hy0)
    obtain ⟨b', hb'⟩ := hmem
    simp only [base, copy, DoubleJones.Data.chart, CorkscrewDispersionTree.node.injEq,
        reduceCtorEq] at hb'
  have hband_int (n : ℤ) : interior (range (bandMap (B := B) n)) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨⟨p, y⟩, hxy⟩ := interior_subset hx
    have hxnode : x = .node (.child p (TychonoffCorkscrew.gluing.slot n y) y) := by
      rw [← hxy]; rfl
    let w : Node B := .child p (TychonoffCorkscrew.gluing.slot n y) y
    have hneg : IsOpen (copy w ⁻¹' interior (range (bandMap (B := B) n))) :=
      (isOpen_iff.mp isOpen_interior).2 w
    have hpre : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
        (copy w ⁻¹' interior (range (bandMap (B := B) n)))) :=
      hneg.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
    have hwx : copy w DoubleJones.Space.neg ∈ interior (range (bandMap (B := B) n)) := by
      simpa only [copy, hxnode] using hx
    obtain ⟨M, hM⟩ := hpre.2.1 hwx
    let k : ℤ := min M (-(|n| + 10))
    have hkM : k ≤ M := min_le_left _ _
    have hmem : copy w (TychonoffCorkscrew.gluing.chart k hy0) ∈
        range (bandMap (B := B) n) :=
      interior_subset (hM k hkM hy0)
    obtain ⟨⟨p', y'⟩, hEq⟩ := hmem
    have hslot : TychonoffCorkscrew.gluing.slot k hy0 = TychonoffCorkscrew.gluing.slot n y' := by
      have h1 : Node.child w (TychonoffCorkscrew.gluing.slot k hy0) hy0 =
          Node.child p' (TychonoffCorkscrew.gluing.slot n y') y' := by
        simpa only [Node.child.injEq, copy, DoubleJones.Data.chart, bandMap,
            CorkscrewDispersionTree.node.injEq] using hEq.symm
      exact (Node.child.inj h1).2.1
    have hnotH : hy0 ∉ TychonoffCorkscrew.gluing.H := by
      intro h
      exact OnePoint.coe_ne_infty (0 : ℕ) h
    have hnotK : hy0 ∉ TychonoffCorkscrew.gluing.K := by
      intro h
      exact OnePoint.coe_ne_infty (⊥ : OmegaOne) h
    have hsk : TychonoffCorkscrew.gluing.slot k hy0 = k := by
      simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
    rw [hsk] at hslot
    have hle : k ≤ -(|n| + 10) := min_le_right _ _
    have habs1 : n ≤ |n| := le_abs_self n
    have habs2 : -n ≤ |n| := neg_le_abs n
    dsimp only [DoubleJones.Data.slot] at hslot
    split_ifs at hslot <;> omega
  have h1 : IsMeagre ({.apex} : Set (CorkscrewDispersionTree B)) :=
    (isNowhereDense_of_closed_interior_empty isClosed_singleton hnot_open_apex).isMeagre
  have h2 : IsMeagre (range (base (B := B))) :=
    (isNowhereDense_of_closed_interior_empty
      isClosedEmbedding_base.isClosed_range hbase_int).isMeagre
  have h3 : IsMeagre (⋃ n : ℤ, range (bandMap (B := B) n)) :=
    isMeagre_iUnion fun n ↦
      (isNowhereDense_of_closed_interior_empty (closedEmbedding_bandMap n).isClosed_range
        (hband_int n)).isMeagre
  exact (h1.union h2).union h3

open scoped Classical in
private theorem cdt_semiregular_base {B : Type} [TopologicalSpace B]
    {U : Set (CorkscrewDispersionTree B)} (hU : IsOpen U) {b₀ : B} (hxU : base b₀ ∈ U)
    {Tneg Tpos : Node B → Set Cork}
    (hTneg : ∀ w, DoubleJones.Space.neg ∈ Tneg w ∧ IsOpen (Tneg w))
    (hTpos : ∀ w, DoubleJones.Space.pos ∈ Tpos w ∧ IsOpen (Tpos w))
    (hnegCl : ∀ w, DoubleJones.Space.neg ∈ closure (Tneg w) ∧
      DoubleJones.Space.pos ∉ closure (Tneg w))
    (hnegOp : ∀ w, DoubleJones.Space.neg ∈ Tneg w ∧ DoubleJones.Space.pos ∉ Tneg w)
    (hposCl : ∀ w, DoubleJones.Space.pos ∈ closure (Tpos w) ∧
      DoubleJones.Space.neg ∉ closure (Tpos w))
    (hposOp : ∀ w, DoubleJones.Space.pos ∈ Tpos w ∧ DoubleJones.Space.neg ∉ Tpos w)
    (hTnegSub : ∀ w, closure (Tneg w) ⊆
      {DoubleJones.Space.pos}ᶜ ∩ (if .node w ∈ U then copy w ⁻¹' U else univ)) :
    ∃ W ∈ {W : Set (CorkscrewDispersionTree B) | interior (closure W) = W},
      base b₀ ∈ W ∧ W ⊆ U := by
  classical
  let V₀ : Set B := base ⁻¹' U
  have hV₀o : IsOpen V₀ := (isOpen_iff.mp hU).1
  let V : Set (CorkscrewDispersionTree B) := grow False V₀ (fun _ ↦ ∅) Tneg Tpos
  let G₀ : Set (CorkscrewDispersionTree B) :=
    grow False V₀ (fun _ ↦ ∅) (fun w ↦ closure (Tneg w)) (fun w ↦ closure (Tpos w))
  let G : Set (CorkscrewDispersionTree B) := (base '' (closure V₀ \ V₀)) ∪ G₀
  have hG₀U : G₀ ⊆ U := by
    apply grow_subset False.elim (fun b hb ↦ hb) (fun _ _ _ h ↦ False.elim h)
    · intro w k y hw hy
      simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2
    · intro _ _ _ h _; exact h.elim
  have hGc : IsClosed G := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hbase_pre : base ⁻¹' G = closure V₀ := by
      ext b
      simp only [mem_preimage, G, mem_union, mem_image, Set.mem_sdiff]
      constructor
      · rintro (⟨b', ⟨hb', -⟩, hEq⟩ | hb)
        · exact CorkscrewDispersionTree.base_injective hEq ▸ hb'
        · have hbV : b ∈ V₀ := by
            have hb' : b ∈ base ⁻¹' G₀ := hb
            rwa [CorkscrewDispersionTree.preimage_base_grow] at hb'
          exact subset_closure hbV
      · intro hb
        by_cases hbV : b ∈ V₀
        · exact Or.inr (Reached.baseSeed b hbV)
        · exact Or.inl ⟨b, ⟨hb, hbV⟩, rfl⟩
    constructor
    · rw [preimage_compl, hbase_pre]
      exact isClosed_closure.isOpen_compl
    · intro w
      rw [preimage_compl, isOpen_compl_iff]
      have hpre_union : copy w ⁻¹' G =
          copy w ⁻¹' (base '' (closure V₀ \ V₀)) ∪ copy w ⁻¹' G₀ := rfl
      rw [hpre_union]
      refine IsClosed.union ?_ ?_
      · by_cases hwB : ∃ b ∈ closure V₀ \ V₀, w = .base b
        · obtain ⟨b, hb, rfl⟩ := hwB
          have heq : copy (Node.base b) ⁻¹' (base '' (closure V₀ \ V₀)) =
              {DoubleJones.Space.neg} := by
            ext z
            cases z with
            | neg =>
              simp only [mem_preimage, copy, mem_singleton_iff, iff_true]
              exact ⟨b, hb, rfl⟩
            | pos =>
              simp only [mem_preimage, copy, mem_singleton_iff, reduceCtorEq, iff_false]
              rintro ⟨_, _, h⟩; cases h
            | point k y =>
              simp only [mem_preimage, copy, mem_singleton_iff, reduceCtorEq, iff_false]
              rintro ⟨_, _, h⟩; cases h
          rw [heq]
          exact isClosed_singleton
        · have heq : copy w ⁻¹' (base '' (closure V₀ \ V₀)) = ∅ := by
            ext z
            cases z with
            | neg =>
              simp only [mem_preimage, copy, mem_empty_iff_false, iff_false]
              rintro ⟨b, hb, hEq⟩
              exact hwB ⟨b, hb, by cases hEq; rfl⟩
            | pos =>
              simp only [mem_preimage, copy, mem_empty_iff_false, iff_false]
              rintro ⟨_, _, h⟩; cases h
            | point k y =>
              simp only [mem_preimage, copy, mem_empty_iff_false, iff_false]
              rintro ⟨_, _, h⟩; cases h
          rw [heq]
          exact isClosed_empty
      · rw [CorkscrewDispersionTree.preimage_copy_grow (fun _ ↦ ⟨id, id⟩) hnegCl hposCl w]
        simp only [empty_union, iUnion_false, union_empty]
        exact isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hintG : interior G ⊆ U := by
    intro z hz
    rcases interior_subset hz with ⟨b, hb, rfl⟩ | hzG₀
    · have hneg : IsOpen (copy (Node.base b) ⁻¹' interior G) :=
        (isOpen_iff.mp isOpen_interior).2 (Node.base b)
      have hpre : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
          (copy (Node.base b) ⁻¹' interior G)) :=
        hneg.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
      obtain ⟨M, hM⟩ := hpre.2.1 hz
      let hy0 : DeletedTychonoffPlank :=
        DeletedTychonoffPlank.mkCoe (⊥ : OmegaOne) ((0 : ℕ) : OnePoint ℕ)
      have hmem : copy (Node.base b) (TychonoffCorkscrew.gluing.chart M hy0) ∈ G :=
        interior_subset (hM M le_rfl hy0)
      rcases hmem with ⟨_, _, hEq⟩ | hG₀
      · simp only [base, copy, DoubleJones.Data.chart, CorkscrewDispersionTree.node.injEq,
          reduceCtorEq] at hEq
      · have hmem' : TychonoffCorkscrew.gluing.chart M hy0 ∈ copy (Node.base b) ⁻¹' G₀ := hG₀
        rw [CorkscrewDispersionTree.preimage_copy_grow (fun _ ↦ ⟨id, id⟩) hnegCl hposCl]
          at hmem'
        simp only [empty_union, iUnion_false, union_empty, mem_iUnion] at hmem'
        obtain ⟨hpar, -⟩ := hmem'
        have hbV : b ∈ V₀ := by
          have hb' : b ∈ base ⁻¹' G₀ := hpar
          rwa [CorkscrewDispersionTree.preimage_base_grow] at hb'
        exact (hb.2 hbV).elim
    · exact hG₀U hzG₀
  have hVo : IsOpen V :=
    isOpen_grow (fun _ ↦ ⟨id, id⟩) hnegOp hposOp hV₀o (fun _ ↦ isOpen_empty)
      (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2)
  have hVG : V ⊆ G :=
    (grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure)
      (fun _ ↦ subset_closure)).trans subset_union_right
  refine ⟨interior (closure V), ?_, interior_maximal subset_closure hVo (Reached.baseSeed b₀ hxU),
    (interior_mono (closure_minimal hVG hGc)).trans hintG⟩
  change interior (closure (interior (closure V))) = interior (closure V)
  exact Subset.antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
    (interior_maximal subset_closure isOpen_interior)

private theorem cdt_semiregularSpace {B : Type} [TopologicalSpace B] :
    SemiregularSpace (CorkscrewDispersionTree B) := by
  classical
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior) fun x U hxU hU ↦ ?_
  let boundNeg (w : Node B) : Set Cork :=
    {DoubleJones.Space.pos}ᶜ ∩ (if .node w ∈ U then copy w ⁻¹' U else univ)
  let boundPos (w : Node B) : Set Cork :=
    {DoubleJones.Space.neg}ᶜ ∩ (if .apex ∈ U then copy w ⁻¹' U else univ)
  have hboundNeg (w : Node B) : boundNeg w ∈ 𝓝 (DoubleJones.Space.neg : Cork) := by
    refine inter_mem (isOpen_compl_singleton.mem_nhds (by intro h; cases h)) ?_
    by_cases hw : .node w ∈ U
    · simpa only [hw, ↓reduceIte] using ((isOpen_iff.mp hU).2 w).mem_nhds hw
    · simp only [hw, ↓reduceIte, univ_mem]
  have hboundPos (w : Node B) : boundPos w ∈ 𝓝 (DoubleJones.Space.pos : Cork) := by
    refine inter_mem (isOpen_compl_singleton.mem_nhds (by intro h; cases h)) ?_
    by_cases ha : .apex ∈ U
    · simpa only [ha, ↓reduceIte] using ((isOpen_iff.mp hU).2 w).mem_nhds ha
    · simp only [ha, ↓reduceIte, univ_mem]
  choose Tneg hTneg hTnegSub using fun w ↦ (hasBasis_opens_closure _).mem_iff.mp (hboundNeg w)
  choose Tpos hTpos hTposSub using fun w ↦ (hasBasis_opens_closure _).mem_iff.mp (hboundPos w)
  have hnegCl (w : Node B) :
      DoubleJones.Space.neg ∈ closure (Tneg w) ∧ DoubleJones.Space.pos ∉ closure (Tneg w) :=
    ⟨subset_closure (hTneg w).1, fun h ↦ (hTnegSub w h).1 rfl⟩
  have hnegOp (w : Node B) :
      DoubleJones.Space.neg ∈ Tneg w ∧ DoubleJones.Space.pos ∉ Tneg w :=
    ⟨(hTneg w).1, fun h ↦ (hnegCl w).2 (subset_closure h)⟩
  have hposCl (w : Node B) :
      DoubleJones.Space.pos ∈ closure (Tpos w) ∧ DoubleJones.Space.neg ∉ closure (Tpos w) :=
    ⟨subset_closure (hTpos w).1, fun h ↦ (hTposSub w h).1 rfl⟩
  have hposOp (w : Node B) :
      DoubleJones.Space.pos ∈ Tpos w ∧ DoubleJones.Space.neg ∉ Tpos w :=
    ⟨(hTpos w).1, fun h ↦ (hposCl w).2 (subset_closure h)⟩
  have hreg_of_closed (V F : Set (CorkscrewDispersionTree B)) (hVo : IsOpen V) (hxV : x ∈ V)
      (hVF : V ⊆ F) (hFc : IsClosed F) (hFU : interior F ⊆ U) :
      ∃ W ∈ {W : Set (CorkscrewDispersionTree B) | interior (closure W) = W},
        x ∈ W ∧ W ⊆ U := by
    refine ⟨interior (closure V), ?_, interior_maximal subset_closure hVo hxV, ?_⟩
    · change interior (closure (interior (closure V))) = interior (closure V)
      exact Subset.antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
        (interior_maximal subset_closure isOpen_interior)
    · exact (interior_mono (closure_minimal hVF hFc)).trans hFU
  cases x with
  | apex =>
    refine hreg_of_closed (grow True ∅ (fun _ ↦ ∅) Tneg Tpos)
      (grow True ∅ (fun _ ↦ ∅) (fun w ↦ closure (Tneg w)) (fun w ↦ closure (Tpos w)))
      (isOpen_grow (fun _ ↦ ⟨id, id⟩) hnegOp hposOp isOpen_empty (fun _ ↦ isOpen_empty)
        (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2))
      (Reached.apexSeed trivial)
      (grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure)
        (fun _ ↦ subset_closure))
      (isClosed_grow (fun _ ↦ ⟨id, id⟩) hnegCl hposCl isClosed_empty (fun _ ↦ isClosed_empty)
        (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure))
      (interior_subset.trans ?_)
    apply grow_subset (fun _ ↦ hxU) (fun _ h ↦ False.elim h) (fun _ _ _ h ↦ False.elim h)
    · intro w k y hw hy
      simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2
    · intro w k y _ hy
      simpa only [hxU, ↓reduceIte, mem_preimage, copy] using (hTposSub w hy).2
  | node u =>
    cases u with
    | base b₀ =>
      exact cdt_semiregular_base hU hxU hTneg hTpos hnegCl hnegOp hposCl hposOp hTnegSub
    | child w₀ k₀ y₀ =>
      let target : Cork := .point k₀ y₀
      have htarget : target ∈ {DoubleJones.Space.neg, DoubleJones.Space.pos}ᶜ ∩
          copy w₀ ⁻¹' U := ⟨by simp [target], hxU⟩
      have hnbhd : ({DoubleJones.Space.neg, DoubleJones.Space.pos}ᶜ ∩
          copy w₀ ⁻¹' U : Set Cork) ∈ 𝓝 target :=
        inter_mem ((isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds htarget.1)
          (((isOpen_iff.mp hU).2 w₀).mem_nhds hxU)
      obtain ⟨S₀, ⟨htS₀, hS₀o⟩, hS₀sub⟩ := (hasBasis_opens_closure target).mem_iff.mp hnbhd
      let seedOp (w : Node B) : Set Cork := if w = w₀ then S₀ else ∅
      let seedCl (w : Node B) : Set Cork := if w = w₀ then closure S₀ else ∅
      have hseedOp (w : Node B) :
          DoubleJones.Space.neg ∉ seedOp w ∧ DoubleJones.Space.pos ∉ seedOp w := by
        dsimp only [seedOp]
        split_ifs
        · exact ⟨fun h ↦ (hS₀sub (subset_closure h)).1 (Or.inl rfl),
            fun h ↦ (hS₀sub (subset_closure h)).1 (Or.inr rfl)⟩
        · exact ⟨id, id⟩
      have hseedCl (w : Node B) :
          DoubleJones.Space.neg ∉ seedCl w ∧ DoubleJones.Space.pos ∉ seedCl w := by
        dsimp only [seedCl]
        split_ifs
        · exact ⟨fun h ↦ (hS₀sub h).1 (Or.inl rfl), fun h ↦ (hS₀sub h).1 (Or.inr rfl)⟩
        · exact ⟨id, id⟩
      refine hreg_of_closed (grow False ∅ seedOp Tneg Tpos)
        (grow False ∅ seedCl (fun w ↦ closure (Tneg w)) (fun w ↦ closure (Tpos w)))
        (isOpen_grow hseedOp hnegOp hposOp isOpen_empty
          (fun w ↦ by
            dsimp only [seedOp]
            split_ifs
            · exact hS₀o
            · exact isOpen_empty)
          (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2))
        (Reached.corkSeed w₀ k₀ y₀ (by simp only [↓reduceIte, htS₀, seedOp, target]))
        (grow_mono id Subset.rfl
          (fun w ↦ by
            dsimp only [seedOp, seedCl]
            split_ifs
            · exact subset_closure
            · exact Subset.rfl)
          (fun _ ↦ subset_closure) (fun _ ↦ subset_closure))
        (isClosed_grow hseedCl hnegCl hposCl isClosed_empty
          (fun w ↦ by
            dsimp only [seedCl]
            split_ifs
            · exact isClosed_closure
            · exact isClosed_empty)
          (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure))
        (interior_subset.trans ?_)
      apply grow_subset False.elim (fun _ h ↦ False.elim h)
      · intro w k y hy
        dsimp only [seedCl] at hy
        split_ifs at hy with hw
        · subst hw; exact (hS₀sub hy).2
        · exact False.elim hy
      · intro w k y hw hy
        simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2
      · intro _ _ _ h _; exact h.elim

end CorkscrewDispersionTreeHelpers

/-! ## 6. `CorkscrewDispersionTreeIrregularLatticeRudin` -/

namespace CorkscrewDispersionTreeIrregularLatticeRudin

private abbrev Base := IrregularLattice ⊕ RudinDowker.Space

private def b₀ : Base := Sum.inl IrregularLattice.corner

/-- `S1ClusterCUrysohnNonRegNonCM` does not have cardinality less than continuum. -/
theorem not_cardinality_less_than_continuum :
    ¬(#TopologyByExample.S1ClusterCUrysohnNonRegNonCM < 𝔠) := by
  intro hlt
  have hle : #RudinDowker.Space ≤ #TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    Cardinal.mk_le_of_injective
      (CorkscrewDispersionTree.base_injective.comp Sum.inr_injective)
  exact RudinDowker.not_cardinality_less_than_continuum (hle.trans_lt hlt)

/-- `S1ClusterCUrysohnNonRegNonCM` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  cdt_not_sequentiallyDiscreteSpace b₀

/-- `S1ClusterCUrysohnNonRegNonCM` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.S1ClusterCUrysohnNonRegNonCM),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  cdt_not_ccc b₀

/-- `S1ClusterCUrysohnNonRegNonCM` does not have countable tightness. -/
theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  cdt_not_countablyTightSpace b₀

/-- `S1ClusterCUrysohnNonRegNonCM` is not Lindelöf. -/
theorem not_lindelofSpace :
    ¬LindelofSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  cdt_not_lindelofSpace b₀

/-- `S1ClusterCUrysohnNonRegNonCM` is semiregular. -/
theorem semiregularSpace :
    SemiregularSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  cdt_semiregularSpace

/-- `S1ClusterCUrysohnNonRegNonCM` is meagre (not second category). -/
theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  cdt_not_secondCategory b₀

end CorkscrewDispersionTreeIrregularLatticeRudin

/-! ## 7. `CorkscrewDispersionTreeNonUrysohnRudin` -/

namespace CorkscrewDispersionTreeNonUrysohnRudin

private abbrev Base := NonUrysohn ⊕ RudinDowker.Space

private def b₀ : Base := Sum.inl (NonUrysohn.pole false)

/-- `S1ClusterCT2NonUrysohnNonCM` does not have cardinality less than continuum. -/
theorem not_cardinality_less_than_continuum :
    ¬(#TopologyByExample.S1ClusterCT2NonUrysohnNonCM < 𝔠) := by
  intro hlt
  have hle : #RudinDowker.Space ≤ #TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    Cardinal.mk_le_of_injective
      (CorkscrewDispersionTree.base_injective.comp Sum.inr_injective)
  exact RudinDowker.not_cardinality_less_than_continuum (hle.trans_lt hlt)

/-- `S1ClusterCT2NonUrysohnNonCM` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  cdt_not_sequentiallyDiscreteSpace b₀

/-- `S1ClusterCT2NonUrysohnNonCM` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.S1ClusterCT2NonUrysohnNonCM),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  cdt_not_ccc b₀

/-- `S1ClusterCT2NonUrysohnNonCM` does not have countable tightness. -/
theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  cdt_not_countablyTightSpace b₀

/-- `S1ClusterCT2NonUrysohnNonCM` is not Lindelöf. -/
theorem not_lindelofSpace :
    ¬LindelofSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  cdt_not_lindelofSpace b₀

/-- `S1ClusterCT2NonUrysohnNonCM` is semiregular. -/
theorem semiregularSpace :
    SemiregularSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  cdt_semiregularSpace

/-- `S1ClusterCT2NonUrysohnNonCM` is meagre (not second category). -/
theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  cdt_not_secondCategory b₀

end CorkscrewDispersionTreeNonUrysohnRudin

/-! ## 8. `CoWeakPPointDeletion` -/

namespace CoWeakPPointDeletion

open CompactComplementCopy

private theorem cardinal_eq : #TopologyByExample.CoWeakPPointDeletion = 2 ^ 𝔠 := by
  rw [← Cardinal.mk_congr (of (X := WeakPPointDeletion))]
  exact WeakPPointDeletion.cardinality

/-- `CoWeakPPointDeletion` does not have cardinality less than continuum. -/
theorem not_cardinality_less_than_continuum :
    ¬(#TopologyByExample.CoWeakPPointDeletion < 𝔠) := by
  rw [cardinal_eq]
  exact (Cardinal.cantor 𝔠).le.not_gt

/-- `CoWeakPPointDeletion` does not have cardinality equal to continuum. -/
theorem not_cardinality_c :
    ¬(#TopologyByExample.CoWeakPPointDeletion = 𝔠) := by
  rw [cardinal_eq]
  exact (Cardinal.cantor 𝔠).ne'

/-- `CoWeakPPointDeletion` has cardinality at most `2 ^ 𝔠`. -/
theorem cardinality_at_most_2_to_c :
    #TopologyByExample.CoWeakPPointDeletion ≤ 2 ^ 𝔠 :=
  cardinal_eq.le

/-- `CoWeakPPointDeletion` is hyperconnected. -/
theorem hyperconnectedSpace : PreirreducibleSpace TopologyByExample.CoWeakPPointDeletion where
  isPreirreducible_univ U V hU hV hUn hVn := by
    have hKU : IsCompact (of ⁻¹' Uᶜ : Set WeakPPointDeletion) :=
      (show U = ∅ ∨ _ from hU).resolve_left (hUn.mono inter_subset_right).ne_empty
    have hKV : IsCompact (of ⁻¹' Vᶜ : Set WeakPPointDeletion) :=
      (show V = ∅ ∨ _ from hV).resolve_left (hVn.mono inter_subset_right).ne_empty
    have hne : (of ⁻¹' Uᶜ ∪ of ⁻¹' Vᶜ : Set WeakPPointDeletion) ≠ univ := by
      intro heq
      apply WeakPPointDeletion.not_compactSpace
      refine ⟨?_⟩
      rw [← heq]
      exact hKU.union hKV
    obtain ⟨x, hx⟩ := nonempty_compl.mpr hne
    rw [mem_compl_iff, mem_union, not_or, mem_preimage, mem_compl_iff, not_not,
      mem_preimage, mem_compl_iff, not_not] at hx
    exact ⟨of x, trivial, hx.1, hx.2⟩

private theorem isPreconnected_of_not_subset_compact
    {A : Set TopologyByExample.CoWeakPPointDeletion}
    (hA : ∀ K : Set WeakPPointDeletion, IsCompact K → ¬(of ⁻¹' A ⊆ K)) :
    IsPreconnected A := by
  intro U V hU hV _ hAU hAV
  have hKU : IsCompact (of ⁻¹' Uᶜ : Set WeakPPointDeletion) :=
    (show U = ∅ ∨ _ from hU).resolve_left (hAU.mono inter_subset_right).ne_empty
  have hKV : IsCompact (of ⁻¹' Vᶜ : Set WeakPPointDeletion) :=
    (show V = ∅ ∨ _ from hV).resolve_left (hAV.mono inter_subset_right).ne_empty
  have hnot := hA (of ⁻¹' Uᶜ ∪ of ⁻¹' Vᶜ) (hKU.union hKV)
  rw [not_subset] at hnot
  obtain ⟨x, hxA, hxnot⟩ := hnot
  rw [mem_union, not_or, mem_preimage, mem_compl_iff, not_not,
    mem_preimage, mem_compl_iff, not_not] at hxnot
  exact ⟨of x, hxA, hxnot.1, hxnot.2⟩

private theorem ultrafilter_map_injective {α β : Type*} {f : α → β} (hf : Function.Injective f) :
    Function.Injective (Ultrafilter.map f) := by
  intro u v huv
  ext s
  have h1 : f '' s ∈ Ultrafilter.map f u ↔ f '' s ∈ Ultrafilter.map f v := by rw [huv]
  simpa only [Ultrafilter.mem_map, hf.preimage_image] using h1

private theorem cardinal_basic_inter_weakPPointDeletion (S : Set ℕ) (hS : S.Infinite) :
    #{x : WeakPPointDeletion | S ∈ (x.val.val : Ultrafilter ℕ)} = 2 ^ 𝔠 := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans WeakPPointDeletion.cardinality.le
  · let ι : ℕ → ℕ := Nat.nth (· ∈ S)
    have hι : Function.Injective ι := Nat.nth_injective hS
    have hι_mem (n : ℕ) : ι n ∈ S := Nat.nth_mem_of_infinite hS n
    let f : StoneCechRemainder → Ultrafilter ℕ := fun u ↦ Ultrafilter.map ι u.val
    have hf_inj : Function.Injective f := fun u v h ↦
      Subtype.ext (ultrafilter_map_injective hι h)
    have hf_mem (u : StoneCechRemainder) : S ∈ f u := by
      change ι ⁻¹' S ∈ u.val
      have : ι ⁻¹' S = univ := eq_univ_of_forall hι_mem
      rw [this]
      exact Filter.univ_mem
    have hf_nonprin (u : StoneCechRemainder) : f u ∈ (range pure : Set (Ultrafilter ℕ))ᶜ := by
      classical
      rintro ⟨m, hm⟩
      have hmS : m ∈ S := by
        have := hf_mem u
        rw [← hm] at this
        exact this
      have hm_range : ∃ n, ι n = m := ⟨Nat.count (· ∈ S) m, Nat.nth_count hmS⟩
      obtain ⟨n, rfl⟩ := hm_range
      have : f u = Ultrafilter.map ι (pure n) := by
        rw [← hm, Ultrafilter.map_pure]
      exact u.property ⟨n, (ultrafilter_map_injective hι this).symm⟩
    let bad : Set StoneCechRemainder := {u | f u = SpecialPoints.weakNonPPoint.val}
    have hbad_ss : bad.Subsingleton := fun u₁ h₁ u₂ h₂ ↦ hf_inj (h₁.trans h₂.symm)
    have hTcard : #(badᶜ : Set StoneCechRemainder) = 2 ^ 𝔠 := by
      refine (Cardinal.mk_compl_of_infinite bad ?_).trans StoneCechRemainder.cardinality
      rw [StoneCechRemainder.cardinality]
      exact (Cardinal.lt_aleph0_iff_set_finite.mpr hbad_ss.finite).trans
        (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _))
    rw [← hTcard]
    refine Cardinal.mk_le_of_injective (f := fun u : ↥(badᶜ) ↦
      (⟨⟨⟨f u.val, hf_nonprin u.val⟩, fun h ↦ u.property (congrArg Subtype.val h)⟩,
        hf_mem u.val⟩ : {x : WeakPPointDeletion | S ∈ (x.val.val : Ultrafilter ℕ)})) ?_
    intro u₁ u₂ h
    exact Subtype.ext (hf_inj (congrArg (fun z ↦ z.val.val.val) h))

/-- `CoWeakPPointDeletion` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace TopologyByExample.CoWeakPPointDeletion := by
  classical
  intro hbic
  let p : Ultrafilter ℕ := SpecialPoints.weakNonPPoint.val
  let I := {S : Set ℕ // S ∈ p}
  have hI_card : #I ≤ 𝔠 := by
    calc #I ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
      _ = 2 ^ ℵ₀ := by rw [Cardinal.mk_set, Cardinal.mk_nat]
      _ = 𝔠 := Cardinal.two_power_aleph0
  let e : (#I).ord.ToType ≃ I := Classical.choice (Cardinal.eq.mp (by
    rw [Cardinal.mk_toType, Cardinal.card_ord]))
  have hSinf_of (t : (#I).ord.ToType) : (e t).val.Infinite := by
    intro hfin
    obtain ⟨n, -, hEq⟩ := Ultrafilter.eq_pure_of_finite_mem hfin (e t).property
    exact SpecialPoints.weakNonPPoint.property ⟨n, hEq.symm⟩
  have hstep_ex (t : (#I).ord.ToType)
      (rec : ∀ s, s < t → WeakPPointDeletion × WeakPPointDeletion) :
      ∃ p : WeakPPointDeletion × WeakPPointDeletion,
        (e t).val ∈ (p.1.val.val : Ultrafilter ℕ) ∧
        (e t).val ∈ (p.2.val.val : Ultrafilter ℕ) ∧
        p.1 ≠ p.2 ∧
        (∀ s (hs : s < t), p.1 ≠ (rec s hs).1 ∧ p.1 ≠ (rec s hs).2 ∧
          p.2 ≠ (rec s hs).1 ∧ p.2 ≠ (rec s hs).2) := by
    let S := (e t).val
    let prev : Set WeakPPointDeletion :=
      ⋃ (s : {x : (#I).ord.ToType // x < t}),
        {(rec s.val s.property).1, (rec s.val s.property).2}
    have hprev_card : #prev < 2 ^ 𝔠 := by
      have hlt_ord : #{x : (#I).ord.ToType // x < t} < #I := by
        have hlt : Ordinal.typein ((· < ·) : (#I).ord.ToType → (#I).ord.ToType → Prop) t <
            (#I).ord := by
          have := Ordinal.typein_lt_type ((· < ·) : (#I).ord.ToType → (#I).ord.ToType → Prop) t
          simpa only [gt_iff_lt, Ordinal.type_toType] using this
        have hcard : (Ordinal.typein ((· < ·) : (#I).ord.ToType → (#I).ord.ToType → Prop) t).card <
            #I := Cardinal.lt_ord.mp hlt
        rwa [Ordinal.card_typein] at hcard
      have hle_c : #{x : (#I).ord.ToType // x < t} ≤ 𝔠 := hlt_ord.le.trans hI_card
      have hprev_le : #prev ≤ #{x : (#I).ord.ToType // x < t} * 2 := by
        calc #prev ≤ Cardinal.sum (fun s : {x : (#I).ord.ToType // x < t} ↦
              #({(rec s.val s.property).1, (rec s.val s.property).2} :
                Set WeakPPointDeletion)) :=
            Cardinal.mk_iUnion_le_sum_mk
          _ ≤ Cardinal.sum (fun _ : {x : (#I).ord.ToType // x < t} ↦ (2 : Cardinal)) := by
            refine Cardinal.sum_le_sum _ _ fun s ↦ ?_
            exact Cardinal.mk_insert_le.trans (by
              have : #({(rec s.val s.property).2} : Set WeakPPointDeletion) = 1 :=
                Cardinal.mk_singleton _
              rw [this]; norm_num)
          _ = #{x : (#I).ord.ToType // x < t} * 2 := by
            simp only [Cardinal.sum_const, Cardinal.lift_id]
      calc #prev ≤ #{x : (#I).ord.ToType // x < t} * 2 := hprev_le
        _ ≤ 𝔠 * 2 := mul_le_mul' hle_c le_rfl
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' le_rfl
            ((by simp : (2 : Cardinal) ≤ ℵ₀).trans Cardinal.aleph0_le_continuum)
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
        _ < 2 ^ 𝔠 := Cardinal.cantor 𝔠
    let B : Set WeakPPointDeletion := {x | S ∈ (x.val.val : Ultrafilter ℕ)}
    have hBcard : #B = 2 ^ 𝔠 := cardinal_basic_inter_weakPPointDeletion S (hSinf_of t)
    have hdiff_ne : (B \ prev).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at h
      have hle : #B ≤ #prev := Cardinal.mk_le_mk_of_subset h
      rw [hBcard] at hle
      exact hle.not_gt hprev_card
    obtain ⟨a, haB, haprev⟩ := hdiff_ne
    have hdiff2_ne : (B \ insert a prev).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at h
      have hle : #B ≤ #(insert a prev : Set WeakPPointDeletion) := Cardinal.mk_le_mk_of_subset h
      have hlt2 : #(insert a prev : Set WeakPPointDeletion) < 2 ^ 𝔠 := by
        calc #(insert a prev : Set WeakPPointDeletion) ≤ #prev + 1 := Cardinal.mk_insert_le
          _ < 2 ^ 𝔠 := Cardinal.add_lt_of_lt
              (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le) hprev_card
              (Cardinal.one_lt_aleph0.trans
                (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor 𝔠)))
      rw [hBcard] at hle
      exact hle.not_gt hlt2
    obtain ⟨b, hbB, hbprev⟩ := hdiff2_ne
    refine ⟨(a, b), haB, hbB, fun h ↦ hbprev (Or.inl h.symm), fun s hs ↦ ?_⟩
    have h1' : (rec s hs).1 ∈ prev := mem_iUnion.mpr ⟨⟨s, hs⟩, Or.inl rfl⟩
    have h2' : (rec s hs).2 ∈ prev := mem_iUnion.mpr ⟨⟨s, hs⟩, Or.inr rfl⟩
    exact ⟨fun h ↦ haprev (by rw [show a = (rec s hs).1 from h]; exact h1'),
      fun h ↦ haprev (by rw [show a = (rec s hs).2 from h]; exact h2'),
      fun h ↦ hbprev (Or.inr (by rw [show b = (rec s hs).1 from h]; exact h1')),
      fun h ↦ hbprev (Or.inr (by rw [show b = (rec s hs).2 from h]; exact h2'))⟩
  let hstep (t : (#I).ord.ToType)
      (rec : ∀ s, s < t → WeakPPointDeletion × WeakPPointDeletion) :
      WeakPPointDeletion × WeakPPointDeletion :=
    (hstep_ex t rec).choose
  have hstep_spec (t : (#I).ord.ToType)
      (rec : ∀ s, s < t → WeakPPointDeletion × WeakPPointDeletion) :
      (e t).val ∈ ((hstep t rec).1.val.val : Ultrafilter ℕ) ∧
      (e t).val ∈ ((hstep t rec).2.val.val : Ultrafilter ℕ) ∧
      (hstep t rec).1 ≠ (hstep t rec).2 ∧
      (∀ s (hs : s < t), (hstep t rec).1 ≠ (rec s hs).1 ∧ (hstep t rec).1 ≠ (rec s hs).2 ∧
        (hstep t rec).2 ≠ (rec s hs).1 ∧ (hstep t rec).2 ≠ (rec s hs).2) :=
    (hstep_ex t rec).choose_spec
  let F : (#I).ord.ToType → WeakPPointDeletion × WeakPPointDeletion :=
    WellFounded.fix (wellFounded_lt (α := (#I).ord.ToType)) hstep
  have hF_spec (t : (#I).ord.ToType) :
      (e t).val ∈ ((F t).1.val.val : Ultrafilter ℕ) ∧
      (e t).val ∈ ((F t).2.val.val : Ultrafilter ℕ) ∧
      (F t).1 ≠ (F t).2 ∧
      (∀ s, s < t → (F t).1 ≠ (F s).1 ∧ (F t).1 ≠ (F s).2 ∧
        (F t).2 ≠ (F s).1 ∧ (F t).2 ≠ (F s).2) := by
    have hEq : F t = hstep t (fun s _ ↦ F s) := WellFounded.fix_eq _ _ t
    rw [hEq]
    exact hstep_spec t (fun s _ ↦ F s)
  let A₀ : Set WeakPPointDeletion := {x | ∃ t : (#I).ord.ToType, x = (F t).1}
  let A : Set TopologyByExample.CoWeakPPointDeletion := of '' A₀
  let B : Set TopologyByExample.CoWeakPPointDeletion := Aᶜ
  have hB_mem (t : (#I).ord.ToType) : (F t).2 ∉ A₀ := by
    rintro ⟨s, hEq⟩
    rcases lt_trichotomy t s with hlt | rfl | hgt
    · exact (hF_spec s).2.2.2 t hlt |>.2.1 hEq.symm
    · exact (hF_spec t).2.2.1 hEq.symm
    · exact (hF_spec t).2.2.2 s hgt |>.2.2.1 hEq
  have hnot_comp_of (X₀ : Set TopologyByExample.CoWeakPPointDeletion)
      (hX₀ : ∀ t : (#I).ord.ToType, ∃ x ∈ of ⁻¹' X₀, (e t).val ∈ (x.val.val : Ultrafilter ℕ))
      (K : Set WeakPPointDeletion) (hK : IsCompact K) : ¬(of ⁻¹' X₀ ⊆ K) := by
    intro hsub
    have hKcl : IsClosed ((Subtype.val ∘ Subtype.val) '' K : Set (Ultrafilter ℕ)) :=
      (hK.image (continuous_subtypeVal.comp continuous_subtypeVal)).isClosed
    have hpnot : p ∉ (Subtype.val ∘ Subtype.val) '' K := by
      rintro ⟨x, -, hx⟩
      exact x.property (Subtype.ext hx)
    have hnbhd : ((Subtype.val ∘ Subtype.val) '' K)ᶜ ∈ 𝓝 p :=
      hKcl.isOpen_compl.mem_nhds hpnot
    obtain ⟨_, ⟨S, rfl⟩, hSp, hSsub⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hnbhd
    let t := e.symm ⟨S, hSp⟩
    obtain ⟨x, hxX, hxS⟩ := hX₀ t
    have hS_eq : (e t).val = S := congrArg Subtype.val (e.apply_symm_apply ⟨S, hSp⟩)
    rw [hS_eq] at hxS
    exact hSsub hxS ⟨x, hsub hxX, rfl⟩
  have hnot_comp_A := hnot_comp_of A fun t ↦
    ⟨(F t).1, ⟨(F t).1, ⟨t, rfl⟩, rfl⟩, (hF_spec t).1⟩
  have hnot_comp_B := hnot_comp_of B fun t ↦
    ⟨(F t).2, fun h ↦ by
      obtain ⟨x, hxA, hEq⟩ := h
      exact hB_mem t (of.injective hEq ▸ hxA), (hF_spec t).2.1⟩
  have hsubA : ¬A.Subsingleton := fun h ↦
    hnot_comp_A (of ⁻¹' A) (h.preimage of.injective).finite.isCompact Subset.rfl
  have hsubB : ¬B.Subsingleton := fun h ↦
    hnot_comp_B (of ⁻¹' B) (h.preimage of.injective).finite.isCompact Subset.rfl
  rcases hbic.partition_subsingleton A B (isPreconnected_of_not_subset_compact hnot_comp_A)
      (isPreconnected_of_not_subset_compact hnot_comp_B) disjoint_compl_right
      (union_compl_self A) with h | h
  · exact hsubA h
  · exact hsubB h

/-- `CoWeakPPointDeletion` does not have a countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.CoWeakPPointDeletion := by
  intro h
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  have hK : IsCompact (closure (of ⁻¹' D : Set WeakPPointDeletion)) :=
    WeakPPointDeletion.omegaBounded _ (hDc.preimage of.injective)
  have hnot_comp : ∀ L : Set WeakPPointDeletion, IsCompact L → ¬(of ⁻¹' Dᶜ ⊆ L) := by
    intro L hL hsub
    apply WeakPPointDeletion.not_compactSpace
    refine ⟨(hK.union hL).of_isClosed_subset isClosed_univ fun x _ ↦ ?_⟩
    by_cases hx : x ∈ of ⁻¹' D
    · exact Or.inl (subset_closure hx)
    · exact Or.inr (hsub hx)
  have hpreconn : IsPreconnected (Dᶜ : Set TopologyByExample.CoWeakPPointDeletion) :=
    isPreconnected_of_not_subset_compact hnot_comp
  have hsub : (Dᶜ : Set TopologyByExample.CoWeakPPointDeletion).Subsingleton :=
    hDtd Dᶜ Subset.rfl hpreconn
  exact hnot_comp (of ⁻¹' Dᶜ) (hsub.preimage of.injective).finite.isCompact Subset.rfl

/-- `CoWeakPPointDeletion` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace TopologyByExample.CoWeakPPointDeletion := by
  intro h
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  have hK : IsCompact (closure (of ⁻¹' D : Set WeakPPointDeletion)) :=
    WeakPPointDeletion.omegaBounded _ (hDc.preimage of.injective)
  have hcl : IsClosed (of '' closure (of ⁻¹' D : Set WeakPPointDeletion) :
      Set TopologyByExample.CoWeakPPointDeletion) :=
    closed_image hK
  have hsub : D ⊆ of '' closure (of ⁻¹' D : Set WeakPPointDeletion) := fun x hx ↦
    ⟨of.symm x, subset_closure (by simpa using hx), of.apply_symm_apply x⟩
  have huniv : of '' closure (of ⁻¹' D : Set WeakPPointDeletion) = univ :=
    eq_univ_of_subset (closure_minimal hsub hcl) hDd.closure_eq
  apply WeakPPointDeletion.not_compactSpace
  refine ⟨?_⟩
  have : closure (of ⁻¹' D : Set WeakPPointDeletion) = univ := by
    ext x
    simp only [mem_univ, iff_true]
    have : of x ∈ of '' closure (of ⁻¹' D : Set WeakPPointDeletion) := huniv ▸ mem_univ _
    obtain ⟨y, hy, hEq⟩ := this
    exact of.injective hEq ▸ hy
  rwa [← this]

/-- `CoWeakPPointDeletion` is of second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set TopologyByExample.CoWeakPPointDeletion) := by
  intro hm
  let : Nonempty TopologyByExample.CoWeakPPointDeletion := ⟨of (Classical.arbitrary _)⟩
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnwd, hScnt, hScov⟩ := hm
  have hcomp_of_nwd (F : Set TopologyByExample.CoWeakPPointDeletion) (hF : IsNowhereDense F) :
      IsCompact (of ⁻¹' closure F : Set WeakPPointDeletion) := by
    have hne : (closure F)ᶜ ≠ ∅ := by
      intro h
      have hcl_univ : closure F = univ := compl_empty_iff.mp h
      have hint : interior (closure F) = univ := by rw [hcl_univ, interior_univ]
      have : (univ : Set TopologyByExample.CoWeakPPointDeletion) = ∅ := hint.symm.trans hF
      exact (univ_nonempty (α := TopologyByExample.CoWeakPPointDeletion)).ne_empty this
    have hopen : IsOpen (closure F)ᶜ := isClosed_closure.isOpen_compl
    have := (show (closure F)ᶜ = ∅ ∨ IsCompact (of ⁻¹' (closure F)ᶜᶜ) from hopen).resolve_left hne
    simpa only [compl_compl] using this
  have hsigma : SigmaCompactSpace WeakPPointDeletion := by
    rw [← isSigmaCompact_univ_iff]
    let : Countable S := hScnt.to_subtype
    have huniv : (univ : Set WeakPPointDeletion) =
        ⋃ F : S, of ⁻¹' closure F.val := by
      ext x
      simp only [mem_univ, mem_iUnion, mem_preimage, true_iff]
      obtain ⟨F, hFS, hxF⟩ := mem_sUnion.mp (hScov (mem_univ (of x)))
      exact ⟨⟨F, hFS⟩, subset_closure hxF⟩
    rw [huniv]
    exact isSigmaCompact_iUnion _ fun F ↦
      (hcomp_of_nwd F.val (hSnwd F.val F.property)).isSigmaCompact
  have hlind : LindelofSpace WeakPPointDeletion := inferInstance
  apply WeakPPointDeletion.not_compactSpace
  refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_⟩
  classical
  obtain ⟨t, ht_cnt, ht_cov⟩ := hlind.isLindelof_univ.elim_countable_subcover U hUo hUcov
  rcases t.eq_empty_or_nonempty with rfl | ht_ne
  · exact ⟨∅, by simp at ht_cov⟩
  · let : Countable t := ht_cnt.to_subtype
    let : Nonempty t := ht_ne.to_subtype
    obtain ⟨g, hg_surj⟩ := exists_surjective_nat t
    obtain ⟨s, hs⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover
      (U := fun n : ℕ ↦ U (g n).val) (fun n ↦ hUo (g n).val)
      (ht_cov.trans (by
        intro x hx
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
        obtain ⟨n, hn⟩ := hg_surj ⟨i, hi⟩
        exact mem_iUnion.mpr ⟨n, hn ▸ hxi⟩))
    refine ⟨s.image (fun n ↦ (g n).val), hs.trans ?_⟩
    intro x hx
    obtain ⟨n, hns, hxn⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨(g n).val, Finset.mem_image_of_mem _ hns, hxn⟩

end CoWeakPPointDeletion

/-! ## 9. `CollapsedBernstein` -/

namespace CollapsedBernstein

private abbrev A : Set BernsteinPlane.carrier :=
  TopologyByExample.CollapsedBernstein.collapsedSet

/-- `CollapsedBernstein.Space` is separable. -/
theorem separableSpace : SeparableSpace TopologyByExample.CollapsedBernstein.Space := by
  have : SeparableSpace BernsteinPlane.carrier := inferInstance
  exact Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk

/-- `CollapsedBernstein.Space` is not first countable. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology TopologyByExample.CollapsedBernstein.Space := by
  intro h
  let : Infinite BernsteinPlane.carrier :=
    Cardinal.infinite_iff.mpr (BernsteinPlane.cardinal_carrier ▸ Cardinal.aleph0_lt_continuum.le)
  let : ConnectedSpace BernsteinPlane.carrier := ⟨inferInstance⟩
  have hspec := TopologyByExample.CollapsedBernstein.exists_set.choose_spec
  apply Collapse.not_firstCountableTopology hspec.2.1 (Subset.refl A)
    hspec.1 hspec.2.1 hspec.2.2 _ h
  rw [interior_eq_empty_of_isDiscrete hspec.2.2]
  exact Set.disjoint_empty _

/-- `CollapsedBernstein.Space` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace TopologyByExample.CollapsedBernstein.Space := by
  classical
  have hspec := TopologyByExample.CollapsedBernstein.exists_set.choose_spec
  refine ⟨fun S x hx ↦ ?_⟩
  by_cases hxS : x ∈ S
  · exact ⟨fun _ ↦ x, fun _ ↦ hxS, tendsto_const_nhds⟩
  · have hclosed_pre : ¬IsClosed (Collapse.mk A ⁻¹' S) →
        ∃ y ∈ closure (Collapse.mk A ⁻¹' S), Collapse.mk A y = x := by
      intro _
      by_contra hall
      push Not at hall
      have hsat : Collapse.mk A ⁻¹'
          (Collapse.mk A '' closure (Collapse.mk A ⁻¹' S)) =
          closure (Collapse.mk A ⁻¹' S) ∪
            (if (closure (Collapse.mk A ⁻¹' S) ∩ A).Nonempty then A else ∅) := by
        ext z
        simp only [mem_preimage, mem_image, mem_union]
        constructor
        · rintro ⟨w, hw, hEq⟩
          by_cases hwA : w ∈ A
          · have hzA : z ∈ A := by
              by_contra hz
              exact (Collapse.eq_of_mk_eq_mk_of_notMem hEq.symm hz ▸ hwA) |> fun h ↦ hz h
            have hne : (closure (Collapse.mk A ⁻¹' S) ∩ A).Nonempty := ⟨w, hw, hwA⟩
            exact Or.inr (by simp only [hne, ↓reduceIte, hzA])
          · exact Or.inl (Collapse.eq_of_mk_eq_mk_of_notMem hEq hwA ▸ hw)
        · rintro (hz | hz)
          · exact ⟨z, hz, rfl⟩
          · split_ifs at hz with hne
            · obtain ⟨w, hw, hwA⟩ := hne
              exact ⟨w, hw, Collapse.mk_eq_mk_of_mem hwA hz⟩
            · exact hz.elim
      have hcl_img : IsClosed (Collapse.mk A '' closure (Collapse.mk A ⁻¹' S)) := by
        rw [← Collapse.isQuotientMap_mk.isClosed_preimage, hsat]
        refine isClosed_closure.union ?_
        split_ifs
        · exact hspec.2.1
        · exact isClosed_empty
      have hSsub : S ⊆ Collapse.mk A '' closure (Collapse.mk A ⁻¹' S) := by
        intro z hz
        obtain ⟨w, rfl⟩ := Collapse.surjective_mk z
        exact ⟨w, subset_closure hz, rfl⟩
      obtain ⟨y, hy, hyx⟩ := closure_minimal hSsub hcl_img hx
      exact hall y hy hyx
    have hnotcl : ¬IsClosed (Collapse.mk A ⁻¹' S) := by
      intro hcl
      have hS_cl : IsClosed S := Collapse.isQuotientMap_mk.isClosed_preimage.mp hcl
      exact hxS (hS_cl.closure_eq ▸ hx)
    obtain ⟨y, hy, rfl⟩ := hclosed_pre hnotcl
    obtain ⟨u, huS, huTend⟩ := mem_closure_iff_seq_limit.mp hy
    exact ⟨fun n ↦ Collapse.mk A (u n), huS, (Collapse.continuous_mk.tendsto y).comp huTend⟩

/-- `CollapsedBernstein.Space` is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace TopologyByExample.CollapsedBernstein.Space := by
  intro hσ
  have hspec := TopologyByExample.CollapsedBernstein.exists_set.choose_spec
  let : Countable A := TopologyByExample.CollapsedBernstein.countable_collapsedSet.to_subtype
  have hAσ : IsSigmaCompact A := by
    simpa using isSigmaCompact_iUnion_of_isCompact (fun x : A ↦ {x.val})
      fun _ ↦ isCompact_singleton
  let F : ℕ → Set BernsteinPlane.carrier :=
    fun n ↦ {x | 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A}
  have hFA (n : ℕ) : F n ⊆ Aᶜ := fun x hx hxA ↦ by
    have hx' : 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A := hx
    rw [Metric.infDist_zero_of_mem hxA] at hx'
    exact (not_le.2 (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1))) hx'
  have hFσ (n : ℕ) : IsSigmaCompact (F n) := by
    have hFcl : IsClosed (F n) :=
      isClosed_le continuous_const (Metric.continuous_infDist_pt A)
    have hsat : Collapse.mk A ⁻¹' (Collapse.mk A '' F n) = F n := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro y ⟨x, hx, hxy⟩
      exact Collapse.eq_of_mk_eq_mk_of_notMem hxy (hFA n hx) ▸ hx
    have hcl_img : IsClosed (Collapse.mk A '' F n) := by
      rw [← Collapse.isQuotientMap_mk.isClosed_preimage, hsat]
      exact hFcl
    have himgσ : IsSigmaCompact (Collapse.mk A '' F n) :=
      IsSigmaCompact.of_isClosed_subset isSigmaCompact_univ hcl_img (subset_univ _)
    obtain ⟨K, hKc, hKu⟩ := himgσ
    have hsub : Collapse.mk A '' F n ⊆
        range fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val := by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨⟨x, hFA n hx⟩, rfl⟩
    have hKcomp (m : ℕ) : IsCompact
        (Subtype.val '' ((fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val) ⁻¹'
          K m) : Set BernsteinPlane.carrier) := by
      have hKsub : K m ⊆ range fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val :=
        (subset_iUnion K m).trans (hKu.symm ▸ hsub)
      exact (((Collapse.isOpenEmbedding_compl hspec.2.1).isInducing.isCompact_preimage_iff
        hKsub).mpr (hKc m)).image continuous_subtypeVal
    have hFeq : F n = ⋃ m, Subtype.val ''
        ((fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val) ⁻¹' K m) := by
      ext x
      simp only [mem_iUnion, mem_image, mem_preimage, Subtype.exists, exists_and_right,
        exists_eq_right]
      constructor
      · intro hx
        have : Collapse.mk A x ∈ ⋃ m, K m := hKu ▸ mem_image_of_mem _ hx
        obtain ⟨m, hm⟩ := mem_iUnion.mp this
        exact ⟨m, hFA n hx, hm⟩
      · rintro ⟨m, hxnot, hxm⟩
        have : Collapse.mk A x ∈ Collapse.mk A '' F n :=
          hKu.symm ▸ mem_iUnion.mpr ⟨m, hxm⟩
        rw [← hsat]
        exact this
    rw [hFeq]
    exact isSigmaCompact_iUnion_of_isCompact _ hKcomp
  have hU : ⋃ o : Option ℕ, o.elim A F = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ A
    · exact mem_iUnion.2 ⟨none, hx⟩
    · obtain ⟨n, hn⟩ :=
        exists_nat_one_div_lt ((hspec.2.1.notMem_iff_infDist_pos hspec.1.nonempty).1 hx)
      exact mem_iUnion.2 ⟨some n, hn.le⟩
  apply BernsteinPlane.not_sigmaCompactSpace
  rw [← isSigmaCompact_univ_iff, ← hU]
  exact isSigmaCompact_iUnion _ fun
    | none => hAσ
    | some n => hFσ n

/-- `CollapsedBernstein.Space` is meagre (not of second category). -/
theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.CollapsedBernstein.Space) := by
  rw [not_not]
  have hspec := TopologyByExample.CollapsedBernstein.exists_set.choose_spec
  obtain ⟨p₀, hp₀⟩ := hspec.1.nonempty
  have hmeagB : IsMeagre (univ : Set BernsteinPlane.carrier) :=
    of_not_not BernsteinPlane.not_secondCategory
  rw [isMeagre_iff_countable_union_isNowhereDense] at hmeagB
  obtain ⟨S, hSnwd, hScnt, hScov⟩ := hmeagB
  let f : ↥(Aᶜ) → TopologyByExample.CollapsedBernstein.Space :=
    fun x ↦ Collapse.mk A x.val
  have hf : IsOpenEmbedding f := Collapse.isOpenEmbedding_compl hspec.2.1
  have hrange_compl :
      ({Collapse.mk A p₀}ᶜ : Set TopologyByExample.CollapsedBernstein.Space) = range f :=
    (Collapse.range_compl hp₀).symm
  have huniv : (univ : Set TopologyByExample.CollapsedBernstein.Space) =
      {Collapse.mk A p₀} ∪ ⋃ F ∈ S, f '' (Subtype.val ⁻¹' F) := by
    ext z
    simp only [mem_univ, mem_union, mem_singleton_iff, mem_iUnion, true_iff]
    by_cases hz : z = Collapse.mk A p₀
    · exact Or.inl hz
    · have hz' : z ∈ range f := hrange_compl ▸ hz
      obtain ⟨⟨x, hx⟩, rfl⟩ := hz'
      obtain ⟨F, hFS, hxF⟩ := mem_sUnion.mp (hScov (mem_univ x))
      exact Or.inr ⟨F, hFS, ⟨x, hx⟩, hxF, rfl⟩
  rw [huniv]
  have hpt_nwd :
      IsNowhereDense ({Collapse.mk A p₀} : Set TopologyByExample.CollapsedBernstein.Space) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    apply eq_empty_of_forall_notMem
    intro z hz
    have hzeq : z = Collapse.mk A p₀ := interior_subset hz
    have hclopen :
        IsClopen ({Collapse.mk A p₀} : Set TopologyByExample.CollapsedBernstein.Space) := by
      refine ⟨isClosed_singleton, ?_⟩
      have : interior ({Collapse.mk A p₀} : Set TopologyByExample.CollapsedBernstein.Space) =
          {Collapse.mk A p₀} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr (hzeq ▸ hz))
      rw [← this]
      exact isOpen_interior
    have hall := hclopen.eq_univ (singleton_nonempty _)
    have hne : (Aᶜ : Set BernsteinPlane.carrier).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
      have hcnt : (univ : Set BernsteinPlane.carrier).Countable :=
        h ▸ TopologyByExample.CollapsedBernstein.countable_collapsedSet
      have hle : #BernsteinPlane.carrier ≤ ℵ₀ := by
        simpa only [Cardinal.le_aleph0_iff_subtype_countable, ofPred_mem_eq,
            Cardinal.mk_univ] using Cardinal.mk_le_aleph0_iff.mpr hcnt.to_subtype
      rw [BernsteinPlane.cardinal_carrier] at hle
      exact hle.not_gt Cardinal.aleph0_lt_continuum
    obtain ⟨x, hx⟩ := hne
    have : f ⟨x, hx⟩ ∈ ({Collapse.mk A p₀} : Set TopologyByExample.CollapsedBernstein.Space) :=
      hall ▸ mem_univ _
    have hmem : f ⟨x, hx⟩ ∈ range f := ⟨⟨x, hx⟩, rfl⟩
    rw [← hrange_compl] at hmem
    exact hmem this
  refine hpt_nwd.isMeagre.union ?_
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨(fun F ↦ f '' (Subtype.val ⁻¹' F)) '' S, ?_, hScnt.image _, ?_⟩
  · rintro _ ⟨F, hFS, rfl⟩
    rw [IsNowhereDense]
    apply eq_empty_of_forall_notMem
    intro z hz
    have hne_inter : (interior (closure (f '' (Subtype.val ⁻¹' F))) ∩ range f).Nonempty := by
      by_cases hz' : z ∈ range f
      · exact ⟨z, hz, hz'⟩
      · have hne_z : (interior (closure (f '' (Subtype.val ⁻¹' F))) ∩
            (f '' (Subtype.val ⁻¹' F))).Nonempty :=
          mem_closure_iff.mp (interior_subset hz) _ isOpen_interior hz
        obtain ⟨w, hw1, hw2⟩ := hne_z
        obtain ⟨u, -, rfl⟩ := hw2
        exact ⟨f u, hw1, ⟨u, rfl⟩⟩
    obtain ⟨_, hw1, ⟨u, rfl⟩⟩ := hne_inter
    have hu_int : u ∈ interior (f ⁻¹' closure (f '' (Subtype.val ⁻¹' F))) :=
      interior_maximal (preimage_mono interior_subset) (isOpen_interior.preimage hf.continuous) hw1
    have hpre_cl : f ⁻¹' closure (f '' (Subtype.val ⁻¹' F)) =
        closure (Subtype.val ⁻¹' F : Set ↥(Aᶜ)) :=
      (hf.isEmbedding.isInducing.closure_eq_preimage_closure_image _).symm
    rw [hpre_cl] at hu_int
    have hsub_cl : Subtype.val '' closure (Subtype.val ⁻¹' F : Set ↥(Aᶜ)) ⊆ closure F := by
      rintro _ ⟨v, hv, rfl⟩
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hv
      exact closure_mono (image_preimage_subset _ _) hv
    have hopen_B : IsOpen (Subtype.val ''
        interior (closure (Subtype.val ⁻¹' F : Set ↥(Aᶜ))) : Set BernsteinPlane.carrier) :=
      (IsOpen.isOpenEmbedding_subtypeVal hspec.2.1.isOpen_compl).isOpenMap _ isOpen_interior
    have hsub_B : (Subtype.val ''
        interior (closure (Subtype.val ⁻¹' F : Set ↥(Aᶜ))) : Set BernsteinPlane.carrier) ⊆
        closure F :=
      (image_mono interior_subset).trans hsub_cl
    have : u.val ∈ interior (closure F) :=
      interior_maximal hsub_B hopen_B ⟨u, hu_int, rfl⟩
    rw [hSnwd F hFS] at this
    exact this
  · intro z hz
    obtain ⟨F, hFS, hzF⟩ := mem_iUnion₂.mp hz
    exact mem_sUnion.mpr ⟨_, ⟨F, hFS, rfl⟩, hzF⟩

/-- `CollapsedBernstein.Space` does not have a countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.CollapsedBernstein.Space := by
  intro h
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  have hspec := TopologyByExample.CollapsedBernstein.exists_set.choose_spec
  have hpre_cnt : (Collapse.mk A ⁻¹' D ∪ A).Countable := by
    have h1 : (Collapse.mk A ⁻¹' D).Countable := by
      have hsub : Collapse.mk A ⁻¹' D ⊆
          A ∪ Subtype.val '' ((fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val) ⁻¹' D) := by
        intro x hx
        by_cases hxA : x ∈ A
        · exact Or.inl hxA
        · exact Or.inr ⟨⟨x, hxA⟩, hx, rfl⟩
      refine (TopologyByExample.CollapsedBernstein.countable_collapsedSet.union ?_).mono hsub
      exact (hDc.preimage (Collapse.isOpenEmbedding_compl hspec.2.1).injective).image _
    exact h1.union TopologyByExample.CollapsedBernstein.countable_collapsedSet
  have hnot_B :=
    Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
  exact hnot_B
    (by
      let : ConnectedSpace BernsteinPlane.carrier := ⟨inferInstance⟩
      refine ⟨⟨Collapse.mk A ⁻¹' D ∪ A, hpre_cnt, ?_⟩⟩
      intro S hSsub hSconn
      have hS_disj : Disjoint S A :=
        disjoint_left.mpr fun x hxS hxA ↦ hSsub hxS (Or.inr hxA)
      have hS_img_sub : Collapse.mk A '' S ⊆ Dᶜ := by
        rintro _ ⟨x, hxS, rfl⟩ hxD
        exact hSsub hxS (Or.inl hxD)
      have himg_ss : (Collapse.mk A '' S).Subsingleton :=
        hDtd _ hS_img_sub (hSconn.image _ Collapse.continuous_mk.continuousOn)
      intro x hx y hy
      have hEq : Collapse.mk A x = Collapse.mk A y :=
        himg_ss ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
      exact Collapse.eq_of_mk_eq_mk_of_notMem hEq (disjoint_left.mp hS_disj hx))

end CollapsedBernstein

/-! ## 10. `DoubleNovak` -/

namespace DoubleNovak

private theorem cardinal_eq : #TopologyByExample.DoubleNovak.Space = #NovakSpace.Carrier := by
  have hinf : ℵ₀ ≤ #NovakSpace.Carrier := by
    by_contra hlt
    push Not at hlt
    exact NovakSpace.not_cardinalityLessThanContinuum (hlt.trans Cardinal.aleph0_lt_continuum)
  apply le_antisymm
  · have hsurj : Function.Surjective (fun p : NovakSpace.Carrier × Bool ↦
        WithOrigins.chart (p := TopologyByExample.DoubleNovak.point) p.2 p.1) := fun q ↦ by
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk q
      exact ⟨(x, i), WithOrigins.chart_apply i x⟩
    calc #TopologyByExample.DoubleNovak.Space ≤ #(NovakSpace.Carrier × Bool) :=
          Cardinal.mk_le_of_surjective hsurj
      _ = #NovakSpace.Carrier * 2 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq,
          Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat]
      _ = #NovakSpace.Carrier :=
        Cardinal.mul_eq_left hinf
          ((by simp : (2 : Cardinal) ≤ ℵ₀).trans hinf) (by norm_num)
  · exact Cardinal.mk_le_of_injective
      (WithOrigins.isOpenEmbedding_chart (X := NovakSpace.Carrier)
        (p := TopologyByExample.DoubleNovak.point) (I := Bool) false).injective

/-- `DoubleNovak.Space` does not have cardinality less than continuum. -/
theorem not_cardinality_less_than_continuum : ¬(#TopologyByExample.DoubleNovak.Space < 𝔠) := by
  rw [cardinal_eq]
  exact NovakSpace.not_cardinalityLessThanContinuum

/-- `DoubleNovak.Space` does not have cardinality equal to continuum. -/
theorem not_cardinality_c : ¬(#TopologyByExample.DoubleNovak.Space = 𝔠) := by
  rw [cardinal_eq]
  exact NovakSpace.not_cardinalityContinuum

/-- `DoubleNovak.Space` has cardinality at most `2 ^ 𝔠`. -/
theorem cardinality_at_most_2_to_c : #TopologyByExample.DoubleNovak.Space ≤ 2 ^ 𝔠 := by
  rw [cardinal_eq]
  exact NovakSpace.cardinalityAtMostTwoToContinuum

/-- `DoubleNovak.Space` is separable. -/
theorem separableSpace : SeparableSpace TopologyByExample.DoubleNovak.Space := by
  have : SeparableSpace NovakSpace.Carrier := NovakSpace.separableSpace
  have := TopologyByExample.DoubleNovak.point_neBot
  exact WithOrigins.separableSpace

/-- `DoubleNovak.Space` is totally disconnected. -/
theorem totallyDisconnectedSpace :
    TotallyDisconnectedSpace TopologyByExample.DoubleNovak.Space := by
  refine ⟨fun s _ hs ↦ ?_⟩
  have hproj : IsPreconnected (WithOrigins.proj '' s : Set NovakSpace.Carrier) :=
    hs.image _ WithOrigins.continuous_proj.continuousOn
  have htd : TotallyDisconnectedSpace NovakSpace.Carrier := inferInstance
  have hss : (WithOrigins.proj '' s : Set NovakSpace.Carrier).Subsingleton :=
    htd.isTotallyDisconnected_univ _ (subset_univ _) hproj
  by_contra hnot
  rw [Set.not_subsingleton_iff] at hnot
  obtain ⟨a, ha, b, hb, hab⟩ := hnot
  have hpeq : WithOrigins.proj a = WithOrigins.proj b :=
    hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
  have hs_sub : s ⊆ {a, b} := by
    intro c hc
    have hc_eq : WithOrigins.proj c = WithOrigins.proj a :=
      hss ⟨c, hc, rfl⟩ ⟨a, ha, rfl⟩
    obtain ⟨xc, ic, rfl⟩ := WithOrigins.exists_mk c
    obtain ⟨xa, ia, rfl⟩ := WithOrigins.exists_mk a
    obtain ⟨xb, ib, rfl⟩ := WithOrigins.exists_mk b
    simp only [WithOrigins.proj_mk] at hpeq hc_eq
    subst hc_eq hpeq
    by_cases hxp : xc = TopologyByExample.DoubleNovak.point
    · cases ia <;> cases ib <;> cases ic <;> simp_all
    · exact Or.inl (WithOrigins.mk_eq_mk_of_ne hxp ic ia)
  have hfin_open_a : IsOpen ({b}ᶜ : Set TopologyByExample.DoubleNovak.Space) :=
    isClosed_singleton.isOpen_compl
  have hfin_open_b : IsOpen ({a}ᶜ : Set TopologyByExample.DoubleNovak.Space) :=
    isClosed_singleton.isOpen_compl
  have hcov : s ⊆ {b}ᶜ ∪ {a}ᶜ := by
    intro c _
    by_cases hca : c = a
    · exact Or.inl (hca ▸ hab)
    · exact Or.inr hca
  obtain ⟨c, hc, hcb, hca⟩ := hs {b}ᶜ {a}ᶜ hfin_open_a hfin_open_b hcov
    ⟨a, ha, hab⟩ ⟨b, hb, hab.symm⟩
  rcases hs_sub hc with rfl | rfl
  · exact hca rfl
  · exact hcb rfl

/-- `DoubleNovak.Space` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace TopologyByExample.DoubleNovak.Space := by
  intro h
  exact NovakSpace.not_scatteredSpace
    (ScatteredSpace.of_injective
      (WithOrigins.isOpenEmbedding_chart (X := NovakSpace.Carrier)
        (p := TopologyByExample.DoubleNovak.point) (I := Bool) false).injective
      (WithOrigins.continuous_chart (X := NovakSpace.Carrier)
        (p := TopologyByExample.DoubleNovak.point) (I := Bool) false))

/-- `DoubleNovak.Space` is of second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set TopologyByExample.DoubleNovak.Space) := by
  let pt : TopologyByExample.DoubleNovak.Space :=
    WithOrigins.chart (p := TopologyByExample.DoubleNovak.point) false (NovakSpace.nat 0)
  have hiso : IsOpen ({pt} : Set TopologyByExample.DoubleNovak.Space) := by
    have h := (WithOrigins.isOpenEmbedding_chart (X := NovakSpace.Carrier)
      (p := TopologyByExample.DoubleNovak.point) (I := Bool) false).isOpenMap _
      (NovakSpace.isOpen_singleton_nat 0)
    simpa [pt, image_singleton] using h
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnwd, -, hScov⟩ := hm
  obtain ⟨F, hFS, hmem⟩ := mem_sUnion.mp (hScov (mem_univ pt))
  have hsub : ({pt} : Set TopologyByExample.DoubleNovak.Space) ⊆ closure F :=
    singleton_subset_iff.mpr (subset_closure hmem)
  have hint : pt ∈ interior (closure F) := interior_maximal hsub hiso rfl
  rw [hSnwd F hFS] at hint
  exact hint

/-- `DoubleNovak.Space` is extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected TopologyByExample.DoubleNovak.Space := by
  refine ⟨fun U hUo ↦ ?_⟩
  let p := TopologyByExample.DoubleNovak.point
  let V : Set NovakSpace.Carrier :=
    {x | x ≠ p ∧ WithOrigins.chart (p := p) (I := Bool) false x ∈ U}
  have hVo : IsOpen V :=
    isClosed_singleton.isOpen_compl.inter (hUo.preimage (WithOrigins.continuous_chart false))
  have hcl_eq : closure U = WithOrigins.proj ⁻¹' closure V := by
    apply Subset.antisymm
    · refine closure_minimal ?_ (isClosed_closure.preimage WithOrigins.continuous_proj)
      intro q hqU
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk q
      rw [mem_preimage, WithOrigins.proj_mk]
      by_cases hxp : x = p
      · subst hxp
        rw [mem_closure_iff]
        intro W hWo hpW
        have hW' : W ∩ WithOrigins.chart (p := p) (I := Bool) i ⁻¹' U ∈ 𝓝 p :=
          inter_mem (hWo.mem_nhds hpW)
            ((hUo.preimage (WithOrigins.continuous_chart i)).mem_nhds
              (by simpa only [mem_preimage, WithOrigins.chart_apply] using hqU))
        have hne : (W ∩ WithOrigins.chart (p := p) (I := Bool) i ⁻¹' U ∩ {p}ᶜ).Nonempty := by
          have hmem : W ∩ WithOrigins.chart (p := p) (I := Bool) i ⁻¹' U ∈ 𝓝[≠] p :=
            mem_nhdsWithin_of_mem_nhds hW'
          have hself : ({p}ᶜ : Set NovakSpace.Carrier) ∈ 𝓝[≠] p := self_mem_nhdsWithin
          exact TopologyByExample.DoubleNovak.point_neBot.nonempty_of_mem (inter_mem hmem hself)
        obtain ⟨y, ⟨hyW, hyU⟩, hyne⟩ := hne
        refine ⟨y, hyW, hyne, ?_⟩
        rw [WithOrigins.chart_apply, WithOrigins.mk_eq_mk_of_ne hyne false i,
          ← WithOrigins.chart_apply]
        exact hyU
      · refine subset_closure ⟨hxp, ?_⟩
        rw [WithOrigins.chart_apply, WithOrigins.mk_eq_mk_of_ne hxp false i]
        exact hqU
    · intro q hq
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk q
      rw [mem_preimage, WithOrigins.proj_mk] at hq
      rw [mem_closure_iff]
      intro W hWo hqW
      have hpre : IsOpen (WithOrigins.chart (p := p) (I := Bool) i ⁻¹' W) :=
        hWo.preimage (WithOrigins.continuous_chart i)
      obtain ⟨y, hyW, hyne, hyU⟩ :=
        mem_closure_iff.mp hq _ hpre (by simpa [WithOrigins.chart_apply] using hqW)
      refine ⟨WithOrigins.mk y i, by simpa [WithOrigins.chart_apply] using hyW, ?_⟩
      rw [WithOrigins.mk_eq_mk_of_ne hyne i false, ← WithOrigins.chart_apply]
      exact hyU
  rw [hcl_eq]
  exact (NovakSpace.extremallyDisconnected.open_closure V hVo).preimage WithOrigins.continuous_proj

end DoubleNovak

/-! ## 11. `DispersionTailSolomonScattered` -/

namespace DispersionTailSolomonScattered

open SolomonSystem.Space

private theorem countable_solomon_support (a : Solomon.system.Middle) :
    (Solomon.system.support a).Countable := by
  have hseq := Solomon.family_leftSequence a.2.property
  obtain ⟨u, _, _, _, hs⟩ := hseq
  have hsub : (fun x : SolomonInterval ↦ (x : ℝ)) '' Solomon.system.support a ⊆
      range u ∪ Solomon.reflect (a.1 : ℝ) '' range u := by
    rintro _ ⟨x, hx, rfl⟩
    change (x : ℝ) ∈ Solomon.realSupport (a.1 : ℝ) a.2.val at hx
    unfold Solomon.realSupport at hx
    rwa [hs]
  have hcount : (range u ∪ Solomon.reflect (a.1 : ℝ) '' range u).Countable :=
    (countable_range u).union ((countable_range u).image _)
  have hpre : ((fun x : SolomonInterval ↦ (x : ℝ)) ⁻¹'
      ((fun x : SolomonInterval ↦ (x : ℝ)) '' Solomon.system.support a)).Countable :=
    (hcount.mono hsub).preimage Subtype.val_injective
  rwa [preimage_image_eq _ Subtype.val_injective] at hpre

private theorem solomon_firstCountableTopology : FirstCountableTopology SolomonScattered := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | isolated y =>
    have hopen : IsOpen ({isolated y} : Set SolomonScattered) := ⟨by simp, by simp⟩
    have : 𝓝 (isolated y : SolomonScattered) = pure (isolated y) :=
      le_antisymm (le_pure_iff.mpr (hopen.mem_nhds rfl)) (pure_le_nhds _)
    rw [this]
    infer_instance
  | middle a =>
    let S := Solomon.system.support a
    have hS : S.Countable := countable_solomon_support a
    let _ : Countable S := hS.to_subtype
    let B : Finset S → Set SolomonScattered :=
      fun F ↦ insert (middle a) (isolated '' (S \ (Subtype.val '' (F : Set S))))
    have hbasis : (𝓝 (middle a : SolomonScattered)).HasBasis (fun _ : Finset S ↦ True) B := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨F, _, hFU⟩ ↦ ?_⟩⟩
      · obtain ⟨V, hVU, hVopen, haV⟩ := mem_nhds_iff.mp hU
        have hfin : (S \ isolated ⁻¹' V).Finite := hVopen.1 a haV
        have hfinS : ((Subtype.val : S → SolomonInterval) ⁻¹' (S \ isolated ⁻¹' V)).Finite :=
          hfin.preimage Subtype.val_injective.injOn
        refine ⟨hfinS.toFinset, trivial, fun y hy ↦ hVU ?_⟩
        rcases hy with rfl | ⟨z, ⟨hzS, hznot⟩, rfl⟩
        · exact haV
        · by_contra hzV
          exact hznot ⟨⟨z, hzS⟩, hfinS.mem_toFinset.mpr ⟨hzS, hzV⟩, rfl⟩
      · have hBopen : IsOpen (B F) := by
          refine ⟨fun b hb ↦ ?_, fun hap ↦ by simp [B] at hap⟩
          rcases hb with hba | ⟨_, _, hz⟩
          · cases hba
            refine (F.finite_toSet.image Subtype.val).subset fun z hz ↦ ?_
            by_contra hzF
            exact hz.2 (Or.inr ⟨z, ⟨hz.1, hzF⟩, rfl⟩)
          · cases hz
        exact mem_of_superset (hBopen.mem_nhds (mem_insert _ _)) hFU
    exact hbasis.isCountablyGenerated
  | apex =>
    let B : ℕ → Set SolomonScattered := fun n ↦ {x | 1 - 1 / (n + 1 : ℝ) < height x}
    have hbasis : (𝓝 (apex : SolomonScattered)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨V, hVU, hVopen, hapV⟩ := mem_nhds_iff.mp hU
        obtain ⟨t, ht1, htV⟩ := hVopen.2 hapV
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr ht1)
        refine ⟨n, trivial, fun y hy ↦ hVU (htV y ?_)⟩
        have hy' : 1 - 1 / (n + 1 : ℝ) < height y := hy
        linarith
      · have hBopen : IsOpen (B n) := by
          refine ⟨fun a ha ↦ ?_, fun _ ↦ ⟨1 - 1 / (n + 1 : ℝ), by
              have : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
              linarith, fun _ hy ↦ hy⟩⟩
          have hconv := Solomon.system.converges a (Ioi (1 - 1 / (n + 1 : ℝ))) isOpen_Ioi ha
          exact hconv.subset fun z hz ↦ ⟨hz.1, hz.2⟩
        have hap : (apex : SolomonScattered) ∈ B n := by
          change 1 - 1 / (n + 1 : ℝ) < 1
          have : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
          linarith
        exact mem_of_superset (hBopen.mem_nhds hap) hn
    exact hbasis.isCountablyGenerated

/-- `DispersionTailSolomonScattered` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology DispersionTailSolomonScattered := by
  have hfc := solomon_firstCountableTopology
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | iso r n =>
    have hopen : IsOpen ({DispersionTail.iso r n} : Set DispersionTailSolomonScattered) :=
      DispersionTail.isOpen_singleton_iso r n
    have : 𝓝 (DispersionTail.iso r n : DispersionTailSolomonScattered) =
        pure (DispersionTail.iso r n) :=
      le_antisymm (le_pure_iff.mpr (hopen.mem_nhds rfl)) (pure_le_nhds _)
    rw [this]
    infer_instance
  | apex =>
    let W : Set DispersionTailSolomonScattered := {x | match x with
      | .lim _ => False
      | .iso _ _ => True
      | .apex => True}
    have hWo : IsOpen W := ⟨fun _ h ↦ False.elim h, fun _ _ _ ↦ trivial⟩
    have hbasis : (𝓝 (DispersionTail.apex : DispersionTailSolomonScattered)).HasBasis
        (fun _ : Unit ↦ True) (fun _ ↦ W) := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨_, _, hWU⟩ ↦
        mem_of_superset (hWo.mem_nhds trivial) hWU⟩⟩
      obtain ⟨V, hVU, hVo, hapV⟩ := mem_nhds_iff.mp hU
      refine ⟨(), trivial, fun y hy ↦ hVU ?_⟩
      cases y with
      | apex => exact hapV
      | iso r n => exact hVo.2 hapV r n
      | lim r => exact False.elim hy
    exact hbasis.isCountablyGenerated
  | lim r =>
    obtain ⟨B, hB⟩ := (𝓝 r).exists_antitone_basis
    let B' : ℕ × ℕ → Set DispersionTailSolomonScattered :=
      fun p ↦ {x | match x with
        | .lim r' => r' ∈ interior (B p.1)
        | .iso r' k => r' ∈ interior (B p.1) ∧ p.2 ≤ k
        | .apex => False}
    have hbasis : (𝓝 (DispersionTail.lim r : DispersionTailSolomonScattered)).HasBasis
        (fun _ : ℕ × ℕ ↦ True) B' := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨p, _, hpU⟩ ↦ ?_⟩⟩
      · obtain ⟨V, hVU, hVo, hrV⟩ := mem_nhds_iff.mp hU
        obtain ⟨W, hWo, hrW, hlimW, m, hisoW⟩ := hVo.1 r hrV
        obtain ⟨k, hk⟩ := hB.mem_iff.mp (hWo.mem_nhds hrW)
        refine ⟨(k, m), trivial, fun y hy ↦ hVU ?_⟩
        cases y with
        | lim r' => exact hlimW r' (hk (interior_subset hy))
        | iso r' n => exact hisoW r' (hk (interior_subset hy.1)) n hy.2
        | apex => exact False.elim hy
      · have hBo : IsOpen (B' p) :=
          ⟨fun r' hr' ↦ ⟨interior (B p.1), isOpen_interior, hr',
            fun _ h ↦ h, p.2, fun _ h _ hk ↦ ⟨h, hk⟩⟩, False.elim⟩
        have hrB : r ∈ interior (B p.1) :=
          mem_interior_iff_mem_nhds.mpr (hB.mem_of_mem (i := p.1) trivial)
        exact mem_of_superset (hBo.mem_nhds hrB) hpU
    exact hbasis.isCountablyGenerated

/-- `DispersionTailSolomonScattered` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace DispersionTailSolomonScattered := by
  intro hcoh
  let r₀ : SolomonScattered := SolomonSystem.Space.apex
  let K₁ : Set DispersionTailSolomonScattered :=
    {x | match x with
      | .lim _ => False
      | .iso _ _ => True
      | .apex => True}
  let K₂ : Set DispersionTailSolomonScattered :=
    insert (DispersionTail.lim r₀) (range (DispersionTail.iso r₀))
  have hK₁_open : IsOpen K₁ := ⟨fun _ h ↦ False.elim h, fun _ _ _ ↦ trivial⟩
  have hK₁ : IsCompact K₁ := by
    refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov (show DispersionTail.apex ∈ K₁ from trivial))
    refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
    cases y with
    | apex => exact hi
    | iso r n => exact (hUo i).2 hi r n
    | lim r => exact False.elim hy
  have hK₁_sat : IsSaturated K₁ :=
    Subset.antisymm (fun x hx ↦ hx K₁ ⟨hK₁_open, Subset.rfl⟩) (subset_saturation K₁)
  have hK₂ : IsCompact K₂ := by
    classical
    refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_insert _ _))
    obtain ⟨V, _, hr₀V, _, m, hiso⟩ := (hUo i₀).1 r₀ hi₀
    have hfin : (DispersionTail.iso r₀ '' {n : ℕ | n < m}).Finite := (finite_lt_nat m).image _
    obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo
      (Subset.trans (by rintro _ ⟨n, -, rfl⟩; exact Or.inr ⟨n, rfl⟩) hUcov)
    refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
    rcases hy with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hnm : m ≤ n
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hiso r₀ hr₀V n hnm⟩
      · have hmem : DispersionTail.iso r₀ n ∈ DispersionTail.iso r₀ '' {n : ℕ | n < m} :=
          ⟨n, not_le.mp hnm, rfl⟩
        obtain ⟨j, hjt, hjy⟩ := mem_iUnion₂.mp (ht hmem)
        exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hjt, hjy⟩
  have hK₂_sat : IsSaturated K₂ := by
    refine Subset.antisymm (fun y hy ↦ by_contra fun hny ↦ ?_) (subset_saturation K₂)
    cases y with
    | apex =>
      have hUo : IsOpen ({DispersionTail.apex}ᶜ : Set DispersionTailSolomonScattered) :=
        ⟨fun r _ ↦ ⟨univ, isOpen_univ, trivial, (fun _ _ h ↦ by cases h), 0,
          (fun _ _ _ _ h ↦ by cases h)⟩, fun h ↦ (h rfl).elim⟩
      have hsub : K₂ ⊆ ({DispersionTail.apex}ᶜ : Set DispersionTailSolomonScattered) := by
        rintro _ (rfl | ⟨n, rfl⟩) h <;> cases h
      exact (hy _ ⟨hUo, hsub⟩) rfl
    | iso r n =>
      let U : Set DispersionTailSolomonScattered :=
        {x | x ≠ DispersionTail.apex ∧ x ≠ DispersionTail.iso r n}
      have hUo : IsOpen U := DispersionTail.isOpen_compl_apex_and_iso r n
      have hsub : K₂ ⊆ U := by
        intro z hz
        refine ⟨?_, fun h ↦ hny (h ▸ hz)⟩
        rcases hz with rfl | ⟨_, rfl⟩ <;> intro h <;> cases h
      exact (hy U ⟨hUo, hsub⟩).2 rfl
    | lim r =>
      have hne : r ≠ r₀ := fun h ↦ hny (Or.inl (congrArg DispersionTail.lim h))
      obtain ⟨V, W, hVo, hWo, hrV, hr₀W, hdisj⟩ := t2_separation hne
      have hsub : K₂ ⊆ DispersionTail.liftSet W := by
        rintro _ (rfl | ⟨n, rfl⟩)
        · exact hr₀W
        · exact hr₀W
      exact disjoint_left.mp hdisj hrV (hy _ ⟨DispersionTail.isOpen_liftSet hWo, hsub⟩)
  have hKinter : IsCompact (K₁ ∩ K₂) := hcoh.isCompact_inter K₁ K₂ hK₁ hK₁_sat hK₂ hK₂_sat
  have heq : K₁ ∩ K₂ = range (DispersionTail.iso r₀) := by
    ext y
    simp only [K₁, K₂, mem_inter_iff, mem_insert_iff, mem_range]
    constructor
    · rintro ⟨h1, rfl | h2⟩
      · exact False.elim h1
      · exact h2
    · rintro ⟨n, rfl⟩
      exact ⟨trivial, Or.inr ⟨n, rfl⟩⟩
  rw [heq] at hKinter
  obtain ⟨t, ht⟩ := hKinter.elim_finite_subcover
    (fun n : ℕ ↦ ({DispersionTail.iso r₀ n} : Set DispersionTailSolomonScattered))
    (fun n ↦ DispersionTail.isOpen_singleton_iso r₀ n)
    (by rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n, rfl⟩)
  let N := t.sup id + 1
  have hN : DispersionTail.iso r₀ N ∈ ⋃ n ∈ t, ({DispersionTail.iso r₀ n} : Set _) :=
    ht ⟨N, rfl⟩
  obtain ⟨n, hnt, hEq⟩ := mem_iUnion₂.mp hN
  have : N = n := by cases hEq; rfl
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  omega

/-- `DispersionTailSolomonScattered` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set DispersionTailSolomonScattered),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let f : SolomonScattered → Set DispersionTailSolomonScattered :=
    fun r ↦ {DispersionTail.iso r 0}
  have hf_inj : Function.Injective f := fun r₁ r₂ h ↦ by
    have hmem : DispersionTail.iso r₁ 0 ∈ f r₁ := rfl
    rw [h] at hmem
    cases hmem; rfl
  have hcnt : (range f).Countable := hccc (range f)
    (by rintro _ ⟨r, rfl⟩; exact ⟨DispersionTail.isOpen_singleton_iso r 0, singleton_nonempty _⟩)
    (by
      rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne
      exact disjoint_singleton.mpr fun h ↦ hne (by cases h; rfl))
  have hS_cnt : (univ : Set SolomonScattered).Countable := by
    have : (range f).Countable := hcnt
    have hpre : (f ⁻¹' range f).Countable := this.preimage hf_inj
    simpa only [preimage_range] using hpre
  have hle : #SolomonScattered ≤ ℵ₀ := by
    simpa only [Cardinal.mk_univ] using Cardinal.mk_le_aleph0_iff.mpr hS_cnt.to_subtype
  have hlt : #SolomonScattered < 𝔠 := hle.trans_lt Cardinal.aleph0_lt_continuum
  have hge : 𝔠 ≤ #SolomonScattered := by
    calc 𝔠 = #(Ioo (0 : ℝ) 1) := (Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)).symm
      _ ≤ #SolomonScattered :=
        Cardinal.mk_le_of_injective
          (f := fun x : Ioo (0 : ℝ) 1 ↦ (isolated (⟨x.val, x.property⟩ : SolomonInterval) :
            SolomonScattered))
          fun x y h ↦ Subtype.ext (congrArg Subtype.val (isolated.inj h))
  exact hlt.not_ge hge

private theorem exists_closed_discrete_solomon (t : ℝ) (ht : t < 1) :
    ∃ D : Set SolomonScattered, D.Infinite ∧ IsClosed D ∧ IsDiscrete D ∧
      ∀ x ∈ D, t < height x := by
  let t' : ℝ := (max t 0 + 1) / 2
  have ht'_pos : 0 < t' := by
    have : 0 ≤ max t 0 := le_max_right t 0
    dsimp only [t']; linarith
  have ht'_lt : t' < 1 := by
    have : max t 0 < 1 := max_lt ht (by norm_num)
    dsimp only [t']; linarith
  have ht_lt' : t < t' := by
    have : t ≤ max t 0 := le_max_left t 0
    have : max t 0 < 1 := max_lt ht (by norm_num)
    dsimp only [t']; linarith
  let D : Set SolomonScattered :=
    {x | ∃ a : Solomon.system.Middle, x = middle a ∧ t' < (a.1 : ℝ) ∧ (a.1 : ℝ) < (t' + 1) / 2}
  have hDcl : IsClosed D := by
    rw [← isOpen_compl_iff]
    refine ⟨fun a ha ↦ ?_, fun _ ↦ ⟨(t' + 1) / 2, by linarith, fun y hy hD ↦ ?_⟩⟩
    · refine Set.finite_empty.subset fun z hz ↦ ?_
      exact (hz.2 (by rintro ⟨b, hEq, -⟩; cases hEq)).elim
    · obtain ⟨a, rfl, -, hlt⟩ := hD
      have : (t' + 1) / 2 < (a.1 : ℝ) := hy
      linarith
  have hDdisc : IsDiscrete D := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨a, rfl, ha1, ha2⟩
    let U : Set SolomonScattered :=
      insert (middle a) (isolated '' Solomon.system.support a)
    have hUo : IsOpen U := by
      refine ⟨fun b hb ↦ ?_, fun hap ↦ by simp [U] at hap⟩
      rcases hb with hba | ⟨_, _, h⟩
      · have : b = a := by injection hba
        subst this
        refine Set.finite_empty.subset fun z hz ↦ ?_
        exact (hz.2 (Or.inr ⟨z, hz.1, rfl⟩)).elim
      · cases h
    refine ⟨U, hUo, ?_⟩
    ext y
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hyU, ⟨b, rfl, -, -⟩⟩
      rcases hyU with hEq | ⟨_, _, hEq⟩
      · exact hEq
      · cases hEq
    · rintro rfl
      exact ⟨mem_insert _ _, ⟨a, rfl, ha1, ha2⟩⟩
  have hmid (x : ℝ) (hx0 : 0 < x) (hx1 : x < 1) :
      ∃ a : Solomon.system.Middle, (a.1 : ℝ) = x := by
    let r : SolomonInterval := ⟨x, hx0, hx1⟩
    let d : ℝ := min x (1 - x)
    have hd_pos : 0 < d := lt_min hx0 (by linarith)
    let u : ℕ → ℝ := fun n ↦ x - d / ((n : ℝ) + 2)
    have hu_ls : Solomon.LeftSequence r (range u) := by
      refine ⟨u, ?_, ?_, ?_, rfl⟩
      · intro m n hmn
        dsimp only [u]
        have hlt : d / ((n : ℝ) + 2) < d / ((m : ℝ) + 2) :=
          div_lt_div_of_pos_left hd_pos (by positivity)
            (by exact_mod_cast Nat.add_lt_add_right hmn 2)
        linarith
      · intro n
        dsimp only [u]
        have hpos : 0 < d / ((n : ℝ) + 2) := by positivity
        have hlt : d / ((n : ℝ) + 2) < d := div_lt_self hd_pos (by linarith)
        exact ⟨by linarith, by linarith⟩
      · have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
          tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
        have h2 : Tendsto (fun n : ℕ ↦ d / ((n : ℝ) + 2)) atTop (𝓝 0) :=
          tendsto_const_nhds.div_atTop h1
        have h3 := tendsto_const_nhds (x := x).sub h2
        simpa only [sub_zero] using h3
    obtain ⟨s, hs, -⟩ := Solomon.family_meets hu_ls
    exact ⟨⟨r, ⟨s, hs⟩⟩, rfl⟩
  have hDinf : D.Infinite := by
    let g : ℕ → ℝ := fun n ↦ t' + (1 - t') / (2 * ((n : ℝ) + 2))
    have hg_inj : Function.Injective g := by
      intro m n h
      have h1 : (1 - t') / (2 * ((m : ℝ) + 2)) = (1 - t') / (2 * ((n : ℝ) + 2)) := by
        dsimp only [g] at h; linarith
      have hpos : (0 : ℝ) < 1 - t' := by linarith
      have h2 : 2 * ((m : ℝ) + 2) = 2 * ((n : ℝ) + 2) := by
        have := (div_eq_div_iff (by positivity) (by positivity)).mp h1
        nlinarith
      exact_mod_cast (by linarith : (m : ℝ) = n)
    have hg_mem (n : ℕ) : t' < g n ∧ g n < (t' + 1) / 2 := by
      have hpos : (0 : ℝ) < 1 - t' := by linarith
      have h2 : (2 : ℝ) < 2 * ((n : ℝ) + 2) := by linarith
      constructor
      · dsimp only [g]
        have : (0 : ℝ) < (1 - t') / (2 * ((n : ℝ) + 2)) := by positivity
        linarith
      · dsimp only [g]
        have hlt_div : (1 - t') / (2 * ((n : ℝ) + 2)) < (1 - t') / 2 :=
          div_lt_div_of_pos_left hpos (by positivity) h2
        linarith
    choose a ha using fun n ↦ hmid (g n) (by linarith [(hg_mem n).1]) (by linarith [(hg_mem n).2])
    have hinj : Function.Injective (fun n ↦ (middle (a n) : SolomonScattered)) := by
      intro m n h
      have h1 : a m = a n := by injection h
      exact hg_inj (by rw [← ha m, ← ha n, h1])
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨a n, rfl, ha n ▸ (hg_mem n).1, ha n ▸ (hg_mem n).2⟩
  refine ⟨D, hDinf, hDcl, hDdisc, ?_⟩
  rintro _ ⟨a, rfl, h1, -⟩
  change t < (a.1 : ℝ)
  linarith

/-- `DispersionTailSolomonScattered` is not limit point compact. -/
theorem not_limitPointCompact :
    ¬∀ s : Set DispersionTailSolomonScattered, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  obtain ⟨D, hDinf, hDcl, hDdisc, -⟩ := exists_closed_discrete_solomon 0 (by norm_num)
  have hcl : IsClosed (DispersionTail.lim '' D : Set DispersionTailSolomonScattered) :=
    DispersionTail.isClosedEmbedding_lim.isClosedMap D hDcl
  obtain ⟨x, hx⟩ := h (DispersionTail.lim '' D) (hDinf.image DispersionTail.lim_injective.injOn)
  have hxcl : x ∈ closure (DispersionTail.lim '' D) :=
    mem_closure_iff_nhds.mpr fun U hU ↦
      let ⟨y, ⟨hyU, hyD⟩, _⟩ := accPt_iff_nhds.mp hx U hU
      ⟨y, hyU, hyD⟩
  have hxD : x ∈ DispersionTail.lim '' D := hcl.closure_eq ▸ hxcl
  obtain ⟨r, hrD, rfl⟩ := hxD
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hDdisc
  obtain ⟨U, hUo, hUD⟩ := hDdisc r hrD
  let W : Set DispersionTailSolomonScattered := DispersionTail.liftSet U
  have hWo : IsOpen W := DispersionTail.isOpen_liftSet hUo
  have hrW : DispersionTail.lim r ∈ W := by
    have : r ∈ U ∩ D := by rw [hUD]; rfl
    exact this.1
  obtain ⟨y, ⟨hyW, hyD⟩, hyne⟩ := accPt_iff_nhds.mp hx W (hWo.mem_nhds hrW)
  obtain ⟨r', hr'D, rfl⟩ := hyD
  have hr'U : r' ∈ U := hyW
  have : r' ∈ ({r} : Set SolomonScattered) := hUD ▸ ⟨hr'U, hr'D⟩
  exact hyne (congrArg DispersionTail.lim this)

/-- `DispersionTailSolomonScattered` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace DispersionTailSolomonScattered := by
  intro hlind
  have hS_lind : LindelofSpace SolomonScattered := by
    rw [← isLindelof_univ_iff (X := SolomonScattered)]
    have hcomp : IsLindelof (DispersionTail.lim '' (univ : Set SolomonScattered)) := by
      rw [image_univ]
      exact DispersionTail.isClosedEmbedding_lim.isClosed_range.isLindelof
    exact DispersionTail.isClosedEmbedding_lim.isInducing.isLindelof_iff.mpr hcomp
  have hpara : ParacompactSpace SolomonScattered :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact SolomonScattered.not_normalSpace normalSpace_of_paracompactSpace_of_regularSpace

/-- `DispersionTailSolomonScattered` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace DispersionTailSolomonScattered := by
  intro hwlc
  obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds
    (DispersionTail.lim (SolomonSystem.Space.apex : SolomonScattered))
  obtain ⟨U, hUK, hUo, hapU⟩ := mem_nhds_iff.mp hKn
  obtain ⟨V, hVo, hapV, hlimV, -, -⟩ := hUo.1 SolomonSystem.Space.apex hapU
  obtain ⟨t, ht1, htV⟩ := hVo.2 hapV
  obtain ⟨D, hDinf, hDcl, hDdisc, hDgt⟩ := exists_closed_discrete_solomon t ht1
  have hDK : DispersionTail.lim '' D ⊆ K := by
    rintro _ ⟨r, hrD, rfl⟩
    exact hUK (hlimV r (htV r (hDgt r hrD)))
  have hDcomp : IsCompact D := by
    have himg : IsCompact (DispersionTail.lim '' D : Set DispersionTailSolomonScattered) :=
      hKc.of_isClosed_subset (DispersionTail.isClosedEmbedding_lim.isClosedMap D hDcl) hDK
    exact (DispersionTail.isClosedEmbedding_lim.isInducing.isCompact_iff).mpr himg
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hDdisc
  choose U_of hUo_of hUD_of using hDdisc
  obtain ⟨s, hs⟩ := hDcomp.elim_finite_subcover (fun x : D ↦ U_of x.val x.property)
    (fun x ↦ hUo_of x.val x.property)
    (fun r hr ↦ mem_iUnion.mpr ⟨⟨r, hr⟩, by
      have : r ∈ U_of r hr ∩ D := by rw [hUD_of r hr]; rfl
      exact this.1⟩)
  apply hDinf
  refine (s.finite_toSet.image Subtype.val).subset fun r hr ↦ ?_
  obtain ⟨x, hxs, hrx⟩ := mem_iUnion₂.mp (hs hr)
  have hreq : r = x.val := by
    have : r ∈ ({x.val} : Set SolomonScattered) := hUD_of x.val x.property ▸ ⟨hrx, hr⟩
    exact this
  exact hreq ▸ ⟨x, hxs, rfl⟩

/-- `DispersionTailSolomonScattered` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace DispersionTailSolomonScattered := by
  intro hsr
  rw [semiregularSpace_iff] at hsr
  let U : Set DispersionTailSolomonScattered :=
    ({DispersionTail.lim (SolomonSystem.Space.apex : SolomonScattered)}ᶜ)
  have hUo : IsOpen U := by
    refine ⟨fun r hr ↦ ?_, fun _ _ _ h ↦ by cases h⟩
    have hne : r ≠ SolomonSystem.Space.apex := fun h ↦ hr (by simp only [h, mem_singleton_iff])
    obtain ⟨V, W, hVo, hWo, hrV, hapW, hdisj⟩ := t2_separation hne
    refine ⟨V, hVo, hrV, fun r' hr' hEq ↦ ?_, 0, fun _ _ _ _ h ↦ by cases h⟩
    have : r' = SolomonSystem.Space.apex := by cases hEq; rfl
    exact disjoint_left.mp hdisj hr' (this ▸ hapW)
  have hapU : (DispersionTail.apex : DispersionTailSolomonScattered) ∈ U := by
    intro h; cases h
  obtain ⟨W, hWreg, hapW, hWU⟩ := hsr.mem_nhds_iff.mp (hUo.mem_nhds hapU)
  have hWo : IsOpen W := hWreg ▸ isOpen_interior
  have hclW : closure W = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    cases y with
    | apex => exact subset_closure hapW
    | iso r n => exact subset_closure (hWo.2 hapW r n)
    | lim r =>
      rw [mem_closure_iff]
      intro V hVo hrV
      obtain ⟨V₀, _, hrV₀, _, m, hiso⟩ := hVo.1 r hrV
      exact ⟨DispersionTail.iso r m, hiso r hrV₀ m le_rfl, hWo.2 hapW r m⟩
  have hWuniv : W = univ := by
    rw [← hWreg, hclW, interior_univ]
  have : DispersionTail.lim (SolomonSystem.Space.apex : SolomonScattered) ∈ U :=
    hWU (hWuniv ▸ mem_univ _)
  exact this rfl

/-- `DispersionTailSolomonScattered` does not have a σ-locally finite base. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase DispersionTailSolomonScattered := by
  intro h
  have hS : SigmaLocallyFiniteBase SolomonScattered :=
    sigmaLocallyFiniteBase_of_isInducing DispersionTail.isClosedEmbedding_lim.isInducing
  have hpm : PseudoMetrizableSpace SolomonScattered :=
    pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
  have hpara : ParacompactSpace SolomonScattered := paracompactSpace_of_pseudoMetrizableSpace
  exact SolomonScattered.not_normalSpace normalSpace_of_paracompactSpace_of_regularSpace

end DispersionTailSolomonScattered

/-! ## 12. `HewittStarIndiscreteLoop` -/

namespace HewittStarIndiscreteLoop

open HewittBaseCondensation DoubleJones

/-- `HewittStarIndiscreteLoop` has cardinality `𝔠`. -/
theorem cardinal_eq_continuum : #TopologyByExample.HewittStarIndiscreteLoop = 𝔠 := by
  have hC : #Circle = 𝔠 := by
    apply le_antisymm
    · calc #Circle ≤ #ℂ := Cardinal.mk_subtype_le _
        _ = #(ℝ × ℝ) := Cardinal.mk_congr Complex.equivRealProd
        _ = 𝔠 := by
          rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
            Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
    · calc 𝔠 = #(Ioo (0 : ℝ) 1) := (Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)).symm
        _ ≤ #Circle := by
          refine Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦ Circle.exp t.val) ?_
          intro a b h
          have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
          exact Subtype.ext (Circle.exp_injOn_Icc hlt
            ⟨a.property.1.le, a.property.2.le⟩ ⟨b.property.1.le, b.property.2.le⟩ h)
  have hCR : #(Circle ⊕ ℝ) = 𝔠 := by
    rw [Cardinal.mk_sum, hC, Cardinal.mk_real, Cardinal.lift_uzero,
      Cardinal.add_eq_self Cardinal.aleph0_le_continuum]
  have hBase : #TopologyByExample.HewittStarIndiscreteLoop.BaseSpace = 𝔠 := by
    let e : TopologyByExample.HewittStarIndiscreteLoop.BaseSpace ≃ RawPoint Circle :=
      { toFun := Condensed.toRaw
        invFun := Condensed.mk
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl }
    rw [Cardinal.mk_congr e, cardinal_rawPoint, hCR]
  let e2 : TopologyByExample.HewittStarIndiscreteLoop ≃
      Option TopologyByExample.HewittStarIndiscreteLoop.BaseSpace :=
    { toFun := fun
        | .of x => some x
        | .twin => none
      invFun := fun
        | some x => .of x
        | none => .twin
      left_inv := fun
        | .of _ => rfl
        | .twin => rfl
      right_inv := fun
        | some _ => rfl
        | none => rfl }
  rw [Cardinal.mk_congr e2, Cardinal.mk_option, hBase,
    Cardinal.add_one_eq Cardinal.aleph0_le_continuum]

/-- `HewittStarIndiscreteLoop` is coherent: compact saturated subsets are preimages of compact
subsets of the Hausdorff space `BaseSpace`. -/
theorem coherentSpace : CoherentSpace TopologyByExample.HewittStarIndiscreteLoop := by
  have hcomp_of_proj {K : Set TopologyByExample.HewittStarIndiscreteLoop}
      (hK : IsCompact (TopologyByExample.HewittStarIndiscreteLoop.proj '' K)) : IsCompact K := by
    rw [isCompact_iff_finite_subcover] at hK ⊢
    intro ι U hUo hUcov
    have hpre (i : ι) : ∃ V : Set TopologyByExample.HewittStarIndiscreteLoop.BaseSpace,
        IsOpen V ∧ TopologyByExample.HewittStarIndiscreteLoop.proj ⁻¹' V = U i :=
      isOpen_induced_iff.mp (hUo i)
    choose V hVo hVeq using hpre
    obtain ⟨t, ht⟩ := hK V hVo (by
      rintro _ ⟨x, hxK, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov hxK)
      exact mem_iUnion.mpr ⟨i, by rw [← mem_preimage, hVeq i]; exact hi⟩)
    refine ⟨t, fun x hxK ↦ ?_⟩
    obtain ⟨i, hit, hix⟩ := mem_iUnion₂.mp (ht ⟨x, hxK, rfl⟩)
    exact mem_iUnion₂.mpr ⟨i, hit, by rw [← hVeq i]; exact hix⟩
  have hsat_pre {K : Set TopologyByExample.HewittStarIndiscreteLoop} (hKsat : IsSaturated K) :
      TopologyByExample.HewittStarIndiscreteLoop.proj ⁻¹'
        (TopologyByExample.HewittStarIndiscreteLoop.proj '' K) = K := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨y, hyK, hxy⟩
    rw [← hKsat]
    intro U ⟨hUo, hKU⟩
    obtain ⟨V, -, rfl⟩ := isOpen_induced_iff.mp hUo
    exact show TopologyByExample.HewittStarIndiscreteLoop.proj x ∈ V from hxy ▸ hKU hyK
  refine ⟨fun K₁ K₂ hK₁ hK₁s hK₂ hK₂s ↦ ?_⟩
  apply hcomp_of_proj
  have hinter : TopologyByExample.HewittStarIndiscreteLoop.proj '' (K₁ ∩ K₂) =
      (TopologyByExample.HewittStarIndiscreteLoop.proj '' K₁) ∩
      (TopologyByExample.HewittStarIndiscreteLoop.proj '' K₂) := by
    refine Subset.antisymm (image_inter_subset _ _ _) ?_
    rintro z ⟨⟨x₁, hx₁, rfl⟩, ⟨x₂, hx₂, hEq⟩⟩
    have hx₁K₂ : x₁ ∈ K₂ := by
      rw [← hsat_pre hK₂s]
      exact ⟨x₂, hx₂, hEq⟩
    exact ⟨x₁, ⟨hx₁, hx₁K₂⟩, rfl⟩
  rw [hinter]
  exact (hK₁.image TopologyByExample.HewittStarIndiscreteLoop.continuous_proj).inter
    (hK₂.image TopologyByExample.HewittStarIndiscreteLoop.continuous_proj)

private theorem cork_isClosedEmbedding (i : Circle ⊕ ℝ) :
    IsClosedEmbedding
      (fun w : Niemytzki ↦ TopologyByExample.HewittStarIndiscreteLoop.of
        (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach 0 ⟨i, w⟩)) := by
  let g : Niemytzki → TopologyByExample.HewittStarIndiscreteLoop.BaseSpace :=
    fun w ↦ bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach 0 ⟨i, w⟩
  have hg : IsClosedEmbedding g := by
    have hband := closedEmbedding_bandMap
      (attach := TopologyByExample.HewittStarIndiscreteLoop.starAttach) 0
    let ι_mk : Niemytzki → (_ : Circle ⊕ ℝ) × Niemytzki := fun w ↦ ⟨i, w⟩
    have hι_inj : Function.Injective ι_mk := fun _ _ h ↦ eq_of_heq (Sigma.mk.inj_iff.mp h).2
    have hslice : IsClosedEmbedding ι_mk :=
      IsClosedEmbedding.of_continuous_injective_isClosedMap
        (continuous_sigmaMk (σ := fun _ : Circle ⊕ ℝ ↦ Niemytzki) (i := i)) hι_inj
        (fun F hF ↦ by
          rw [isClosed_sigma_iff]
          intro j
          by_cases hji : j = i
          · subst hji
            have : (fun w : Niemytzki ↦ (⟨j, w⟩ : (_ : Circle ⊕ ℝ) × Niemytzki)) ⁻¹'
                (ι_mk '' F) = F := preimage_image_eq F hι_inj
            rw [this]; exact hF
          · have : (fun w : Niemytzki ↦ (⟨j, w⟩ : (_ : Circle ⊕ ℝ) × Niemytzki)) ⁻¹'
                (ι_mk '' F) = ∅ := by
              ext w
              simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
              rintro ⟨_, -, h⟩
              exact hji (Sigma.mk.inj_iff.mp h).1.symm
            rw [this]; exact isClosed_empty)
    exact hband.comp hslice
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (TopologyByExample.HewittStarIndiscreteLoop.continuous_of.comp hg.continuous)
    (TopologyByExample.HewittStarIndiscreteLoop.of_injective.comp hg.injective) fun F hF ↦ ?_
  have hcl : IsClosed (g '' F) := hg.isClosedMap F hF
  have hpre : TopologyByExample.HewittStarIndiscreteLoop.proj ⁻¹' (g '' F) =
      (fun w ↦ TopologyByExample.HewittStarIndiscreteLoop.of (g w)) '' F := by
    ext x
    cases x with
    | of z =>
      simp only [mem_preimage, TopologyByExample.HewittStarIndiscreteLoop.proj, mem_image]
      constructor
      · rintro ⟨w, hw, rfl⟩; exact ⟨w, hw, rfl⟩
      · rintro ⟨w, hw, hEq⟩
        exact ⟨w, hw, TopologyByExample.HewittStarIndiscreteLoop.of_injective hEq⟩
    | twin =>
      simp only [mem_preimage, TopologyByExample.HewittStarIndiscreteLoop.proj, mem_image]
      constructor
      · rintro ⟨w, -, hEq⟩
        have := congrArg Condensed.toRaw hEq
        simp [g, bandMap, copy, DoubleJones.Data.chart,
          TopologyByExample.HewittStarIndiscreteLoop.blownPt, base] at this
      · rintro ⟨w, -, hEq⟩
        cases hEq
  rw [← hpre]
  exact hcl.preimage TopologyByExample.HewittStarIndiscreteLoop.continuous_proj

private def cccTpos : Set BernsteinNiemytzkiCorkscrew.Space :=
  {t | match t with
    | .pos => True
    | .neg => False
    | .point k _ => 10 ≤ k}

private def cccTneg : Set BernsteinNiemytzkiCorkscrew.Space :=
  {t | match t with
    | .neg => True
    | .pos => False
    | .point k _ => k ≤ -10}

private def cccS₀ : Set BernsteinNiemytzkiCorkscrew.Space :=
  {t | match t with
    | .point 0 y => 0 < y.toPlane.2
    | _ => False}

private theorem ccc_isOpen_slot (P : ℤ → Prop) (hP : ∀ n, P (n / 2) → P n)
    (hPK : ∀ n, P ((n + 1) / 2) → P n) :
    ∀ n : ℤ, IsOpen {y : Niemytzki | P (BernsteinNiemytzkiCorkscrew.gluing.slot n y)} := by
  intro n
  have hslotH (y : Niemytzki) (hy : y ∈ BernsteinNiemytzkiCorkscrew.gluing.H) :
      BernsteinNiemytzkiCorkscrew.gluing.slot n y = n / 2 := by
    simp only [Data.slot, hy, ↓reduceIte]
  have hslotK (y : Niemytzki) (hyH : y ∉ BernsteinNiemytzkiCorkscrew.gluing.H)
      (hyK : y ∈ BernsteinNiemytzkiCorkscrew.gluing.K) :
      BernsteinNiemytzkiCorkscrew.gluing.slot n y = (n + 1) / 2 := by
    simp only [Data.slot, hyH, ↓reduceIte, hyK]
  have hslot0 (y : Niemytzki) (hyH : y ∉ BernsteinNiemytzkiCorkscrew.gluing.H)
      (hyK : y ∉ BernsteinNiemytzkiCorkscrew.gluing.K) :
      BernsteinNiemytzkiCorkscrew.gluing.slot n y = n := by
    simp only [Data.slot, hyH, ↓reduceIte, hyK]
  by_cases hH : P (n / 2)
  · by_cases hK : P ((n + 1) / 2)
    · have : {y : Niemytzki | P (BernsteinNiemytzkiCorkscrew.gluing.slot n y)} = univ := by
        ext y; simp only [mem_ofPred_eq, mem_univ, iff_true]
        by_cases hyH : y ∈ BernsteinNiemytzkiCorkscrew.gluing.H
        · rw [hslotH y hyH]; exact hH
        · by_cases hyK : y ∈ BernsteinNiemytzkiCorkscrew.gluing.K
          · rw [hslotK y hyH hyK]; exact hK
          · rw [hslot0 y hyH hyK]; exact hP n hH
      rw [this]; exact isOpen_univ
    · have : {y : Niemytzki | P (BernsteinNiemytzkiCorkscrew.gluing.slot n y)} =
          BernsteinNiemytzkiCorkscrew.gluing.Kᶜ := by
        ext y; simp only [mem_ofPred_eq, mem_compl_iff]
        by_cases hyH : y ∈ BernsteinNiemytzkiCorkscrew.gluing.H
        · have hyK : y ∉ BernsteinNiemytzkiCorkscrew.gluing.K :=
            disjoint_left.mp BernsteinNiemytzkiCorkscrew.gluing.disjoint hyH
          rw [hslotH y hyH]; exact iff_of_true hH hyK
        · by_cases hyK : y ∈ BernsteinNiemytzkiCorkscrew.gluing.K
          · rw [hslotK y hyH hyK]; exact iff_of_false hK (not_not.mpr hyK)
          · rw [hslot0 y hyH hyK]; exact iff_of_true (hP n hH) hyK
      rw [this]; exact BernsteinNiemytzkiCorkscrew.gluing.closedK.isOpen_compl
  · by_cases hK : P ((n + 1) / 2)
    · have : {y : Niemytzki | P (BernsteinNiemytzkiCorkscrew.gluing.slot n y)} =
          BernsteinNiemytzkiCorkscrew.gluing.Hᶜ := by
        ext y; simp only [mem_ofPred_eq, mem_compl_iff]
        by_cases hyH : y ∈ BernsteinNiemytzkiCorkscrew.gluing.H
        · rw [hslotH y hyH]; exact iff_of_false hH (not_not.mpr hyH)
        · by_cases hyK : y ∈ BernsteinNiemytzkiCorkscrew.gluing.K
          · rw [hslotK y hyH hyK]; exact iff_of_true hK hyH
          · rw [hslot0 y hyH hyK]; exact iff_of_true (hPK n hK) hyH
      rw [this]; exact BernsteinNiemytzkiCorkscrew.gluing.closedH.isOpen_compl
    · by_cases hn : P n
      · have : {y : Niemytzki | P (BernsteinNiemytzkiCorkscrew.gluing.slot n y)} =
            (BernsteinNiemytzkiCorkscrew.gluing.H ∪ BernsteinNiemytzkiCorkscrew.gluing.K)ᶜ := by
          ext y; simp only [mem_ofPred_eq, mem_compl_iff, mem_union, not_or]
          by_cases hyH : y ∈ BernsteinNiemytzkiCorkscrew.gluing.H
          · rw [hslotH y hyH]; exact iff_of_false hH (fun h ↦ h.1 hyH)
          · by_cases hyK : y ∈ BernsteinNiemytzkiCorkscrew.gluing.K
            · rw [hslotK y hyH hyK]; exact iff_of_false hK (fun h ↦ h.2 hyK)
            · rw [hslot0 y hyH hyK]; exact iff_of_true hn ⟨hyH, hyK⟩
        rw [this]
        exact (BernsteinNiemytzkiCorkscrew.gluing.closedH.union
          BernsteinNiemytzkiCorkscrew.gluing.closedK).isOpen_compl
      · have : {y : Niemytzki | P (BernsteinNiemytzkiCorkscrew.gluing.slot n y)} = ∅ := by
          ext y; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
          by_cases hyH : y ∈ BernsteinNiemytzkiCorkscrew.gluing.H
          · rw [hslotH y hyH]; exact hH
          · by_cases hyK : y ∈ BernsteinNiemytzkiCorkscrew.gluing.K
            · rw [hslotK y hyH hyK]; exact hK
            · rw [hslot0 y hyH hyK]; exact hn
        rw [this]; exact isOpen_empty

private theorem ccc_isOpen_Tpos : IsOpen cccTpos := by
  rw [← BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.isOpen_preimage]
  refine ⟨ccc_isOpen_slot (10 ≤ ·) (fun n h ↦ by omega) (fun n h ↦ by omega),
    fun h ↦ h.elim, fun _ ↦ ⟨21, fun n hn y ↦ ?_⟩⟩
  change 10 ≤ BernsteinNiemytzkiCorkscrew.gluing.slot n y
  dsimp [DoubleJones.Data.slot]; split_ifs <;> omega

private theorem ccc_isOpen_Tneg : IsOpen cccTneg := by
  rw [← BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.isOpen_preimage]
  refine ⟨ccc_isOpen_slot (· ≤ -10) (fun n h ↦ by omega) (fun n h ↦ by omega),
    fun _ ↦ ⟨-21, fun n hn y ↦ ?_⟩, fun h ↦ h.elim⟩
  change BernsteinNiemytzkiCorkscrew.gluing.slot n y ≤ -10
  dsimp [DoubleJones.Data.slot]; split_ifs <;> omega

private theorem ccc_isOpen_S₀ : IsOpen cccS₀ := by
  rw [← BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.isOpen_preimage]
  refine ⟨fun n ↦ ?_, False.elim, False.elim⟩
  have hpre : (fun y ↦ DoubleJones.Raw.layer n y) ⁻¹'
      (BernsteinNiemytzkiCorkscrew.gluing.quotient ⁻¹' cccS₀) =
      if n = 0 then Niemytzki.axisᶜ else ∅ := by
    ext y
    change (DoubleJones.Space.point (BernsteinNiemytzkiCorkscrew.gluing.slot n y) y ∈ cccS₀) ↔ _
    by_cases hn : n = 0
    · subst hn
      simp only [↓reduceIte, mem_compl_iff]
      constructor
      · intro h hy
        have hpos : 0 < y.toPlane.2 := by
          change DoubleJones.Space.point
            (BernsteinNiemytzkiCorkscrew.gluing.slot 0 y) y ∈ cccS₀ at h
          cases hm : BernsteinNiemytzkiCorkscrew.gluing.slot 0 y with
          | ofNat k =>
            cases k with
            | zero => rw [hm] at h; exact h
            | succ k => rw [hm] at h; exact False.elim h
          | negSucc k => rw [hm] at h; exact False.elim h
        exact ne_of_gt hpos hy
      · intro hy
        have hpos : 0 < y.toPlane.2 := lt_of_le_of_ne y.snd_nonneg (Ne.symm hy)
        have hnotH : y ∉ BernsteinNiemytzkiCorkscrew.gluing.H := by
          rintro ⟨x, -, hx⟩
          have h0 : y.toPlane.2 = 0 := by rw [← hx, Niemytzki.toPlane_axisPt]
          exact hy h0
        have hnotK : y ∉ BernsteinNiemytzkiCorkscrew.gluing.K := by
          rintro ⟨x, -, hx⟩
          have h0 : y.toPlane.2 = 0 := by rw [← hx, Niemytzki.toPlane_axisPt]
          exact hy h0
        have hslot : BernsteinNiemytzkiCorkscrew.gluing.slot 0 y = 0 := by
          simp only [Data.slot, hnotH, ↓reduceIte, hnotK]
        change DoubleJones.Space.point (BernsteinNiemytzkiCorkscrew.gluing.slot 0 y) y ∈ cccS₀
        rw [hslot]
        exact hpos
    · simp only [hn, ↓reduceIte, mem_empty_iff_false, iff_false]
      intro h
      have hpos : 0 < y.toPlane.2 := by
        change DoubleJones.Space.point (BernsteinNiemytzkiCorkscrew.gluing.slot n y) y ∈ cccS₀ at h
        cases hm : BernsteinNiemytzkiCorkscrew.gluing.slot n y with
        | ofNat k =>
          cases k with
          | zero => rw [hm] at h; exact h
          | succ k => rw [hm] at h; exact False.elim h
        | negSucc k => rw [hm] at h; exact False.elim h
      have hnotH : y ∉ BernsteinNiemytzkiCorkscrew.gluing.H := by
        rintro ⟨x, -, hx⟩
        have h0 : y.toPlane.2 = 0 := by rw [← hx, Niemytzki.toPlane_axisPt]
        exact ne_of_gt hpos h0
      have hnotK : y ∉ BernsteinNiemytzkiCorkscrew.gluing.K := by
        rintro ⟨x, -, hx⟩
        have h0 : y.toPlane.2 = 0 := by rw [← hx, Niemytzki.toPlane_axisPt]
        exact ne_of_gt hpos h0
      have hslot : BernsteinNiemytzkiCorkscrew.gluing.slot n y = n := by
        simp only [Data.slot, hnotH, ↓reduceIte, hnotK]
      change DoubleJones.Space.point (BernsteinNiemytzkiCorkscrew.gluing.slot n y) y ∈ cccS₀ at h
      rw [hslot] at h
      have h0 : n = 0 := by
        dsimp only [cccS₀] at h
        match n with
        | 0 => rfl
        | Int.ofNat (k + 1) => exact False.elim h
        | Int.negSucc k => exact False.elim h
      exact hn h0
  rw [hpre]
  split_ifs
  · exact Niemytzki.isOpen_compl_axis
  · exact isOpen_empty

/-- `HewittStarIndiscreteLoop` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.HewittStarIndiscreteLoop),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let Tpos := cccTpos
  let Tneg := cccTneg
  let S₀ := cccS₀
  have hTpos_open : IsOpen Tpos := ccc_isOpen_Tpos
  have hTneg_open : IsOpen Tneg := ccc_isOpen_Tneg
  have hS₀_open : IsOpen S₀ := ccc_isOpen_S₀
  classical
  let U (r : ℝ) : Set TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.proj ⁻¹'
      grow TopologyByExample.HewittStarIndiscreteLoop.starAttach ∅
        (fun j ↦ if j = Sum.inr r then S₀ else ∅)
        (fun _ b ↦ if b then Tpos else Tneg)
  have hU_open (r : ℝ) : IsOpen (U r) := by
    refine IsOpen.preimage TopologyByExample.HewittStarIndiscreteLoop.continuous_proj ?_
    refine isOpen_grow (fun j c ↦ by
        split_ifs
        · cases c <;> simp [tip, S₀, cccS₀]
        · exact id)
      (fun _ b c ↦ by cases b <;> cases c <;> simp [tip, Tpos, Tneg, cccTpos, cccTneg])
      isOpen_empty
      (fun j ↦ by
        split_ifs
        · exact hS₀_open
        · exact isOpen_empty)
      (fun _ b ↦ by
        cases b
        · exact hTneg_open
        · exact hTpos_open)
  have hU_ne (r : ℝ) : (U r).Nonempty := by
    let y₀ : Niemytzki := Niemytzki.ofPlane (0, 1)
    have hy₀ : 0 < y₀.toPlane.2 := by simp only [zero_le_one, Niemytzki.toPlane_ofPlane,
        zero_lt_one, y₀]
    refine ⟨TopologyByExample.HewittStarIndiscreteLoop.of ⟨.cork (Sum.inr r) 0 y₀⟩, ?_⟩
    exact Reached.corkSeed (Sum.inr r) 0 y₀ (by
      simp only [↓reduceIte]; exact hy₀)
  have hU_disj : Pairwise fun r₁ r₂ ↦ Disjoint (U r₁) (U r₂) := by
    intro r₁ r₂ hne
    rw [Set.disjoint_left]
    intro x hx1 hx2
    have hnot_base (r : ℝ) (u : Circle) :
        base TopologyByExample.HewittStarIndiscreteLoop.starAttach u ∉
          grow TopologyByExample.HewittStarIndiscreteLoop.starAttach ∅
            (fun j ↦ if j = Sum.inr r then S₀ else ∅)
            (fun _ b ↦ if b then Tpos else Tneg) := by
      intro h
      have h1 : u ∈ base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹'
          grow TopologyByExample.HewittStarIndiscreteLoop.starAttach ∅
            (fun j ↦ if j = Sum.inr r then S₀ else ∅)
            (fun _ b ↦ if b then Tpos else Tneg) := h
      rw [preimage_base_grow] at h1
      exact h1
    have hkey : ∀ z, Reached TopologyByExample.HewittStarIndiscreteLoop.starAttach ∅
        (fun j ↦ if j = Sum.inr r₁ then S₀ else ∅)
        (fun _ b ↦ if b then Tpos else Tneg) z →
        ¬Reached TopologyByExample.HewittStarIndiscreteLoop.starAttach ∅
          (fun j ↦ if j = Sum.inr r₂ then S₀ else ∅)
          (fun _ b ↦ if b then Tpos else Tneg) z := by
      intro z hz1
      induction hz1 with
      | baseSeed _ h => exact False.elim h
      | corkSeed j k y h =>
        intro hz2
        split_ifs at h with hj
        · subst hj
          have hk0 : k = 0 := by
            dsimp only [S₀] at h
            match k with
            | 0 => rfl
            | Int.ofNat (_ + 1) => exact False.elim h
            | Int.negSucc _ => exact False.elim h
          subst hk0
          cases hz2 with
          | corkSeed _ _ _ h2 =>
            split_ifs at h2 with hj2
            · exact hne (Sum.inr.inj hj2)
            · exact h2
          | child _ _ _ b hp2 ht2 =>
            cases b
            · exact hnot_base r₂ (-1) hp2
            · change (10 : ℤ) ≤ 0 at ht2; omega
        · exact h
      | child j k y b hp ht ih =>
        intro hz2
        cases b
        · exact hnot_base r₁ (-1) hp
        · have hk10 : 10 ≤ k := ht
          cases hz2 with
          | corkSeed _ _ _ h2 =>
            split_ifs at h2 with hj2
            · have hk0 : k = 0 := by
                dsimp only [S₀] at h2
                match k with
                | 0 => rfl
                | Int.ofNat (_ + 1) => exact False.elim h2
                | Int.negSucc _ => exact False.elim h2
              omega
            · exact h2
          | child _ _ _ b2 hp2 _ =>
            cases b2
            · exact hnot_base r₂ (-1) hp2
            · exact ih hp2
    exact hkey (TopologyByExample.HewittStarIndiscreteLoop.proj x) hx1 hx2
  have hU_inj : Function.Injective U := fun r₁ r₂ h ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hU_ne r₁
    exact Set.disjoint_left.mp (hU_disj hne) hx (h ▸ hx)
  have hcnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hU_open r, hU_ne r⟩)
    (by rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne; exact hU_disj fun h ↦ hne (congrArg U h))
  have hRcnt : (univ : Set ℝ).Countable := by
    simpa only [preimage_range] using hcnt.preimage hU_inj
  have hle : #ℝ ≤ ℵ₀ := by
    simpa only [Cardinal.mk_univ] using Cardinal.mk_le_aleph0_iff.mpr hRcnt.to_subtype
  rw [Cardinal.mk_real] at hle
  exact hle.not_gt Cardinal.aleph0_lt_continuum

private theorem sequentialSpace_cork : SequentialSpace BernsteinNiemytzkiCorkscrew.Space := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [← BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.isClosed_preimage,
    ← isOpen_compl_iff]
  refine ⟨fun n ↦ ?_, fun hneg ↦ ?_, fun hpos ↦ ?_⟩
  · rw [← isClosed_compl_iff]
    refine IsSeqClosed.isClosed fun u x hu hux ↦ ?_
    have htend : Tendsto (fun k ↦ BernsteinNiemytzkiCorkscrew.gluing.chart n (u k)) atTop
        (𝓝 (BernsteinNiemytzkiCorkscrew.gluing.chart n x)) :=
      ((BernsteinNiemytzkiCorkscrew.gluing.closedEmbedding_chart n).continuous.tendsto x).comp hux
    have hu' : ∀ k, BernsteinNiemytzkiCorkscrew.gluing.chart n (u k) ∈ s := fun k ↦
      of_not_not (hu k)
    exact not_not.mpr (hs hu' htend)
  · by_contra hall
    push Not at hall
    choose n hn y hy using fun k : ℕ ↦ hall (-(k : ℤ))
    have htend : Tendsto (fun k : ℕ ↦ BernsteinNiemytzkiCorkscrew.gluing.chart (n k) (y k)) atTop
        (𝓝 DoubleJones.Space.neg) := by
      rw [tendsto_nhds]
      intro U hUo hnegU
      have hpre := hUo.preimage BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
      obtain ⟨M, hM⟩ := hpre.2.1 hnegU
      exact Filter.eventually_atTop.mpr ⟨Int.toNat (-M), fun k hk ↦ by
        have hle : n k ≤ M := by
          have h1 : n k ≤ -(k : ℤ) := hn k
          omega
        exact hM (n k) hle (y k)⟩
    have hmem : ∀ k, BernsteinNiemytzkiCorkscrew.gluing.chart (n k) (y k) ∈ s :=
      fun k ↦ of_not_not (hy k)
    exact hneg (hs hmem htend)
  · by_contra hall
    push Not at hall
    choose n hn y hy using fun k : ℕ ↦ hall (k : ℤ)
    have htend : Tendsto (fun k : ℕ ↦ BernsteinNiemytzkiCorkscrew.gluing.chart (n k) (y k)) atTop
        (𝓝 DoubleJones.Space.pos) := by
      rw [tendsto_nhds]
      intro U hUo hposU
      have hpre := hUo.preimage BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
      obtain ⟨M, hM⟩ := hpre.2.2 hposU
      exact Filter.eventually_atTop.mpr ⟨Int.toNat M, fun k hk ↦ by
        have hge : M ≤ n k := by
          have h1 : (k : ℤ) ≤ n k := hn k
          omega
        exact hM (n k) hge (y k)⟩
    have hmem : ∀ k, BernsteinNiemytzkiCorkscrew.gluing.chart (n k) (y k) ∈ s :=
      fun k ↦ of_not_not (hy k)
    exact hpos (hs hmem htend)

/-- `HewittStarIndiscreteLoop` is sequential. -/
theorem sequentialSpace : SequentialSpace TopologyByExample.HewittStarIndiscreteLoop := by
  have hsc := sequentialSpace_cork
  have hBase : SequentialSpace TopologyByExample.HewittStarIndiscreteLoop.BaseSpace := by
    refine ⟨fun F hF ↦ ?_⟩
    rw [HewittBaseCondensation.isClosed_iff]
    refine ⟨IsSeqClosed.isClosed fun u x hu hux ↦
        hF hu ((continuous_base.tendsto x).comp hux),
      fun i ↦ IsSeqClosed.isClosed fun u x hu hux ↦
        hF hu (((continuous_copy i).tendsto x).comp hux)⟩
  refine ⟨fun F hF ↦ ?_⟩
  have hsat : TopologyByExample.HewittStarIndiscreteLoop.proj ⁻¹'
      (TopologyByExample.HewittStarIndiscreteLoop.proj '' F) = F := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨y, hyF, hxy⟩
    have htend : Tendsto (fun _ : ℕ ↦ y) atTop (𝓝 x) := by
      rw [tendsto_nhds]
      intro U hUo hxU
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
      exact Eventually.of_forall fun _ ↦ show
        TopologyByExample.HewittStarIndiscreteLoop.proj y ∈ V from hxy.symm ▸ hxU
    exact hF (fun _ ↦ hyF) htend
  have himg_seq : IsSeqClosed (TopologyByExample.HewittStarIndiscreteLoop.proj '' F) := by
    intro u x hu hux
    have huF (n : ℕ) : TopologyByExample.HewittStarIndiscreteLoop.of (u n) ∈ F := by
      rw [← hsat]
      exact hu n
    have htend : Tendsto (fun n ↦ TopologyByExample.HewittStarIndiscreteLoop.of (u n)) atTop
        (𝓝 (TopologyByExample.HewittStarIndiscreteLoop.of x)) :=
      (TopologyByExample.HewittStarIndiscreteLoop.continuous_of.tendsto x).comp hux
    exact ⟨TopologyByExample.HewittStarIndiscreteLoop.of x, hF huF htend, rfl⟩
  rw [← hsat]
  exact himg_seq.isClosed.preimage TopologyByExample.HewittStarIndiscreteLoop.continuous_proj

/-- Auxiliary sequence of points on `Circle` converging to `-1`. -/
private def circleSeq (m : ℕ) : Circle := Circle.exp (Real.pi + 1 / ((m : ℝ) + 4))

private theorem circleSeq_tendsto : Tendsto circleSeq atTop (𝓝 (-1 : Circle)) := by
  have h1 : Tendsto (fun m : ℕ ↦ (m : ℝ) + 4) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
  have hinv : Tendsto (fun m : ℕ ↦ ((m : ℝ) + 4)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp h1
  have hadd : Tendsto (fun m : ℕ ↦ Real.pi + 1 / ((m : ℝ) + 4)) atTop (𝓝 (Real.pi + 0)) :=
    tendsto_const_nhds.add (hinv.congr fun m ↦ (one_div _).symm)
  have hpi : Circle.exp Real.pi = (-1 : Circle) := by
    apply Subtype.ext
    change Complex.exp (Real.pi * Complex.I) = -1
    exact Complex.exp_pi_mul_I
  rw [add_zero] at hadd
  rw [← hpi]
  exact (Circle.exp.continuous.tendsto Real.pi).comp hadd

private theorem circleSeq_ne (m : ℕ) :
    circleSeq m ≠ (1 : Circle) ∧ circleSeq m ≠ (-1 : Circle) := by
  have hpos : (0 : ℝ) < 1 / ((m : ℝ) + 4) := by positivity
  have hlt1 : 1 / ((m : ℝ) + 4) < 1 := by
    rw [div_lt_one (by positivity)]; linarith
  have hpi2 : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  have hmem : Real.pi + 1 / ((m : ℝ) + 4) ∈ Icc (0 : ℝ) (Real.pi + 1) :=
    ⟨by linarith, by linarith⟩
  have hlt2pi : (Real.pi + 1) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
  constructor
  · intro h
    have h0 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp only [Circle.exp_zero]
    have := Circle.exp_injOn_Icc hlt2pi hmem ⟨le_rfl, by linarith⟩ (h.trans h0.symm)
    linarith
  · intro h
    have hpi : Circle.exp Real.pi = (-1 : Circle) := by
      apply Subtype.ext
      change Complex.exp (Real.pi * Complex.I) = -1
      exact Complex.exp_pi_mul_I
    have := Circle.exp_injOn_Icc hlt2pi hmem ⟨by linarith, by linarith⟩ (h.trans hpi.symm)
    linarith

private theorem circleSeq_injective : Function.Injective circleSeq := by
  intro m₁ m₂ h
  have hlt2pi : (Real.pi + 1) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
  have hmem (m : ℕ) : Real.pi + 1 / ((m : ℝ) + 4) ∈ Icc (0 : ℝ) (Real.pi + 1) :=
    ⟨by positivity, by
      have : 1 / ((m : ℝ) + 4) ≤ 1 := div_le_one_of_le₀ (by linarith) (by positivity)
      linarith⟩
  have heq := Circle.exp_injOn_Icc hlt2pi (hmem m₁) (hmem m₂) h
  have hdiv : 1 / ((m₁ : ℝ) + 4) = 1 / ((m₂ : ℝ) + 4) := by linarith
  have : (m₁ : ℝ) + 4 = (m₂ : ℝ) + 4 := by
    have := (div_eq_div_iff (by positivity) (by positivity)).mp hdiv
    linarith
  exact_mod_cast (by linarith : (m₁ : ℝ) = m₂)

private def fuIdx (m : ℕ) : Circle ⊕ ℝ :=
  TopologyByExample.HewittStarIndiscreteLoop.starEnum.symm
    (0, ⟨.base (circleSeq m), fun h ↦ (circleSeq_ne m).1 (by injection h),
      fun h ↦ (circleSeq_ne m).2 (by injection h)⟩)

private theorem fuIdx_injective : Function.Injective fuIdx := fun m₁ m₂ h ↦ by
  have h1 := TopologyByExample.HewittStarIndiscreteLoop.starEnum.symm.injective h
  have h2 := congrArg (fun p ↦ p.2.val) h1
  exact circleSeq_injective (by injection h2)

private def fuY0 : Niemytzki := Niemytzki.ofPlane (0, 1)

private theorem fuY0_slot (n : ℤ) : BernsteinNiemytzkiCorkscrew.gluing.slot n fuY0 = n := by
  have hnotH : fuY0 ∉ BernsteinNiemytzkiCorkscrew.gluing.H := by
    rintro ⟨x, -, hx⟩
    have := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hx
    simp only [Niemytzki.toPlane_axisPt, fuY0, zero_le_one, Niemytzki.toPlane_ofPlane,
        zero_ne_one] at this
  have hnotK : fuY0 ∉ BernsteinNiemytzkiCorkscrew.gluing.K := by
    rintro ⟨x, -, hx⟩
    have := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hx
    simp only [Niemytzki.toPlane_axisPt, fuY0, zero_le_one, Niemytzki.toPlane_ofPlane,
        zero_ne_one] at this
  simp only [Data.slot, hnotH, ↓reduceIte, hnotK]

private abbrev fuPt (m n : ℕ) : TopologyByExample.HewittStarIndiscreteLoop :=
  TopologyByExample.HewittStarIndiscreteLoop.of ⟨.cork (fuIdx m) (n : ℤ) fuY0⟩

private abbrev fuSet : Set TopologyByExample.HewittStarIndiscreteLoop :=
  {x | ∃ m n : ℕ, m ≤ n ∧ x = fuPt m n}

private theorem fu_mem_cl_anchor :
    TopologyByExample.HewittStarIndiscreteLoop.of
      TopologyByExample.HewittStarIndiscreteLoop.anchorPt ∈ closure fuSet := by
  have hmem_cl_u (m : ℕ) :
      TopologyByExample.HewittStarIndiscreteLoop.of
        (base TopologyByExample.HewittStarIndiscreteLoop.starAttach (circleSeq m)) ∈
        closure fuSet := by
    have htend : Tendsto (fun k : ℕ ↦ fuPt m (m + k)) atTop
        (𝓝 (TopologyByExample.HewittStarIndiscreteLoop.of
          (base TopologyByExample.HewittStarIndiscreteLoop.starAttach (circleSeq m)))) := by
      have hpos_eq : copy TopologyByExample.HewittStarIndiscreteLoop.starAttach (fuIdx m) .pos =
          base TopologyByExample.HewittStarIndiscreteLoop.starAttach (circleSeq m) := by
        apply Condensed.ext
        change (TopologyByExample.HewittStarIndiscreteLoop.starEnum (fuIdx m)).2.val =
          .base (circleSeq m)
        simp only [ne_eq, fuIdx, Fin.isValue, Equiv.apply_symm_apply]
      rw [← hpos_eq]
      have hc_tend : Tendsto (fun k : ℕ ↦
          BernsteinNiemytzkiCorkscrew.gluing.chart ((m + k : ℕ) : ℤ) fuY0) atTop
          (𝓝 DoubleJones.Space.pos) := by
        rw [tendsto_nhds]
        intro U hUo hposU
        have hpre := hUo.preimage BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
        obtain ⟨M, hM⟩ := hpre.2.2 hposU
        exact Filter.eventually_atTop.mpr ⟨Int.toNat M, fun k hk ↦
          hM ((m + k : ℕ) : ℤ) (by omega) fuY0⟩
      have hcomp := ((TopologyByExample.HewittStarIndiscreteLoop.continuous_of.comp
        (continuous_copy (fuIdx m))).tendsto DoubleJones.Space.pos).comp hc_tend
      refine hcomp.congr fun k ↦ ?_
      change TopologyByExample.HewittStarIndiscreteLoop.of
          ⟨.cork (fuIdx m) (BernsteinNiemytzkiCorkscrew.gluing.slot ((m + k : ℕ) : ℤ) fuY0) fuY0⟩ =
          fuPt m (m + k)
      rw [fuY0_slot ((m + k : ℕ) : ℤ)]
    exact mem_closure_of_tendsto htend
      (Eventually.of_forall fun k ↦ ⟨m, m + k, Nat.le_add_right _ _, rfl⟩)
  have htend : Tendsto (fun m : ℕ ↦ TopologyByExample.HewittStarIndiscreteLoop.of
      (base TopologyByExample.HewittStarIndiscreteLoop.starAttach (circleSeq m))) atTop
      (𝓝 (TopologyByExample.HewittStarIndiscreteLoop.of
        TopologyByExample.HewittStarIndiscreteLoop.anchorPt)) :=
    ((TopologyByExample.HewittStarIndiscreteLoop.continuous_of.comp
      continuous_base).tendsto (-1 : Circle)).comp circleSeq_tendsto
  rw [← closure_closure]
  exact mem_closure_of_tendsto htend (Eventually.of_forall hmem_cl_u)

/-- `HewittStarIndiscreteLoop` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace TopologyByExample.HewittStarIndiscreteLoop := by
  intro hfu
  let u := circleSeq
  have hu_ne := circleSeq_ne
  let idx := fuIdx
  have hidx_inj := fuIdx_injective
  let y₀ := fuY0
  have hslot := fuY0_slot
  let pt := fuPt
  let A := fuSet
  have hmem_cl_anchor :
      TopologyByExample.HewittStarIndiscreteLoop.of
        TopologyByExample.HewittStarIndiscreteLoop.anchorPt ∈ closure A := fu_mem_cl_anchor
  obtain ⟨seq, hseqA, hseqTend⟩ := mem_closure_iff_seq_limit.mp hmem_cl_anchor
  choose m n hmn hseqEq using hseqA
  -- Any subsequence/range of seq is closed in HewittStarIndiscreteLoop and misses anchorPt!
  have hrange_cl : IsClosed (range seq) := by
    have hbase_cl : IsClosed (TopologyByExample.HewittStarIndiscreteLoop.proj '' range seq) := by
      rw [HewittBaseCondensation.isClosed_iff]
      refine ⟨by
          have : base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹'
              (TopologyByExample.HewittStarIndiscreteLoop.proj '' range seq) = ∅ := by
            ext v
            simp only [mem_preimage, mem_image, mem_range, mem_empty_iff_false, iff_false]
            rintro ⟨_, ⟨k, rfl⟩, hEq⟩
            rw [hseqEq k] at hEq
            have := congrArg Condensed.toRaw hEq
            simp only [HewittStarIndiscreteLoop.proj, base, reduceCtorEq] at this
          rw [this]; exact isClosed_empty,
        fun i ↦ ?_⟩
      -- If seq tends to anchorPt, then proj ∘ seq tends to anchorPt in BaseSpace (which is T₂),
      -- so for each m₀, {k | m k = m₀} must be finite.
      by_cases hi : ∃ m₀, idx m₀ = i
      · obtain ⟨m₀, rfl⟩ := hi
        have hfin : {k : ℕ | m k = m₀}.Finite := by
          by_contra hinf
          have hne_u : base TopologyByExample.HewittStarIndiscreteLoop.starAttach (u m₀) ≠
              TopologyByExample.HewittStarIndiscreteLoop.anchorPt :=
            fun h ↦ (hu_ne m₀).2 (base_injective h)
          obtain ⟨V, W, hVo, hWo, huV, haW, hdisj⟩ := t2_separation hne_u
          have hevW := (TopologyByExample.HewittStarIndiscreteLoop.continuous_proj.tendsto _ |>.comp
            hseqTend).eventually (hWo.mem_nhds haW)
          rw [Filter.eventually_atTop] at hevW
          obtain ⟨K₀, hK₀⟩ := hevW
          have hpreV := (hVo.preimage (continuous_copy (idx m₀))).preimage
            BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
          have hposV : DoubleJones.Space.pos ∈
              copy TopologyByExample.HewittStarIndiscreteLoop.starAttach (idx m₀) ⁻¹' V := by
            have hpos_eq :
                copy TopologyByExample.HewittStarIndiscreteLoop.starAttach (idx m₀) .pos =
                base TopologyByExample.HewittStarIndiscreteLoop.starAttach (u m₀) := by
              apply Condensed.ext
              change (TopologyByExample.HewittStarIndiscreteLoop.starEnum (idx m₀)).2.val =
                .base (u m₀)
              simp only [ne_eq, fuIdx, Fin.isValue, Equiv.apply_symm_apply, idx, u]
            simpa only [mem_preimage, hpos_eq] using huV
          obtain ⟨M, hM⟩ := hpreV.2.2 hposV
          -- Any k ≥ K₀ with m k = m₀ must have n k < M (else in V ∩ W = ∅)
          have hbdd : ∀ k ∈ {k : ℕ | m k = m₀} \ {k | k < K₀}, (n k : ℤ) < M := by
            intro k ⟨hmk, hkge⟩
            by_contra hge
            push Not at hge
            have hmemV : TopologyByExample.HewittStarIndiscreteLoop.proj (seq k) ∈ V := by
              rw [hseqEq k, hmk]
              have h1 : copy TopologyByExample.HewittStarIndiscreteLoop.starAttach (idx m₀)
                  (BernsteinNiemytzkiCorkscrew.gluing.chart (n k : ℤ) y₀) ∈ V :=
                hM (n k : ℤ) hge y₀
              have h2 : copy TopologyByExample.HewittStarIndiscreteLoop.starAttach (idx m₀)
                  (BernsteinNiemytzkiCorkscrew.gluing.chart (n k : ℤ) y₀) =
                  TopologyByExample.HewittStarIndiscreteLoop.proj (pt m₀ (n k)) := by
                apply Condensed.ext
                have hsk : BernsteinNiemytzkiCorkscrew.gluing.slot (n k : ℤ) y₀ = (n k : ℤ) :=
                  hslot _
                simp [pt, TopologyByExample.HewittStarIndiscreteLoop.proj, copy,
                  DoubleJones.Data.chart, hsk, idx, y₀]
              exact h2 ▸ h1
            exact disjoint_left.mp hdisj hmemV (hK₀ k (not_lt.mp hkge))
          have hinf2 : ({k : ℕ | m k = m₀} \ {k | k < K₀}).Infinite :=
            Set.Infinite.sdiff hinf (finite_lt_nat K₀)
          have hfin_vals : (n '' ({k : ℕ | m k = m₀} \ {k | k < K₀})).Finite := by
            refine (finite_lt_nat (Int.toNat (max M 0))).subset ?_
            rintro _ ⟨k, hk, rfl⟩
            have hltM : (n k : ℤ) < M := hbdd k hk
            change n k < Int.toNat (max M 0)
            omega
          -- By pigeonhole, some n₀ occurs infinitely often!
          have h_exists_inf : ∃ n₀, {k : ℕ | m k = m₀ ∧ n k = n₀}.Infinite := by
            by_contra hall
            push Not at hall
            have hsub : {k : ℕ | m k = m₀} \ {k | k < K₀} ⊆
                ⋃ n₀ ∈ n '' ({k : ℕ | m k = m₀} \ {k | k < K₀}), {k | m k = m₀ ∧ n k = n₀} := by
              intro k hk
              exact mem_iUnion₂.mpr ⟨n k, ⟨k, hk, rfl⟩, hk.1, rfl⟩
            exact hinf2 ((hfin_vals.biUnion fun n₀ _ ↦ hall n₀).subset hsub)
          obtain ⟨n₀, hn₀⟩ := h_exists_inf
          have hne_pt : (⟨.cork (idx m₀) (n₀ : ℤ) y₀⟩ :
              TopologyByExample.HewittStarIndiscreteLoop.BaseSpace) ≠
              TopologyByExample.HewittStarIndiscreteLoop.anchorPt := by
            intro h; have := congrArg Condensed.toRaw h; cases this
          have hopen : IsOpen ({⟨.cork (idx m₀) (n₀ : ℤ) y₀⟩}ᶜ :
              Set TopologyByExample.HewittStarIndiscreteLoop.BaseSpace) :=
            isClosed_singleton.isOpen_compl
          have hev := (TopologyByExample.HewittStarIndiscreteLoop.continuous_proj.tendsto _ |>.comp
            hseqTend).eventually (hopen.mem_nhds hne_pt.symm)
          rw [Filter.eventually_atTop] at hev
          obtain ⟨K₁, hK₁⟩ := hev
          obtain ⟨k, ⟨hmk, hnk⟩, hkge⟩ := hn₀.exists_gt K₁
          have h1 := hK₁ k hkge.le
          have h2 : TopologyByExample.HewittStarIndiscreteLoop.proj (seq k) =
              ⟨.cork (idx m₀) (n₀ : ℤ) y₀⟩ := by
            rw [hseqEq k, hmk, hnk]; rfl
          exact h1 h2
        -- Since {k | m k = m₀} is finite, preimage under copy (idx m₀) is finite, hence closed!
        refine Set.Finite.isClosed ?_
        have hsub : copy TopologyByExample.HewittStarIndiscreteLoop.starAttach (idx m₀) ⁻¹'
            (TopologyByExample.HewittStarIndiscreteLoop.proj '' range seq) ⊆
            (fun k ↦ DoubleJones.Space.point (n k : ℤ) y₀) '' {k : ℕ | m k = m₀} := by
          intro t ht
          obtain ⟨_, ⟨k, rfl⟩, hEq⟩ := ht
          rw [hseqEq k] at hEq
          cases t with
          | neg =>
            have := congrArg Condensed.toRaw hEq
            simp [TopologyByExample.HewittStarIndiscreteLoop.proj, copy,
              TopologyByExample.HewittStarIndiscreteLoop.starAttach] at this
          | pos =>
            have := congrArg Condensed.toRaw hEq
            have hpos_eq : (TopologyByExample.HewittStarIndiscreteLoop.starAttach (idx m₀)).1 =
                .base (u m₀) := by
              simp only [HewittStarIndiscreteLoop.starAttach, ne_eq, fuIdx, Fin.isValue,
                  Equiv.apply_symm_apply, idx, u]
            simp only [HewittStarIndiscreteLoop.proj, copy, hpos_eq, reduceCtorEq] at this
          | point l w =>
            have hraw := congrArg Condensed.toRaw hEq
            simp only [TopologyByExample.HewittStarIndiscreteLoop.proj, copy,
              RawPoint.cork.injEq] at hraw
            obtain ⟨hidx_eq, rfl, rfl⟩ := hraw
            exact ⟨k, hidx_inj hidx_eq, rfl⟩
        exact (hfin.image _).subset hsub
      · refine Set.Finite.isClosed ?_
        refine (Set.toFinite ({DoubleJones.Space.pos} :
            Set BernsteinNiemytzkiCorkscrew.Space)).subset fun t ht ↦ ?_
        obtain ⟨_, ⟨k, rfl⟩, hEq⟩ := ht
        rw [hseqEq k] at hEq
        cases t with
        | neg =>
          have := congrArg Condensed.toRaw hEq
          simp [TopologyByExample.HewittStarIndiscreteLoop.proj, copy,
            TopologyByExample.HewittStarIndiscreteLoop.starAttach] at this
        | pos => rfl
        | point l w =>
          have hraw := congrArg Condensed.toRaw hEq
          simp only [TopologyByExample.HewittStarIndiscreteLoop.proj, copy,
            RawPoint.cork.injEq] at hraw
          exact (hi ⟨m k, hraw.1⟩).elim
    have hpre : TopologyByExample.HewittStarIndiscreteLoop.proj ⁻¹'
        (TopologyByExample.HewittStarIndiscreteLoop.proj '' range seq) = range seq := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro x ⟨_, ⟨k, rfl⟩, hEq⟩
      cases x with
      | of z =>
        have hzk : seq k = TopologyByExample.HewittStarIndiscreteLoop.of z := by
          rw [hseqEq k] at hEq ⊢
          exact congrArg TopologyByExample.HewittStarIndiscreteLoop.of hEq
        exact ⟨k, hzk⟩
      | twin =>
        rw [hseqEq k] at hEq
        have := congrArg Condensed.toRaw hEq
        simp [TopologyByExample.HewittStarIndiscreteLoop.proj,
          TopologyByExample.HewittStarIndiscreteLoop.blownPt, base] at this
    rw [← hpre]
    exact hbase_cl.preimage TopologyByExample.HewittStarIndiscreteLoop.continuous_proj
  have hmem : TopologyByExample.HewittStarIndiscreteLoop.of
      TopologyByExample.HewittStarIndiscreteLoop.anchorPt ∈ range seq :=
    hrange_cl.mem_of_tendsto hseqTend (Eventually.of_forall fun k ↦ ⟨k, rfl⟩)
  obtain ⟨k, hk⟩ := hmem
  rw [hseqEq k] at hk
  have := congrArg (fun x ↦ (TopologyByExample.HewittStarIndiscreteLoop.proj x).toRaw) hk
  simp [TopologyByExample.HewittStarIndiscreteLoop.proj,
    TopologyByExample.HewittStarIndiscreteLoop.anchorPt, base] at this

/-- `HewittStarIndiscreteLoop` is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.HewittStarIndiscreteLoop := by
  intro hcp
  have hN : CountablyParacompactSpace Niemytzki :=
    (cork_isClosedEmbedding (Sum.inr 0)).countablyParacompactSpace
  let := hN
  have hdisc : IsDiscrete (Niemytzki.axis : Set Niemytzki) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro p hp
    refine ⟨insert p (Niemytzki.disc p.toPlane.1 1), ?_, ?_⟩
    · have hp_eq : p = Niemytzki.axisPt p.toPlane.1 := Niemytzki.eq_axisPt hp
      rw [hp_eq]
      exact Niemytzki.isOpen_insert_disc p.toPlane.1 (by norm_num)
    · ext q
      simp only [mem_inter_iff, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hqp | hdisc, hq⟩
        · exact hqp
        · exact (Niemytzki.notMem_disc_of_mem_axis hq hdisc).elim
      · intro hqp
        subst hqp
        exact ⟨Or.inl rfl, hp⟩
  have : DiscreteTopology Niemytzki.axis := isDiscrete_iff_discreteTopology.mp hdisc
  have hcard : 𝔠 ≤ #(Niemytzki.axis : Set Niemytzki) := by
    rw [← Cardinal.mk_real]
    exact Cardinal.mk_le_of_injective
      (f := fun x : ℝ ↦ (⟨Niemytzki.axisPt x, show (Niemytzki.axisPt x).toPlane.2 = 0 by
        simp only [Niemytzki.toPlane_axisPt]⟩ : Niemytzki.axis))
      fun x y h ↦ BernsteinNiemytzkiCorkscrew.axisPt_injective (congrArg Subtype.val h)
  exact Niemytzki.isClosed_axis.not_countablyParacompactSpace_of_continuum_le_mk hcard hN

/-- `HewittStarIndiscreteLoop` is not metacompact. -/
theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.HewittStarIndiscreteLoop := by
  intro hm
  have hN : MetacompactSpace Niemytzki :=
    (cork_isClosedEmbedding (Sum.inr 0)).metacompactSpace
  let U : Set (Set Niemytzki) :=
    insert Niemytzki.axisᶜ (range fun x : ℝ ↦ insert (Niemytzki.axisPt x) (Niemytzki.disc x 1))
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | ⟨x, rfl⟩)
    · exact Niemytzki.isOpen_compl_axis
    · exact Niemytzki.isOpen_insert_disc x (by norm_num)
  have hUcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases hp : p ∈ Niemytzki.axis
    · refine mem_sUnion.mpr ⟨insert (Niemytzki.axisPt p.toPlane.1) (Niemytzki.disc p.toPlane.1 1),
        Or.inr ⟨p.toPlane.1, rfl⟩, Or.inl (Niemytzki.eq_axisPt hp)⟩
    · exact mem_sUnion.mpr ⟨Niemytzki.axisᶜ, Or.inl rfl, hp⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hN.pointFinite_refinement U hUo hUcov
  obtain ⟨D, hDc, hDd⟩ := (inferInstance : SeparableSpace Niemytzki).exists_countable_dense
  have hpick (x : ℝ) : ∃ v ∈ V, Niemytzki.axisPt x ∈ v ∧
      ∀ y : ℝ, Niemytzki.axisPt y ∈ v → y = x := by
    obtain ⟨v, hvV, hxv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (Niemytzki.axisPt x))
    obtain ⟨u, huU, hvu⟩ := hVref v hvV
    rcases huU with rfl | ⟨z, rfl⟩
    · exact (hvu hxv (show (Niemytzki.axisPt x).toPlane.2 = 0 by
        simp only [Niemytzki.toPlane_axisPt])).elim
    · have hxz : x = z := by
        rcases hvu hxv with hEq | hdisc
        · exact BernsteinNiemytzkiCorkscrew.axisPt_injective hEq
        · exact (Niemytzki.notMem_disc_of_mem_axis
            (show (Niemytzki.axisPt x).toPlane.2 = 0 by simp [Niemytzki.toPlane_axisPt]) hdisc).elim
      subst hxz
      refine ⟨v, hvV, hxv, fun y hy ↦ ?_⟩
      rcases hvu hy with hEq | hdisc
      · exact BernsteinNiemytzkiCorkscrew.axisPt_injective hEq
      · exact (Niemytzki.notMem_disc_of_mem_axis
          (show (Niemytzki.axisPt y).toPlane.2 = 0 by simp [Niemytzki.toPlane_axisPt]) hdisc).elim
  choose v_of hv_mem hxv_mem hv_uniq using hpick
  have hv_inj : Function.Injective v_of := fun x y h ↦
    (hv_uniq x y (h ▸ hxv_mem y)).symm
  have hd_pick (x : ℝ) : ∃ d ∈ D, d ∈ v_of x :=
    let ⟨d, hdV, hdD⟩ :=
      mem_closure_iff.mp (hDd (Niemytzki.axisPt x)) _ (hVo _ (hv_mem x)) (hxv_mem x)
    ⟨d, hdD, hdV⟩
  have hR_sub : (univ : Set ℝ) ⊆ ⋃ d ∈ D, {x : ℝ | d ∈ v_of x} := fun x _ ↦ by
    obtain ⟨d, hdD, hdV⟩ := hd_pick x
    exact mem_iUnion₂.mpr ⟨d, hdD, hdV⟩
  have hR_cnt : (univ : Set ℝ).Countable := by
    refine (hDc.biUnion fun d _ ↦ ?_).mono hR_sub
    have hfin : {x : ℝ | d ∈ v_of x}.Finite := by
      let g : ℝ → V := fun x ↦ ⟨v_of x, hv_mem x⟩
      have hg_inj : Function.Injective g := fun x₁ x₂ hEq ↦
        hv_inj (congrArg Subtype.val hEq)
      exact (hVpf d).preimage hg_inj.injOn
    exact hfin.countable
  have hle : #ℝ ≤ ℵ₀ := by
    simpa only [Cardinal.mk_univ] using Cardinal.mk_le_aleph0_iff.mpr hR_cnt.to_subtype
  rw [Cardinal.mk_real] at hle
  exact hle.not_gt Cardinal.aleph0_lt_continuum

/-- `HewittStarIndiscreteLoop` does not have a countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.HewittStarIndiscreteLoop := by
  intro h
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  let f (r : ℝ) (t : ℝ) : TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.of
      (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach 0
        ⟨Sum.inr r, Niemytzki.ofPlane (0, |t| + 1)⟩)
  have hf_cont (r : ℝ) : Continuous (f r) :=
    (cork_isClosedEmbedding (Sum.inr r)).continuous.comp
      ((Niemytzki.continuous_ofPlane_vertical 0).comp (continuous_abs.add continuous_const))
  -- Wait: for distinct r₁ ≠ r₂, ranges of f r₁ and f r₂ are disjoint!
  have hdisj : Pairwise fun r₁ r₂ ↦ Disjoint (range (f r₁)) (range (f r₂)) := by
    intro r₁ r₂ hne
    rw [Set.disjoint_left]
    rintro _ ⟨t₁, rfl⟩ ⟨t₂, hEq⟩
    have hraw := congrArg (fun x ↦ (TopologyByExample.HewittStarIndiscreteLoop.proj x).toRaw) hEq
    simp only [f, TopologyByExample.HewittStarIndiscreteLoop.proj, bandMap, copy,
      DoubleJones.Data.chart, RawPoint.cork.injEq, Sum.inr.injEq] at hraw
    exact hne hraw.1.symm
  have hex : ∃ r : ℝ, Disjoint (range (f r)) D := by
    by_contra hall
    push Not at hall
    choose x hx_r hx_D using fun r ↦ Set.not_disjoint_iff.mp (hall r)
    have hx_inj : Function.Injective x := fun r₁ r₂ h ↦ by
      by_contra hne
      exact Set.disjoint_left.mp (hdisj hne) (hx_r r₁) (h ▸ hx_r r₂)
    have hRcnt : (univ : Set ℝ).Countable := by
      have : (x ⁻¹' D).Countable := hDc.preimage hx_inj
      exact this.mono fun r _ ↦ hx_D r
    have hle : #ℝ ≤ ℵ₀ := by
      simpa only [Cardinal.mk_univ] using Cardinal.mk_le_aleph0_iff.mpr hRcnt.to_subtype
    rw [Cardinal.mk_real] at hle
    exact hle.not_gt Cardinal.aleph0_lt_continuum
  obtain ⟨r, hr⟩ := hex
  have hconn : IsPreconnected (range (f r)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image (f r) (hf_cont r).continuousOn
  have hss : (range (f r)).Subsingleton := hDtd _ (disjoint_left.mp hr) hconn
  have hEq : f r 0 = f r 1 := hss ⟨0, rfl⟩ ⟨1, rfl⟩
  have hN_eq := (cork_isClosedEmbedding (Sum.inr r)).injective hEq
  have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hN_eq
  simp only [abs_zero, zero_add, zero_le_one, Niemytzki.toPlane_ofPlane, abs_one,
      nonneg_add_self_iff, left_eq_add, one_ne_zero] at h2

/-- `HewittStarIndiscreteLoop` is not limit point compact. -/
theorem not_limitPointCompact :
    ¬∀ s : Set TopologyByExample.HewittStarIndiscreteLoop, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let pt (n : ℕ) : TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.of
      (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach 0
        ⟨Sum.inr (n : ℝ), Niemytzki.axisPt 0⟩)
  let s : Set TopologyByExample.HewittStarIndiscreteLoop := range pt
  have hinj : Function.Injective pt := by
    intro m n hEq
    have hraw := congrArg (fun x ↦ (TopologyByExample.HewittStarIndiscreteLoop.proj x).toRaw) hEq
    simp only [pt, TopologyByExample.HewittStarIndiscreteLoop.proj, bandMap, copy,
      DoubleJones.Data.chart, RawPoint.cork.injEq, Sum.inr.injEq] at hraw
    exact_mod_cast hraw.1
  have hcl_of (A : Set ℕ) : IsClosed (pt '' A) := by
    let B : Set TopologyByExample.HewittStarIndiscreteLoop.BaseSpace :=
      (fun n : ℕ ↦ bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach 0
        ⟨Sum.inr (n : ℝ), Niemytzki.axisPt 0⟩) '' A
    have hB_cl : IsClosed B := by
      rw [HewittBaseCondensation.isClosed_iff]
      refine ⟨by
          have : base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹' B = ∅ := by
            ext u
            simp only [B, mem_preimage, mem_image, mem_empty_iff_false, iff_false]
            rintro ⟨n, -, hEq⟩
            have := congrArg Condensed.toRaw hEq
            simp only [bandMap, copy, Data.chart, base, reduceCtorEq] at this
          rw [this]; exact isClosed_empty,
        fun i ↦ ?_⟩
      refine Set.Finite.isClosed ?_
      refine (Set.toFinite ({DoubleJones.Space.pos,
        DoubleJones.Space.point (BernsteinNiemytzkiCorkscrew.gluing.slot 0 (Niemytzki.axisPt 0))
          (Niemytzki.axisPt 0)} : Set BernsteinNiemytzkiCorkscrew.Space)).subset fun t ht ↦ ?_
      obtain ⟨n, -, hEq⟩ := ht
      cases t with
      | neg =>
        have := congrArg Condensed.toRaw hEq
        simp [bandMap, copy, DoubleJones.Data.chart,
          TopologyByExample.HewittStarIndiscreteLoop.starAttach] at this
      | pos => exact Or.inl rfl
      | point k w =>
        have hraw := congrArg Condensed.toRaw hEq
        simp only [bandMap, copy, DoubleJones.Data.chart, RawPoint.cork.injEq] at hraw
        obtain ⟨-, rfl, rfl⟩ := hraw
        exact Or.inr rfl
    have hpre : TopologyByExample.HewittStarIndiscreteLoop.proj ⁻¹' B = pt '' A := by
      ext x
      cases x with
      | of z =>
        simp only [B, pt, mem_preimage, TopologyByExample.HewittStarIndiscreteLoop.proj, mem_image]
        constructor
        · rintro ⟨n, hn, rfl⟩; exact ⟨n, hn, rfl⟩
        · rintro ⟨n, hn, hEq⟩
          exact ⟨n, hn, TopologyByExample.HewittStarIndiscreteLoop.of_injective hEq⟩
      | twin =>
        simp only [B, pt, mem_preimage, TopologyByExample.HewittStarIndiscreteLoop.proj, mem_image]
        constructor
        · rintro ⟨n, -, hEq⟩
          have := congrArg Condensed.toRaw hEq
          simp [bandMap, copy, DoubleJones.Data.chart,
            TopologyByExample.HewittStarIndiscreteLoop.blownPt, base] at this
        · rintro ⟨n, -, hEq⟩
          cases hEq
    rw [← hpre]
    exact hB_cl.preimage TopologyByExample.HewittStarIndiscreteLoop.continuous_proj
  obtain ⟨x, hx⟩ := h s (infinite_range_of_injective hinj)
  have hcl_s : IsClosed s := by simpa only [image_univ] using hcl_of univ
  have hxcl : x ∈ closure s :=
    mem_closure_iff_nhds.mpr fun U hU ↦
      let ⟨y, ⟨hyU, hys⟩, _⟩ := accPt_iff_nhds.mp hx U hU
      ⟨y, hyU, hys⟩
  have hxs : x ∈ s := hcl_s.closure_eq ▸ hxcl
  obtain ⟨n₀, rfl⟩ := hxs
  have hcl_sub : IsClosed (s \ {pt n₀}) := by
    have : s \ {pt n₀} = pt '' ({n₀}ᶜ) := by
      ext y
      simp only [s, Set.mem_sdiff, mem_range, mem_singleton_iff, mem_image, mem_compl_iff]
      constructor
      · rintro ⟨⟨n, rfl⟩, hne⟩; exact ⟨n, fun h ↦ hne (congrArg pt h), rfl⟩
      · rintro ⟨n, hne, rfl⟩; exact ⟨⟨n, rfl⟩, fun h ↦ hne (hinj h)⟩
    rw [this]
    exact hcl_of {n₀}ᶜ
  obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := accPt_iff_nhds.mp hx _ (hcl_sub.isOpen_compl.mem_nhds (by simp))
  exact hy1 ⟨hy2, hyne⟩

/-- `HewittStarIndiscreteLoop` is meagre (not of second category). -/
theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.HewittStarIndiscreteLoop) := by
  rw [not_not]
  let p := TopologyByExample.HewittStarIndiscreteLoop.proj
  have huniv : (univ : Set TopologyByExample.HewittStarIndiscreteLoop) =
      p ⁻¹' range (base TopologyByExample.HewittStarIndiscreteLoop.starAttach) ∪
      ⋃ n : ℤ, p ⁻¹' range (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n) := by
    ext x
    simp only [mem_univ, mem_union, mem_preimage, mem_iUnion, true_iff]
    cases h : (p x).toRaw with
    | base u => exact Or.inl ⟨u, Condensed.ext h.symm⟩
    | cork i k y =>
      obtain ⟨m, hm⟩ : ∃ m : ℤ, BernsteinNiemytzkiCorkscrew.gluing.slot m y = k := by
        by_cases hH : y ∈ BernsteinNiemytzkiCorkscrew.gluing.H
        · exact ⟨2 * k, by simp [DoubleJones.Data.slot, hH]⟩
        · by_cases hK : y ∈ BernsteinNiemytzkiCorkscrew.gluing.K
          · exact ⟨2 * k, by simp only [Data.slot, hH, ↓reduceIte, hK]; omega⟩
          · exact ⟨k, by simp only [Data.slot, hH, ↓reduceIte, hK]⟩
      refine Or.inr ⟨m, ⟨i, y⟩, Condensed.ext ?_⟩
      simp only [bandMap, copy, Data.chart, hm, h]
  rw [huniv]
  let y₀ : Niemytzki := Niemytzki.ofPlane (0, 1)
  have hnotH : y₀ ∉ BernsteinNiemytzkiCorkscrew.gluing.H := by
    rintro ⟨x, -, hx⟩
    have := congrArg (fun q : Niemytzki ↦ q.toPlane.2) hx
    simp only [Niemytzki.toPlane_axisPt, zero_le_one, Niemytzki.toPlane_ofPlane, zero_ne_one,
        y₀] at this
  have hnotK : y₀ ∉ BernsteinNiemytzkiCorkscrew.gluing.K := by
    rintro ⟨x, -, hx⟩
    have := congrArg (fun q : Niemytzki ↦ q.toPlane.2) hx
    simp only [Niemytzki.toPlane_axisPt, zero_le_one, Niemytzki.toPlane_ofPlane, zero_ne_one,
        y₀] at this
  have hslot (k : ℤ) : BernsteinNiemytzkiCorkscrew.gluing.slot k y₀ = k := by
    simp only [Data.slot, hnotH, ↓reduceIte, hnotK]
  have hbase_int : interior
      (p ⁻¹' range (base TopologyByExample.HewittStarIndiscreteLoop.starAttach)) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp (isOpen_interior
      (s := p ⁻¹' range (base TopologyByExample.HewittStarIndiscreteLoop.starAttach)))
    have hVsub : V ⊆ range (base TopologyByExample.HewittStarIndiscreteLoop.starAttach) := by
      intro z hz
      have hof : TopologyByExample.HewittStarIndiscreteLoop.of z ∈
          interior (p ⁻¹' range (base TopologyByExample.HewittStarIndiscreteLoop.starAttach)) := by
        rw [← hVeq]
        exact hz
      have hsub := interior_subset hof
      exact hsub
    obtain ⟨u, hu⟩ := interior_subset hx
    have huV : base TopologyByExample.HewittStarIndiscreteLoop.starAttach u ∈ V := by
      have hpx : p x ∈ V := by
        change x ∈ p ⁻¹' V
        rw [hVeq]; exact hx
      exact hu ▸ hpx
    have hex_u' : ∃ u' : Circle, u' ≠ 1 ∧ u' ≠ -1 ∧
        base TopologyByExample.HewittStarIndiscreteLoop.starAttach u' ∈ V := by
      by_cases h1 : u ≠ 1 ∧ u ≠ -1
      · exact ⟨u, h1.1, h1.2, huV⟩
      · have hopen_C : IsOpen (base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹' V) :=
          (HewittBaseCondensation.isOpen_iff.mp hVo).1
        have h_no_iso : ∃ u' ∈ base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹' V,
            u' ≠ 1 ∧ u' ≠ -1 := by
          by_contra hall
          push Not at hall
          have hfin : (base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹' V).Finite :=
            (Set.toFinite ({1, -1} : Set Circle)).subset fun z hz ↦ by
              by_cases hz1 : z = 1
              · exact Or.inl hz1
              · exact Or.inr (hall z hz hz1)
          have hiso : IsOpen ({u} : Set Circle) := by
            have hdiff : ((base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹' V) \
                {u}).Finite := hfin.sdiff
            have : ({u} : Set Circle) =
                (base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹' V) ∩
                  ((base TopologyByExample.HewittStarIndiscreteLoop.starAttach ⁻¹' V) \ {u})ᶜ := by
              ext z; simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Set.mem_sdiff,
                not_and, not_not]
              constructor
              · rintro rfl; exact ⟨huV, fun _ ↦ rfl⟩
              · rintro ⟨hzV, h⟩; exact h hzV
            rw [this]
            exact hopen_C.inter hdiff.isClosed.isOpen_compl
          have hclopen : IsClopen ({u} : Set Circle) := ⟨isClosed_singleton, hiso⟩
          have hall_C := hclopen.eq_univ (singleton_nonempty u)
          have hne : (1 : Circle) ≠ (-1 : Circle) := TopologyByExample.Circle.one_ne_neg_one
          have h1u : (1 : Circle) = u := by
            have : (1 : Circle) ∈ ({u} : Set Circle) := hall_C ▸ mem_univ _
            exact this
          have h2u : (-1 : Circle) = u := by
            have : (-1 : Circle) ∈ ({u} : Set Circle) := hall_C ▸ mem_univ _
            exact this
          exact hne (h1u.trans h2u.symm)
        obtain ⟨u', hu'V, h1', h2'⟩ := h_no_iso
        exact ⟨u', h1', h2', hu'V⟩
    obtain ⟨u', h1', h2', hu'V⟩ := hex_u'
    let i := TopologyByExample.HewittStarIndiscreteLoop.starEnum.symm
      (0, ⟨.base u', fun h ↦ h1' (by injection h), fun h ↦ h2' (by injection h)⟩)
    have hpos_eq : copy TopologyByExample.HewittStarIndiscreteLoop.starAttach i .pos =
        base TopologyByExample.HewittStarIndiscreteLoop.starAttach u' := by
      apply Condensed.ext
      change (TopologyByExample.HewittStarIndiscreteLoop.starEnum i).2.val = .base u'
      simp only [ne_eq, Fin.isValue, Equiv.apply_symm_apply, i]
    have hpre := ((HewittBaseCondensation.isOpen_iff.mp hVo).2 i).preimage
      BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
    have hposV : DoubleJones.Raw.pos ∈ BernsteinNiemytzkiCorkscrew.gluing.quotient ⁻¹'
        (copy TopologyByExample.HewittStarIndiscreteLoop.starAttach i ⁻¹' V) := by
      change copy TopologyByExample.HewittStarIndiscreteLoop.starAttach i .pos ∈ V
      rw [hpos_eq]; exact hu'V
    obtain ⟨M, hM⟩ := hpre.2.2 hposV
    obtain ⟨v, hv⟩ := hVsub (hM M le_rfl y₀)
    change base TopologyByExample.HewittStarIndiscreteLoop.starAttach v =
      copy TopologyByExample.HewittStarIndiscreteLoop.starAttach i
        (BernsteinNiemytzkiCorkscrew.gluing.chart M y₀) at hv
    have := congrArg Condensed.toRaw hv
    simp only [base, copy, Data.chart, reduceCtorEq] at this
  have hband_int (n : ℤ) : interior
      (p ⁻¹' range (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n)) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp (isOpen_interior
      (s := p ⁻¹' range (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n)))
    have hVsub : V ⊆ range (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n) := by
      intro z hz
      have hof : TopologyByExample.HewittStarIndiscreteLoop.of z ∈
          interior (p ⁻¹' range
            (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n)) := by
        rw [← hVeq]
        exact hz
      have hsub := interior_subset hof
      exact hsub
    obtain ⟨⟨i₀, y⟩, hEq⟩ := interior_subset hx
    let z : TopologyByExample.HewittStarIndiscreteLoop.BaseSpace :=
      bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n ⟨i₀, y⟩
    have hzV : z ∈ V := by
      have hpx : p x ∈ V := by
        change x ∈ p ⁻¹' V
        rw [hVeq]; exact hx
      change bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n ⟨i₀, y⟩ ∈ V
      rw [hEq]; exact hpx
    let j := TopologyByExample.HewittStarIndiscreteLoop.starEnum.symm
      (0, ⟨z.toRaw, fun h ↦ by simp only [bandMap, copy, Data.chart, reduceCtorEq, z] at h,
        fun h ↦ by simp only [bandMap, copy, Data.chart, reduceCtorEq, z] at h⟩)
    have hpos_eq : copy TopologyByExample.HewittStarIndiscreteLoop.starAttach j .pos = z := by
      apply Condensed.ext
      change (TopologyByExample.HewittStarIndiscreteLoop.starEnum j).2.val = z.toRaw
      simp only [ne_eq, Fin.isValue, Equiv.apply_symm_apply, j]
    have hpre := ((HewittBaseCondensation.isOpen_iff.mp hVo).2 j).preimage
      BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
    have hposV : DoubleJones.Raw.pos ∈ BernsteinNiemytzkiCorkscrew.gluing.quotient ⁻¹'
        (copy TopologyByExample.HewittStarIndiscreteLoop.starAttach j ⁻¹' V) := by
      change copy TopologyByExample.HewittStarIndiscreteLoop.starAttach j .pos ∈ V
      rw [hpos_eq]; exact hzV
    obtain ⟨M, hM⟩ := hpre.2.2 hposV
    let k : ℤ := max M (|n| + 10)
    obtain ⟨⟨i', y'⟩, hEq'⟩ := hVsub (hM k (le_max_left _ _) y₀)
    have hraw := congrArg Condensed.toRaw hEq'
    simp only [bandMap, copy, DoubleJones.Data.chart] at hraw
    have hk_eq : BernsteinNiemytzkiCorkscrew.gluing.slot n y' =
        BernsteinNiemytzkiCorkscrew.gluing.slot k y₀ := by
      injection hraw
    rw [hslot] at hk_eq
    have hge : |n| + 10 ≤ k := le_max_right _ _
    have habs1 : n ≤ |n| := le_abs_self n
    have habs2 : -n ≤ |n| := neg_le_abs n
    dsimp only [DoubleJones.Data.slot] at hk_eq
    split_ifs at hk_eq <;> omega
  have h1 : IsMeagre (p ⁻¹' range (base TopologyByExample.HewittStarIndiscreteLoop.starAttach)) :=
    (isNowhereDense_of_closed_interior_empty
      (isClosedEmbedding_base.isClosed_range.preimage
        TopologyByExample.HewittStarIndiscreteLoop.continuous_proj) hbase_int).isMeagre
  have h2 : IsMeagre (⋃ n : ℤ,
      p ⁻¹' range (bandMap TopologyByExample.HewittStarIndiscreteLoop.starAttach n)) :=
    isMeagre_iUnion fun n ↦
      (isNowhereDense_of_closed_interior_empty
        ((closedEmbedding_bandMap n).isClosed_range.preimage
          TopologyByExample.HewittStarIndiscreteLoop.continuous_proj) (hband_int n)).isMeagre
  exact h1.union h2

end HewittStarIndiscreteLoop

/-! ## 13. `CollapsedSpine` -/

namespace CollapsedSpine

private theorem cardinal_eq : #TopologyByExample.CollapsedSpine.Compactification = 2 ^ 𝔠 := by
  have hU : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
    apply le_antisymm
    · calc #(Ultrafilter ℕ) ≤ #(Set (Set ℕ)) :=
            Cardinal.mk_le_of_injective
              (f := fun u : Ultrafilter ℕ ↦ (u.sets : Set (Set ℕ)))
              (fun u v h ↦ by
                ext s
                exact iff_of_eq (congrArg (fun S : Set (Set ℕ) ↦ s ∈ S) h))
        _ = 2 ^ #(Set ℕ) := Cardinal.mk_set
        _ = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    · rw [← StoneCechRemainder.cardinality]
      exact Cardinal.mk_subtype_le _
  have hQ : #TopologyByExample.CollapsedSpine.QuotientSpace = 2 ^ 𝔠 := by
    apply le_antisymm
    · have hsurj : Function.Surjective (TopologyByExample.CollapsedSpine.collapse
          TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point) := fun z ↦
        ⟨(z.base, z.height), TopologyByExample.CollapsedSpine.collapse_coords _ _ z⟩
      calc #TopologyByExample.CollapsedSpine.QuotientSpace
          ≤ #(WeakPPointDeletion × Ultrafilter ℕ) := Cardinal.mk_le_of_surjective hsurj
        _ = #WeakPPointDeletion * #(Ultrafilter ℕ) := by simp only [Cardinal.mk_prod,
            Cardinal.lift_eq_id, id_eq]
        _ = 2 ^ 𝔠 * 2 ^ 𝔠 := by rw [WeakPPointDeletion.cardinality, hU]
        _ = 2 ^ 𝔠 := Cardinal.mul_eq_self
            (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
    · rw [← WeakPPointDeletion.cardinality]
      refine Cardinal.mk_le_of_injective (f := fun y : WeakPPointDeletion ↦
          TopologyByExample.CollapsedSpine.collapse
            TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point (y, pure 0)) ?_
      intro y₁ y₂ h
      have hne : (pure 0 : Ultrafilter ℕ) ≠ DoubleUltrafilter.point :=
        fun h' ↦ DoubleUltrafilter.point_notMem_range_pure ⟨0, h'⟩
      have := congrArg TopologyByExample.CollapsedSpine.Space.base h
      simpa only [CollapsedSpine.collapse, hne, ↓reduceIte] using this
  let e : TopologyByExample.CollapsedSpine.Compactification ≃
      Option TopologyByExample.CollapsedSpine.QuotientSpace := Equiv.refl _
  rw [Cardinal.mk_congr e, Cardinal.mk_option, hQ,
    Cardinal.add_one_eq (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)]

/-- `CollapsedSpine.Compactification` does not have cardinality less than continuum. -/
theorem not_cardinality_less_than_continuum :
    ¬(#TopologyByExample.CollapsedSpine.Compactification < 𝔠) := by
  rw [cardinal_eq]
  exact (Cardinal.cantor 𝔠).le.not_gt

/-- `CollapsedSpine.Compactification` does not have cardinality equal to continuum. -/
theorem not_cardinality_c : ¬(#TopologyByExample.CollapsedSpine.Compactification = 𝔠) := by
  rw [cardinal_eq]
  exact (Cardinal.cantor 𝔠).ne'

/-- `CollapsedSpine.Compactification` has cardinality at most `2 ^ 𝔠`. -/
theorem cardinality_at_most_2_to_c :
    #TopologyByExample.CollapsedSpine.Compactification ≤ 2 ^ 𝔠 :=
  cardinal_eq.le

/-- `CollapsedSpine.Compactification` is totally disconnected. -/
theorem totallyDisconnectedSpace :
    TotallyDisconnectedSpace TopologyByExample.CollapsedSpine.Compactification := by
  have hT1 : T1Space TopologyByExample.CollapsedSpine.Compactification :=
    have := TopologyByExample.CollapsedSpine.kcSpace
    inferInstance
  refine ⟨fun s _ hs ↦ ?_⟩
  -- Any `z : QuotientSpace` with `z.height ≠ p` has a compact clopen neighborhood in
  -- `QuotientSpace`, hence clopen in `OnePoint QuotientSpace`.
  have hclopen_of (z : TopologyByExample.CollapsedSpine.QuotientSpace)
      (hz : z.height ≠ DoubleUltrafilter.point) :
      ∀ w : TopologyByExample.CollapsedSpine.Compactification, w ≠ (z : OnePoint _) →
        ∃ C : Set TopologyByExample.CollapsedSpine.Compactification,
          IsClopen C ∧ (z : OnePoint _) ∈ C ∧ w ∉ C := by
    intro w hw
    obtain ⟨U, hUcl, hzU, hpU⟩ := exists_isClopen_of_totally_separated hz
    -- Shrink U so that if w = coe z' with z'.height ≠ z.height, z'.height ∉ U
    obtain ⟨U', hU'cl, hzU', hpU', hU'w⟩ :
        ∃ U' : Set (Ultrafilter ℕ), IsClopen U' ∧ z.height ∈ U' ∧
          DoubleUltrafilter.point ∉ U' ∧
          (∀ z' : TopologyByExample.CollapsedSpine.QuotientSpace,
            w = (z' : OnePoint _) → z'.height ≠ z.height → z'.height ∉ U') := by
      cases w with
      | none => exact ⟨U, hUcl, hzU, hpU, fun _ h _ ↦ by cases h⟩
      | some z' =>
        by_cases hh : z'.height = z.height
        · exact ⟨U, hUcl, hzU, hpU, fun z'' h hne ↦ by
            have : z' = z'' := Option.some.inj h
            exact (hne (this ▸ hh)).elim⟩
        · obtain ⟨U₂, hU₂cl, hzU₂, hz'U₂⟩ := exists_isClopen_of_totally_separated (Ne.symm hh)
          refine ⟨U ∩ U₂, hUcl.inter hU₂cl, ⟨hzU, hzU₂⟩, fun h ↦ hpU h.1, fun z'' h _ hmem ↦ ?_⟩
          have : z' = z'' := Option.some.inj h
          exact hz'U₂ (this ▸ hmem.2)
    have hV_ex : ∃ V : Set WeakPPointDeletion, IsCompact V ∧ IsClopen V ∧ z.base ∈ V ∧
        (∀ z' : TopologyByExample.CollapsedSpine.QuotientSpace,
          w = (z' : OnePoint _) → z'.height = z.height → z'.base ∉ V) := by
      obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds z.base
      obtain ⟨N, hNsub, hNo, hzN⟩ := mem_nhds_iff.mp hKn
      have hW_open : IsOpen (N ∩ {y : WeakPPointDeletion |
          ∀ z' : TopologyByExample.CollapsedSpine.QuotientSpace,
            w = (z' : OnePoint _) → z'.height = z.height → y ≠ z'.base}) := by
        refine hNo.inter ?_
        cases w using OnePoint.rec with
        | infty =>
          have hEq : {y : WeakPPointDeletion |
              ∀ z' : TopologyByExample.CollapsedSpine.QuotientSpace,
                (OnePoint.infty : OnePoint _) = OnePoint.some z' →
                z'.height = z.height → y ≠ z'.base} = univ := by
            ext y; simp only [mem_ofPred_eq, mem_univ, iff_true]
            intro z' h; exact (OnePoint.coe_ne_infty z' h.symm).elim
          rw [hEq]; exact isOpen_univ
        | coe z' =>
          by_cases hh : z'.height = z.height
          · have hEq : {y : WeakPPointDeletion |
                ∀ z'' : TopologyByExample.CollapsedSpine.QuotientSpace,
                  (OnePoint.some z' : OnePoint _) = OnePoint.some z'' →
                  z''.height = z.height → y ≠ z''.base} = ({z'.base}ᶜ) := by
              ext y
              simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
              constructor
              · intro h hy; exact h z' rfl hh hy
              · intro hy z'' hEq _
                have : z' = z'' := Option.some.inj hEq
                exact this ▸ hy
            rw [hEq]; exact isClosed_singleton.isOpen_compl
          · have hEq : {y : WeakPPointDeletion |
                ∀ z'' : TopologyByExample.CollapsedSpine.QuotientSpace,
                  (OnePoint.some z' : OnePoint _) = OnePoint.some z'' →
                  z''.height = z.height → y ≠ z''.base} = univ := by
              ext y
              simp only [mem_ofPred_eq, mem_univ, iff_true]
              intro z'' hEq h2
              have : z' = z'' := Option.some.inj hEq
              exact (hh (this ▸ h2)).elim
            rw [hEq]; exact isOpen_univ
      have hzW : z.base ∈ N ∩ {y : WeakPPointDeletion |
          ∀ z' : TopologyByExample.CollapsedSpine.QuotientSpace,
            w = (z' : OnePoint _) → z'.height = z.height → y ≠ z'.base} := by
        refine ⟨hzN, fun z' hEq hh hbase ↦ hw ?_⟩
        rw [hEq]
        exact congrArg some (TopologyByExample.CollapsedSpine.Space.ext hbase.symm hh)
      obtain ⟨W₀, hW₀o, hW₀eq⟩ := isOpen_induced_iff.mp hW_open
      obtain ⟨W₁, hW₁o, hW₁eq⟩ := isOpen_induced_iff.mp hW₀o
      have hnbhd : W₁ ∈ 𝓝 (z.base.val.val : Ultrafilter ℕ) := by
        refine hW₁o.mem_nhds ?_
        have h1 : z.base.val ∈ W₀ := by
          have : z.base ∈ Subtype.val ⁻¹' W₀ := hW₀eq ▸ hzW
          exact this
        have : z.base.val ∈ Subtype.val ⁻¹' W₁ := hW₁eq ▸ h1
        exact this
      obtain ⟨_, ⟨S, rfl⟩, hzS, hSsub⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hnbhd
      let V : Set WeakPPointDeletion := {y | S ∈ (y.val.val : Ultrafilter ℕ)}
      have hVcl : IsClopen V :=
        ⟨(ultrafilter_isClosed_basic S).preimage
            (continuous_subtypeVal.comp (continuous_subtypeVal (X := StoneCechRemainder))),
         (ultrafilter_isOpen_basic S).preimage
            (continuous_subtypeVal.comp (continuous_subtypeVal (X := StoneCechRemainder)))⟩
      have hVsub : V ⊆ N ∩ {y : WeakPPointDeletion |
          ∀ z' : TopologyByExample.CollapsedSpine.QuotientSpace,
            w = (z' : OnePoint _) → z'.height = z.height → y ≠ z'.base} := by
        intro y hy
        have h1 : y.val.val ∈ W₁ := hSsub hy
        have h2 : y.val ∈ W₀ := hW₁eq ▸ h1
        exact hW₀eq ▸ h2
      exact ⟨V, hKc.of_isClosed_subset hVcl.isClosed (hVsub.trans (inter_subset_left.trans hNsub)),
        hVcl, hzS, fun z' hEq hh hmem ↦ (hVsub hmem).2 z' hEq hh rfl⟩
    obtain ⟨V, hVcomp, hVcl, hzV, hVw⟩ := hV_ex
    let C₀ : Set TopologyByExample.CollapsedSpine.QuotientSpace :=
      TopologyByExample.CollapsedSpine.collapse
        TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point '' (V ×ˢ U')
    have hC₀_comp : IsCompact C₀ :=
      (hVcomp.prod (hU'cl.isClosed.isCompact)).image
        (TopologyByExample.CollapsedSpine.continuous_collapse _ _)
    have hC₀_pre : TopologyByExample.CollapsedSpine.collapse
        TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point ⁻¹' C₀ = V ×ˢ U' := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro ⟨y, k⟩ ⟨⟨y', k'⟩, ⟨hy', hk'⟩, hEq⟩
      have hk_eq : k' = k := congrArg TopologyByExample.CollapsedSpine.Space.height hEq
      subst hk_eq
      have hkne : k' ≠ DoubleUltrafilter.point := fun h ↦ hpU' (h ▸ hk')
      have hy_eq : y' = y := by
        have := congrArg TopologyByExample.CollapsedSpine.Space.base hEq
        simpa only [CollapsedSpine.collapse, hkne, ↓reduceIte] using this
      subst hy_eq
      exact ⟨hy', hk'⟩
    have hC₀_open : IsOpen C₀ := by
      rw [isOpen_coinduced, hC₀_pre]
      exact hVcl.isOpen.prod hU'cl.isOpen
    let C : Set TopologyByExample.CollapsedSpine.Compactification := ((↑) : _ → OnePoint _) '' C₀
    refine ⟨C, ⟨?_, ?_⟩, ⟨z, ⟨(z.base, z.height), ⟨hzV, hzU'⟩,
        TopologyByExample.CollapsedSpine.collapse_coords _ _ z⟩, rfl⟩, ?_⟩
    · rw [OnePoint.isClosed_iff_of_notMem (by rintro ⟨_, _, h⟩; cases h)]
      have hpreC : OnePoint.some ⁻¹' C = C₀ := preimage_image_eq C₀ OnePoint.coe_injective
      rw [hpreC]
      exact ⟨hC₀_comp.isClosed, hC₀_comp⟩
    · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ hC₀_open
    · rintro ⟨z', ⟨⟨y', k'⟩, ⟨hy', hk'⟩, hEq⟩, hzw⟩
      have hkne : k' ≠ DoubleUltrafilter.point := fun h ↦ hpU' (h ▸ hk')
      have hz'h : z'.height = k' := by rw [← hEq]; rfl
      have hz'b : z'.base = y' := by
        rw [← hEq]; simp only [CollapsedSpine.collapse, hkne, ↓reduceIte]
      by_cases hh : z'.height = z.height
      · exact hVw z' hzw.symm hh (hz'b ▸ hy')
      · exact hU'w z' hzw.symm hh (hz'h ▸ hk')
  -- Now finish total disconnectedness:
  by_contra hnot
  rw [Set.not_subsingleton_iff] at hnot
  obtain ⟨a, ha, b, hb, hab⟩ := hnot
  have hno_other (x : TopologyByExample.CollapsedSpine.Compactification) (hx : x ∈ s) :
      x = OnePoint.infty ∨ x = (TopologyByExample.CollapsedSpine.apex
        TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point : OnePoint _) := by
    cases x with
    | none => exact Or.inl rfl
    | some z =>
      by_cases hz : z.height = DoubleUltrafilter.point
      · exact Or.inr (congrArg some
          (TopologyByExample.CollapsedSpine.Space.ext (z.spine hz) hz))
      · obtain ⟨w, hw, hwx⟩ : ∃ w ∈ s, w ≠ (z : OnePoint _) := by
          by_cases hza : (z : OnePoint _) = a
          · exact ⟨b, hb, fun h ↦ hab (hza.symm.trans h.symm)⟩
          · exact ⟨a, ha, Ne.symm hza⟩
        obtain ⟨C, hCcl, hzC, hwC⟩ := hclopen_of z hz w hwx
        have hdisj := hs C Cᶜ hCcl.isOpen hCcl.isClosed.isOpen_compl
          (by rw [union_compl_self]; exact subset_univ _) ⟨z, hx, hzC⟩ ⟨w, hw, hwC⟩
        obtain ⟨y, _, hyC, hyCc⟩ := hdisj
        exact (hyCc hyC).elim
  have hs_sub : s ⊆ {a, b} := by
    intro c hc
    rcases hno_other c hc with rfl | rfl <;> rcases hno_other a ha with rfl | rfl <;>
      rcases hno_other b hb with rfl | rfl <;> simp_all
  obtain ⟨c, hc, hcb, hca⟩ := hs {b}ᶜ {a}ᶜ isClosed_singleton.isOpen_compl
    isClosed_singleton.isOpen_compl
    (fun c _ ↦ by classical exact if h : c = a then Or.inl (h ▸ hab) else Or.inr h)
    ⟨a, ha, hab⟩ ⟨b, hb, hab.symm⟩
  rcases hs_sub hc with rfl | rfl
  · exact hca rfl
  · exact hcb rfl

private theorem isOpenEmbedding_pure0 :
    IsOpenEmbedding (fun y : WeakPPointDeletion ↦
      (TopologyByExample.CollapsedSpine.collapse
        TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point (y, pure 0) :
        TopologyByExample.CollapsedSpine.Compactification)) := by
  have hne : (pure 0 : Ultrafilter ℕ) ≠ DoubleUltrafilter.point :=
    fun h ↦ DoubleUltrafilter.point_notMem_range_pure ⟨0, h⟩
  let g : WeakPPointDeletion → TopologyByExample.CollapsedSpine.QuotientSpace :=
    fun y ↦ TopologyByExample.CollapsedSpine.collapse
      TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point (y, pure 0)
  have hg_cont : Continuous g :=
    (TopologyByExample.CollapsedSpine.continuous_collapse _ _).comp
      (continuous_id.prodMk continuous_const)
  have hg_inj : Function.Injective g := fun y₁ y₂ h ↦ by
    have := congrArg TopologyByExample.CollapsedSpine.Space.base h
    simpa only [CollapsedSpine.collapse, hne, ↓reduceIte, g] using this
  have hg_open : IsOpenMap g := by
    intro U hUo
    rw [isOpen_coinduced]
    have hpre : TopologyByExample.CollapsedSpine.collapse
        TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point ⁻¹' (g '' U) =
        U ×ˢ {pure 0} := by
      refine Subset.antisymm ?_ ?_
      · rintro ⟨y, k⟩ ⟨y', hy', hEq⟩
        have hk : k = pure 0 := (congrArg TopologyByExample.CollapsedSpine.Space.height hEq).symm
        subst hk
        have hy : y = y' := by
          have := congrArg TopologyByExample.CollapsedSpine.Space.base hEq
          simpa [g, TopologyByExample.CollapsedSpine.collapse, hne] using this.symm
        subst hy
        exact ⟨hy', rfl⟩
      · rintro ⟨y, k⟩ ⟨hy, rfl⟩
        exact ⟨y, hy, rfl⟩
    rw [hpre]
    have hp0 : IsOpen ({pure 0} : Set (Ultrafilter ℕ)) := by
      have : ({pure 0} : Set (Ultrafilter ℕ)) = {u | ({0} : Set ℕ) ∈ u} := by
        ext u
        simp only [mem_singleton_iff, mem_ofPred_eq]
        constructor
        · rintro rfl; exact rfl
        · intro h
          ext s
          exact ⟨fun hs ↦ by
              obtain ⟨x, hx, rfl⟩ := u.nonempty_of_mem (u.inter_sets hs h)
              exact hx,
            fun hs ↦ u.sets_of_superset h (singleton_subset_iff.mpr hs)⟩
      rw [this]
      exact ultrafilter_isOpen_basic {0}
    exact hUo.prod hp0
  exact OnePoint.isOpenEmbedding_coe.comp
    (IsOpenEmbedding.of_continuous_injective_isOpenMap hg_cont hg_inj hg_open)

/-- `CollapsedSpine.Compactification` fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.CollapsedSpine.Compactification),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_isOpenEmbedding isOpenEmbedding_pure0
    WeakPPointDeletion.not_countableChainCondition

/-- `CollapsedSpine.Compactification` is of second category. -/
theorem secondCategory :
    ¬IsMeagre (univ : Set TopologyByExample.CollapsedSpine.Compactification) := by
  intro hm
  let f : WeakPPointDeletion → TopologyByExample.CollapsedSpine.Compactification :=
    fun y ↦ (TopologyByExample.CollapsedSpine.collapse
      TopologyByExample.CollapsedSpine.chosen DoubleUltrafilter.point (y, pure 0) :
      TopologyByExample.CollapsedSpine.Compactification)
  have hf : IsOpenEmbedding f := isOpenEmbedding_pure0
  have hbaire : BaireSpace WeakPPointDeletion := inferInstance
  have hmeagW : IsMeagre (univ : Set WeakPPointDeletion) := by
    rw [isMeagre_iff_countable_union_isNowhereDense] at hm ⊢
    obtain ⟨S, hSnwd, hScnt, hScov⟩ := hm
    refine ⟨(fun F ↦ f ⁻¹' F) '' S, ?_, hScnt.image _, ?_⟩
    · rintro _ ⟨F, hFS, rfl⟩
      rw [IsNowhereDense]
      apply eq_empty_of_forall_notMem
      intro y hy
      have hopen : IsOpen (f '' interior (closure (f ⁻¹' F))) :=
        hf.isOpenMap _ isOpen_interior
      have hsub : f '' interior (closure (f ⁻¹' F)) ⊆ closure F := by
        rintro _ ⟨z, hz, rfl⟩
        exact closure_mono (image_preimage_subset f F)
          (image_closure_subset_closure_image hf.continuous ⟨z, interior_subset hz, rfl⟩)
      have hint : f y ∈ interior (closure F) := interior_maximal hsub hopen ⟨y, hy, rfl⟩
      rw [hSnwd F hFS] at hint
      exact hint
    · intro y _
      obtain ⟨F, hFS, hyF⟩ := mem_sUnion.mp (hScov (mem_univ (f y)))
      exact mem_sUnion.mpr ⟨_, ⟨F, hFS, rfl⟩, hyF⟩
  have hdense : Dense (∅ : Set WeakPPointDeletion) := by
    have hc : (∅ : Set WeakPPointDeletion) ∈ residual WeakPPointDeletion := by
      simpa only [IsMeagre, compl_univ] using hmeagW
    exact dense_of_mem_residual hc
  exact (univ_nonempty (α := WeakPPointDeletion)).ne_empty
    (eq_empty_of_forall_notMem fun x _ ↦ by
      have := hdense x
      simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, mem_empty_iff_false] at this)

/-- `CollapsedSpine.Compactification` is not extremally disconnected. -/
theorem not_extremallyDisconnected :
    ¬ExtremallyDisconnected TopologyByExample.CollapsedSpine.Compactification := by
  intro hed
  have hnt : Nontrivial WeakPPointDeletion := by
    rw [← Cardinal.one_lt_iff_nontrivial]
    calc (1 : Cardinal) < ℵ₀ := Cardinal.one_lt_aleph0
      _ < 𝔠 := Cardinal.aleph0_lt_continuum
      _ < 2 ^ 𝔠 := Cardinal.cantor 𝔠
      _ = #WeakPPointDeletion := CoWeakPPointDeletion.cardinal_eq.symm
  obtain ⟨y₁, y₂, hyne⟩ := exists_pair_ne WeakPPointDeletion
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hy₁, hy₂, hVdisj⟩ := t2_separation hyne
  let p := DoubleUltrafilter.point
  let col := TopologyByExample.CollapsedSpine.collapse
    TopologyByExample.CollapsedSpine.chosen p
  let openTube (V : Set WeakPPointDeletion) :
      Set TopologyByExample.CollapsedSpine.Compactification :=
    OnePoint.some '' (col '' (V ×ˢ ({p}ᶜ : Set (Ultrafilter ℕ))))
  have htube_open (V : Set WeakPPointDeletion) (hVo : IsOpen V) : IsOpen (openTube V) := by
    refine OnePoint.isOpenEmbedding_coe.isOpenMap _ ?_
    rw [isOpen_coinduced]
    have hpre : col ⁻¹' (col '' (V ×ˢ ({p}ᶜ : Set (Ultrafilter ℕ)))) =
        V ×ˢ ({p}ᶜ : Set (Ultrafilter ℕ)) := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro ⟨x, k⟩ ⟨⟨x', k'⟩, ⟨hx', hk'⟩, hEq⟩
      have hk : k' = k := congrArg TopologyByExample.CollapsedSpine.Space.height hEq
      subst hk
      have hk'ne : k' ≠ p := hk'
      have hx : x' = x := by
        have := congrArg TopologyByExample.CollapsedSpine.Space.base hEq
        simpa [col, TopologyByExample.CollapsedSpine.collapse, hk'ne] using this
      subst hx
      exact ⟨hx', hk'⟩
    rw [hpre]
    exact hVo.prod isClosed_singleton.isOpen_compl
  have hdisj : Disjoint (openTube V₁) (openTube V₂) := by
    rw [Set.disjoint_left]
    rintro _ ⟨_, ⟨⟨x₁, k₁⟩, ⟨hx₁, hk₁⟩, rfl⟩, rfl⟩ ⟨_, ⟨⟨x₂, k₂⟩, ⟨hx₂, hk₂⟩, rfl⟩, hEq'⟩
    have hq : col (x₂, k₂) = col (x₁, k₁) := OnePoint.coe_injective hEq'
    have hk : k₂ = k₁ := congrArg TopologyByExample.CollapsedSpine.Space.height hq
    subst hk
    have hk₁ne : k₂ ≠ p := hk₁
    have hx : x₂ = x₁ := by
      have := congrArg TopologyByExample.CollapsedSpine.Space.base hq
      simpa [col, TopologyByExample.CollapsedSpine.collapse, hk₁ne] using this
    subst hx
    exact disjoint_left.mp hVdisj hx₁ hx₂
  have hapex_cl (V : Set WeakPPointDeletion) (y : WeakPPointDeletion) (hy : y ∈ V) :
      (TopologyByExample.CollapsedSpine.apex
        TopologyByExample.CollapsedSpine.chosen p :
        TopologyByExample.CollapsedSpine.Compactification) ∈ closure (openTube V) := by
    rw [mem_closure_iff]
    intro W hWo hapexW
    have hpreW : IsOpen (col ⁻¹' (OnePoint.some ⁻¹' W)) :=
      (hWo.preimage OnePoint.isOpenEmbedding_coe.continuous).preimage
        (TopologyByExample.CollapsedSpine.continuous_collapse _ _)
    have hmemW : (y, p) ∈ col ⁻¹' (OnePoint.some ⁻¹' W) := by
      change (col (y, p) : OnePoint _) ∈ W
      have hcolp : col (y, p) = TopologyByExample.CollapsedSpine.apex
          TopologyByExample.CollapsedSpine.chosen p := by
        apply TopologyByExample.CollapsedSpine.Space.ext <;>
          simp [col, TopologyByExample.CollapsedSpine.apex]
      rwa [hcolp]
    obtain ⟨A, B, hAo, hBo, hyA, hpB, hAB⟩ := isOpen_prod_iff.mp hpreW y p hmemW
    obtain ⟨_, ⟨S, rfl⟩, hpS, hSsub⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.mp (hBo.mem_nhds hpB)
    have hSne : S.Nonempty := Ultrafilter.nonempty_of_mem hpS
    obtain ⟨n, hnS⟩ := hSne
    have hpn : (pure n : Ultrafilter ℕ) ∈ B := hSsub hnS
    have hpne : (pure n : Ultrafilter ℕ) ≠ p :=
      fun h ↦ DoubleUltrafilter.point_notMem_range_pure ⟨n, h⟩
    refine ⟨(col (y, pure n) : OnePoint _), hAB ⟨hyA, hpn⟩,
      ⟨col (y, pure n), ⟨(y, pure n), ⟨hy, hpne⟩, rfl⟩, rfl⟩⟩
  have hcl_open : IsOpen (closure (openTube V₁)) := hed.open_closure _ (htube_open V₁ hV₁o)
  have hcl_disj : Disjoint (closure (openTube V₁)) (openTube V₂) :=
    hdisj.closure_left (htube_open V₂ hV₂o)
  obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp (hapex_cl V₂ y₂ hy₂) _ hcl_open (hapex_cl V₁ y₁ hy₁)
  exact disjoint_left.mp hcl_disj hz1 hz2

end CollapsedSpine

end TopologyByExample.MediumCluster8MainClosures

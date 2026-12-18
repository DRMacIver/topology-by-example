/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Spaces.DeletedCorkscrewBernsteinSpace
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittStarIndiscreteTail
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet
public import TopologyByExample.Spaces.OpenNatKhalimskyOmegaOne
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.SparseTwin055
public import TopologyByExample.Spaces.ReverseNatExtensionBernstein
public import TopologyByExample.Spaces.ReverseNatExtensionCantor
public import TopologyByExample.Spaces.ScaleDcpo
public import TopologyByExample.Spaces.TychonoffCorkscrewBernsteinSpace
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheorySeedValues
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for medium cluster 7 base spaces

This file closes unknown main-property cells for the 12 base spaces in:
`ReverseNatExtensionBernstein`, `ReverseNatExtensionCantor`, `OpenNatKhalimskyOmegaOne`,
`OpenNatTychonoffPlank`, `DeletedCorkscrewBernsteinSpace`, `TychonoffCorkscrewBernsteinSpace`,
`CorkscrewDispersionTreeUnit`, `HewittBernsteinTPD`, `HewittStarIndiscreteTail`,
`KnasterOmegaOneBouquet`, `RealLayeredSpace`, and `ScaleDcpo`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.MediumCluster7MainClosures

/-! ## Shared helpers -/

private theorem omegaOne_cardinal_eq : #OmegaOne = Cardinal.aleph 1 := by
  change Cardinal.mk (ω₁ : Ordinal.{0}).ToType = Cardinal.aleph 1
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem omegaOne_exists_gt_of_countable {C : Set OmegaOne} (hC : C.Countable) :
    ∃ β : OmegaOne, ∀ α ∈ C, α < β := by
  have hc : (⋃ α ∈ C, Iic α).Countable :=
    hC.biUnion fun α _ ↦ (OmegaOne.countable_Iio (Order.succ α)).mono fun _ hγ ↦
      hγ.trans_lt (Order.lt_succ α)
  have hne : (⋃ α ∈ C, Iic α)ᶜ.Nonempty := by
    by_contra! h
    rw [compl_empty_iff] at h
    exact (not_countable (α := OmegaOne)) (countable_univ_iff.mp (h ▸ hc))
  obtain ⟨β, hβ⟩ := hne
  exact ⟨β, fun α hα ↦ not_le.mp fun hle ↦ hβ (mem_biUnion hα hle)⟩

private theorem isNowhereDense_of_closed_interior_empty {X : Type*} [TopologicalSpace X]
    {F : Set X} (hFc : IsClosed F) (hint : interior F = ∅) : IsNowhereDense F := by
  change interior (closure F) = ∅
  rw [hFc.closure_eq, hint]

private theorem semiregularSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (h : SemiregularSpace X) : SemiregularSpace Y := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  intro y U hyU hUo
  obtain ⟨V, hVreg, hVmem, hVsub⟩ := h.isTopologicalBasis.isOpen_iff.mp
    (hUo.preimage e.continuous) (e.symm y) (by simpa using hyU)
  refine ⟨e '' V, ?_, ⟨e.symm y, hVmem, e.apply_symm_apply y⟩, ?_⟩
  · change interior (closure (e '' V)) = e '' V
    rw [← e.image_closure, ← e.image_interior, hVreg]
  · rintro _ ⟨x, hxV, rfl⟩
    exact hVsub hxV

private theorem locallyRelativelyCompactSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (h : LocallyRelativelyCompactSpace X) :
    LocallyRelativelyCompactSpace Y := by
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨U, hUo, hyU, hUc⟩ := h.exists_isOpen_isCompact_closure (e.symm y)
  refine ⟨e '' U, e.isOpenMap U hUo, ⟨e.symm y, hyU, e.apply_symm_apply y⟩, ?_⟩
  rw [← e.image_closure]
  exact hUc.image e.continuous

private theorem weaklyLocallyCompactSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (h : WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace Y := by
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds (e.symm y)
  refine ⟨e '' K, hKc.image e.continuous, ?_⟩
  rw [← e.apply_symm_apply y, ← e.map_nhds_eq]
  exact image_mem_map hKnhds

private theorem isMeagre_univ_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (h : IsMeagre (univ : Set X)) :
    IsMeagre (univ : Set Y) := by
  have heq : e '' (univ : Set X) = univ := e.surjective.range_eq ▸ image_univ
  rw [← heq]
  exact e.isInducing.isMeagre_image h

private theorem not_isMeagre_univ_of_isOpenEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsOpenEmbedding f)
    (hX : ¬IsMeagre (univ : Set X)) : ¬IsMeagre (univ : Set Y) := by
  intro hm
  apply hX
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm ⊢
  obtain ⟨S, hSnwd, hSc, huniv⟩ := hm
  refine ⟨(fun A ↦ f ⁻¹' A) '' S, ?_, hSc.image _, ?_⟩
  · rintro _ ⟨A, hAS, rfl⟩
    have hA : interior (closure A) = ∅ := hSnwd A hAS
    change interior (closure (f ⁻¹' A)) = ∅
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    have hopen : IsOpen (f '' interior (closure (f ⁻¹' A))) :=
      hf.isOpenMap _ isOpen_interior
    have hsub : f '' interior (closure (f ⁻¹' A)) ⊆ closure A := by
      rintro _ ⟨a, ha, rfl⟩
      have ha' : a ∈ closure (f ⁻¹' A) := interior_subset ha
      exact hf.continuous.closure_preimage_subset A ha'
    have hmem : f x ∈ interior (closure A) :=
      interior_maximal hsub hopen ⟨x, hx, rfl⟩
    rw [hA] at hmem
    exact hmem
  · intro x _
    obtain ⟨A, hAS, hxA⟩ := mem_sUnion.mp (huniv (mem_univ (f x)))
    exact mem_sUnion.mpr ⟨f ⁻¹' A, mem_image_of_mem _ hAS, hxA⟩

/-! ## Shared helpers for `OpenNatExtension` and `ReverseNatExtension` -/

section OpenNatHelpers

variable {B : Type*} [TopologicalSpace B]

/-- `ReverseNatExtension B` is canonically homeomorphic to `OpenNatExtension B`. -/
def reverseNatHomeomorphOpenNat : ReverseNatExtension B ≃ₜ OpenNatExtension B where
  toFun := id
  invFun := id
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_def.mpr fun _ hU ↦ hU
  continuous_invFun := continuous_def.mpr fun _ hU ↦ hU

/-- Every basic open set `OpenNatExtension.upTo n` is compact. -/
theorem openNat_isCompact_upTo (n : ℕ) :
    IsCompact (OpenNatExtension.upTo (B := B) n) := by
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  have hmem : OpenNatExtension.inr n ∈ ⋃ i, U i := hcov (le_refl n)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
  refine ⟨{i}, fun z hz ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  rcases z with b | k
  · exact (hUo i).2.2 ⟨n, hi⟩ b
  · exact (hUo i).2.1 n k hz hi

/-- `OpenNatExtension B` is always σ-compact. -/
theorem openNat_sigmaCompactSpace : SigmaCompactSpace (OpenNatExtension B) := by
  refine ⟨⟨OpenNatExtension.upTo, fun n ↦ openNat_isCompact_upTo n, ?_⟩⟩
  ext z
  simp only [mem_iUnion, mem_univ, iff_true]
  rcases z with b | k
  · exact ⟨0, trivial⟩
  · exact ⟨k, le_refl k⟩

/-- `OpenNatExtension B` is always weakly locally compact. -/
theorem openNat_weaklyLocallyCompactSpace :
    WeaklyLocallyCompactSpace (OpenNatExtension B) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with b | k
  · exact ⟨OpenNatExtension.upTo 0, openNat_isCompact_upTo 0,
      (OpenNatExtension.isOpen_upTo 0).mem_nhds trivial⟩
  · exact ⟨OpenNatExtension.upTo k, openNat_isCompact_upTo k,
      (OpenNatExtension.isOpen_upTo k).mem_nhds (le_refl k)⟩

/-- `OpenNatExtension B` is never semiregular. -/
theorem openNat_not_semiregularSpace : ¬SemiregularSpace (OpenNatExtension B) := by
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
  have hVuniv : V = univ := by
    rw [← hVreg, hcl, interior_univ]
  have h1 : OpenNatExtension.inr (1 : ℕ) ∈ OpenNatExtension.upTo (B := B) 0 :=
    hVsub (hVuniv.symm ▸ mem_univ _)
  exact Nat.not_succ_le_zero 0 h1

/-- `OpenNatExtension B` is never locally relatively compact. -/
theorem openNat_not_locallyRelativelyCompactSpace :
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

/-- `OpenNatExtension B` is coherent whenever `B` is coherent. -/
theorem openNat_coherentSpace [CoherentSpace B] : CoherentSpace (OpenNatExtension B) := by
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

/-- `OpenNatExtension B` is locally compact whenever `B` is locally compact. -/
theorem openNat_locallyCompactSpace [LocallyCompactSpace B] :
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

/-- `OpenNatExtension B` is not locally compact when `B` is not locally compact. -/
theorem openNat_not_locallyCompactSpace (hB : ¬LocallyCompactSpace B) :
    ¬LocallyCompactSpace (OpenNatExtension B) := by
  intro h
  exact hB (OpenNatExtension.isOpenEmbedding_inl.locallyCompactSpace)

/-- `OpenNatExtension B` is second countable whenever `B` is second countable. -/
theorem openNat_secondCountableTopology [SecondCountableTopology B] :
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

/-- `OpenNatExtension B` is not separable when `B` is not separable. -/
theorem openNat_not_separableSpace (hB : ¬SeparableSpace B) :
    ¬SeparableSpace (OpenNatExtension B) := by
  intro h
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  apply hB
  refine ⟨OpenNatExtension.inl ⁻¹' D, hDc.preimage OpenNatExtension.inl_injective, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU, hzD⟩ := hDd.inter_open_nonempty (OpenNatExtension.inl '' U)
    (OpenNatExtension.isOpenEmbedding_inl.isOpenMap U hUo) (hUne.image _)
  obtain ⟨b, hbU, rfl⟩ := hzU
  exact ⟨b, hbU, hzD⟩

/-- `OpenNatExtension B` is not countably tight when `B` is not countably tight. -/
theorem openNat_not_countablyTightSpace (hB : ¬CountablyTightSpace B) :
    ¬CountablyTightSpace (OpenNatExtension B) := by
  intro h
  apply hB
  refine ⟨fun A b hb ↦ ?_⟩
  have hmem : OpenNatExtension.inl b ∈ closure (OpenNatExtension.inl '' A) := by
    rw [mem_closure_iff]
    intro U hUo hbU
    obtain ⟨a, haU, haA⟩ := mem_closure_iff.mp hb (OpenNatExtension.inl ⁻¹' U) hUo.1 hbU
    exact ⟨OpenNatExtension.inl a, haU, mem_image_of_mem _ haA⟩
  obtain ⟨C, hCsub, hCc, hCmem⟩ := h.out _ _ hmem
  refine ⟨OpenNatExtension.inl ⁻¹' C, fun a ha ↦ ?_,
    hCc.preimage OpenNatExtension.inl_injective, ?_⟩
  · obtain ⟨a', ha'A, heq⟩ := hCsub ha
    exact OpenNatExtension.inl_injective heq ▸ ha'A
  · rw [mem_closure_iff]
    intro U hUo hbU
    obtain ⟨z, hzU, hzC⟩ := mem_closure_iff.mp hCmem (OpenNatExtension.inl '' U)
      (OpenNatExtension.isOpenEmbedding_inl.isOpenMap U hUo) ⟨b, hbU, rfl⟩
    obtain ⟨a, haU, rfl⟩ := hzU
    exact ⟨a, haU, hzC⟩

/-- `OpenNatExtension B` has a countable dispersion set whenever `B` is totally disconnected. -/
theorem openNat_hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (OpenNatExtension B) := by
  refine ⟨range OpenNatExtension.inr, countable_range _, fun t ht hpre ↦ ?_⟩
  have ht' : t ⊆ range OpenNatExtension.inl := fun z hz ↦ by
    rcases z with b | k
    · exact ⟨b, rfl⟩
    · exact (ht hz ⟨k, rfl⟩).elim
  have hpreB : IsPreconnected (OpenNatExtension.inl ⁻¹' t) := by
    rw [← OpenNatExtension.isOpenEmbedding_inl.isInducing.isPreconnected_image,
      image_preimage_eq_iff.mpr ht']
    exact hpre
  have hsubB : (OpenNatExtension.inl ⁻¹' t).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpreB
  intro x hx y hy
  obtain ⟨a, rfl⟩ := ht' hx
  obtain ⟨b, rfl⟩ := ht' hy
  exact congrArg OpenNatExtension.inl (hsubB hx hy)

/-- `OpenNatExtension B` has no countable dispersion set whenever `B` has no countable
dispersion set. -/
theorem openNat_not_hasCountableDispersionSet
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

/-- `OpenNatExtension B` is of second category whenever `B` is of second category. -/
theorem openNat_secondCategory (hB : ¬IsMeagre (univ : Set B)) :
    ¬IsMeagre (univ : Set (OpenNatExtension B)) :=
  not_isMeagre_univ_of_isOpenEmbedding OpenNatExtension.isOpenEmbedding_inl hB

/-- `OpenNatExtension B` is meagre whenever `B` is nonempty and meagre. -/
theorem openNat_not_secondCategory [Nonempty B] (hB : IsMeagre (univ : Set B)) :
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

/-! ## 1. `ReverseNatExtensionBernstein` -/

namespace ReverseNatExtensionBernstein

private def e :
    TopologyByExample.ReverseNatExtensionBernstein ≃ₜ OpenNatExtension BernsteinPlane.carrier :=
  reverseNatHomeomorphOpenNat

theorem coherentSpace : CoherentSpace TopologyByExample.ReverseNatExtensionBernstein := by
  let _ : CoherentSpace BernsteinPlane.carrier := ⟨fun _ _ h1 _ h2 _ ↦ h1.inter h2⟩
  exact (Homeomorph.coherentSpace_iff e).mpr openNat_coherentSpace

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.ReverseNatExtensionBernstein := fun h ↦
  openNat_not_hasCountableDispersionSet
    Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
    (hasCountableDispersionSet_of_homeomorph e h)

theorem not_locallyCompactSpace :
    ¬LocallyCompactSpace TopologyByExample.ReverseNatExtensionBernstein := by
  intro h
  have h' : LocallyCompactSpace (OpenNatExtension BernsteinPlane.carrier) :=
    e.symm.isOpenEmbedding.locallyCompactSpace
  refine openNat_not_locallyCompactSpace (fun hlc ↦ ?_) h'
  have : BaireSpace BernsteinPlane.carrier := BaireSpace.of_t2Space_locallyCompactSpace
  have : Nonempty BernsteinPlane.carrier :=
    ⟨⟨(BernsteinPlane.meets (BernsteinPlane.vertical 0)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 0)).choose_spec.2⟩⟩
  exact BernsteinPlane.not_secondCategory not_isMeagre_univ_of_baireSpace

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionBernstein := fun h ↦
  openNat_not_locallyRelativelyCompactSpace (locallyRelativelyCompactSpace_of_homeomorph e h)

theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.ReverseNatExtensionBernstein) := by
  have : Nonempty BernsteinPlane.carrier :=
    ⟨⟨(BernsteinPlane.meets (BernsteinPlane.vertical 0)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 0)).choose_spec.2⟩⟩
  have hm : IsMeagre (univ : Set BernsteinPlane.carrier) :=
    not_not.mp BernsteinPlane.not_secondCategory
  have hm' : IsMeagre (univ : Set (OpenNatExtension BernsteinPlane.carrier)) :=
    not_not.mp (openNat_not_secondCategory hm)
  rw [not_not]
  exact isMeagre_univ_of_homeomorph e.symm hm'

theorem secondCountableTopology :
    SecondCountableTopology TopologyByExample.ReverseNatExtensionBernstein :=
  have := openNat_secondCountableTopology (B := BernsteinPlane.carrier)
  e.isInducing.secondCountableTopology

theorem not_semiregularSpace :
    ¬SemiregularSpace TopologyByExample.ReverseNatExtensionBernstein := fun h ↦
  openNat_not_semiregularSpace (semiregularSpace_of_homeomorph e h)

theorem weaklyLocallyCompactSpace :
    WeaklyLocallyCompactSpace TopologyByExample.ReverseNatExtensionBernstein :=
  weaklyLocallyCompactSpace_of_homeomorph e.symm openNat_weaklyLocallyCompactSpace

end ReverseNatExtensionBernstein

/-! ## 2. `ReverseNatExtensionCantor` -/

namespace ReverseNatExtensionCantor

private def e :
    TopologyByExample.ReverseNatExtensionCantor ≃ₜ OpenNatExtension (ℕ → Bool) :=
  reverseNatHomeomorphOpenNat

theorem coherentSpace : CoherentSpace TopologyByExample.ReverseNatExtensionCantor := by
  let _ : CoherentSpace (ℕ → Bool) := ⟨fun _ _ h1 _ h2 _ ↦ h1.inter h2⟩
  exact (Homeomorph.coherentSpace_iff e).mpr openNat_coherentSpace

theorem hasCountableDispersionSet :
    HasCountableDispersionSet TopologyByExample.ReverseNatExtensionCantor :=
  hasCountableDispersionSet_of_homeomorph e.symm openNat_hasCountableDispersionSet

theorem locallyCompactSpace :
    LocallyCompactSpace TopologyByExample.ReverseNatExtensionCantor :=
  have := openNat_locallyCompactSpace (B := ℕ → Bool)
  e.isOpenEmbedding.locallyCompactSpace

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionCantor := fun h ↦
  openNat_not_locallyRelativelyCompactSpace (locallyRelativelyCompactSpace_of_homeomorph e h)

theorem secondCategory :
    ¬IsMeagre (univ : Set TopologyByExample.ReverseNatExtensionCantor) := by
  intro hm
  have hm' : IsMeagre (univ : Set (OpenNatExtension (ℕ → Bool))) :=
    isMeagre_univ_of_homeomorph e hm
  have : BaireSpace (ℕ → Bool) := BaireSpace.of_t2Space_locallyCompactSpace
  exact openNat_secondCategory not_isMeagre_univ_of_baireSpace hm'

theorem secondCountableTopology :
    SecondCountableTopology TopologyByExample.ReverseNatExtensionCantor :=
  have := openNat_secondCountableTopology (B := ℕ → Bool)
  e.isInducing.secondCountableTopology

theorem not_semiregularSpace :
    ¬SemiregularSpace TopologyByExample.ReverseNatExtensionCantor := fun h ↦
  openNat_not_semiregularSpace (semiregularSpace_of_homeomorph e h)

end ReverseNatExtensionCantor

/-! ## 3. `OpenNatKhalimskyOmegaOne` -/

namespace OpenNatKhalimskyOmegaOne

theorem cardinal_le_two_pow_continuum :
    Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum := by
  have hK : #KhalimskyOmegaOne ≤ 𝔠 := by
    have hinj : Function.Injective KhalimskyOmegaOne.toVal := fun _ _ h ↦ KhalimskyOmegaOne.ext h
    calc #KhalimskyOmegaOne ≤ #(WithTop OmegaOne) := Cardinal.mk_le_of_injective hinj
      _ = #OmegaOne + 1 := by simp only [WithTop, Cardinal.mk_option, Cardinal.aleph0_le_mk,
          Cardinal.add_one_of_aleph0_le]
      _ ≤ 𝔠 + 1 := by
        gcongr
        rw [omegaOne_cardinal_eq]
        exact Cardinal.aleph_one_le_continuum
      _ = 𝔠 := Cardinal.add_eq_left Cardinal.aleph0_le_continuum
        (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  have hE : #TopologyByExample.OpenNatKhalimskyOmegaOne ≤ 𝔠 := by
    change #(KhalimskyOmegaOne ⊕ ℕ) ≤ 𝔠
    rw [Cardinal.mk_sum, Cardinal.mk_nat, Cardinal.lift_uzero, Cardinal.lift_uzero]
    exact (add_le_add hK Cardinal.aleph0_le_continuum).trans
      (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl])
  exact hE.trans (Cardinal.cantor 𝔠).le

theorem coherentSpace : CoherentSpace TopologyByExample.OpenNatKhalimskyOmegaOne := by
  let _ : CoherentSpace KhalimskyOmegaOne :=
    DomainTheorySeedValues.khalimskyOmegaOne_coherentSpace
  exact openNat_coherentSpace

theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.OpenNatKhalimskyOmegaOne := by
  refine openNat_not_countablyTightSpace fun h ↦ ?_
  have hmem : KhalimskyOmegaOne.top ∈ closure (range KhalimskyOmegaOne.ofOrd) := by
    rw [mem_closure_iff]
    intro U hUo htop
    obtain ⟨β, hβ⟩ := (KhalimskyOmegaOne.isOpen_iff.mp hUo).1 htop
    exact ⟨KhalimskyOmegaOne.ofOrd (Order.succ β), hβ _ (Order.lt_succ β), mem_range_self _⟩
  obtain ⟨C, hCsub, hCc, hCmem⟩ := h.out _ _ hmem
  have hCpre : (KhalimskyOmegaOne.ofOrd ⁻¹' C).Countable :=
    hCc.preimage KhalimskyOmegaOne.ofOrd_injective
  obtain ⟨β₀, hβ₀⟩ := omegaOne_exists_gt_of_countable hCpre
  let β := KhalimskyOmegaOne.evenAbove β₀
  have hU : IsOpen (KhalimskyOmegaOne.tail β) :=
    KhalimskyOmegaOne.isOpen_tail_of_not_isOdd (KhalimskyOmegaOne.not_isOdd_evenAbove β₀)
  obtain ⟨z, hzU, hzC⟩ := mem_closure_iff.mp hCmem _ hU (by simp [KhalimskyOmegaOne.tail])
  obtain ⟨α, hα⟩ := hCsub hzC
  rw [← hα] at hzU hzC
  have hβα : β < α := by
    rcases hzU with htop | ⟨γ, hβγ, hγ⟩
    · exact (KhalimskyOmegaOne.ofOrd_ne_top α htop).elim
    · exact KhalimskyOmegaOne.ofOrd_injective hγ ▸ hβγ
  exact (hβ₀ α hzC).not_gt ((KhalimskyOmegaOne.le_evenAbove β₀).trans_lt hβα)

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.OpenNatKhalimskyOmegaOne := by
  refine openNat_not_hasCountableDispersionSet fun ⟨S, hSc, htd⟩ ↦ ?_
  have hSpre : (KhalimskyOmegaOne.ofOrd ⁻¹' S).Countable :=
    hSc.preimage KhalimskyOmegaOne.ofOrd_injective
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hSpre
  let α₁ := Order.succ β
  let α₂ := Order.succ α₁
  have hβα₂ : β < α₂ := (Order.lt_succ β).trans (Order.lt_succ α₁)
  have hsub : KhalimskyOmegaOne.ordIoc β α₂ ⊆ Sᶜ := by
    rintro z ⟨γ, hβγ, _, rfl⟩ hS
    exact (hβ γ hS).not_gt hβγ
  have hpre : IsPreconnected (KhalimskyOmegaOne.ordIoc β α₂) :=
    KhalimskyOmegaOne.isPreconnected_ordIoc hβα₂
  have h1 : KhalimskyOmegaOne.ofOrd α₁ ∈ KhalimskyOmegaOne.ordIoc β α₂ :=
    ⟨α₁, Order.lt_succ β, (Order.lt_succ α₁).le, rfl⟩
  have h2 : KhalimskyOmegaOne.ofOrd α₂ ∈ KhalimskyOmegaOne.ordIoc β α₂ :=
    ⟨α₂, hβα₂, le_rfl, rfl⟩
  exact (Order.lt_succ α₁).ne (KhalimskyOmegaOne.ofOrd_injective (htd _ hsub hpre h1 h2))

theorem locallyCompactSpace :
    LocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne := by
  let _ : PrespectralSpace KhalimskyOmegaOne :=
    DomainTheorySeedValues.khalimskyOmegaOne_prespectralSpace
  exact openNat_locallyCompactSpace

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
  openNat_not_locallyRelativelyCompactSpace

theorem not_semiregularSpace :
    ¬SemiregularSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
  openNat_not_semiregularSpace

theorem not_separableSpace :
    ¬SeparableSpace TopologyByExample.OpenNatKhalimskyOmegaOne := by
  refine openNat_not_separableSpace fun h ↦ ?_
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  have hDpre : (KhalimskyOmegaOne.ofOrd ⁻¹' D).Countable :=
    hDc.preimage KhalimskyOmegaOne.ofOrd_injective
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hDpre
  let γ := KhalimskyOmegaOne.oddAbove (Order.succ β)
  have hopen : IsOpen ({KhalimskyOmegaOne.ofOrd γ} : Set KhalimskyOmegaOne) :=
    KhalimskyOmegaOne.isOpen_singleton_of_isOdd (KhalimskyOmegaOne.isOdd_oddAbove _)
  obtain ⟨z, hz, hzD⟩ := hDd.inter_open_nonempty _ hopen (singleton_nonempty _)
  rw [mem_singleton_iff] at hz
  rw [hz] at hzD
  exact (hβ γ hzD).not_gt ((Order.lt_succ β).trans_le (KhalimskyOmegaOne.le_oddAbove _))

theorem sigmaLocallyCompactSpace :
    SigmaCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne ∧
      WeaklyLocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
  ⟨openNat_sigmaCompactSpace, openNat_weaklyLocallyCompactSpace⟩

end OpenNatKhalimskyOmegaOne

/-! ## 4. `OpenNatTychonoffPlank` -/

namespace OpenNatTychonoffPlank

theorem cardinal_le_two_pow_continuum :
    Cardinal.mk TopologyByExample.OpenNatTychonoffPlank ≤ 2 ^ Cardinal.continuum := by
  have h1 : #(OnePoint OmegaOne) ≤ 𝔠 := by
    change #(Option OmegaOne) ≤ 𝔠
    rw [Cardinal.mk_option, omegaOne_cardinal_eq]
    exact (add_le_add Cardinal.aleph_one_le_continuum le_rfl).trans
      (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
        (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
  have h2 : #(OnePoint ℕ) ≤ 𝔠 := by
    change #(Option ℕ) ≤ 𝔠
    rw [Cardinal.mk_option, Cardinal.mk_nat]
    exact (add_le_add Cardinal.aleph0_le_continuum le_rfl).trans
      (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
        (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
  have hB : #(OnePoint OmegaOne × OnePoint ℕ) ≤ 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.lift_uzero]
    exact (mul_le_mul' h1 h2).trans (by rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum])
  have hE : #TopologyByExample.OpenNatTychonoffPlank ≤ 𝔠 := by
    change #((OnePoint OmegaOne × OnePoint ℕ) ⊕ ℕ) ≤ 𝔠
    rw [Cardinal.mk_sum, Cardinal.mk_nat, Cardinal.lift_uzero, Cardinal.lift_uzero]
    exact (add_le_add hB Cardinal.aleph0_le_continuum).trans
      (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl])
  exact hE.trans (Cardinal.cantor 𝔠).le

theorem coherentSpace : CoherentSpace TopologyByExample.OpenNatTychonoffPlank := by
  let _ : CoherentSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    ⟨fun _ _ h1 _ h2 _ ↦ h1.inter h2⟩
  exact openNat_coherentSpace

theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.OpenNatTychonoffPlank := by
  refine openNat_not_countablyTightSpace fun h ↦ ?_
  let f : OmegaOne → OnePoint OmegaOne × OnePoint ℕ :=
    fun α ↦ ((α : OnePoint OmegaOne), OnePoint.infty)
  have hmem : ((OnePoint.infty : OnePoint OmegaOne), (OnePoint.infty : OnePoint ℕ)) ∈
      closure (range f) := by
    rw [mem_closure_iff]
    intro U hUo hUmem
    rw [isOpen_prod_iff] at hUo
    obtain ⟨V, W, hVo, _, hVmem, hWmem, hVW⟩ := hUo _ _ hUmem
    have hVc : IsCompact ((((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V)ᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hVmem).mp hVo).2
    obtain ⟨F, hF⟩ := hVc.elim_finite_subcover (fun α : OmegaOne ↦ Iio α)
      (fun _ ↦ isOpen_Iio) (fun α _ ↦ mem_iUnion.mpr ⟨Order.succ α, Order.lt_succ α⟩)
    let β : OmegaOne := F.sup id
    have hnot : Order.succ β ∉ (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V)ᶜ := by
      intro hmem'
      obtain ⟨γ, hγ⟩ := mem_iUnion.mp (hF hmem')
      obtain ⟨hγF, hlt⟩ := mem_iUnion.mp hγ
      exact (Order.lt_succ β).not_ge (hlt.le.trans (Finset.le_sup (f := id) hγF))
    exact ⟨f (Order.succ β), hVW ⟨not_not.mp hnot, hWmem⟩, mem_range_self _⟩
  obtain ⟨C, hCsub, hCc, hCmem⟩ := h.out _ _ hmem
  have hCpre : (f ⁻¹' C).Countable :=
    hCc.preimage fun _ _ heq ↦ OnePoint.coe_injective (congrArg Prod.fst heq)
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hCpre
  let V : Set (OnePoint OmegaOne) :=
    {x | ∀ α : OmegaOne, x = (α : OnePoint OmegaOne) → β < α}
  have hV : IsOpen V := by
    rw [OnePoint.isOpen_iff_of_mem (fun _ h ↦ (OnePoint.infty_ne_coe _ h).elim)]
    have heq : ((((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V)ᶜ) = Iic β := by
      ext α; simp only [preimage_ofPred_eq, OnePoint.some_eq_iff, forall_eq', mem_compl_iff,
          mem_ofPred_eq, not_lt, mem_Iic, V]
    rw [heq]
    have hIic : IsCompact (Iic β) := by
      have : Iic β = Icc (⊥ : OmegaOne) β := by ext x; simp only [mem_Iic, Icc_bot]
      rw [this]
      exact isCompact_Icc
    exact ⟨isClosed_Iic, hIic⟩
  have hU : IsOpen (V ×ˢ (univ : Set (OnePoint ℕ))) := hV.prod isOpen_univ
  obtain ⟨z, hzU, hzC⟩ := mem_closure_iff.mp hCmem _ hU
    ⟨fun _ h ↦ (OnePoint.infty_ne_coe _ h).elim, trivial⟩
  obtain ⟨α, rfl⟩ := hCsub hzC
  exact (hβ α hzC).not_gt (hzU.1 α rfl)

theorem hasCountableDispersionSet :
    HasCountableDispersionSet TopologyByExample.OpenNatTychonoffPlank := by
  let _ : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let _ : ScatteredSpace (OnePoint OmegaOne) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  let _ : TotallyDisconnectedSpace (OnePoint OmegaOne × OnePoint ℕ) := inferInstance
  exact openNat_hasCountableDispersionSet

theorem locallyCompactSpace :
    LocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
  openNat_locallyCompactSpace

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
  openNat_not_locallyRelativelyCompactSpace

theorem not_semiregularSpace :
    ¬SemiregularSpace TopologyByExample.OpenNatTychonoffPlank :=
  openNat_not_semiregularSpace

theorem not_separableSpace :
    ¬SeparableSpace TopologyByExample.OpenNatTychonoffPlank := by
  refine openNat_not_separableSpace fun h ↦ ?_
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  have hDpre : ((fun p : OnePoint OmegaOne × OnePoint ℕ ↦ p.1) '' D).Countable := hDc.image _
  have hDord : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹'
      ((fun p : OnePoint OmegaOne × OnePoint ℕ ↦ p.1) '' D)).Countable :=
    hDpre.preimage OnePoint.coe_injective
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hDord
  have hsing : IsOpen ({Order.succ β} : Set OmegaOne) := by
    have heq : ({Order.succ β} : Set OmegaOne) = Ioo β (Order.succ (Order.succ β)) := by
      ext γ
      simp only [mem_singleton_iff, mem_Ioo]
      exact ⟨by rintro rfl; exact ⟨Order.lt_succ β, Order.lt_succ _⟩,
        fun ⟨h1, h2⟩ ↦ le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)⟩
    rw [heq]
    exact isOpen_Ioo
  have hopen : IsOpen ({((Order.succ β : OmegaOne) : OnePoint OmegaOne)} ×ˢ
      (univ : Set (OnePoint ℕ))) := by
    have himg : ((↑) : OmegaOne → OnePoint OmegaOne) '' {Order.succ β} =
        {((Order.succ β : OmegaOne) : OnePoint OmegaOne)} := image_singleton
    rw [← himg]
    exact (OnePoint.isOpenEmbedding_coe.isOpenMap {Order.succ β} hsing).prod isOpen_univ
  obtain ⟨z, hzU, hzD⟩ := hDd.inter_open_nonempty _ hopen
    ⟨((Order.succ β : OmegaOne), OnePoint.infty), rfl, trivial⟩
  have hmem : Order.succ β ∈ (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹'
      ((fun p : OnePoint OmegaOne × OnePoint ℕ ↦ p.1) '' D)) :=
    ⟨z, hzD, hzU.1⟩
  exact (hβ (Order.succ β) hmem).not_gt (Order.lt_succ β)

theorem sigmaLocallyCompactSpace :
    SigmaCompactSpace TopologyByExample.OpenNatTychonoffPlank ∧
      WeaklyLocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
  ⟨openNat_sigmaCompactSpace, openNat_weaklyLocallyCompactSpace⟩

end OpenNatTychonoffPlank

/-! ## 5. `RealLayeredSpace` -/

namespace RealLayeredSpace

open TopologyByExample.Spaces.RealLayeredSpace (X cost)

theorem cardinal_eq_continuum : Cardinal.mk X = Cardinal.continuum := by
  let e : X ≃ ℤ × ℝ :=
    ⟨fun x ↦ (x.n, x.r), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_int, Cardinal.mk_real,
    Cardinal.lift_uzero, Cardinal.lift_uzero,
    Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero]

theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace X := by
  intro h
  obtain ⟨γ, hγinj⟩ := h.exists_injective_path (⟨0, 0⟩ : X) ⟨0, 1⟩ (fun heq ↦ by
    have := congrArg X.r heq; norm_num at this)
  have hopen (t : Ioo (0 : ℝ) 1) :
      ∃ p q : ℚ, (p : ℝ) < t.val ∧ t.val < (q : ℝ) ∧
        ∀ s : unitInterval, (p : ℝ) < s.val → s.val < (q : ℝ) →
          γ ⟨t.val, t.property.1.le, t.property.2.le⟩ ≤ γ s := by
    have hU : IsOpen (γ ⁻¹' Ici (γ ⟨t.val, t.property.1.le, t.property.2.le⟩)) :=
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)).preimage γ.continuous
    have ht : (⟨t.val, t.property.1.le, t.property.2.le⟩ : unitInterval) ∈
        γ ⁻¹' Ici (γ ⟨t.val, t.property.1.le, t.property.2.le⟩) :=
      show γ ⟨t.val, t.property.1.le, t.property.2.le⟩ ≤
          γ ⟨t.val, t.property.1.le, t.property.2.le⟩ from le_rfl
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU _ ht
    obtain ⟨p, _, hp2⟩ := exists_rat_btwn (sub_lt_self t.val hε)
    obtain ⟨q, hq1, _⟩ := exists_rat_btwn (lt_add_of_pos_right t.val hε)
    refine ⟨p, q, hp2, hq1, fun s hps hsq ↦ ?_⟩
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith
  choose p q hp hq hle using hopen
  have hunct : ¬Countable (Ioo (0 : ℝ) 1) := by
    intro hc
    have hcard := Cardinal.mk_Ioo_real (show (0 : ℝ) < 1 by norm_num)
    have hle' : #(Ioo (0 : ℝ) 1) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [hcard] at hle'
    exact Cardinal.aleph0_lt_continuum.not_ge hle'
  have hnotinj : ¬Function.Injective (fun t : Ioo (0 : ℝ) 1 ↦ (p t, q t)) := fun hinj ↦
    hunct hinj.countable
  rw [Function.Injective] at hnotinj
  push Not at hnotinj
  obtain ⟨t₁, t₂, heq, hne⟩ := hnotinj
  have hp_eq : p t₁ = p t₂ := congrArg Prod.fst heq
  have hq_eq : q t₁ = q t₂ := congrArg Prod.snd heq
  have h12 : γ ⟨t₁.val, t₁.property.1.le, t₁.property.2.le⟩ ≤
      γ ⟨t₂.val, t₂.property.1.le, t₂.property.2.le⟩ :=
    hle t₁ ⟨t₂.val, t₂.property.1.le, t₂.property.2.le⟩ (hp_eq ▸ hp t₂) (hq_eq ▸ hq t₂)
  have h21 : γ ⟨t₂.val, t₂.property.1.le, t₂.property.2.le⟩ ≤
      γ ⟨t₁.val, t₁.property.1.le, t₁.property.2.le⟩ :=
    hle t₂ ⟨t₁.val, t₁.property.1.le, t₁.property.2.le⟩ (hp_eq.symm ▸ hp t₁) (hq_eq.symm ▸ hq t₁)
  have hteq := hγinj (le_antisymm h12 h21)
  exact hne (Subtype.ext (congrArg (fun u : unitInterval ↦ u.val) hteq))

theorem not_coherentSpace : ¬CoherentSpace X := by
  intro h
  let x : X := ⟨0, 0⟩
  let y : X := ⟨1, -1⟩
  have hIci_comp (a : X) : IsCompact (Ici a) := by
    refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_Ici.mpr (le_refl a)))
    refine ⟨{i}, fun z hz ↦ ?_⟩
    simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo i) hz hi
  have hIci_sat (a : X) : IsSaturated (Ici a) :=
    IsOpen.isSaturated (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a))
  have hcomp : IsCompact (Ici x ∩ Ici y) :=
    h.isCompact_inter _ _ (hIci_comp x) (hIci_sat x) (hIci_comp y) (hIci_sat y)
  have hcost_sub (i j : ℤ) (hi : 0 < i) (hj : 0 < j) : cost (i + j) < cost i + cost j := by
    have hi' : 1 ≤ (i : ℝ) := by exact_mod_cast (show 1 ≤ i by omega)
    have hj' : 1 ≤ (j : ℝ) := by exact_mod_cast (show 1 ≤ j by omega)
    have hh : 0 ≤ ((i : ℝ) * j - 1) * Real.sqrt 2 :=
      mul_nonneg
        (sub_nonneg.mpr ((one_mul (1 : ℝ)) ▸ mul_le_mul hi' hj' (by norm_num) (by linarith)))
        (Real.sqrt_nonneg _)
    unfold cost
    push_cast
    linarith
  obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover
    (fun w : (Ici x ∩ Ici y : Set X) ↦ Ici w.val)
    (fun w ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici w.val))
    (fun w hw ↦ mem_iUnion.mpr ⟨⟨w, hw⟩, mem_Ici.mpr le_rfl⟩)
  let M : ℕ := max (F.sup (fun w ↦ w.val.n.toNat)) 1
  let N : ℤ := (M : ℤ) + 1
  let z : X := ⟨N, -1 + cost (N - 1)⟩
  have hN2 : 2 ≤ N := by
    have hM : 1 ≤ M := le_max_right _ _
    omega
  have hzx : x ≤ z := by
    refine Or.inr ⟨by dsimp only [x, z]; omega, ?_⟩
    have hN3 : 3 ≤ N ∨ N = 2 := by omega
    rcases hN3 with h3 | h2
    · have hN' : (3 : ℝ) ≤ N := by exact_mod_cast h3
      have hsq : 0 ≤ ((N : ℝ) - 2) * Real.sqrt 2 :=
        mul_nonneg (by linarith) (Real.sqrt_nonneg _)
      dsimp only [x, z]
      unfold cost
      push_cast
      linarith
    · dsimp only [x, z]
      rw [h2]
      unfold cost
      norm_num
  have hzy : y ≤ z := Or.inr ⟨by dsimp only [y, z]; omega, by dsimp only [y, z]; linarith⟩
  have hmem := hF ⟨hzx, hzy⟩
  simp only [mem_iUnion] at hmem
  obtain ⟨w, hwF, hwz⟩ := hmem
  have hwn : w.val.n < N := by
    have hle : w.val.n.toNat ≤ M :=
      (Finset.le_sup (f := fun u : (Ici x ∩ Ici y : Set X) ↦ u.val.n.toNat) hwF).trans
        (le_max_left _ _)
    have hself : w.val.n ≤ (w.val.n.toNat : ℤ) := Int.self_le_toNat w.val.n
    omega
  rcases hwz with ⟨heq, _⟩ | ⟨_, hwr⟩
  · exact hwn.ne heq
  · rcases w.property.2 with ⟨h1, _⟩ | ⟨h1, hwr1⟩
    · have hwx0 : 0 ≤ w.val.r := by
        rcases w.property.1 with ⟨h0, _⟩ | ⟨_, hr0⟩
        · dsimp only [y, x] at h0 h1; omega
        · dsimp only [x, y] at h1 hr0
          rw [← h1] at hr0
          have hc1 : cost (1 - 0) = 0 := by unfold cost; norm_num
          linarith
      dsimp only [y, z] at h1 hwr
      rw [← h1] at hwr
      linarith
    · dsimp only [y, z] at h1 hwr1 hwr
      have hsub := hcost_sub (w.val.n - 1) (N - w.val.n) (by omega) (by omega)
      rw [show w.val.n - 1 + (N - w.val.n) = N - 1 by omega] at hsub
      linarith

theorem not_completelyNormalSpace : ¬CompletelyNormalSpace X := by
  intro h
  let a : X := ⟨0, 0⟩
  let b : X := ⟨1, -1⟩
  let c : X := ⟨2, -1⟩
  have hac : a ≤ c := Or.inr ⟨by norm_num, by unfold cost; norm_num⟩
  have hbc : b ≤ c := Or.inr ⟨by norm_num, by unfold cost; norm_num⟩
  have hIic_closed (u : X) : IsClosed (Iic u) := by
    rw [← isOpen_compl_iff, Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro p q hpq hp hq
    exact hp (hpq.trans hq)
  let S : Set X := {a, b, c}
  have : NormalSpace S := inferInstance
  have ha_cl : IsClosed ({⟨a, by simp [S]⟩} : Set S) := by
    rw [isClosed_induced_iff]
    refine ⟨Iic a, hIic_closed a, ?_⟩
    ext ⟨z, hz⟩
    simp only [mem_preimage, mem_Iic, mem_singleton_iff, Subtype.mk.injEq]
    rcases hz with rfl | rfl | rfl
    · simp only [Std.le_refl]
    · constructor
      · rintro (⟨h1, _⟩ | ⟨h1, _⟩) <;> (dsimp [a, b] at h1; omega)
      · intro heq; have := congrArg X.n heq; dsimp only [b, a] at this; omega
    · constructor
      · rintro (⟨h1, _⟩ | ⟨h1, _⟩) <;> (dsimp [a, c] at h1; omega)
      · intro heq; have := congrArg X.n heq; dsimp only [c, a] at this; omega
  have hb_cl : IsClosed ({⟨b, by simp [S]⟩} : Set S) := by
    rw [isClosed_induced_iff]
    refine ⟨Iic b, hIic_closed b, ?_⟩
    ext ⟨z, hz⟩
    simp only [mem_preimage, mem_Iic, mem_singleton_iff, Subtype.mk.injEq]
    rcases hz with rfl | rfl | rfl
    · constructor
      · rintro (⟨h1, _⟩ | ⟨_, h2⟩)
        · dsimp only [a, b] at h1; omega
        · dsimp only [Int.reduceSub, a, b] at h2; unfold cost at h2; norm_num at h2
      · intro heq; have := congrArg X.n heq; dsimp only [a, b] at this; omega
    · simp only [Std.le_refl]
    · constructor
      · rintro (⟨h1, _⟩ | ⟨h1, _⟩) <;> (dsimp [b, c] at h1; omega)
      · intro heq; have := congrArg X.n heq; dsimp only [c, b] at this; omega
  have hdisj : Disjoint ({⟨a, by simp [S]⟩} : Set S) {⟨b, by simp [S]⟩} := by
    rw [disjoint_singleton]
    intro heq
    have := congrArg (fun p : S ↦ p.val.n) heq
    dsimp only [a, b] at this
    omega
  obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := normal_separation ha_cl hb_cl hdisj
  obtain ⟨U', hU'o, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨V', hV'o, rfl⟩ := isOpen_induced_iff.mp hVo
  have hcU : (⟨c, by simp [S]⟩ : S) ∈ Subtype.val ⁻¹' U' :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU'o hac (haU rfl)
  have hcV : (⟨c, by simp [S]⟩ : S) ∈ Subtype.val ⁻¹' V' :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV'o hbc (hbV rfl)
  exact Set.disjoint_left.mp hUV hcU hcV

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet X := by
  intro ⟨S, hSc, htd⟩
  have hne : ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ (⟨0, r₁⟩ : X) ∉ S ∧ (⟨0, r₂⟩ : X) ∉ S := by
    have hpre : ((fun r : ℝ ↦ (⟨0, r⟩ : X)) ⁻¹' S).Countable :=
      hSc.preimage fun _ _ h ↦ congrArg X.r h
    have hinf : (((fun r : ℝ ↦ (⟨0, r⟩ : X)) ⁻¹' S)ᶜ : Set ℝ).Infinite := by
      intro hfin
      have huniv : (univ : Set ℝ).Countable := by
        rw [← union_compl_self ((fun r : ℝ ↦ (⟨0, r⟩ : X)) ⁻¹' S)]
        exact hpre.union hfin.countable
      exact not_countable (α := ℝ) (countable_univ_iff.mp huniv)
    obtain ⟨r₁, hr₁, r₂, hr₂, hne⟩ := hinf.nontrivial
    exact ⟨r₁, r₂, hne, hr₁, hr₂⟩
  obtain ⟨r₁, r₂, hrne, hr₁, hr₂⟩ := hne
  have hpre : IsPreconnected (Sᶜ : Set X) := by
    refine IsPreirreducible.isPreconnected ?_
    rintro U V hUo hVo ⟨x, hxS, hxU⟩ ⟨y, hyS, hyV⟩
    let n := max x.n y.n + 1
    let M := max (x.r + cost (n - x.n)) (y.r + cost (n - y.n))
    have hpre' : ((fun r : ℝ ↦ (⟨n, r⟩ : X)) ⁻¹' S).Countable :=
      hSc.preimage fun _ _ h ↦ congrArg X.r h
    have hsub : ∃ r : ℝ, M ≤ r ∧ (⟨n, r⟩ : X) ∉ S := by
      by_contra! hall
      have hIoo : (Ioo M (M + 1)).Countable := hpre'.mono fun _ h ↦ hall _ h.1.le
      have hcard := Cardinal.mk_Ioo_real (lt_add_one M)
      have hle' : #(Ioo M (M + 1)) ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hIoo
      rw [hcard] at hle'
      exact Cardinal.aleph0_lt_continuum.not_ge hle'
    obtain ⟨r, hrM, hrS⟩ := hsub
    have hxz : x ≤ ⟨n, r⟩ := Or.inr ⟨by dsimp only [n]; omega, (le_max_left _ _).trans hrM⟩
    have hyz : y ≤ ⟨n, r⟩ := Or.inr ⟨by dsimp only [n]; omega, (le_max_right _ _).trans hrM⟩
    exact ⟨⟨n, r⟩, hrS,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hUo hxz hxU,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hVo hyz hyV⟩
  have hsub := htd _ Subset.rfl hpre
  exact hrne (congrArg X.r (hsub hr₁ hr₂))

theorem not_secondCategory : ¬¬IsMeagre (univ : Set X) := by
  rw [not_not]
  let F : ℕ → Set X := fun n ↦ {x : X | x.n ≤ (n : ℤ)}
  have huniv : (univ : Set X) = ⋃ n : ℕ, F n := by
    ext x
    simp only [mem_univ, mem_iUnion, true_iff, F]
    exact ⟨x.n.toNat, Int.self_le_toNat x.n⟩
  rw [huniv]
  refine isMeagre_iUnion fun n ↦ ?_
  have hcl : IsClosed (F n) := by
    rw [← isOpen_compl_iff, Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro x y hxy hx hy
    have hxn : ¬x.n ≤ (n : ℤ) := hx
    have hyn : y.n ≤ (n : ℤ) := hy
    rcases hxy with ⟨h, _⟩ | ⟨h, _⟩ <;> omega
  refine (isNowhereDense_of_closed_interior_empty hcl ?_).isMeagre
  ext x
  simp only [mem_empty_iff_false, iff_false]
  intro hx
  let y : X := ⟨(n : ℤ) + 1, x.r + cost ((n : ℤ) + 1 - x.n)⟩
  have hxn : x.n ≤ (n : ℤ) := interior_subset (s := F n) hx
  have hxy : x ≤ y := Or.inr ⟨by dsimp only [y]; omega, le_rfl⟩
  have hy : y ∈ F n :=
    interior_subset (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp isOpen_interior hxy hx)
  dsimp only [mem_ofPred_eq, F, y] at hy
  omega

theorem sigmaLocallyCompactSpace : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  refine ⟨⟨⟨fun n : ℕ ↦ Ici (⟨-(n : ℤ), -(n : ℝ)⟩ : X), fun n ↦ ?_, ?_⟩⟩, ?_⟩
  · refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp
      (hcov (mem_Ici.mpr (le_refl (⟨-(n : ℤ), -(n : ℝ)⟩ : X))))
    refine ⟨{i}, fun z hz ↦ ?_⟩
    simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo i) hz hi
  · ext z
    simp only [mem_iUnion, mem_Ici, mem_univ, iff_true]
    obtain ⟨k, hk⟩ := exists_nat_gt (max (-z.n : ℝ) (max (-z.r) 2))
    have hzn : (-z.n : ℝ) < k := lt_of_le_of_lt (le_max_left _ _) hk
    have hzn' : -z.n < (k : ℤ) := by exact_mod_cast hzn
    have h1 : -z.r < (k : ℝ) := lt_of_le_of_lt ((le_max_left _ _).trans (le_max_right _ _)) hk
    refine ⟨k, Or.inr ⟨by change -(k : ℤ) < z.n; omega, ?_⟩⟩
    change -(k : ℝ) + cost (z.n - -(k : ℤ)) ≤ z.r
    have hcost : cost (z.n - -(k : ℤ)) ≤ 0 := by
      unfold cost
      have h2' : (2 : ℤ) ≤ z.n - -(k : ℤ) ∨ z.n - -(k : ℤ) = 1 := by omega
      rcases h2' with h2' | h1'
      · have h2r : (2 : ℝ) ≤ ((z.n - -(k : ℤ) : ℤ) : ℝ) := by exact_mod_cast h2'
        have hsq : 0 ≤ (((z.n - -(k : ℤ) : ℤ) : ℝ) - 1) * (((z.n - -(k : ℤ) : ℤ) : ℝ) - 2) *
            Real.sqrt 2 / 2 :=
          div_nonneg (mul_nonneg (mul_nonneg (by linarith) (by linarith)) (Real.sqrt_nonneg _))
            (by norm_num)
        linarith
      · rw [h1']; norm_num
    linarith
  · refine ⟨fun x ↦ ⟨Ici x, ?_, (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      (IsUpperSet.Ici x)).mem_nhds (mem_Ici.mpr le_rfl)⟩⟩
    refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_Ici.mpr le_rfl))
    refine ⟨{i}, fun z hz ↦ ?_⟩
    simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo i) hz hi

end RealLayeredSpace

/-! ## 6. `ScaleDcpo` -/

namespace ScaleDcpo

private theorem not_exists_top : ¬∃ t : TopologyByExample.ScaleDcpo, ∀ y, SpecLE y t := by
  rintro ⟨t, ht⟩
  apply TopologyByExample.ScaleDcpo.not_baireSpace
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have htmem : t ∈ ⋂ n, f n := by
    rw [mem_iInter]
    intro n
    obtain ⟨y, hy⟩ := (hfd n).nonempty
    exact isSaturated_iff_forall_specLE.mp (IsOpen.isSaturated (hfo n)) y hy t (ht y)
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨y, hy⟩ := hUne
  exact ⟨t, isSaturated_iff_forall_specLE.mp (IsOpen.isSaturated hUo) y hy t (ht y), htmem⟩

theorem not_hasDispersionPoint : ¬HasDispersionPoint TopologyByExample.ScaleDcpo := by
  rintro ⟨p, htd⟩
  have hnot_top : ¬∀ y : TopologyByExample.ScaleDcpo, SpecLE y p := fun h ↦ not_exists_top ⟨p, h⟩
  push Not at hnot_top
  obtain ⟨x, hxp⟩ := hnot_top
  rw [specLE_iff_forall_isOpen] at hxp
  push Not at hxp
  obtain ⟨U, hUo, hxU, hpU⟩ := hxp
  have hUnontriv : ∃ y ∈ U, y ≠ x := by
    by_contra! hsub
    have hUeq : U = {x} := Subset.antisymm hsub (singleton_subset_iff.mpr hxU)
    apply not_exists_top
    refine ⟨x, fun y ↦ ?_⟩
    rw [specLE_iff_forall_isOpen]
    intro V hVo hyV
    obtain ⟨z, _, hzU, hzV⟩ :=
      PreirreducibleSpace.isPreirreducible_univ U V hUo hVo ⟨x, trivial, hxU⟩ ⟨y, trivial, hyV⟩
    rw [hUeq, mem_singleton_iff] at hzU
    exact hzU ▸ hzV
  obtain ⟨y, hyU, hyx⟩ := hUnontriv
  have hUsub : U ⊆ ({p}ᶜ : Set TopologyByExample.ScaleDcpo) := fun z hz hzp ↦ hpU (hzp ▸ hz)
  have hUpre : IsPreconnected U := by
    refine IsPreirreducible.isPreconnected ?_
    rintro V W hVo hWo ⟨u, huU, huV⟩ ⟨v, hvU, hvW⟩
    obtain ⟨z, _, hz1, hz2⟩ := PreirreducibleSpace.isPreirreducible_univ
      (U ∩ V) (U ∩ W) (hUo.inter hVo) (hUo.inter hWo)
      ⟨u, trivial, huU, huV⟩ ⟨v, trivial, hvU, hvW⟩
    exact ⟨z, hz1.1, hz1.2, hz2.2⟩
  exact hyx (htd U hUsub hUpre hyU hxU)

end ScaleDcpo

/-! ## Shared helpers for `CompleteBernsteinSpace` -/

section CompleteBernsteinHelpers

open CompleteBernsteinSpace

private theorem not_countablyTightSpace_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f) (hX : ¬CountablyTightSpace X) :
    ¬CountablyTightSpace Y := by
  intro hY
  apply hX
  refine ⟨fun A x hx ↦ ?_⟩
  have hmem : f x ∈ closure (f '' A) := by
    rw [mem_closure_iff]
    intro U hUo hfx
    obtain ⟨a, haU, haA⟩ := mem_closure_iff.mp hx (f ⁻¹' U) (hUo.preimage hf.continuous) hfx
    exact ⟨f a, haU, mem_image_of_mem f haA⟩
  obtain ⟨C, hCsub, hCc, hCmem⟩ := hY.out _ _ hmem
  have hex : ∀ c ∈ C, ∃ a ∈ A, f a = c := fun c hc ↦ hCsub hc
  choose g hgA hgf using hex
  let C' : Set X := {a | ∃ c : C, g c.val c.property = a}
  have hC'sub : C' ⊆ A := by
    rintro a ⟨⟨c, hc⟩, rfl⟩
    exact hgA c hc
  have hC'c : C'.Countable := by
    have : Countable C := hCc.to_subtype
    exact countable_range (fun c : C ↦ g c.val c.property)
  refine ⟨C', hC'sub, hC'c, ?_⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  obtain ⟨V, hVo, rfl⟩ := hf.isOpen_iff.mp hUo
  obtain ⟨y, hyV, hyC⟩ := mem_closure_iff.mp hCmem V hVo hxU
  exact ⟨g y hyC, by simpa only [mem_preimage, hgf y hyC] using hyV, ⟨⟨y, hyC⟩, rfl⟩⟩

private theorem deletedTychonoffPlank_not_countablyTightSpace :
    ¬CountablyTightSpace DeletedTychonoffPlank := by
  let f : OnePoint OmegaOne → DeletedTychonoffPlank := fun x ↦
    ⟨(x, (0 : ℕ)), fun h ↦ OnePoint.coe_ne_infty 0 (congrArg Prod.snd h)⟩
  have hf : IsInducing f := by
    have h1 : IsInducing (fun x : OnePoint OmegaOne ↦ (x, ((0 : ℕ) : OnePoint ℕ))) :=
      IsInducing.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsInducing.id
    exact IsInducing.of_comp (continuous_induced_rng.mpr (continuous_id.prodMk continuous_const))
      continuous_subtypeVal h1
  refine not_countablyTightSpace_of_isInducing hf fun h ↦ ?_
  have hmem : (OnePoint.infty : OnePoint OmegaOne) ∈
      closure (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
    rw [mem_closure_iff]
    intro U hUo hUmem
    have hUc : IsCompact ((((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hUmem).mp hUo).2
    obtain ⟨F, hF⟩ := hUc.elim_finite_subcover (fun α : OmegaOne ↦ Iio α)
      (fun _ ↦ isOpen_Iio) (fun α _ ↦ mem_iUnion.mpr ⟨Order.succ α, Order.lt_succ α⟩)
    let β : OmegaOne := F.sup id
    have hnot : Order.succ β ∉ (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ := by
      intro hmem'
      obtain ⟨γ, hγ⟩ := mem_iUnion.mp (hF hmem')
      obtain ⟨hγF, hlt⟩ := mem_iUnion.mp hγ
      exact (Order.lt_succ β).not_ge (hlt.le.trans (Finset.le_sup (f := id) hγF))
    exact ⟨((Order.succ β : OmegaOne) : OnePoint OmegaOne), not_not.mp hnot, mem_range_self _⟩
  obtain ⟨C, hCsub, hCc, hCmem⟩ := h.out _ _ hmem
  have hCpre : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' C).Countable :=
    hCc.preimage OnePoint.coe_injective
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hCpre
  let V : Set (OnePoint OmegaOne) :=
    {x | ∀ α : OmegaOne, x = (α : OnePoint OmegaOne) → β < α}
  have hV : IsOpen V := by
    rw [OnePoint.isOpen_iff_of_mem (fun _ h ↦ (OnePoint.infty_ne_coe _ h).elim)]
    have heq : ((((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V)ᶜ) = Iic β := by
      ext α; simp only [preimage_ofPred_eq, OnePoint.some_eq_iff, forall_eq', mem_compl_iff,
          mem_ofPred_eq, not_lt, mem_Iic, V]
    rw [heq]
    have hIic : IsCompact (Iic β) := by
      have : Iic β = Icc (⊥ : OmegaOne) β := by ext x; simp only [mem_Iic, Icc_bot]
      rw [this]
      exact isCompact_Icc
    exact ⟨isClosed_Iic, hIic⟩
  obtain ⟨z, hzV, hzC⟩ := mem_closure_iff.mp hCmem V hV
    (fun _ h ↦ (OnePoint.infty_ne_coe _ h).elim)
  obtain ⟨α, rfl⟩ := hCsub hzC
  exact (hβ α hzC).not_gt (hzV α rfl)

private theorem cardinal_openB : #OpenB = 𝔠 := by
  apply le_antisymm
  · calc #OpenB ≤ #(ℝ × ℝ) :=
        Cardinal.mk_le_of_injective fun _ _ h ↦
          Subtype.ext (Subtype.ext h)
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  · have hIoi : #(Ioi (1 : ℝ)) = 𝔠 := by
      let e : ℝ ≃ Ioi (1 : ℝ) :=
        ⟨fun x ↦ ⟨Real.exp x + 1, show (1 : ℝ) < Real.exp x + 1 by linarith [Real.exp_pos x]⟩,
         fun y ↦ Real.log (y.val - 1),
         fun x ↦ by dsimp only; rw [add_sub_cancel_right, Real.log_exp],
         fun y ↦ Subtype.ext (by
           have hpos : 0 < y.val - 1 := sub_pos.mpr y.property
           dsimp only; rw [Real.exp_log hpos]; ring)⟩
      rw [← Cardinal.mk_congr e, Cardinal.mk_real]
    rw [← hIoi]
    refine Cardinal.mk_le_of_injective
      (f := fun r : Ioi (1 : ℝ) ↦
        ⟨⟨(BernsteinPlane.meets (BernsteinPlane.vertical r.val)).choose,
          (BernsteinPlane.meets (BernsteinPlane.vertical r.val)).choose_spec.2⟩, by
          have h1 : (BernsteinPlane.meets (BernsteinPlane.vertical r.val)).choose.1 = r.val :=
            (BernsteinPlane.meets (BernsteinPlane.vertical r.val)).choose_spec.1
          have hr : 1 < r.val := r.property
          refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
          · have := congrArg (fun p : Bernstein ↦ p.val.1) h
            rw [p₀_fst] at this; linarith
          · have := congrArg (fun p : Bernstein ↦ p.val.1) h
            rw [p₁_fst] at this; linarith⟩)
      fun a b h ↦ by
        have h1 : (BernsteinPlane.meets (BernsteinPlane.vertical a.val)).choose.1 = a.val :=
          (BernsteinPlane.meets (BernsteinPlane.vertical a.val)).choose_spec.1
        have h2 : (BernsteinPlane.meets (BernsteinPlane.vertical b.val)).choose.1 = b.val :=
          (BernsteinPlane.meets (BernsteinPlane.vertical b.val)).choose_spec.1
        have heq := congrArg (fun p : OpenB ↦ p.val.val.1) h
        exact Subtype.ext (by linarith)

private theorem completeBernstein_card_eq_continuum {X : Type} [Nontrivial X] (hX : #X ≤ 𝔠) :
    #(CompleteBernsteinSpace X) = 𝔠 := by
  obtain ⟨x₀, x₁, hne⟩ := exists_pair_ne X
  let e0 : Edge X := ⟨(x₀, x₁), hne⟩
  apply le_antisymm
  · change #(X ⊕ (Edge X × OpenB)) ≤ 𝔠
    have hE : #(Edge X) ≤ 𝔠 := by
      calc #(Edge X) ≤ #(X × X) := Cardinal.mk_subtype_le _
        _ = #X * #X := by rw [Cardinal.mk_prod, Cardinal.lift_uzero]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hX hX
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    rw [Cardinal.mk_sum, Cardinal.mk_prod, cardinal_openB]
    simp only [Cardinal.lift_uzero]
    exact (add_le_add hX ((mul_le_mul' hE le_rfl).trans
      (by rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]))).trans
      (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl])
  · rw [← cardinal_openB]
    exact Cardinal.mk_le_of_injective (f := edgePt e0) (fun _ _ h ↦ by
      have := Sum.inr.inj h
      exact congrArg Prod.snd this)

private theorem completeBernstein_not_ccc {X : Type} [TopologicalSpace X]
    (hX : ¬Countable X) :
    ¬∀ S : Set (Set (CompleteBernsteinSpace X)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  obtain ⟨x₀⟩ : Nonempty X := by
    by_contra! h
    exact hX inferInstance
  let w0 : OpenB :=
    ⟨⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩, by
      have h1 : (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose.1 = 2 :=
        (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
      refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
      · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₀_fst] at this; linarith
      · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₁_fst] at this; linarith⟩
  let ι := {x : X // x ≠ x₀}
  let U : ι → Set (CompleteBernsteinSpace X) :=
    fun x ↦ range (edgePt ⟨(x₀, x.val), x.property.symm⟩)
  have hU_inj : Function.Injective U := by
    intro a b heq
    have hmem : edgePt ⟨(x₀, a.val), a.property.symm⟩ w0 ∈ U b := heq ▸ mem_range_self w0
    obtain ⟨w, hw⟩ := hmem
    have h1 := congrArg Prod.fst (Sum.inr.inj hw)
    exact Subtype.ext (congrArg (fun e : Edge X ↦ e.val.2) h1).symm
  have hSc : (range U).Countable := by
    apply hccc (range U)
    · rintro _ ⟨a, rfl⟩
      exact ⟨(isOpenEmbedding_edgePt _).isOpen_range, ⟨_, mem_range_self w0⟩⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq, Set.disjoint_left]
      rintro _ ⟨w₁, rfl⟩ ⟨w₂, hw₂⟩
      have h1 := congrArg Prod.fst (Sum.inr.inj hw₂)
      have hab : a = b := Subtype.ext (congrArg (fun e : Edge X ↦ e.val.2) h1).symm
      exact hne (hab ▸ rfl)
  have hιc : Countable ι := by
    have huniv : (univ : Set ι).Countable := by
      have hpre := hSc.preimage hU_inj
      rwa [preimage_range] at hpre
    exact countable_univ_iff.mp huniv
  apply hX
  have huniv : (univ : Set X) = insert x₀ (range (Subtype.val : ι → X)) := by
    ext x
    simp only [mem_univ, mem_insert_iff, mem_range, true_iff]
    by_cases hx : x = x₀
    · exact Or.inl hx
    · exact Or.inr ⟨⟨x, hx⟩, rfl⟩
  exact countable_univ_iff.mp (huniv ▸ (countable_range _).insert x₀)

private theorem completeBernstein_not_hasCountableDispersionSet {X : Type} [TopologicalSpace X]
    [Nontrivial X] : ¬HasCountableDispersionSet (CompleteBernsteinSpace X) := by
  intro ⟨S, hSc, htd⟩
  obtain ⟨x₀, x₁, hne⟩ := exists_pair_ne X
  let e0 : Edge X := ⟨(x₀, x₁), hne⟩
  apply Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
  let S₀ : Set Bernstein := {p₀, p₁} ∪ (Subtype.val '' (edgePt e0 ⁻¹' S))
  have hS₀c : S₀.Countable :=
    ((countable_singleton p₁).insert p₀).union
      ((hSc.preimage fun _ _ h ↦ congrArg Prod.snd (Sum.inr.inj h)).image _)
  refine ⟨S₀, hS₀c, fun t ht hpre ↦ ?_⟩
  have ht_openB : ∀ z ∈ t, z ≠ p₀ ∧ z ≠ p₁ := fun z hz ↦
    ⟨fun h ↦ ht hz (Or.inl (Or.inl h)), fun h ↦ ht hz (Or.inl (Or.inr h))⟩
  let f : t → CompleteBernsteinSpace X := fun z ↦ edgePt e0 ⟨z.val, ht_openB z.val z.property⟩
  have hf_cont : Continuous f :=
    (continuous_edgePt e0).comp (continuous_subtypeVal.subtype_mk _)
  have hf_sub : range f ⊆ Sᶜ := by
    rintro _ ⟨⟨z, hz⟩, rfl⟩ hmem
    exact ht hz (Or.inr ⟨⟨z, ht_openB z hz⟩, hmem, rfl⟩)
  have hf_pre : IsPreconnected (range f) := by
    rw [← image_univ]
    have : PreconnectedSpace t := Subtype.preconnectedSpace hpre
    exact isPreconnected_univ.image f hf_cont.continuousOn
  have hsub := htd _ hf_sub hf_pre
  intro a ha b hb
  have heq := hsub (mem_range_self ⟨a, ha⟩) (mem_range_self ⟨b, hb⟩)
  have h1 := congrArg Prod.snd (Sum.inr.inj heq)
  exact congrArg Subtype.val h1

private theorem completeBernstein_not_pseudocompactSpace {X : Type} [TopologicalSpace X]
    [T1Space X] [Nontrivial X] : ¬PseudocompactSpace (CompleteBernsteinSpace X) := by
  intro hpc
  obtain ⟨x₀, x₁, hne⟩ := exists_pair_ne X
  let e0 : Edge X := ⟨(x₀, x₁), hne⟩
  -- Pick a point `q ∈ ℝ² \ BernsteinPlane.carrier` with `q.1 > 2` (hence distinct from `p₀, p₁`).
  have hq_exists : ∃ q : ℝ × ℝ, 2 < q.1 ∧ q ∉ BernsteinPlane.carrier := by
    -- `BernsteinPlane.carrier` is meagre in `ℝ²`, while `{q | 2 < q.1}` is nonempty open in `ℝ²`.
    by_contra! hall
    have hopen : IsOpen {q : ℝ × ℝ | 2 < q.1} := isOpen_lt continuous_const continuous_fst
    have hne' : ({q : ℝ × ℝ | 2 < q.1} : Set (ℝ × ℝ)).Nonempty := ⟨(3, 0), by norm_num⟩
    have hm : IsMeagre (univ : Set BernsteinPlane.carrier) :=
      not_not.mp BernsteinPlane.not_secondCategory
    have hm_img : IsMeagre (BernsteinPlane.carrier : Set (ℝ × ℝ)) := by
      rw [← Subtype.range_val (s := BernsteinPlane.carrier), ← image_univ]
      exact IsInducing.subtypeVal.isMeagre_image hm
    have hm_sub : IsMeagre {q : ℝ × ℝ | 2 < q.1} := hm_img.mono hall
    have hne_res : ({q : ℝ × ℝ | 2 < q.1} ∩ ({q : ℝ × ℝ | 2 < q.1})ᶜ).Nonempty :=
      (dense_of_mem_residual hm_sub).inter_open_nonempty _ hopen hne'
    simp only [inf_compl_self, bot_eq_empty, Set.not_nonempty_empty] at hne_res
  obtain ⟨q, hq2, hqB⟩ := hq_exists
  -- For `w : OpenB`, `w.val.val ≠ q`, so `dist w.val.val q > 0`.
  -- Choose `r = 1/2`: every `w` with `dist w q ≤ 1/2` has `w.1 > 3/2`, while `p₀.1 = 0, p₁.1 = 1`.
  classical
  let g : CompleteBernsteinSpace X → ℝ := fun z ↦
    match z with
    | Sum.inl _ => 0
    | Sum.inr (e, s) =>
      if e = e0 then max (1 / dist s.val.val q - 2) 0 else 0
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro U hUo
    rw [CompleteBernsteinSpace.isOpen_iff]
    refine ⟨?_, ?_, ?_, ?_⟩
    · have hpre : vertex ⁻¹' (g ⁻¹' U) = if (0 : ℝ) ∈ U then univ else ∅ := by
        ext x
        change (0 : ℝ) ∈ U ↔ _
        split_ifs <;> simp_all
      rw [hpre]; split_ifs <;> simp [isOpen_univ, isOpen_empty]
    · intro e
      by_cases he : e = e0
      · subst he
        have hcont_e : Continuous (fun s : OpenB ↦ max (1 / dist s.val.val q - 2) 0) := by
          refine Continuous.max ?_ continuous_const
          refine (continuous_const.div ((continuous_subtypeVal.comp continuous_subtypeVal).dist
            continuous_const) fun s ↦ ?_).sub continuous_const
          exact ne_of_gt (dist_pos.mpr fun h ↦ hqB (h ▸ s.val.property))
        have hpre : edgePt e0 ⁻¹' (g ⁻¹' U) =
            (fun s : OpenB ↦ max (1 / dist s.val.val q - 2) 0) ⁻¹' U := by
          ext s
          change (if e0 = e0 then max (1 / dist s.val.val q - 2) 0 else 0) ∈ U ↔ _
          simp only [↓reduceIte, ne_eq, one_div, mem_preimage]
        rw [hpre]
        exact hUo.preimage hcont_e
      · have hpre : edgePt e ⁻¹' (g ⁻¹' U) = if (0 : ℝ) ∈ U then univ else ∅ := by
          ext s
          change (if e = e0 then max (1 / dist s.val.val q - 2) 0 else 0) ∈ U ↔ _
          rw [ite_eq_right he]
          split_ifs <;> simp_all
        rw [hpre]; split_ifs <;> simp [isOpen_univ, isOpen_empty]
    · intro x hx y hxy
      have h0U : (0 : ℝ) ∈ U := hx
      refine ⟨⟨1 / 2, by norm_num, fun s hs ↦ ?_⟩, ⟨1 / 2, by norm_num, fun s hs ↦ ?_⟩⟩
      · change g (edgePt ⟨(x, y), hxy⟩ s) ∈ U
        dsimp only [g, edgePt]
        split_ifs
        · have hdist : 1 / 2 ≤ dist s.val.val q := by
            have h1 : |s.val.val.1 - 0| ≤ dist s.val.val p₀.val := by
              rw [← p₀_fst]; exact Real.dist_eq _ _ ▸ le_max_left _ _
            have h2 : |s.val.val.1 - q.1| ≤ dist s.val.val q :=
              Real.dist_eq _ _ ▸ le_max_left _ _
            have hs' : dist s.val.val p₀.val < 1 / 2 := hs
            have : s.val.val.1 < 1 / 2 := by linarith [abs_le.mp h1]
            linarith [abs_le.mp h2]
          have hle : 1 / dist s.val.val q - 2 ≤ 0 := by
            rw [sub_nonpos, div_le_iff₀ (by linarith)]
            linarith
          rwa [max_eq_right hle]
        · exact h0U
      · change g (edgePt ⟨(y, x), hxy.symm⟩ s) ∈ U
        dsimp only [g, edgePt]
        split_ifs
        · have hdist : 1 / 2 ≤ dist s.val.val q := by
            have h1 : |s.val.val.1 - 1| ≤ dist s.val.val p₁.val := by
              rw [← p₁_fst]; exact Real.dist_eq _ _ ▸ le_max_left _ _
            have h2 : |s.val.val.1 - q.1| ≤ dist s.val.val q :=
              Real.dist_eq _ _ ▸ le_max_left _ _
            have hs' : dist s.val.val p₁.val < 1 / 2 := hs
            have : s.val.val.1 < 3 / 2 := by linarith [abs_le.mp h1]
            linarith [abs_le.mp h2]
          have hle : 1 / dist s.val.val q - 2 ≤ 0 := by
            rw [sub_nonpos, div_le_iff₀ (by linarith)]
            linarith
          rwa [max_eq_right hle]
        · exact h0U
    · intro x hx
      have h0U : (0 : ℝ) ∈ U := hx
      by_cases hx0 : x = x₀
      · refine ⟨({x₁}ᶜ : Set X), isClosed_singleton.isOpen_compl,
          by simp [hx0, hne], fun u _ ↦ h0U, fun u _ v hv huv s ↦ ?_⟩
        change g (edgePt ⟨(u, v), huv⟩ s) ∈ U
        have hne_e : (⟨(u, v), huv⟩ : Edge X) ≠ e0 := fun heq ↦
          hv (congrArg (fun e : Edge X ↦ e.val.2) heq)
        simp only [ne_eq, one_div, edgePt, hne_e, ↓reduceIte, h0U, g]
      · refine ⟨({x₀}ᶜ : Set X), isClosed_singleton.isOpen_compl,
          by simp [hx0], fun u _ ↦ h0U, fun u hu v _ huv s ↦ ?_⟩
        change g (edgePt ⟨(u, v), huv⟩ s) ∈ U
        have hne_e : (⟨(u, v), huv⟩ : Edge X) ≠ e0 := fun heq ↦
          hu (congrArg (fun e : Edge X ↦ e.val.1) heq)
        simp only [ne_eq, one_div, edgePt, hne_e, ↓reduceIte, h0U, g]
  obtain ⟨⟨M, hM⟩, -⟩ := hpc.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩
  let r : ℝ := min (1 / (max M 0 + 3)) (1 / 2)
  have hrpos : 0 < r := lt_min (by positivity) (by norm_num)
  obtain ⟨z, hzball, hzB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
    (Metric.ball q r) Metric.isOpen_ball ⟨q, Metric.mem_ball_self hrpos⟩
  have hzq : z ≠ q := fun h ↦ hqB (h ▸ hzB)
  have hdist_pos : 0 < dist z q := dist_pos.mpr hzq
  have hdist_lt : dist z q < r := hzball
  have hz_ne : (⟨z, hzB⟩ : Bernstein) ≠ p₀ ∧ (⟨z, hzB⟩ : Bernstein) ≠ p₁ := by
    have h2 : |z.1 - q.1| ≤ dist z q := Real.dist_eq _ _ ▸ le_max_left _ _
    have hr12 : r ≤ 1 / 2 := min_le_right _ _
    have hz1 : 3 / 2 < z.1 := by linarith [abs_le.mp h2]
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₀_fst] at this; linarith
    · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₁_fst] at this; linarith
  let s : OpenB := ⟨⟨z, hzB⟩, hz_ne⟩
  have hleM : g (edgePt e0 s) ≤ M := hM ⟨edgePt e0 s, rfl⟩
  have hge : 1 / dist z q - 2 ≤ g (edgePt e0 s) := by
    simp only [g, edgePt, ↓reduceIte, s]
    exact le_max_left _ _
  have hlt1 : dist z q < 1 / (max M 0 + 3) := hdist_lt.trans_le (min_le_left _ _)
  have hgt : max M 0 + 3 < 1 / dist z q := by
    rw [lt_div_iff₀ hdist_pos]
    have := (lt_div_iff₀ (show 0 < max M 0 + 3 by positivity)).mp hlt1
    linarith
  linarith [le_max_left M 0]

private theorem completeBernstein_not_secondCategory {X : Type} [TopologicalSpace X]
    [Nontrivial X] : ¬¬IsMeagre (univ : Set (CompleteBernsteinSpace X)) := by
  rw [not_not]
  have hVcl : IsClosed (range (vertex : X → CompleteBernsteinSpace X)) :=
    isClosedEmbedding_vertex.isClosed_range
  have hVnwd : IsNowhereDense (range (vertex : X → CompleteBernsteinSpace X)) := by
    refine isNowhereDense_of_closed_interior_empty hVcl ?_
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨x, hx⟩ := interior_subset hz
    obtain ⟨y, hyx⟩ := exists_ne x
    obtain ⟨⟨ε, hε, hout⟩, -⟩ :=
      (CompleteBernsteinSpace.isOpen_iff.mp isOpen_interior).2.2.1 x (hx ▸ hz) y hyx.symm
    obtain ⟨q, hqball, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      (Metric.ball p₀.val (min ε (d₀ / 2)) \ {p₀.val})
      (Metric.isOpen_ball.sdiff isClosed_singleton)
      (by
        let δ := min ε (d₀ / 2) / 2
        have hδ : 0 < δ := by positivity [d₀_pos]
        refine ⟨(p₀.val.1 + δ, p₀.val.2), ?_, fun h ↦ by
          have := congrArg Prod.fst h; linarith⟩
        rw [Metric.mem_ball, Prod.dist_eq]
        simp only [dist_self, Real.dist_eq, add_sub_cancel_left, abs_of_pos hδ, max_eq_left hδ.le]
        dsimp only [δ]
        linarith [lt_min hε (half_pos d₀_pos)])
    have hq_ne0 : (⟨q, hqB⟩ : Bernstein) ≠ p₀ := fun h ↦ hqball.2 (congrArg Subtype.val h)
    have hq_ne1 : (⟨q, hqB⟩ : Bernstein) ≠ p₁ := by
      intro h
      have hdist : dist q p₀.val < d₀ / 2 :=
        lt_of_lt_of_le hqball.1 (min_le_right _ _)
      have heq : q = p₁.val := congrArg Subtype.val h
      rw [heq, dist_comm] at hdist
      change d₀ < d₀ / 2 at hdist
      linarith [d₀_pos]
    have hmem : edgePt ⟨(x, y), hyx.symm⟩ ⟨⟨q, hqB⟩, hq_ne0, hq_ne1⟩ ∈
        interior (range (vertex : X → CompleteBernsteinSpace X)) :=
      hout _ (lt_of_lt_of_le hqball.1 (min_le_left _ _))
    obtain ⟨w, hw⟩ := interior_subset hmem
    cases hw
  -- Now show the union of all open edges is meagre!
  have hmB : IsMeagre (univ : Set OpenB) := by
    have hm : IsMeagre (univ : Set Bernstein) := not_not.mp BernsteinPlane.not_secondCategory
    rw [isMeagre_iff_countable_union_isNowhereDense] at hm ⊢
    obtain ⟨S, hSnwd, hSc, huniv⟩ := hm
    have hopen : IsOpenEmbedding (Subtype.val : OpenB → Bernstein) := by
      have ho : IsOpen {w : Bernstein | w ≠ p₀ ∧ w ≠ p₁} := by
        have heq : {w : Bernstein | w ≠ p₀ ∧ w ≠ p₁} = ({p₀} ∪ {p₁} : Set Bernstein)ᶜ := by
          ext w; simp only [ne_eq, mem_ofPred_eq, union_singleton, mem_compl_iff, mem_insert_iff,
              mem_singleton_iff, not_or, and_comm]
        rw [heq]
        exact ((isClosed_singleton (x := p₀)).union (isClosed_singleton (x := p₁))).isOpen_compl
      exact ho.isOpenEmbedding_subtypeVal
    refine ⟨(fun A ↦ (Subtype.val : OpenB → Bernstein) ⁻¹' A) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      have hA : interior (closure A) = ∅ := hSnwd A hAS
      change interior (closure ((Subtype.val : OpenB → Bernstein) ⁻¹' A)) = ∅
      ext x
      simp only [mem_empty_iff_false, iff_false]
      intro hx
      have hsub : Subtype.val '' interior (closure ((Subtype.val : OpenB → Bernstein) ⁻¹' A)) ⊆
          closure A := by
        rintro _ ⟨a, ha, rfl⟩
        exact hopen.continuous.closure_preimage_subset A (interior_subset ha)
      have hmem : x.val ∈ interior (closure A) :=
        interior_maximal hsub (hopen.isOpenMap _ isOpen_interior) ⟨x, hx, rfl⟩
      rw [hA] at hmem
      exact hmem
    · intro x _
      obtain ⟨A, hAS, hxA⟩ := mem_sUnion.mp (huniv (mem_univ x.val))
      exact mem_sUnion.mpr ⟨Subtype.val ⁻¹' A, mem_image_of_mem _ hAS, hxA⟩
  rw [isMeagre_iff_countable_union_isNowhereDense] at hmB
  obtain ⟨S, hSnwd, hSc, huniv⟩ := hmB
  have hEdges_meagre : IsMeagre (⋃ e : Edge X, range (edgePt e)) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun A : Set OpenB ↦ ⋃ e : Edge X, edgePt e '' A) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      have hA : interior (closure A) = ∅ := hSnwd A hAS
      change interior (closure (⋃ e : Edge X, edgePt e '' A)) = ∅
      ext z
      simp only [mem_empty_iff_false, iff_false]
      intro hz
      -- If `z` is in `interior (closure ...)`, pick an open neighborhood `W` of `z` inside it.
      -- Since `W` is nonempty open, it meets some open edge `e` (if `z = vertex x`, `W` meets
      -- incident edges).
      have hW : ∃ e : Edge X, ∃ s : OpenB,
          edgePt e s ∈ interior (closure (⋃ e' : Edge X, edgePt e' '' A)) := by
        rcases z with x | ⟨e, s⟩
        · obtain ⟨y, hyx⟩ := exists_ne x
          obtain ⟨⟨ε, hε, hout⟩, -⟩ :=
            (CompleteBernsteinSpace.isOpen_iff.mp isOpen_interior).2.2.1 x hz y hyx.symm
          obtain ⟨q, hqball, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
            (Metric.ball p₀.val (min ε (d₀ / 2)) \ {p₀.val})
            (Metric.isOpen_ball.sdiff isClosed_singleton)
            (by
              let δ := min ε (d₀ / 2) / 2
              have hδ : 0 < δ := by positivity [d₀_pos]
              refine ⟨(p₀.val.1 + δ, p₀.val.2), ?_, fun h ↦ by
                have := congrArg Prod.fst h; linarith⟩
              rw [Metric.mem_ball, Prod.dist_eq]
              simp only [dist_self, Real.dist_eq, add_sub_cancel_left, abs_of_pos hδ,
                max_eq_left hδ.le]
              dsimp only [δ]
              linarith [lt_min hε (half_pos d₀_pos)])
          have hq_ne0 : (⟨q, hqB⟩ : Bernstein) ≠ p₀ := fun h ↦ hqball.2 (congrArg Subtype.val h)
          have hq_ne1 : (⟨q, hqB⟩ : Bernstein) ≠ p₁ := by
            intro h
            have hdist : dist q p₀.val < d₀ / 2 := lt_of_lt_of_le hqball.1 (min_le_right _ _)
            have heq : q = p₁.val := congrArg Subtype.val h
            rw [heq, dist_comm] at hdist
            change d₀ < d₀ / 2 at hdist
            linarith [d₀_pos]
          exact ⟨⟨(x, y), hyx.symm⟩, ⟨⟨q, hqB⟩, hq_ne0, hq_ne1⟩,
            hout _ (lt_of_lt_of_le hqball.1 (min_le_left _ _))⟩
        · exact ⟨e, s, hz⟩
      obtain ⟨e, s, hs⟩ := hW
      let W : Set OpenB := edgePt e ⁻¹' interior (closure (⋃ e' : Edge X, edgePt e' '' A))
      have hWo : IsOpen W := isOpen_interior.preimage (continuous_edgePt e)
      have hWsub : W ⊆ closure A := by
        intro t ht
        have ht' : edgePt e t ∈ closure (⋃ e' : Edge X, edgePt e' '' A) := interior_subset ht
        rw [mem_closure_iff]
        intro V hVo htV
        have hV' : IsOpen (edgePt e '' V) := (isOpenEmbedding_edgePt e).isOpenMap V hVo
        obtain ⟨u, ⟨w, hwV, rfl⟩, hu⟩ := mem_closure_iff.mp ht' (edgePt e '' V) hV' ⟨t, htV, rfl⟩
        obtain ⟨e', ⟨w', hw'A, heq⟩⟩ := mem_iUnion.mp hu
        have he' : e' = e := congrArg Prod.fst (Sum.inr.inj heq)
        subst he'
        have hw' : w' = w := congrArg Prod.snd (Sum.inr.inj heq)
        exact ⟨w, hwV, hw' ▸ hw'A⟩
      have hsmem : s ∈ interior (closure A) := interior_maximal hWsub hWo hs
      rw [hA] at hsmem
      exact hsmem
    · rintro z hz
      obtain ⟨e, ⟨s, rfl⟩⟩ := mem_iUnion.mp hz
      obtain ⟨A, hAS, hsA⟩ := mem_sUnion.mp (huniv (mem_univ s))
      exact mem_sUnion.mpr ⟨⋃ e' : Edge X, edgePt e' '' A, mem_image_of_mem _ hAS,
        mem_iUnion.mpr ⟨e, mem_image_of_mem _ hsA⟩⟩
  have huniv_eq : (univ : Set (CompleteBernsteinSpace X)) =
      range (vertex : X → CompleteBernsteinSpace X) ∪ ⋃ e : Edge X, range (edgePt e) := by
    ext z
    rcases z with x | ⟨e, s⟩
    · exact ⟨fun _ ↦ Or.inl ⟨x, rfl⟩, fun _ ↦ trivial⟩
    · exact ⟨fun _ ↦ Or.inr (mem_iUnion.mpr ⟨e, mem_range_self s⟩), fun _ ↦ trivial⟩
  rw [huniv_eq]
  exact hVnwd.isMeagre.union hEdges_meagre

private theorem completeBernstein_not_sequentiallyDiscreteSpace {X : Type} [TopologicalSpace X]
    [Nontrivial X] : ¬SequentiallyDiscreteSpace (CompleteBernsteinSpace X) := by
  intro hsd
  obtain ⟨x₀, x₁, hne⟩ := exists_pair_ne X
  let e0 : Edge X := ⟨(x₀, x₁), hne⟩
  let w0 : OpenB :=
    ⟨⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩, by
      have h1 : (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose.1 = 2 :=
        (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
      refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
      · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₀_fst] at this; linarith
      · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₁_fst] at this; linarith⟩
  have hseq (n : ℕ) : ∃ w : OpenB, w ≠ w0 ∧ dist w.val.val w0.val.val < 1 / ((n : ℝ) + 2) := by
    have hr : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    obtain ⟨q, hqball, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      (Metric.ball w0.val.val (1 / ((n : ℝ) + 2)) \ {w0.val.val})
      (Metric.isOpen_ball.sdiff isClosed_singleton)
      (by
        let δ := 1 / (2 * ((n : ℝ) + 2))
        have hδ : 0 < δ := by positivity
        refine ⟨(w0.val.val.1 + δ, w0.val.val.2), ?_, fun h ↦ by
          have := congrArg Prod.fst h; linarith⟩
        rw [Metric.mem_ball, Prod.dist_eq]
        simp only [dist_self, Real.dist_eq, add_sub_cancel_left, abs_of_pos hδ, max_eq_left hδ.le]
        dsimp only [δ]
        have : (0 : ℝ) < (n : ℝ) + 2 := by positivity
        field_simp
        linarith)
    have hq_ne : (⟨q, hqB⟩ : Bernstein) ≠ p₀ ∧ (⟨q, hqB⟩ : Bernstein) ≠ p₁ := by
      have h2 : |q.1 - w0.val.val.1| ≤ dist q w0.val.val :=
        Real.dist_eq _ _ ▸ le_max_left _ _
      have hw0 : w0.val.val.1 = 2 :=
        (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
      have hdist : dist q w0.val.val < 1 / ((n : ℝ) + 2) := hqball.1
      have h12 : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
        one_div_le_one_div_of_le (by norm_num) (by linarith)
      have hq1 : 3 / 2 < q.1 := by linarith [abs_le.mp h2]
      refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
      · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₀_fst] at this; linarith
      · have := congrArg (fun p : Bernstein ↦ p.val.1) h; rw [p₁_fst] at this; linarith
    refine ⟨⟨⟨q, hqB⟩, hq_ne⟩, fun h ↦ hqball.2 (congrArg (fun u : OpenB ↦ u.val.val) h),
      hqball.1⟩
  choose u hu_ne hu_dist using hseq
  have htend : Tendsto u atTop (𝓝 w0) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    refine ⟨N, fun n hn ↦ ?_⟩
    have h1 : (1 : ℝ) / ((n : ℝ) + 2) < ε := by
      rw [div_lt_iff₀ (by positivity)]
      have h2 : 1 / ε < (n : ℝ) + 2 := lt_of_lt_of_le hN (by exact_mod_cast (by omega : N ≤ n + 2))
      have := (div_lt_iff₀ hε).mp h2
      linarith
    exact (hu_dist n).trans h1
  have htend' : Tendsto (fun n ↦ edgePt e0 (u n)) atTop (𝓝 (edgePt e0 w0)) :=
    ((continuous_edgePt e0).tendsto w0).comp htend
  obtain ⟨n, hn⟩ := (hsd.eventually_eq_of_tendsto _ _ htend').exists
  exact hu_ne n (congrArg Prod.snd (Sum.inr.inj hn))

end CompleteBernsteinHelpers

private theorem card_tychonoffCorkscrew_le : #TychonoffCorkscrew.Space ≤ 𝔠 := by
  have hP : #DeletedTychonoffPlank ≤ 𝔠 := by
    calc #DeletedTychonoffPlank ≤ #(OnePoint OmegaOne × OnePoint ℕ) := Cardinal.mk_subtype_le _
      _ ≤ 𝔠 := by
        have h1 : #(OnePoint OmegaOne) ≤ 𝔠 := by
          change #(Option OmegaOne) ≤ 𝔠
          rw [Cardinal.mk_option, omegaOne_cardinal_eq]
          exact (add_le_add Cardinal.aleph_one_le_continuum le_rfl).trans
            (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
              (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
        have h2 : #(OnePoint ℕ) ≤ 𝔠 := by
          change #(Option ℕ) ≤ 𝔠
          rw [Cardinal.mk_option, Cardinal.mk_nat]
          exact (add_le_add Cardinal.aleph0_le_continuum le_rfl).trans
            (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
              (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
        rw [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.lift_uzero]
        exact (mul_le_mul' h1 h2).trans (by rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum])
  let e : TychonoffCorkscrew.Space ≃ Bool ⊕ (ℤ × DeletedTychonoffPlank) :=
    { toFun := fun
        | .neg => Sum.inl false
        | .pos => Sum.inl true
        | .point k y => Sum.inr (k, y)
      invFun := fun
        | Sum.inl false => .neg
        | Sum.inl true => .pos
        | Sum.inr (k, y) => .point k y
      left_inv := fun
        | .neg => rfl
        | .pos => rfl
        | .point _ _ => rfl
      right_inv := fun
        | Sum.inl false => rfl
        | Sum.inl true => rfl
        | Sum.inr (_, _) => rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_int]
  simp only [Cardinal.lift_uzero]
  have hmul : ℵ₀ * #DeletedTychonoffPlank ≤ 𝔠 :=
    (mul_le_mul' Cardinal.aleph0_le_continuum hP).trans
      (by rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum])
  have hbool : #Bool ≤ 𝔠 :=
    (Cardinal.mk_le_aleph0 (α := Bool)).trans Cardinal.aleph0_le_continuum
  exact (add_le_add hbool hmul).trans
    (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl])

/-! ## 7. `DeletedCorkscrewBernsteinSpace` -/

namespace DeletedCorkscrewBernsteinSpace

private theorem card_deletedCorkscrew_le : #DeletedTychonoffCorkscrew.Space ≤ 𝔠 :=
  (Cardinal.mk_subtype_le _).trans card_tychonoffCorkscrew_le

private theorem not_countable_deletedCorkscrew : ¬Countable DeletedTychonoffCorkscrew.Space := by
  intro h
  have hinj : Function.Injective (fun α : OmegaOne ↦
      DeletedTychonoffCorkscrew.chart 0
        ⟨((α : OnePoint OmegaOne), (0 : ℕ)), fun heq ↦
          OnePoint.coe_ne_infty 0 (congrArg Prod.snd heq)⟩) := by
    intro a b hab
    have h1 := (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).injective hab
    exact OnePoint.coe_injective (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) h1)
  exact (not_countable (α := OmegaOne)) hinj.countable

theorem cardinal_eq_continuum :
    Cardinal.mk TopologyByExample.DeletedCorkscrewBernsteinSpace = Cardinal.continuum :=
  completeBernstein_card_eq_continuum card_deletedCorkscrew_le

theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.DeletedCorkscrewBernsteinSpace),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  completeBernstein_not_ccc not_countable_deletedCorkscrew

theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
  not_countablyTightSpace_of_isInducing
    (CompleteBernsteinSpace.isClosedEmbedding_vertex.isInducing.comp
      (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isInducing)
    deletedTychonoffPlank_not_countablyTightSpace

theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace := fun _ ↦
  DeletedTychonoffCorkscrew.not_countablyParacompactSpace
    CompleteBernsteinSpace.isClosedEmbedding_vertex.countablyParacompactSpace

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.DeletedCorkscrewBernsteinSpace :=
  completeBernstein_not_hasCountableDispersionSet

theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace := fun _ ↦
  DeletedTychonoffCorkscrew.not_metacompactSpace
    CompleteBernsteinSpace.isClosedEmbedding_vertex.metacompactSpace

theorem not_pseudocompactSpace :
    ¬PseudocompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
  completeBernstein_not_pseudocompactSpace

theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
  completeBernstein_not_secondCategory

theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
  completeBernstein_not_sequentiallyDiscreteSpace

end DeletedCorkscrewBernsteinSpace

/-! ## 8. `TychonoffCorkscrewBernsteinSpace` -/

namespace TychonoffCorkscrewBernsteinSpace

private theorem not_countable_tychonoffCorkscrew : ¬Countable TychonoffCorkscrew.Space := by
  intro h
  have hinj : Function.Injective (fun α : OmegaOne ↦
      TychonoffCorkscrew.gluing.chart 0
        ⟨((α : OnePoint OmegaOne), (0 : ℕ)), fun heq ↦
          OnePoint.coe_ne_infty 0 (congrArg Prod.snd heq)⟩) := by
    intro a b hab
    have h1 := (TychonoffCorkscrew.closedEmbedding_chart 0).injective hab
    exact OnePoint.coe_injective (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) h1)
  exact (not_countable (α := OmegaOne)) hinj.countable

theorem cardinal_eq_continuum :
    Cardinal.mk TopologyByExample.TychonoffCorkscrewBernsteinSpace = Cardinal.continuum :=
  completeBernstein_card_eq_continuum card_tychonoffCorkscrew_le

theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.TychonoffCorkscrewBernsteinSpace),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  completeBernstein_not_ccc not_countable_tychonoffCorkscrew

theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
  not_countablyTightSpace_of_isInducing
    (CompleteBernsteinSpace.isClosedEmbedding_vertex.isInducing.comp
      (TychonoffCorkscrew.closedEmbedding_chart 0).isInducing)
    deletedTychonoffPlank_not_countablyTightSpace

theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace := fun _ ↦
  TychonoffCorkscrew.not_countablyParacompactSpace
    CompleteBernsteinSpace.isClosedEmbedding_vertex.countablyParacompactSpace

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
  completeBernstein_not_hasCountableDispersionSet

theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace := fun _ ↦
  TychonoffCorkscrew.not_metacompactSpace
    CompleteBernsteinSpace.isClosedEmbedding_vertex.metacompactSpace

theorem not_pseudocompactSpace :
    ¬PseudocompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
  completeBernstein_not_pseudocompactSpace

theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
  completeBernstein_not_secondCategory

theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
  completeBernstein_not_sequentiallyDiscreteSpace

end TychonoffCorkscrewBernsteinSpace

/-! ## 9. `CorkscrewDispersionTreeUnit` -/

namespace CorkscrewDispersionTreeUnit

open CorkscrewDispersionTree (Node base copy bandMap closedEmbedding_bandMap isClopen_nodeHull
  nodeHull)

private def nodeDepthEquiv :
    Node PUnit ≃ Σ n : ℕ, {w : Node PUnit // w.depth = n} where
  toFun w := ⟨w.depth, w, rfl⟩
  invFun p := p.2.val
  left_inv _ := rfl
  right_inv := fun ⟨_, _, rfl⟩ ↦ rfl

private theorem card_node_depth_le (n : ℕ) :
    #{w : Node PUnit // w.depth = n} ≤ 𝔠 := by
  have hP : #DeletedTychonoffPlank ≤ 𝔠 := by
    calc #DeletedTychonoffPlank ≤ #TychonoffCorkscrew.Space :=
          Cardinal.mk_le_of_injective (TychonoffCorkscrew.closedEmbedding_chart 0).injective
      _ ≤ 𝔠 := card_tychonoffCorkscrew_le
  induction n with
  | zero =>
    have hsub : Subsingleton {w : Node PUnit // w.depth = 0} := by
      refine ⟨fun ⟨w₁, h₁⟩ ⟨w₂, h₂⟩ ↦ Subtype.ext ?_⟩
      cases w₁ with
      | base u₁ =>
        cases w₂ with
        | base u₂ => cases u₁; cases u₂; rfl
        | child _ _ _ => simp only [Node.depth, Nat.add_eq_zero_iff, one_ne_zero, and_false] at h₂
      | child _ _ _ => simp only [Node.depth, Nat.add_eq_zero_iff, one_ne_zero, and_false] at h₁
    exact (Cardinal.mk_le_aleph0 (α := {w : Node PUnit // w.depth = 0})).trans
      Cardinal.aleph0_le_continuum
  | succ n ih =>
    let f : {w : Node PUnit // w.depth = n + 1} →
        {w : Node PUnit // w.depth = n} × ℤ × DeletedTychonoffPlank := fun ⟨w, hw⟩ ↦
      match w, hw with
      | .child p k y, hw => (⟨p, by simpa [Node.depth] using hw⟩, k, y)
    have hf : Function.Injective f := by
      rintro ⟨w₁, h₁⟩ ⟨w₂, h₂⟩ heq
      cases w₁ with
      | base _ => simp only [Node.depth, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at h₁
      | child p₁ k₁ y₁ =>
        cases w₂ with
        | base _ => simp only [Node.depth, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at h₂
        | child p₂ k₂ y₂ =>
          simp only [f, Prod.mk.injEq, Subtype.mk.injEq] at heq
          rcases heq with ⟨rfl, rfl, rfl⟩
          rfl
    calc #{w : Node PUnit // w.depth = n + 1}
        ≤ #({w : Node PUnit // w.depth = n} × ℤ × DeletedTychonoffPlank) :=
          Cardinal.mk_le_of_injective hf
      _ = #{w : Node PUnit // w.depth = n} * (ℵ₀ * #DeletedTychonoffPlank) := by
          rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.mk_int]
          simp only [Cardinal.lift_uzero]
      _ ≤ 𝔠 * (𝔠 * 𝔠) :=
          mul_le_mul' ih (mul_le_mul' Cardinal.aleph0_le_continuum hP)
      _ = 𝔠 := by
          rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]

theorem cardinal_le_two_pow_continuum :
    Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit ≤ 2 ^ Cardinal.continuum := by
  have hNode : #(Node PUnit) ≤ 𝔠 := by
    rw [Cardinal.mk_congr nodeDepthEquiv, Cardinal.mk_sigma]
    calc Cardinal.sum (fun n : ℕ ↦ #{w : Node PUnit // w.depth = n})
        ≤ Cardinal.sum (fun _ : ℕ ↦ 𝔠) := Cardinal.sum_le_sum _ _ card_node_depth_le
      _ = ℵ₀ * 𝔠 := by rw [Cardinal.sum_const, Cardinal.mk_nat, Cardinal.lift_uzero,
          Cardinal.lift_uzero]
      _ = 𝔠 := Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
          Cardinal.aleph0_ne_zero
  let e : TopologyByExample.CorkscrewDispersionTreeUnit ≃ Option (Node PUnit) :=
    { toFun := fun
        | .apex => none
        | .node w => some w
      invFun := fun
        | none => .apex
        | some w => .node w
      left_inv := fun
        | .apex => rfl
        | .node _ => rfl
      right_inv := fun
        | none => rfl
        | some _ => rfl }
  have hTree : #TopologyByExample.CorkscrewDispersionTreeUnit ≤ 𝔠 := by
    rw [Cardinal.mk_congr e, Cardinal.mk_option]
    exact (add_le_add hNode le_rfl).trans
      (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
        (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
  exact hTree.trans (Cardinal.cantor 𝔠).le

private theorem closedEmbedding_plank :
    IsClosedEmbedding (fun y : DeletedTychonoffPlank ↦
      bandMap (B := PUnit) 0 ⟨Node.base PUnit.unit, y⟩) :=
  (closedEmbedding_bandMap 0).comp
    (IsClosedEmbedding.sigmaMk (σ := fun _ : Node PUnit ↦ DeletedTychonoffPlank)
      (i := Node.base PUnit.unit))

theorem not_countablyTightSpace :
    ¬CountablyTightSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
  not_countablyTightSpace_of_isInducing closedEmbedding_plank.isInducing
    deletedTychonoffPlank_not_countablyTightSpace

theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit := fun _ ↦
  DeletedTychonoffPlank.not_countablyParacompactSpace
    closedEmbedding_plank.countablyParacompactSpace

theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit := fun _ ↦
  DeletedTychonoffPlank.not_metacompactSpace
    closedEmbedding_plank.metacompactSpace

theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.CorkscrewDispersionTreeUnit),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let pt (α : OmegaOne) : DeletedTychonoffPlank :=
    ⟨((Order.succ α : OmegaOne), (0 : ℕ)), fun h ↦ OnePoint.coe_ne_infty 0 (congrArg Prod.snd h)⟩
  have hpt_inj : Function.Injective pt := fun a b h ↦
    Order.succ_injective (OnePoint.coe_injective
      (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) h))
  have hpt_open (α : OmegaOne) : IsOpen ({pt α} : Set DeletedTychonoffPlank) := by
    have hsing : IsOpen ({Order.succ α} : Set OmegaOne) := by
      have heq : ({Order.succ α} : Set OmegaOne) = Ioo α (Order.succ (Order.succ α)) := by
        ext γ
        simp only [mem_singleton_iff, mem_Ioo]
        exact ⟨by rintro rfl; exact ⟨Order.lt_succ α, Order.lt_succ _⟩,
          fun ⟨h1, h2⟩ ↦ le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)⟩
      rw [heq]
      exact isOpen_Ioo
    have h0 : IsOpen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      have himg : ((↑) : ℕ → OnePoint ℕ) '' {0} = {((0 : ℕ) : OnePoint ℕ)} := image_singleton
      rw [← himg]
      exact OnePoint.isOpenEmbedding_coe.isOpenMap {0} (isOpen_discrete _)
    have hprod : IsOpen
        (({((Order.succ α : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) := by
      have himg : ((↑) : OmegaOne → OnePoint OmegaOne) '' {Order.succ α} =
          {((Order.succ α : OmegaOne) : OnePoint OmegaOne)} := image_singleton
      rw [← himg]
      exact (OnePoint.isOpenEmbedding_coe.isOpenMap _ hsing).prod h0
    rw [isOpen_induced_iff]
    refine ⟨_, hprod, ?_⟩
    ext y
    simp only [mem_preimage, mem_prod, mem_singleton_iff, pt]
    exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 h2), fun h ↦ by
      have := congrArg Subtype.val h; exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩⟩
  -- For each `α`, `pt α = (succ α, 0)` is an isolated point outside the gluing boundary,
  -- so `{gluing.chart 0 (pt α)}` is clopen in `TychonoffCorkscrew.Space`.
  let W (α : OmegaOne) : Set TychonoffCorkscrew.Space :=
    {TychonoffCorkscrew.gluing.chart 0 (pt α)}
  have hW_clopen (α : OmegaOne) : IsClopen (W α) := by
    refine ⟨isClosed_singleton, ?_⟩
    have hnotH : pt α ∉ TychonoffCorkscrew.gluing.H := by
      intro hH
      exact OnePoint.coe_ne_infty (0 : ℕ) hH
    have hnotK : pt α ∉ TychonoffCorkscrew.gluing.K := by
      intro hK
      exact OnePoint.coe_ne_infty (Order.succ α) hK
    have hslot0 : TychonoffCorkscrew.gluing.slot 0 (pt α) = 0 := by
      simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
    rw [isOpen_coinduced]
    have hpre : TychonoffCorkscrew.gluing.quotient ⁻¹' W α = {.layer 0 (pt α)} := by
      ext r
      cases r with
      | neg => simp only [DoubleJones.Data.chart, mem_preimage, DoubleJones.Data.quotient,
          mem_singleton_iff, reduceCtorEq, W]
      | pos => simp only [DoubleJones.Data.chart, mem_preimage, DoubleJones.Data.quotient,
          mem_singleton_iff, reduceCtorEq, W]
      | layer n y =>
        simp only [mem_preimage, mem_singleton_iff, W, DoubleJones.Data.quotient,
          DoubleJones.Data.chart, DoubleJones.Space.point.injEq]
        constructor
        · rintro ⟨hslot, rfl⟩
          have hn : TychonoffCorkscrew.gluing.slot n (pt α) = n := by
            simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
          rw [hn, hslot0] at hslot
          rw [hslot]
        · intro h; cases h; exact ⟨rfl, rfl⟩
    rw [hpre, DoubleJones.Raw.isOpen_iff]
    refine ⟨fun n ↦ ?_, (fun h ↦ by simp at h), (fun h ↦ by simp at h)⟩
    by_cases hn : n = 0
    · subst hn
      have hpre0 : DoubleJones.Raw.layer (0 : ℤ) ⁻¹' ({.layer 0 (pt α)} : Set _) = {pt α} := by
        ext y; simp only [mem_preimage, mem_singleton_iff, DoubleJones.Raw.layer.injEq, true_and]
      rw [hpre0]
      exact hpt_open α
    · have hpre0 : DoubleJones.Raw.layer n ⁻¹' ({.layer 0 (pt α)} : Set _) = ∅ := by
        ext y; simp only [mem_preimage, mem_singleton_iff, DoubleJones.Raw.layer.injEq, hn,
            false_and, mem_empty_iff_false]
      rw [hpre0]
      exact isOpen_empty
  let U (α : OmegaOne) : Set TopologyByExample.CorkscrewDispersionTreeUnit :=
    nodeHull (Node.base PUnit.unit) (W α)
  have hU_open (α : OmegaOne) : IsOpen (U α) := by
    have hcl := isClopen_nodeHull (Node.base PUnit.unit) (hW_clopen α)
      (by intro h; cases h) (by intro h; cases h)
    have hsub : U α ⊆ ({.apex}ᶜ : Set TopologyByExample.CorkscrewDispersionTreeUnit) := by
      intro z hz hEq
      subst hEq
      exact hz
    have heq : ((↑) : ({.apex}ᶜ : Set TopologyByExample.CorkscrewDispersionTreeUnit) →
        TopologyByExample.CorkscrewDispersionTreeUnit) ''
        (((↑) : ({.apex}ᶜ : Set TopologyByExample.CorkscrewDispersionTreeUnit) →
          TopologyByExample.CorkscrewDispersionTreeUnit) ⁻¹' U α) = U α :=
      Subtype.image_preimage_coe _ _ ▸ inter_eq_right.mpr hsub
    rw [← heq]
    exact (isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal).isOpenMap _ hcl.isOpen
  have hU_mem (α : OmegaOne) :
      copy (Node.base PUnit.unit) (TychonoffCorkscrew.gluing.chart 0 (pt α)) ∈ U α := by
    change ∃ k y, CorkscrewDispersionTree.childStep (Node.base PUnit.unit)
      (Node.child (Node.base PUnit.unit) (TychonoffCorkscrew.gluing.slot 0 (pt α)) (pt α)) =
        some (k, y) ∧ DoubleJones.Space.point k y ∈ W α
    refine ⟨TychonoffCorkscrew.gluing.slot 0 (pt α), pt α, ?_, rfl⟩
    simp only [CorkscrewDispersionTree.childStep, ↓reduceIte]
  have hU_disj : Pairwise fun α β : OmegaOne ↦ Disjoint (U α) (U β) := by
    intro α β hne
    rw [Set.disjoint_left]
    intro z hzα hzβ
    cases z with
    | apex => exact hzα
    | node u =>
      obtain ⟨k₁, y₁, h1, hw1⟩ := hzα
      obtain ⟨k₂, y₂, h2, hw2⟩ := hzβ
      rw [h1] at h2
      have hpair : (k₁, y₁) = (k₂, y₂) := Option.some.inj h2
      rcases Prod.mk.inj hpair with ⟨rfl, rfl⟩
      have heq : TychonoffCorkscrew.gluing.chart 0 (pt α) =
          TychonoffCorkscrew.gluing.chart 0 (pt β) := hw1.symm.trans hw2
      exact hne (hpt_inj ((TychonoffCorkscrew.closedEmbedding_chart 0).injective heq))
  have hU_inj : Function.Injective U := fun α β heq ↦ by
    by_contra hne
    exact Set.disjoint_left.mp (hU_disj hne) (hU_mem α) (heq ▸ hU_mem α)
  have hSc : (range U).Countable := by
    apply hccc (range U)
    · rintro _ ⟨α, rfl⟩
      exact ⟨hU_open α, ⟨_, hU_mem α⟩⟩
    · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq]
      exact hU_disj fun h ↦ hne (h ▸ rfl)
  exact (not_countable (α := OmegaOne)) (countable_univ_iff.mp (by
    have hpre := hSc.preimage hU_inj
    rwa [preimage_range] at hpre))

theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.CorkscrewDispersionTreeUnit) := by
  rw [not_not]
  have huniv : (univ : Set TopologyByExample.CorkscrewDispersionTreeUnit) =
      {.apex} ∪ range (base (B := PUnit)) ∪ ⋃ n : ℤ, range (bandMap (B := PUnit) n) := by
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
  have hnot_open_sing (x : TopologyByExample.CorkscrewDispersionTreeUnit) :
      interior ({x} : Set TopologyByExample.CorkscrewDispersionTreeUnit) = ∅ := by
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    have hxz : z = x := interior_subset hz
    subst hxz
    have hopen : IsOpen ({z} : Set TopologyByExample.CorkscrewDispersionTreeUnit) := by
      have heq : interior ({z} : Set TopologyByExample.CorkscrewDispersionTreeUnit) = {z} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
      rw [← heq]; exact isOpen_interior
    have hclopen : IsClopen ({z} : Set TopologyByExample.CorkscrewDispersionTreeUnit) :=
      ⟨isClosed_singleton, hopen⟩
    have hpre := TopologyByExample.CorkscrewDispersionTreeUnit.preconnectedSpace
    rcases isClopen_iff.mp hclopen with h0 | huniv'
    · exact (singleton_nonempty z).ne_empty h0
    · obtain ⟨w, hwz⟩ := exists_ne z
      have : w ∈ ({z} : Set TopologyByExample.CorkscrewDispersionTreeUnit) := huniv'.symm ▸ trivial
      exact hwz this
  have hapex : IsMeagre ({.apex} : Set TopologyByExample.CorkscrewDispersionTreeUnit) :=
    (isNowhereDense_of_closed_interior_empty isClosed_singleton (hnot_open_sing .apex)).isMeagre
  have hbase : IsMeagre (range (base (B := PUnit))) := by
    have heq : range (base (B := PUnit)) = {base PUnit.unit} := by
      ext z
      simp only [mem_range, mem_singleton_iff]
      exact ⟨fun ⟨_, h⟩ ↦ h.symm, fun h ↦ ⟨PUnit.unit, h.symm⟩⟩
    rw [heq]
    exact (isNowhereDense_of_closed_interior_empty isClosed_singleton (hnot_open_sing _)).isMeagre
  refine (hapex.union hbase).union (isMeagre_iUnion fun n ↦ ?_)
  refine (isNowhereDense_of_closed_interior_empty
    (closedEmbedding_bandMap n).isClosed_range ?_).isMeagre
  ext z
  simp only [mem_empty_iff_false, iff_false]
  intro hz
  obtain ⟨⟨p, y⟩, hpy⟩ := interior_subset hz
  let w : Node PUnit := Node.child p (TychonoffCorkscrew.gluing.slot n y) y
  have hzw : copy w DoubleJones.Space.neg = z := hpy
  have hopen_copy : IsOpen (copy w ⁻¹' interior (range (bandMap (B := PUnit) n))) :=
    isOpen_interior.preimage (CorkscrewDispersionTree.continuous_copy w)
  have hneg_mem : DoubleJones.Space.neg ∈ copy w ⁻¹' interior (range (bandMap (B := PUnit) n)) := by
    change copy w DoubleJones.Space.neg ∈ interior (range (bandMap (B := PUnit) n))
    exact hzw.symm ▸ hz
  have hraw : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
      (copy w ⁻¹' interior (range (bandMap (B := PUnit) n)))) :=
    isOpen_coinduced.mp hopen_copy
  obtain ⟨M, hM⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.1 hneg_mem
  let y₀ : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)), fun h ↦
      OnePoint.coe_ne_infty (0 : ℕ) (congrArg Prod.snd h)⟩
  let m : ℤ := min (M - 1) (n - 2)
  have hmM : m ≤ M := (min_le_left _ _).trans (by omega)
  have hmem_raw : DoubleJones.Raw.layer m y₀ ∈
      TychonoffCorkscrew.gluing.quotient ⁻¹'
        (copy w ⁻¹' interior (range (bandMap (B := PUnit) n))) :=
    hM m hmM y₀
  obtain ⟨⟨p', y'⟩, heq⟩ := interior_subset hmem_raw
  have hslot_eq : TychonoffCorkscrew.gluing.slot n y' = TychonoffCorkscrew.gluing.slot m y₀ ∧
      y' = y₀ := by
    have hnode : Node.child p' (TychonoffCorkscrew.gluing.slot n y') y' =
        Node.child w (TychonoffCorkscrew.gluing.slot m y₀) y₀ := by
      simpa only [Node.child.injEq, bandMap, copy, DoubleJones.Data.chart,
          DoubleJones.Data.quotient, CorkscrewDispersionTree.node.injEq] using heq
    exact ⟨(Node.child.inj hnode).2.1, (Node.child.inj hnode).2.2⟩
  have hnotH : y₀ ∉ TychonoffCorkscrew.gluing.H := fun hH ↦
    OnePoint.coe_ne_infty (0 : ℕ) hH
  have hnotK : y₀ ∉ TychonoffCorkscrew.gluing.K := fun hK ↦
    OnePoint.coe_ne_infty (⊥ : OmegaOne) hK
  have hsm : TychonoffCorkscrew.gluing.slot m y₀ = m := by
    simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
  have hsn : TychonoffCorkscrew.gluing.slot n y₀ = n := by
    simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
  have hmn : m ≤ n - 2 := min_le_right _ _
  rw [hslot_eq.2, hsn, hsm] at hslot_eq
  omega

theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TopologyByExample.CorkscrewDispersionTreeUnit := by
  intro hsd
  let u : ℕ → DeletedTychonoffPlank := fun n ↦
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((n : ℕ) : OnePoint ℕ)), fun h ↦
      OnePoint.coe_ne_infty (⊥ : OmegaOne) (congrArg Prod.fst h)⟩
  let ulim : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), OnePoint.infty), fun h ↦
      OnePoint.coe_ne_infty (⊥ : OmegaOne) (congrArg Prod.fst h)⟩
  have htend : Tendsto u atTop (𝓝 ulim) := by
    rw [tendsto_subtype_rng, Prod.tendsto_iff]
    refine ⟨tendsto_const_nhds, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hUinf
    have hfin : ((((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ).Finite :=
      ((OnePoint.isOpen_iff_of_mem hUinf).mp hUo).2.finite_of_discrete
    obtain ⟨N, hN⟩ := hfin.bddAbove
    filter_upwards [eventually_gt_atTop N] with n hn
    by_contra hnot
    exact hn.not_ge (hN hnot)
  have htend' : Tendsto (fun n ↦ bandMap (B := PUnit) 0 ⟨Node.base PUnit.unit, u n⟩) atTop
      (𝓝 (bandMap (B := PUnit) 0 ⟨Node.base PUnit.unit, ulim⟩)) :=
    (closedEmbedding_plank.continuous.tendsto ulim).comp htend
  obtain ⟨n, hn⟩ := (hsd.eventually_eq_of_tendsto _ _ htend').exists
  have h1 := closedEmbedding_plank.injective hn
  exact OnePoint.coe_ne_infty n (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) h1)

end CorkscrewDispersionTreeUnit

/-! ## 10. `KnasterOmegaOneBouquet` -/

namespace KnasterOmegaOneBouquet

open KnasterDowkerBouquet (K KInner kApex kBase apex base petal apexBall baseNbhd
  isOpenEmbedding_petal isClosedEmbedding_base witnessInner)

theorem cardinal_eq_continuum :
    Cardinal.mk TopologyByExample.KnasterOmegaOneBouquet = Cardinal.continuum := by
  have hK : #KInner = 𝔠 := by
    apply le_antisymm
    · calc #KInner ≤ #K := Cardinal.mk_subtype_le _
        _ ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = 𝔠 := by
          rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
            Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
    · have hsq1 : (1 : ℝ) < Real.sqrt 2 := by rw [Real.lt_sqrt zero_le_one]; norm_num
      have hsq2 : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
      have hsqrt_mem : (Real.sqrt 2 / 4 : ℝ) ∈ Ico (0 : ℝ) (1 / 2) := ⟨by linarith, by linarith⟩
      have hsqrt_irrat : (Real.sqrt 2 / 4 : ℝ) ∉ range ((↑) : ℚ → ℝ) := fun ⟨r, hr⟩ ↦
        irrational_sqrt_two ⟨4 * r, by push_cast; linarith⟩
      have hCcard : #cantorSet = 𝔠 := by
        rw [Cardinal.mk_congr cantorSetHomeomorphNatToBool.toEquiv, Cardinal.mk_pi,
          Cardinal.prod_const, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.lift_uzero,
          Cardinal.lift_uzero]
        exact Cardinal.two_power_aleph0
      have hEcnt : KnasterKuratowski.endpoints.Countable := KnasterKuratowski.countable_endpoints
      let C' := {c : ℝ // c ∈ cantorSet ∧ c ∉ KnasterKuratowski.endpoints}
      have hC'card : #C' = 𝔠 := by
        apply le_antisymm
        · exact (Cardinal.mk_le_of_injective (f := fun c : C' ↦ (⟨c.val, c.property.1⟩ : cantorSet))
            fun _ _ h ↦ Subtype.ext (congrArg (fun u : cantorSet ↦ u.val) h)).trans hCcard.le
        · by_contra! hlt
          have hle : #cantorSet ≤ #C' + #KnasterKuratowski.endpoints := by
            classical
            let g : cantorSet → C' ⊕ KnasterKuratowski.endpoints := fun c ↦
              if hc : c.val ∈ KnasterKuratowski.endpoints then Sum.inr ⟨c.val, hc⟩
              else Sum.inl ⟨c.val, c.property, hc⟩
            have hg : Function.Injective g := by
              intro a b hab
              by_cases ha : a.val ∈ KnasterKuratowski.endpoints <;>
                by_cases hb : b.val ∈ KnasterKuratowski.endpoints <;>
                simp only [g, ha, hb, ↓reduceDIte] at hab
              · exact Subtype.ext (congrArg (fun u : KnasterKuratowski.endpoints ↦ u.val)
                  (Sum.inr.inj hab))
              · cases hab
              · cases hab
              · exact Subtype.ext (congrArg (fun u : C' ↦ u.val) (Sum.inl.inj hab))
            calc #cantorSet ≤ #(C' ⊕ KnasterKuratowski.endpoints) := Cardinal.mk_le_of_injective hg
              _ = #C' + #KnasterKuratowski.endpoints := by
                  rw [Cardinal.mk_sum, Cardinal.lift_uzero, Cardinal.lift_uzero]
          rw [hCcard] at hle
          have hElt : #KnasterKuratowski.endpoints < 𝔠 :=
            (Cardinal.le_aleph0_iff_set_countable.mpr hEcnt).trans_lt Cardinal.aleph0_lt_continuum
          exact (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hlt hElt).not_ge hle
      rw [← hC'card]
      refine Cardinal.mk_le_of_injective (f := fun c : C' ↦
        ⟨KnasterKuratowski.toFan ⟨(c.val, Real.sqrt 2 / 4), c.property.1, hsqrt_mem,
          iff_of_false c.property.2 hsqrt_irrat⟩, by
          refine ⟨?_, ?_⟩
          · exact mem_compl_singleton_iff.mp
              (KnasterKuratowski.range_toFan ▸ mem_range_self _)
          · intro h
            have heq := KnasterKuratowski.isEmbedding_toFan.injective h
            have h2 := congrArg (fun p : KnasterKuratowski.params ↦ p.val.2) heq
            dsimp only [KnasterKuratowski.baseParam] at h2
            linarith⟩)
        fun a b h ↦ by
          have heq := KnasterKuratowski.isEmbedding_toFan.injective (congrArg Subtype.val h)
          exact Subtype.ext (congrArg (fun p : KnasterKuratowski.params ↦ p.val.1) heq)
  let e : TopologyByExample.KnasterOmegaOneBouquet ≃ Unit ⊕ OmegaOne ⊕ (OmegaOne × KInner) :=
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
  · rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_sum, Cardinal.mk_prod, hK,
      omegaOne_cardinal_eq]
    simp only [Cardinal.lift_uzero, Cardinal.mk_fintype, Fintype.card_unit, Nat.cast_one]
    have h1 : (1 : Cardinal.{0}) ≤ 𝔠 := Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
    have ha : Cardinal.aleph 1 ≤ 𝔠 := Cardinal.aleph_one_le_continuum
    calc 1 + (Cardinal.aleph 1 + Cardinal.aleph 1 * 𝔠)
        ≤ 𝔠 + (𝔠 + 𝔠 * 𝔠) := add_le_add h1 (add_le_add ha (mul_le_mul' ha le_rfl))
      _ = 𝔠 := by
          rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl]
  · rw [← hK]
    exact Cardinal.mk_le_of_injective (f := petal (⊥ : OmegaOne)) (fun _ _ h ↦ by cases h; rfl)

theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.KnasterOmegaOneBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let U : OmegaOne → Set TopologyByExample.KnasterOmegaOneBouquet := fun d ↦ range (petal d)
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
  exact (not_countable (α := OmegaOne)) (countable_univ_iff.mp (by
    have hpre := hSc.preimage hU_inj
    rwa [preimage_range] at hpre))

theorem firstCountableTopology :
    FirstCountableTopology TopologyByExample.KnasterOmegaOneBouquet := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | apex =>
    refine ⟨range (fun n : ℕ ↦ apexBall (1 / ((n : ℝ) + 1))), countable_range _, ?_⟩
    apply le_antisymm
    · rw [le_generate_iff]
      rintro _ ⟨n, rfl⟩
      exact (KnasterDowkerBouquet.isOpen_apexBall (by positivity)).mem_nhds trivial
    · intro U hU
      obtain ⟨W, hWU, hWo, haW⟩ := mem_nhds_iff.mp hU
      obtain ⟨r, hr, hball⟩ := (KnasterDowkerBouquet.isOpen_iff.mp hWo).1 haW
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / r)
      have hn' : 1 / ((n : ℝ) + 1) < r := by
        rw [div_lt_iff₀ (by positivity)]
        have : 1 / r < (n : ℝ) + 1 := lt_of_lt_of_le hn (by linarith)
        have := (div_lt_iff₀ hr).mp this
        linarith
      refine Filter.mem_generate_iff.mpr ⟨{apexBall (1 / ((n : ℝ) + 1))},
        singleton_subset_iff.mpr ⟨n, rfl⟩, finite_singleton _, ?_⟩
      rw [sInter_singleton]
      intro z hz
      apply hWU
      cases z with
      | apex => exact haW
      | base _ => exact hz.elim
      | petal d w => exact hball d w (hz.trans hn')
  | base d =>
    obtain ⟨V, hV⟩ := (𝓝 d).exists_antitone_basis
    refine ⟨range (fun n : ℕ ↦ baseNbhd (V n) (1 / ((n : ℝ) + 1))), countable_range _, ?_⟩
    apply le_antisymm
    · rw [le_generate_iff]
      rintro _ ⟨n, rfl⟩
      have hVnhds : V n ∈ 𝓝 d := hV.mem n
      obtain ⟨W, hWV, hWo, hdW⟩ := mem_nhds_iff.mp hVnhds
      have hopenB : IsOpen (baseNbhd W (1 / ((n : ℝ) + 1))) :=
        KnasterDowkerBouquet.isOpen_baseNbhd hWo (by positivity)
      exact mem_of_superset (hopenB.mem_nhds hdW)
        (fun z hz ↦ by
          cases z with
          | apex => exact hz
          | base d' => exact hWV hz
          | petal d' w => exact ⟨hWV hz.1, hz.2⟩)
    · intro U hU
      obtain ⟨W, hWU, hWo, hdW⟩ := mem_nhds_iff.mp hU
      obtain ⟨V₀, hV₀o, hdV₀, ε, hε, hbaseW, hpetalW⟩ :=
        (KnasterDowkerBouquet.isOpen_iff.mp hWo).2.1 d hdW
      obtain ⟨n₁, hn₁⟩ := hV.mem_iff.mp (hV₀o.mem_nhds hdV₀)
      obtain ⟨n₂, hn₂⟩ := exists_nat_gt (1 / ε)
      let n := max n₁ n₂
      have hnV : V n ⊆ V₀ := (hV.antitone (le_max_left n₁ n₂)).trans hn₁
      have hn' : 1 / ((n : ℝ) + 1) < ε := by
        rw [div_lt_iff₀ (by positivity)]
        have h2 : (n₂ : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_max_right n₁ n₂
        have : 1 / ε < (n : ℝ) + 1 := lt_of_lt_of_le hn₂ (by linarith)
        have := (div_lt_iff₀ hε).mp this
        linarith
      refine Filter.mem_generate_iff.mpr ⟨{baseNbhd (V n) (1 / ((n : ℝ) + 1))},
        singleton_subset_iff.mpr ⟨n, rfl⟩, finite_singleton _, ?_⟩
      rw [sInter_singleton]
      intro z hz
      apply hWU
      cases z with
      | apex => exact hz.elim
      | base d' => exact hbaseW d' (hnV hz)
      | petal d' w => exact hpetalW d' (hnV hz.1) w (hz.2.trans hn')
  | petal d z =>
    rw [← (isOpenEmbedding_petal d).map_nhds_eq z]
    infer_instance

theorem not_fullyT4Space : ¬FullyT4Space TopologyByExample.KnasterOmegaOneBouquet := by
  intro h
  have hO : FullyT4Space OmegaOne := by
    refine ⟨fun U hUo hUcov ↦ ?_⟩
    let U' : Set (Set TopologyByExample.KnasterOmegaOneBouquet) :=
      insert ((range (base (D := OmegaOne)))ᶜ)
        ((fun u : U ↦
          (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u.val u.property)).choose) '' univ)
    have hU'o : ∀ W ∈ U', IsOpen W := by
      rintro W (rfl | ⟨⟨u, hu⟩, -, rfl⟩)
      · exact isClosedEmbedding_base.isClosed_range.isOpen_compl
      · exact (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u hu)).choose_spec.1
    have hU'cov : ⋃₀ U' = univ := by
      ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      by_cases hx : x ∈ range (base (D := OmegaOne))
      · obtain ⟨d, rfl⟩ := hx
        have hd : d ∈ ⋃₀ U := hUcov ▸ mem_univ d
        obtain ⟨u, huU, hdu⟩ := mem_sUnion.mp hd
        refine ⟨(isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u huU)).choose,
          Or.inr ⟨⟨u, huU⟩, trivial, rfl⟩, ?_⟩
        have hpre :
            base ⁻¹' (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u huU)).choose = u :=
          (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u huU)).choose_spec.2
        have : d ∈ base ⁻¹' (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u huU)).choose :=
          hpre.symm ▸ hdu
        exact this
      · exact ⟨_, Or.inl rfl, hx⟩
    obtain ⟨V', hV'o, hV'cov, hV'star⟩ := h.pointStar_refinement U' hU'o hU'cov
    refine ⟨(fun W ↦ base ⁻¹' W) '' V', ?_, ?_, ?_⟩
    · rintro _ ⟨W, hWV', rfl⟩
      exact (hV'o W hWV').preimage KnasterDowkerBouquet.continuous_base
    · ext d
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      obtain ⟨W, hWV', hdW⟩ := mem_sUnion.mp (hV'cov ▸ mem_univ (base d))
      exact ⟨base ⁻¹' W, ⟨W, hWV', rfl⟩, hdW⟩
    · intro d
      obtain ⟨W, hWU', hstar⟩ := hV'star (base d)
      rcases hWU' with rfl | ⟨⟨u, huU⟩, -, rfl⟩
      · obtain ⟨v, hvV', hdv⟩ := mem_sUnion.mp (hV'cov ▸ mem_univ (base d))
        exact (hstar v hvV' hdv hdv ⟨d, rfl⟩).elim
      · refine ⟨u, huU, ?_⟩
        rintro _ ⟨v, hvV', rfl⟩ hdv y hyv
        have hyW : base y ∈ (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u huU)).choose :=
          hstar v hvV' hdv hyv
        have hpre :
            base ⁻¹' (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u huU)).choose = u :=
          (isClosedEmbedding_base.isInducing.isOpen_iff.mp (hUo u huU)).choose_spec.2
        exact hpre ▸ hyW
  exact OmegaOne.not_compactSpace compactSpace_of_countablyCompactSpace_of_fullyT4Space

theorem not_metacompactSpace : ¬MetacompactSpace TopologyByExample.KnasterOmegaOneBouquet := by
  intro h
  have : MetacompactSpace OmegaOne := isClosedEmbedding_base.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

theorem secondCategory : ¬IsMeagre (univ : Set TopologyByExample.KnasterOmegaOneBouquet) := by
  refine not_isMeagre_univ_of_isOpenEmbedding (isOpenEmbedding_petal (⊥ : OmegaOne)) ?_
  have hK : BaireSpace K := KnasterKuratowskiFan.baireSpace
  have hopen : IsOpen ({z : K | z ≠ kApex ∧ z ≠ kBase} : Set K) := by
    have heq : {z : K | z ≠ kApex ∧ z ≠ kBase} = ({kApex} ∪ {kBase} : Set K)ᶜ := by
      ext z; simp only [ne_eq, mem_ofPred_eq, union_singleton, mem_compl_iff, mem_insert_iff,
          mem_singleton_iff, not_or, and_comm]
    rw [heq]
    exact ((isClosed_singleton (x := kApex)).union (isClosed_singleton (x := kBase))).isOpen_compl
  have : BaireSpace KInner := hopen.baireSpace
  have : Nonempty KInner := ⟨witnessInner⟩
  exact not_isMeagre_univ_of_baireSpace

theorem not_seqCompactSpace : ¬SeqCompactSpace TopologyByExample.KnasterOmegaOneBouquet := by
  intro hsc
  -- Pick rational heights `q_n ∈ (1/4, 1/2)` converging to `√2 / 4` (irrational,
  -- so `(someEndpoint, √2/4) ∉ K`).
  have hq (n : ℕ) : ∃ q : ℚ,
      Real.sqrt 2 / 4 < (q : ℝ) ∧ (q : ℝ) < Real.sqrt 2 / 4 + 1 / ((n : ℝ) + 10) :=
    exists_rat_btwn (lt_add_of_pos_right _ (by positivity))
  choose q hq1 hq2 using hq
  have hmem (n : ℕ) : (q n : ℝ) ∈ Ico (0 : ℝ) (1 / 2) := by
    have hsq1 : (1 : ℝ) < Real.sqrt 2 := by
      rw [Real.lt_sqrt zero_le_one]; norm_num
    have hsq2 : Real.sqrt 2 < 3 / 2 := by
      rw [Real.sqrt_lt' (by norm_num)]; norm_num
    have h10 : (1 : ℝ) / ((n : ℝ) + 10) ≤ 1 / 10 :=
      one_div_le_one_div_of_le (by norm_num) (by linarith)
    exact ⟨by linarith [hq1 n], by linarith [hq2 n]⟩
  let param (n : ℕ) : KnasterKuratowski.params :=
    ⟨(KnasterKuratowski.someEndpoint, (q n : ℝ)), KnasterKuratowski.someEndpoint_mem.1,
      hmem n, iff_of_true KnasterKuratowski.someEndpoint_mem ⟨q n, rfl⟩⟩
  let z (n : ℕ) : KInner :=
    ⟨KnasterKuratowski.toFan (param n), by
      refine ⟨?_, ?_⟩
      · have h : KnasterKuratowski.toFan (param n) ∈ range KnasterKuratowski.toFan := ⟨param n, rfl⟩
        rw [KnasterKuratowski.range_toFan] at h
        exact h
      · intro h
        have heq := KnasterKuratowski.isEmbedding_toFan.injective h
        have h2 := congrArg (fun p : KnasterKuratowski.params ↦ p.val.2) heq
        have hsq1 : (1 : ℝ) < Real.sqrt 2 := by rw [Real.lt_sqrt zero_le_one]; norm_num
        dsimp only [param, KnasterKuratowski.baseParam] at h2
        linarith [hq1 n]⟩
  obtain ⟨x, -, φ, hφ, hconv⟩ := hsc.isSeqCompact_univ (x := fun n ↦ petal (⊥ : OmegaOne) (z n))
    (fun _ ↦ trivial)
  -- The `ℝ × ℝ` coordinates of `z (φ n)` converge to `((1 - 2*√2/4)*e + (2*√2/4)*(1/2), √2/4)`.
  -- In particular, `dist (z (φ n)).val kApex` stays bounded below (since `y → √2/4 < 1/2`),
  -- and `dist (z (φ n)).val kBase` stays bounded below (since `y → √2/4 > 0`).
  -- Thus `x` cannot be `apex`, `base d`, or `petal d' w` (`d' ≠ ⊥`), so `x = petal ⊥ w`,
  -- whence `z (φ n) → w` in `K`, forcing `w.val.2 = √2 / 4` on `someEndpoint` (contradiction).
  have hy_tend : Tendsto (fun n ↦ (q (φ n) : ℝ)) atTop (𝓝 (Real.sqrt 2 / 4)) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ?_
      (fun n ↦ (hq1 (φ n)).le) (fun n ↦ (hq2 (φ n)).le)
    have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((φ n : ℝ) + 10)) atTop (𝓝 0) := by
      have h1 : Tendsto (fun n : ℕ ↦ ((φ n : ℝ) + 10)) atTop atTop :=
        (tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop).atTop_add tendsto_const_nhds
      exact (tendsto_inv_atTop_zero.comp h1).congr fun n ↦ (one_div _).symm
    simpa only [one_div, add_zero] using tendsto_const_nhds.add h0
  cases x with
  | apex =>
    -- `y` coordinate of `kApex` is `1/2`, while `y` of `z n` is `< 1/2 - 1/40`, so `dist ≥ 1/40`.
    have hball : apexBall (1 / 40) ∈ 𝓝 (apex : TopologyByExample.KnasterOmegaOneBouquet) :=
      (KnasterDowkerBouquet.isOpen_apexBall (by norm_num)).mem_nhds trivial
    obtain ⟨N, hN⟩ := (hconv.eventually hball).exists
    have hdist : dist (z (φ N)).val kApex < 1 / 40 := hN
    have hsq2 : Real.sqrt 2 < 3 / 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    have h10 : (1 : ℝ) / ((φ N : ℝ) + 10) ≤ 1 / 10 :=
      one_div_le_one_div_of_le (by norm_num) (by linarith)
    have hy : (z (φ N)).val.val.2 = (q (φ N) : ℝ) := rfl
    have ha : kApex.val.2 = 1 / 2 := rfl
    have hle : |(z (φ N)).val.val.2 - kApex.val.2| ≤ dist (z (φ N)).val kApex :=
      Real.dist_eq _ _ ▸ le_max_right _ _
    rw [hy, ha] at hle
    linarith [abs_le.mp hle, hq2 (φ N)]
  | base d =>
    have hnbhd : baseNbhd univ (1 / 4) ∈ 𝓝 (base d : TopologyByExample.KnasterOmegaOneBouquet) :=
      (KnasterDowkerBouquet.isOpen_baseNbhd isOpen_univ (by norm_num)).mem_nhds trivial
    obtain ⟨N, hN⟩ := (hconv.eventually hnbhd).exists
    have hdist : dist (z (φ N)).val kBase < 1 / 4 := hN.2
    have hsq1 : (1 : ℝ) < Real.sqrt 2 := by rw [Real.lt_sqrt zero_le_one]; norm_num
    have hy : (z (φ N)).val.val.2 = (q (φ N) : ℝ) := rfl
    have hb : kBase.val.2 = 0 := rfl
    have hle : |(z (φ N)).val.val.2 - kBase.val.2| ≤ dist (z (φ N)).val kBase :=
      Real.dist_eq _ _ ▸ le_max_right _ _
    rw [hy, hb] at hle
    linarith [abs_le.mp hle, hq1 (φ N)]
  | petal d w =>
    have hopen : range (petal d) ∈ 𝓝 (petal d w : TopologyByExample.KnasterOmegaOneBouquet) :=
      (isOpenEmbedding_petal d).isOpen_range.mem_nhds (mem_range_self w)
    obtain ⟨N, hN⟩ := (hconv.eventually hopen).exists
    obtain ⟨w', hw'⟩ := hN
    have hd : d = ⊥ := by cases hw'; rfl
    subst hd
    have hconv' : Tendsto (fun n ↦ z (φ n)) atTop (𝓝 w) :=
      (isOpenEmbedding_petal (⊥ : OmegaOne)).isInducing.tendsto_nhds_iff.mpr hconv
    have hconv_plane : Tendsto (fun n ↦ (z (φ n)).val.val) atTop (𝓝 w.val.val) :=
      ((continuous_subtypeVal.comp continuous_subtypeVal).tendsto w).comp hconv'
    have hw2 : w.val.val.2 = Real.sqrt 2 / 4 :=
      tendsto_nhds_unique (continuous_snd.tendsto w.val.val |>.comp hconv_plane) hy_tend
    have hw1 : w.val.val.1 = (1 - 2 * (Real.sqrt 2 / 4)) * KnasterKuratowski.someEndpoint +
        2 * (Real.sqrt 2 / 4) * (1 / 2) := by
      have h1 : Tendsto (fun n ↦ (1 - 2 * (q (φ n) : ℝ)) * KnasterKuratowski.someEndpoint +
          2 * (q (φ n) : ℝ) * (1 / 2)) atTop
          (𝓝 ((1 - 2 * (Real.sqrt 2 / 4)) * KnasterKuratowski.someEndpoint +
            2 * (Real.sqrt 2 / 4) * (1 / 2))) :=
        (((tendsto_const_nhds.sub (tendsto_const_nhds.mul hy_tend)).mul tendsto_const_nhds).add
          ((tendsto_const_nhds.mul hy_tend).mul tendsto_const_nhds))
      have h1' : Tendsto (Prod.fst ∘ fun n ↦ (z (φ n)).val.val) atTop
          (𝓝 ((1 - 2 * (Real.sqrt 2 / 4)) * KnasterKuratowski.someEndpoint +
            2 * (Real.sqrt 2 / 4) * (1 / 2))) := h1.congr fun n ↦ by
        simp only [one_div, KnasterKuratowski.toFan, KnasterKuratowski.legPoint,
            Function.comp_apply, param, z]
        ring
      exact tendsto_nhds_unique (continuous_fst.tendsto w.val.val |>.comp hconv_plane) h1'
    have hw_range : w.val ∈ range KnasterKuratowski.toFan := by
      rw [KnasterKuratowski.range_toFan]
      exact w.property.1
    obtain ⟨p, hp⟩ := hw_range
    have hp2 : p.val.2 = Real.sqrt 2 / 4 := by
      have := congrArg (fun u : K ↦ u.val.2) hp
      simpa only [KnasterKuratowski.toFan, KnasterKuratowski.legPoint] using this.trans hw2
    have hp1 : p.val.1 = KnasterKuratowski.someEndpoint := by
      have := congrArg (fun u : K ↦ u.val.1) hp
      have hsq2 : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
      simp only [KnasterKuratowski.toFan, KnasterKuratowski.legPoint] at this
      rw [hw1, hp2] at this
      nlinarith
    have hrat : ∃ r : ℚ, (r : ℝ) = Real.sqrt 2 / 4 := by
      have := p.property.2.2.mp (hp1 ▸ KnasterKuratowski.someEndpoint_mem)
      rwa [hp2] at this
    obtain ⟨r, hr⟩ := hrat
    exact irrational_sqrt_two ⟨4 * r, by push_cast; linarith⟩

end KnasterOmegaOneBouquet

/-! ## Shared helpers for `DoubleJones` sequentiality & `Hewitt` condensations -/

section HewittHelpers

private theorem sequentialSpace_doubleJones_raw {Y : Type*} [TopologicalSpace Y]
    [SequentialSpace Y] : SequentialSpace (DoubleJones.Raw Y) := by
  refine ⟨fun F hF ↦ ?_⟩
  rw [DoubleJones.Raw.isClosed_iff]
  refine ⟨fun n ↦ ?_, fun hneg ↦ ?_, fun hpos ↦ ?_⟩
  · have hseq : IsSeqClosed (DoubleJones.Raw.layer n ⁻¹' F) :=
      hF.preimage (DoubleJones.Raw.continuous_layer n).seqContinuous
    exact hseq.isClosed
  · by_contra! hall
    have hex (k : ℕ) : ∃ n : ℤ, n ≤ -(k : ℤ) ∧ ∃ y : Y, DoubleJones.Raw.layer n y ∈ F :=
      hall (-(k : ℤ))
    choose n hn y hy using hex
    have htend : Tendsto (fun k : ℕ ↦ DoubleJones.Raw.layer (n k) (y k)) atTop (𝓝 .neg) := by
      rw [tendsto_nhds]
      intro U hUo hUneg
      obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.1 hUneg
      obtain ⟨K, hK⟩ := exists_nat_gt (-N : ℤ)
      filter_upwards [eventually_ge_atTop K] with k hk
      apply hN (n k) _ (y k)
      have h1 : -(k : ℤ) ≤ N := by omega
      exact (hn k).trans h1
    exact hneg (hF hy htend)
  · by_contra! hall
    have hex (k : ℕ) : ∃ n : ℤ, (k : ℤ) ≤ n ∧ ∃ y : Y, DoubleJones.Raw.layer n y ∈ F :=
      hall (k : ℤ)
    choose n hn y hy using hex
    have htend : Tendsto (fun k : ℕ ↦ DoubleJones.Raw.layer (n k) (y k)) atTop (𝓝 .pos) := by
      rw [tendsto_nhds]
      intro U hUo hUpos
      obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.2 hUpos
      let K : ℕ := N.toNat
      filter_upwards [eventually_ge_atTop K] with k hk
      apply hN (n k) _ (y k)
      have h1 : N ≤ (k : ℤ) := (Int.self_le_toNat N).trans (by exact_mod_cast hk)
      exact h1.trans (hn k)
    exact hpos (hF hy htend)

private theorem sequentialSpace_doubleJones {Y : Type*} [TopologicalSpace Y]
    [SequentialSpace Y] (d : DoubleJones.Data Y) : SequentialSpace (DoubleJones.Space d) := by
  have : SequentialSpace (DoubleJones.Raw Y) := sequentialSpace_doubleJones_raw
  refine ⟨fun F hF ↦ ?_⟩
  rw [← d.isQuotientMap.isClosed_preimage]
  exact (hF.preimage d.isQuotientMap.continuous.seqContinuous).isClosed

private theorem isOpen_posTail_doubleJones {Y : Type*} [TopologicalSpace Y]
    (d : DoubleJones.Data Y) :
    IsOpen ({t : DoubleJones.Space d | match t with
      | .neg => False
      | .pos => True
      | .point m _ => 2 ≤ m}) := by
  rw [isOpen_coinduced, DoubleJones.Raw.isOpen_iff]
  refine ⟨fun n ↦ ?_, ⟨fun h ↦ h.elim, fun _ ↦ ⟨4, fun n hn y ↦ ?_⟩⟩⟩
  · have hpre : DoubleJones.Raw.layer n ⁻¹' (d.quotient ⁻¹'
        {t : DoubleJones.Space d | match t with
          | .neg => False
          | .pos => True
          | .point m _ => 2 ≤ m}) = {y : Y | 2 ≤ d.slot n y} := rfl
    rw [hpre]
    by_cases h4 : 4 ≤ n
    · have heq : {y : Y | 2 ≤ d.slot n y} = univ := by
        ext y; simp only [mem_ofPred_eq, mem_univ, iff_true, DoubleJones.Data.slot]
        split_ifs <;> omega
      rw [heq]; exact isOpen_univ
    · by_cases h3 : n = 3
      · subst h3
        have heq : {y : Y | 2 ≤ d.slot 3 y} = d.Hᶜ := by
          ext y
          simp only [mem_ofPred_eq, mem_compl_iff, DoubleJones.Data.slot]
          split_ifs with hH hK
          · simp only [Int.reduceDiv, Nat.not_ofNat_le_one, hH, not_true_eq_false]
          · simp only [Int.reduceAdd, Int.reduceDiv, Std.le_refl, hH, not_false_eq_true]
          · simp only [Int.reduceLE, hH, not_false_eq_true]
        rw [heq]; exact d.closedH.isOpen_compl
      · by_cases h2 : n = 2
        · subst h2
          have heq : {y : Y | 2 ≤ d.slot 2 y} = (d.H ∪ d.K)ᶜ := by
            ext y
            simp only [mem_ofPred_eq, mem_compl_iff, mem_union, not_or, DoubleJones.Data.slot]
            split_ifs with hH hK
            · simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, EuclideanDomain.div_self,
                Nat.not_ofNat_le_one, hH, not_true_eq_false, false_and]
            · simp only [Int.reduceAdd, Int.reduceDiv, Nat.not_ofNat_le_one, hH, not_false_eq_true,
                hK, not_true_eq_false, and_false]
            · simp only [Std.le_refl, hH, not_false_eq_true, hK, and_self]
          rw [heq]; exact (d.closedH.union d.closedK).isOpen_compl
        · have heq : {y : Y | 2 ≤ d.slot n y} = ∅ := by
            ext y
            simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, DoubleJones.Data.slot]
            split_ifs <;> omega
          rw [heq]; exact isOpen_empty
  · change 2 ≤ d.slot n y
    simp only [DoubleJones.Data.slot]
    split_ifs <;> omega

private theorem isOpen_negTail_doubleJones {Y : Type*} [TopologicalSpace Y]
    (d : DoubleJones.Data Y) :
    IsOpen ({t : DoubleJones.Space d | match t with
      | .neg => True
      | .pos => False
      | .point m _ => m ≤ -2}) := by
  rw [isOpen_coinduced, DoubleJones.Raw.isOpen_iff]
  refine ⟨fun n ↦ ?_, ⟨fun _ ↦ ⟨-4, fun n hn y ↦ ?_⟩, fun h ↦ h.elim⟩⟩
  · have hpre : DoubleJones.Raw.layer n ⁻¹' (d.quotient ⁻¹'
        {t : DoubleJones.Space d | match t with
          | .neg => True
          | .pos => False
          | .point m _ => m ≤ -2}) = {y : Y | d.slot n y ≤ -2} := rfl
    rw [hpre]
    by_cases h4 : n ≤ -4
    · have heq : {y : Y | d.slot n y ≤ -2} = univ := by
        ext y; simp only [mem_ofPred_eq, mem_univ, iff_true, DoubleJones.Data.slot]
        split_ifs <;> omega
      rw [heq]; exact isOpen_univ
    · by_cases h3 : n = -3
      · subst h3
        have heq : {y : Y | d.slot (-3) y ≤ -2} = d.Kᶜ := by
          ext y
          simp only [mem_ofPred_eq, mem_compl_iff, DoubleJones.Data.slot]
          split_ifs with hH hK
          · exact iff_of_true (by omega) (Set.disjoint_left.mp d.disjoint hH)
          · simp only [Int.reduceNeg, Int.reduceAdd, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
              Int.neg_ediv_self, neg_le_neg_iff, Nat.not_ofNat_le_one, hK, not_true_eq_false]
          · simp only [Int.reduceNeg, neg_le_neg_iff, Int.reduceLE, hK, not_false_eq_true]
        rw [heq]; exact d.closedK.isOpen_compl
      · by_cases h2 : n = -2
        · subst h2
          have heq : {y : Y | d.slot (-2) y ≤ -2} = (d.H ∪ d.K)ᶜ := by
            ext y
            simp only [mem_ofPred_eq, mem_compl_iff, mem_union, not_or, DoubleJones.Data.slot]
            split_ifs with hH hK
            · simp only [Int.reduceNeg, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
                Int.neg_ediv_self, neg_le_neg_iff, Nat.not_ofNat_le_one, hH, not_true_eq_false,
                false_and]
            · simp only [Int.reduceNeg, Int.reduceAdd, Int.reduceDiv, neg_le_neg_iff,
                Nat.not_ofNat_le_one, hH, not_false_eq_true, hK, not_true_eq_false, and_false]
            · simp only [Int.reduceNeg, Std.le_refl, hH, not_false_eq_true, hK, and_self]
          rw [heq]; exact (d.closedH.union d.closedK).isOpen_compl
        · have heq : {y : Y | d.slot n y ≤ -2} = ∅ := by
            ext y
            simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, DoubleJones.Data.slot]
            split_ifs <;> omega
          rw [heq]; exact isOpen_empty
  · change d.slot n y ≤ -2
    simp only [DoubleJones.Data.slot]
    split_ifs <;> omega

private theorem isOpen_openBall_level {Y : Type*} [TopologicalSpace Y]
    (d : DoubleJones.Data Y) {U : Set Y} (hUo : IsOpen U)
    (hdisjH : Disjoint U d.H) (hdisjK : Disjoint U d.K) :
    IsOpen ({t : DoubleJones.Space d | match t with
      | .neg => False
      | .pos => False
      | .point m y => m = 0 ∧ y ∈ U}) := by
  rw [isOpen_coinduced, DoubleJones.Raw.isOpen_iff]
  refine ⟨fun n ↦ ?_, ⟨fun h ↦ h.elim, fun h ↦ h.elim⟩⟩
  have hpre : DoubleJones.Raw.layer n ⁻¹' (d.quotient ⁻¹'
      {t : DoubleJones.Space d | match t with
        | .neg => False
        | .pos => False
        | .point m y => m = 0 ∧ y ∈ U}) = {y : Y | d.slot n y = 0 ∧ y ∈ U} := rfl
  rw [hpre]
  by_cases hn : n = 0
  · subst hn
    have heq : {y : Y | d.slot 0 y = 0 ∧ y ∈ U} = U := by
      ext y
      simp only [mem_ofPred_eq, and_iff_right_iff_imp]
      intro hy
      have hH : y ∉ d.H := Set.disjoint_left.mp hdisjH hy
      have hK : y ∉ d.K := Set.disjoint_left.mp hdisjK hy
      simp only [DoubleJones.Data.slot, hH, hK, ↓reduceIte]
    rw [heq]; exact hUo
  · have heq : {y : Y | d.slot n y = 0 ∧ y ∈ U} = ∅ := by
      ext y
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      intro hslot hy
      have hH : y ∉ d.H := Set.disjoint_left.mp hdisjH hy
      have hK : y ∉ d.K := Set.disjoint_left.mp hdisjK hy
      have hsn : d.slot n y = n := by simp only [DoubleJones.Data.slot, hH, hK, ↓reduceIte]
      exact hn (hsn.symm.trans hslot)
    rw [heq]; exact isOpen_empty

private theorem not_metacompact_of_separable_closed_discrete_uncountable
    {X : Type*} [TopologicalSpace X] [SeparableSpace X] {A : Set X}
    (hAc : IsClosed A) (hAd : DiscreteTopology A) (hAu : ¬A.Countable) :
    ¬MetacompactSpace X := by
  intro hm
  have hL : LindelofSpace X := lindelofSpace_of_separableSpace_of_metacompactSpace
  have hopen (a : A) : ∃ U : Set X, IsOpen U ∧ a.val ∈ U ∧ ∀ b : A, b.val ∈ U → b = a := by
    obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp (isOpen_discrete ({a} : Set A))
    refine ⟨U, hUo, ?_, fun b hb ↦ ?_⟩
    · have : a ∈ (Subtype.val : A → X) ⁻¹' U := hUeq.symm ▸ mem_singleton a
      exact this
    · have : b ∈ ({a} : Set A) := hUeq ▸ hb
      exact this
  choose U hUo haU hUuniq using hopen
  let cov : Option A → Set X := fun
    | none => Aᶜ
    | some a => U a
  have hcov_open : ∀ i, IsOpen (cov i) := fun
    | none => hAc.isOpen_compl
    | some a => hUo a
  have hcov_univ : univ ⊆ ⋃ i, cov i := by
    intro x _
    by_cases hx : x ∈ A
    · exact mem_iUnion.mpr ⟨some ⟨x, hx⟩, haU ⟨x, hx⟩⟩
    · exact mem_iUnion.mpr ⟨none, hx⟩
  obtain ⟨S, hSc, hScov⟩ := isLindelof_univ.elim_countable_subcover cov hcov_open hcov_univ
  apply hAu
  have hsub : A ⊆ Subtype.val '' (Option.some ⁻¹' S) := by
    intro x hxA
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hScov (mem_univ x))
    obtain ⟨hiS, hxi⟩ := mem_iUnion.mp hi
    cases i with
    | none => exact (hxi hxA).elim
    | some a =>
      have heq : (⟨x, hxA⟩ : A) = a := hUuniq a ⟨x, hxA⟩ hxi
      exact ⟨a, hiS, congrArg Subtype.val heq.symm⟩
  exact ((hSc.preimage (Option.some_injective _)).image _).mono hsub

end HewittHelpers

/-! ## 11. `HewittBernsteinTPD` -/

namespace HewittBernsteinTPD

open TopologyByExample.HewittBernsteinTPD (Point Condensed pairs copy basePt baseLevel basePlane
  one_lt_basePlane_snd toPlane_baseLevel closedEmbedding_chart closedEmbedding_bandMap bandMap
  iUnion_band isClosed_of_injOn_index)
open BernsteinTPDCorkscrew (Level toPlane axis axis_injective gluing isClosed_axis_image)

theorem cardinal_eq_continuum :
    Cardinal.mk TopologyByExample.HewittBernsteinTPD.Space = Cardinal.continuum := by
  let e : TopologyByExample.HewittBernsteinTPD.Space ≃ Point :=
    ⟨fun x ↦ x.toPoint, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e]
  exact TopologyByExample.HewittBernsteinTPD.cardinal_point

theorem sequentialSpace : SequentialSpace TopologyByExample.HewittBernsteinTPD.Space := by
  have : FirstCountableTopology Niemytzki := Niemytzki.firstCountableTopology
  have : FirstCountableTopology Level := ⟨fun x ↦ by
    rw [nhds_subtype_eq_comap]; exact inferInstance⟩
  have : SequentialSpace BernsteinTPDCorkscrew.Space := sequentialSpace_doubleJones gluing
  refine ⟨fun F hF ↦ ?_⟩
  rw [TopologyByExample.HewittBernsteinTPD.isClosed_iff]
  intro i
  exact (hF.preimage
    (TopologyByExample.HewittBernsteinTPD.continuous_copy i).seqContinuous).isClosed

private theorem separableSpace_level : SeparableSpace Level := by
  let S : Set (ℝ × ℝ) := {q : ℝ × ℝ | 0 < q.2 ∧ q ∈ BernsteinPlane.carrier}
  have hS_sep : SeparableSpace S := inferInstance
  obtain ⟨D, hDc, hDd⟩ := hS_sep.exists_countable_dense
  let f : S → Level := fun q ↦ BernsteinTPDCorkscrew.ofCarrier q.property.1.le q.property.2
  refine ⟨f '' D, hDc.image f, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨p, hpU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
  have hball : ∃ q₀ : ℝ × ℝ, ∃ r : ℝ, 0 < r ∧ 0 < q₀.2 - r ∧
      ∀ q : ℝ × ℝ, dist q q₀ < r → ∀ hq0 : 0 ≤ q.2, Niemytzki.ofPlane q ∈ V := by
    by_cases hp0 : (toPlane p).2 = 0
    · have hp_axis : p.val = Niemytzki.axisPt (toPlane p).1 := by
        apply Niemytzki.toPlane_injective
        rw [Niemytzki.toPlane_axisPt]
        exact Prod.ext rfl hp0
      obtain ⟨r, hr, hdisc⟩ :=
        (Niemytzki.hasBasis_nhds_axisPt (toPlane p).1).mem_iff.mp (hVo.mem_nhds (hp_axis ▸ hpU))
      refine ⟨((toPlane p).1, r / 2), r / 4, by linarith, by linarith, fun q hq hq0 ↦ ?_⟩
      apply hdisc
      right
      have h1 : |q.1 - (toPlane p).1| ≤ dist q ((toPlane p).1, r / 2) :=
        Real.dist_eq _ _ ▸ le_max_left _ _
      have h2 : |q.2 - r / 2| ≤ dist q ((toPlane p).1, r / 2) :=
        Real.dist_eq _ _ ▸ le_max_right _ _
      have hq1 : |q.1 - (toPlane p).1| < r / 4 := h1.trans_lt hq
      have hq2 : |q.2 - r / 2| < r / 4 := h2.trans_lt hq
      rw [Niemytzki.ofPlane_mem_disc_iff hq0]
      simp only [Niemytzki.planeDisc, mem_ofPred_eq]
      have ha1 := abs_lt.mp hq1
      have ha2 := abs_lt.mp hq2
      nlinarith [ha1.1, ha1.2, ha2.1, ha2.2, hr]
    · have hpos : 0 < (toPlane p).2 := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm hp0)
      have hmem : V ∈ comap Niemytzki.toPlane (𝓝 p.val.toPlane) := by
        rw [← Niemytzki.nhds_of_pos hpos]
        exact hVo.mem_nhds hpU
      obtain ⟨t, ht, hsub⟩ := mem_comap.mp hmem
      obtain ⟨r, hr, hball'⟩ := Metric.mem_nhds_iff.mp ht
      refine ⟨toPlane p, min r ((toPlane p).2 / 2), lt_min hr (half_pos hpos),
        by linarith [min_le_right r ((toPlane p).2 / 2)], fun q hq hq0 ↦ ?_⟩
      apply hsub
      rw [mem_preimage, Niemytzki.toPlane_ofPlane hq0]
      exact hball' (hq.trans_le (min_le_left _ _))
  obtain ⟨q₀, r, hr, hq₀r, hballV⟩ := hball
  have hBne : (Metric.ball q₀ r ∩ S).Nonempty := by
    obtain ⟨q, hqball, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      (Metric.ball q₀ r) Metric.isOpen_ball ⟨q₀, Metric.mem_ball_self hr⟩
    have h2 : |q.2 - q₀.2| ≤ dist q q₀ := Real.dist_eq _ _ ▸ le_max_right _ _
    have hq2 : 0 < q.2 := by linarith [abs_le.mp h2, Metric.mem_ball.mp hqball]
    exact ⟨q, hqball, hq2, hqB⟩
  obtain ⟨q₁, hq₁ball, hq₁S⟩ := hBne
  have hopenS : IsOpen ((Subtype.val : S → ℝ × ℝ) ⁻¹' Metric.ball q₀ r) :=
    Metric.isOpen_ball.preimage continuous_subtypeVal
  obtain ⟨d, hdB, hdD⟩ := hDd.inter_open_nonempty _ hopenS ⟨⟨q₁, hq₁S⟩, hq₁ball⟩
  refine ⟨f d, ?_, mem_image_of_mem f hdD⟩
  exact hballV d.val hdB d.property.1.le

theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.HewittBernsteinTPD.Space := by
  intro h
  have hCP : CountablyParacompactSpace Level :=
    (closedEmbedding_chart (attach := pairs) 0 0).countablyParacompactSpace
  have : SeparableSpace Level := separableSpace_level
  let A : Set Level := range axis
  have hAc : IsClosed A := by simpa only [image_univ] using isClosed_axis_image univ
  have hAd : DiscreteTopology A := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, x, rfl⟩
    let W : Set Level := Subtype.val ⁻¹' (insert (Niemytzki.axisPt x) (Niemytzki.disc x 1))
    have hWo : IsOpen W :=
      (Niemytzki.isOpen_insert_disc x one_pos).preimage continuous_subtypeVal
    refine isOpen_induced_iff.mpr ⟨W, hWo, ?_⟩
    ext ⟨q, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, W]
    constructor
    · rintro (h1 | h2)
      · exact Subtype.ext (Subtype.ext h1)
      · exact (Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis, axis]) h2).elim
    · intro h
      exact Or.inl (congrArg (fun z : A ↦ z.val.val) h)
  have hAcard : Cardinal.continuum ≤ Cardinal.mk A := by
    rw [← Cardinal.mk_real]
    exact Cardinal.mk_le_of_injective (f := fun x : ℝ ↦ (⟨axis x, x, rfl⟩ : A))
      fun _ _ h ↦ axis_injective (congrArg Subtype.val h)
  exact hAc.not_countablyParacompactSpace_of_continuum_le_mk hAcard hCP

theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := by
  intro h
  have hML : MetacompactSpace Level :=
    (closedEmbedding_chart (attach := pairs) 0 0).metacompactSpace
  have : SeparableSpace Level := separableSpace_level
  let A : Set Level := range axis
  have hAc : IsClosed A := by simpa only [image_univ] using isClosed_axis_image univ
  have hAd : DiscreteTopology A := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, x, rfl⟩
    let W : Set Level := Subtype.val ⁻¹' (insert (Niemytzki.axisPt x) (Niemytzki.disc x 1))
    have hWo : IsOpen W :=
      (Niemytzki.isOpen_insert_disc x one_pos).preimage continuous_subtypeVal
    refine isOpen_induced_iff.mpr ⟨W, hWo, ?_⟩
    ext ⟨q, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, W]
    constructor
    · rintro (h1 | h2)
      · exact Subtype.ext (Subtype.ext h1)
      · exact (Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis, axis]) h2).elim
    · intro h
      exact Or.inl (congrArg (fun z : A ↦ z.val.val) h)
  have hAu : ¬A.Countable := fun hc ↦
    not_countable (α := ℝ) ((hc.preimage axis_injective |> fun h ↦ by simpa [A] using h) |>
      countable_univ_iff.mp)
  exact not_metacompact_of_separable_closed_discrete_uncountable hAc hAd hAu hML

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.HewittBernsteinTPD.Space := by
  intro ⟨S, hSc, htd⟩
  have hidx : ((fun z : TopologyByExample.HewittBernsteinTPD.Space ↦
      z.toPoint.index) '' S).Countable := hSc.image _
  have hex : ∃ r : ℝ, ∀ z ∈ S, z.toPoint.index ≠ r := by
    by_contra! hall
    have huniv : (univ : Set ℝ) ⊆
        (fun z : TopologyByExample.HewittBernsteinTPD.Space ↦ z.toPoint.index) '' S := by
      intro r _
      obtain ⟨z, hzS, hzr⟩ := hall r
      exact ⟨z, hzS, hzr⟩
    exact not_countable (α := ℝ) (countable_univ_iff.mp (hidx.mono huniv))
  obtain ⟨r, hr⟩ := hex
  have hpre : IsPreconnected (range (fun y : Level ↦ copy pairs r (gluing.chart 0 y))) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _
      ((TopologyByExample.HewittBernsteinTPD.continuous_copy r).comp
        (gluing.continuous_chart 0)).continuousOn
  have hsub : range (fun y : Level ↦ copy pairs r (gluing.chart 0 y)) ⊆ Sᶜ := by
    rintro _ ⟨y, rfl⟩ hmem
    exact hr _ hmem rfl
  have heq := htd _ hsub hpre (mem_range_self (axis 0)) (mem_range_self (axis 1))
  have h1 := (closedEmbedding_chart (attach := pairs) r 0).injective heq
  exact zero_ne_one (axis_injective h1)

private theorem level_snd_eq_zero_of_mem_H {y : Level} (hH : y ∈ gluing.H) :
    (toPlane y).2 = 0 := by
  obtain ⟨x, -, rfl⟩ := hH
  simp only [BernsteinTPDCorkscrew.toPlane_axis]

private theorem level_snd_eq_zero_of_mem_K {y : Level} (hK : y ∈ gluing.K) :
    (toPlane y).2 = 0 := by
  obtain ⟨x, -, rfl⟩ := hK
  simp only [BernsteinTPDCorkscrew.toPlane_axis]

theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.HewittBernsteinTPD.Space) := by
  rw [not_not, ← iUnion_band (attach := pairs)]
  refine isMeagre_iUnion fun n ↦ ?_
  refine (isNowhereDense_of_closed_interior_empty
    (closedEmbedding_bandMap n).isClosed_range ?_).isMeagre
  ext z
  simp only [mem_empty_iff_false, iff_false]
  intro hz
  let j := pairs.symm (z.toPoint, z.toPoint)
  have hjpos : copy pairs j .pos = z := Condensed.ext (by simp [j, copy])
  have hopen : IsOpen (gluing.quotient ⁻¹' (copy pairs j ⁻¹' interior (range (bandMap pairs n)))) :=
    isOpen_coinduced.mp (isOpen_interior.preimage
      (TopologyByExample.HewittBernsteinTPD.continuous_copy j))
  have hpos : DoubleJones.Raw.pos ∈
      gluing.quotient ⁻¹' (copy pairs j ⁻¹' interior (range (bandMap pairs n))) := by
    change copy pairs j .pos ∈ interior (range (bandMap pairs n))
    exact hjpos.symm ▸ hz
  obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hopen).2.2 hpos
  let m : ℤ := max N (max n (-n) + 3)
  have hmN : N ≤ m := le_max_left _ _
  have hmem : copy pairs j (gluing.chart m baseLevel) ∈ range (bandMap pairs n) :=
    interior_subset (hN m hmN baseLevel)
  obtain ⟨⟨i', y'⟩, heq⟩ := hmem
  have hlevel : gluing.slot n y' = gluing.slot m baseLevel :=
    congrArg (fun x : TopologyByExample.HewittBernsteinTPD.Space ↦ x.toPoint.level) heq
  have hslot_m : gluing.slot m baseLevel = m := by
    have hpos2 : 0 < (toPlane baseLevel).2 := by
      rw [toPlane_baseLevel]; linarith [one_lt_basePlane_snd]
    have hnotH : baseLevel ∉ gluing.H := fun hH ↦ by
      linarith [level_snd_eq_zero_of_mem_H hH]
    have hnotK : baseLevel ∉ gluing.K := fun hK ↦ by
      linarith [level_snd_eq_zero_of_mem_K hK]
    simp only [DoubleJones.Data.slot, hnotH, hnotK, ↓reduceIte]
  rw [hslot_m] at hlevel
  have hbound : gluing.slot n y' ≤ max n (-n) + 1 := by
    simp only [DoubleJones.Data.slot]
    split_ifs <;> omega
  have hmn : max n (-n) + 3 ≤ m := le_max_right _ _
  omega

theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.HewittBernsteinTPD.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let B₀ : Set Level := {y : Level | dist (toPlane y) basePlane < 1 / 2}
  have hB₀o : IsOpen B₀ :=
    isOpen_lt (BernsteinTPDCorkscrew.continuous_toPlane.dist continuous_const) continuous_const
  have hB₀_pos (y : Level) (hy : y ∈ B₀) : 0 < (toPlane y).2 := by
    have h1 : |(toPlane y).2 - basePlane.2| ≤ dist (toPlane y) basePlane :=
      Real.dist_eq _ _ ▸ le_max_right _ _
    have h2 : dist (toPlane y) basePlane < 1 / 2 := hy
    linarith [abs_le.mp h1, one_lt_basePlane_snd]
  have hB₀_disjH : Disjoint B₀ gluing.H := Set.disjoint_left.mpr fun y hy hH ↦ by
    linarith [level_snd_eq_zero_of_mem_H hH, hB₀_pos y hy]
  have hB₀_disjK : Disjoint B₀ gluing.K := Set.disjoint_left.mpr fun y hy hK ↦ by
    linarith [level_snd_eq_zero_of_mem_K hK, hB₀_pos y hy]
  let stage : ℝ → ℕ → Set TopologyByExample.HewittBernsteinTPD.Space := fun r ↦
    Nat.rec
      {x | x.toPoint.index = r ∧ x.toPoint.level = 0 ∧ x.toPoint.coord ∈ B₀}
      fun _ prev ↦ prev ∪ {x |
        (2 ≤ x.toPoint.level ∧ ⟨(pairs x.toPoint.index).1⟩ ∈ prev) ∨
        (x.toPoint.level ≤ -2 ∧ ⟨(pairs x.toPoint.index).2⟩ ∈ prev)}
  let U (r : ℝ) : Set TopologyByExample.HewittBernsteinTPD.Space := ⋃ k : ℕ, stage r k
  have hstage_mono (r : ℝ) : Monotone (stage r) := by
    intro a b hab
    induction hab with
    | refl => exact Subset.rfl
    | step _ ih => exact ih.trans subset_union_left
  have hdisj_stage : ∀ N : ℕ, ∀ k₁ k₂ : ℕ, k₁ + k₂ ≤ N →
      ∀ r s : ℝ, r ≠ s → Disjoint (stage r k₁) (stage s k₂) := by
    intro N
    induction N with
    | zero =>
      intro k₁ k₂ hle r s hrs
      have hk1 : k₁ = 0 := by omega
      have hk2 : k₂ = 0 := by omega
      subst hk1; subst hk2
      rw [Set.disjoint_left]
      rintro x ⟨h1, -, -⟩ ⟨h2, -, -⟩
      exact hrs (h1.symm.trans h2)
    | succ N ih =>
      intro k₁ k₂ hle r s hrs
      rw [Set.disjoint_left]
      intro x hxr hxs
      cases k₁ with
      | zero =>
        cases k₂ with
        | zero => exact hrs (hxr.1.symm.trans hxs.1)
        | succ k₂' =>
          rcases hxs with hxs' | (⟨h2, _⟩ | ⟨hm2, _⟩)
          · exact Set.disjoint_left.mp (ih 0 k₂' (by omega) r s hrs) hxr hxs'
          · linarith [hxr.2.1]
          · linarith [hxr.2.1]
      | succ k₁' =>
        rcases hxr with hxr' | (⟨h2, hp1⟩ | ⟨hm2, hp2⟩)
        · exact Set.disjoint_left.mp (ih k₁' k₂ (by omega) r s hrs) hxr' hxs
        · cases k₂ with
          | zero => linarith [hxs.2.1]
          | succ k₂' =>
            rcases hxs with hxs' | (⟨_, hp1s⟩ | ⟨hm2s, _⟩)
            · exact Set.disjoint_left.mp (ih (k₁' + 1) k₂' (by omega) r s hrs)
                (Or.inr (Or.inl ⟨h2, hp1⟩)) hxs'
            · exact Set.disjoint_left.mp (ih k₁' k₂' (by omega) r s hrs) hp1 hp1s
            · omega
        · cases k₂ with
          | zero => linarith [hxs.2.1]
          | succ k₂' =>
            rcases hxs with hxs' | (⟨h2s, _⟩ | ⟨_, hp2s⟩)
            · exact Set.disjoint_left.mp (ih (k₁' + 1) k₂' (by omega) r s hrs)
                (Or.inr (Or.inr ⟨hm2, hp2⟩)) hxs'
            · omega
            · exact Set.disjoint_left.mp (ih k₁' k₂' (by omega) r s hrs) hp2 hp2s
  have hU_disj : Pairwise fun r s : ℝ ↦ Disjoint (U r) (U s) := by
    intro r s hrs
    rw [Set.disjoint_left]
    intro x hxr hxs
    obtain ⟨k₁, hk₁⟩ := mem_iUnion.mp hxr
    obtain ⟨k₂, hk₂⟩ := mem_iUnion.mp hxs
    exact Set.disjoint_left.mp (hdisj_stage (k₁ + k₂) k₁ k₂ le_rfl r s hrs) hk₁ hk₂
  have hU_mem (r : ℝ) :
      (⟨⟨r, 0, baseLevel⟩⟩ : TopologyByExample.HewittBernsteinTPD.Space) ∈ U r := by
    refine mem_iUnion.mpr ⟨0, rfl, rfl, ?_⟩
    simp only [one_div, mem_ofPred_eq, toPlane_baseLevel, dist_self, inv_pos, Nat.ofNat_pos, B₀]
  have hU_open (r : ℝ) : IsOpen (U r) := by
    rw [TopologyByExample.HewittBernsteinTPD.isOpen_iff]
    intro j
    classical
    let S₁ : Set BernsteinTPDCorkscrew.Space :=
      if j = r then {t | match t with
        | .neg => False
        | .pos => False
        | .point m y => m = 0 ∧ y ∈ B₀} else ∅
    let S₂ : Set BernsteinTPDCorkscrew.Space :=
      if ⟨(pairs j).1⟩ ∈ U r then {t | match t with
        | .neg => False
        | .pos => True
        | .point m _ => 2 ≤ m} else ∅
    let S₃ : Set BernsteinTPDCorkscrew.Space :=
      if ⟨(pairs j).2⟩ ∈ U r then {t | match t with
        | .neg => True
        | .pos => False
        | .point m _ => m ≤ -2} else ∅
    have hpre : copy pairs j ⁻¹' U r = S₁ ∪ S₂ ∪ S₃ := by
      ext t
      cases t with
      | neg =>
        simp only [mem_preimage, mem_union, S₁, S₂, S₃]
        change ⟨(pairs j).2⟩ ∈ U r ↔ _
        by_cases h2 : ⟨(pairs j).2⟩ ∈ U r <;>
          simp [h2]
      | pos =>
        simp only [mem_preimage, mem_union, S₁, S₂, S₃]
        change ⟨(pairs j).1⟩ ∈ U r ↔ _
        by_cases h1 : ⟨(pairs j).1⟩ ∈ U r <;>
          simp [h1]
      | point m y =>
        simp only [mem_preimage, mem_union, S₁, S₂, S₃]
        change (⟨⟨j, m, y⟩⟩ : TopologyByExample.HewittBernsteinTPD.Space) ∈ U r ↔ _
        constructor
        · intro hmem
          obtain ⟨k, hk⟩ := mem_iUnion.mp hmem
          induction k with
          | zero =>
            rcases hk with ⟨hj, hm, hy⟩
            left; left; split_ifs
            · exact ⟨hm, hy⟩
            · contradiction
          | succ k ih =>
            rcases hk with hk' | (⟨hm2, hp1⟩ | ⟨hm2, hp2⟩)
            · exact ih hk'
            · left; right
              have hp1' : ⟨(pairs j).1⟩ ∈ U r := mem_iUnion.mpr ⟨k, hp1⟩
              simp only [hp1', ↓reduceIte, mem_ofPred_eq, hm2]
            · right
              have hp2' : ⟨(pairs j).2⟩ ∈ U r := mem_iUnion.mpr ⟨k, hp2⟩
              simp only [hp2', ↓reduceIte, Int.reduceNeg, mem_ofPred_eq, hm2]
        · rintro ((h1 | h2) | h3)
          · split_ifs at h1 with hj
            · exact mem_iUnion.mpr ⟨0, hj, h1.1, h1.2⟩
            · exact h1.elim
          · split_ifs at h2 with hp1
            · obtain ⟨k, hk⟩ := mem_iUnion.mp hp1
              exact mem_iUnion.mpr ⟨k + 1, Or.inr (Or.inl ⟨h2, hk⟩)⟩
            · exact h2.elim
          · split_ifs at h3 with hp2
            · obtain ⟨k, hk⟩ := mem_iUnion.mp hp2
              exact mem_iUnion.mpr ⟨k + 1, Or.inr (Or.inr ⟨h3, hk⟩)⟩
            · exact h3.elim
    rw [hpre]
    have h1 : IsOpen S₁ := by
      dsimp only [S₁]; split_ifs
      · exact isOpen_openBall_level gluing hB₀o hB₀_disjH hB₀_disjK
      · exact isOpen_empty
    have h2 : IsOpen S₂ := by
      dsimp only [S₂]; split_ifs
      · exact isOpen_posTail_doubleJones gluing
      · exact isOpen_empty
    have h3 : IsOpen S₃ := by
      dsimp only [S₃]; split_ifs
      · exact isOpen_negTail_doubleJones gluing
      · exact isOpen_empty
    exact (h1.union h2).union h3
  have hU_inj : Function.Injective U := fun r s heq ↦ by
    by_contra hrs
    exact Set.disjoint_left.mp (hU_disj hrs) (hU_mem r) (heq ▸ hU_mem r)
  have hSc : (range U).Countable := by
    apply hccc (range U)
    · rintro _ ⟨r, rfl⟩
      exact ⟨hU_open r, ⟨_, hU_mem r⟩⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq]
      exact hU_disj fun h ↦ hne (h ▸ rfl)
  exact not_countable (α := ℝ) (countable_univ_iff.mp (by
    have hpre := hSc.preimage hU_inj
    rwa [preimage_range] at hpre))

theorem not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace TopologyByExample.HewittBernsteinTPD.Space := by
  intro hfu
  let x₀ : TopologyByExample.HewittBernsteinTPD.Space := ⟨⟨0, 0, axis 0⟩⟩
  let i₀ : ℝ := pairs.symm (x₀.toPoint, x₀.toPoint)
  let x (n : ℕ) : TopologyByExample.HewittBernsteinTPD.Space :=
    ⟨⟨i₀, (n : ℤ) + 1, baseLevel⟩⟩
  have hx_ne (n : ℕ) : x n ≠ x₀ := fun h ↦ by
    have := congrArg (fun z : TopologyByExample.HewittBernsteinTPD.Space ↦ z.toPoint.level) h
    dsimp only [x, x₀] at this; omega
  have hx_inj : Function.Injective x := fun a b h ↦ by
    have := congrArg (fun z : TopologyByExample.HewittBernsteinTPD.Space ↦ z.toPoint.level) h
    dsimp only [x] at this; omega
  let idx (n : ℕ) : ℝ := pairs.symm ((x n).toPoint, (x n).toPoint)
  have hidx_inj : Function.Injective idx := fun a b h ↦
    hx_inj (Condensed.ext (congrArg Prod.fst (pairs.symm.injective h)))
  let y (n m : ℕ) : TopologyByExample.HewittBernsteinTPD.Space :=
    ⟨⟨idx n, (m : ℤ) + 1, baseLevel⟩⟩
  let A : Set TopologyByExample.HewittBernsteinTPD.Space := {z | ∃ n m : ℕ, z = y n m}
  have hslot_base (k : ℤ) : gluing.slot k baseLevel = k := by
    have hpos2 : 0 < (toPlane baseLevel).2 := by
      rw [toPlane_baseLevel]; linarith [one_lt_basePlane_snd]
    have hnotH : baseLevel ∉ gluing.H := fun hH ↦ by
      linarith [level_snd_eq_zero_of_mem_H hH]
    have hnotK : baseLevel ∉ gluing.K := fun hK ↦ by
      linarith [level_snd_eq_zero_of_mem_K hK]
    simp only [DoubleJones.Data.slot, hnotH, hnotK, ↓reduceIte]
  have hx₀_mem : x₀ ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hx₀U
    have h0 : IsOpen (gluing.quotient ⁻¹' (copy pairs i₀ ⁻¹' U)) :=
      isOpen_coinduced.mp (hUo.preimage (TopologyByExample.HewittBernsteinTPD.continuous_copy i₀))
    have hpos0 : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹' (copy pairs i₀ ⁻¹' U) := by
      change copy pairs i₀ .pos ∈ U
      have : copy pairs i₀ .pos = x₀ := Condensed.ext (by simp [i₀, copy])
      exact this.symm ▸ hx₀U
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp h0).2.2 hpos0
    let n : ℕ := N.toNat
    have hxnU : x n ∈ U := by
      have h1 : N ≤ (n : ℤ) + 1 := (Int.self_le_toNat N).trans (by omega)
      have hmem := hN ((n : ℤ) + 1) h1 baseLevel
      change copy pairs i₀ (gluing.chart ((n : ℤ) + 1) baseLevel) ∈ U at hmem
      have heq : copy pairs i₀ (gluing.chart ((n : ℤ) + 1) baseLevel) = x n := by
        simp only [copy, DoubleJones.Data.chart, hslot_base, x]
      exact heq ▸ hmem
    have h1 : IsOpen (gluing.quotient ⁻¹' (copy pairs (idx n) ⁻¹' U)) :=
      isOpen_coinduced.mp
        (hUo.preimage (TopologyByExample.HewittBernsteinTPD.continuous_copy (idx n)))
    have hpos1 : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹' (copy pairs (idx n) ⁻¹' U) := by
      change copy pairs (idx n) .pos ∈ U
      have : copy pairs (idx n) .pos = x n := Condensed.ext (by simp [idx, copy])
      exact this.symm ▸ hxnU
    obtain ⟨M, hM⟩ := (DoubleJones.Raw.isOpen_iff.mp h1).2.2 hpos1
    let m : ℕ := M.toNat
    have hymU : y n m ∈ U := by
      have h2 : M ≤ (m : ℤ) + 1 := (Int.self_le_toNat M).trans (by omega)
      have hmem := hM ((m : ℤ) + 1) h2 baseLevel
      change copy pairs (idx n) (gluing.chart ((m : ℤ) + 1) baseLevel) ∈ U at hmem
      have heq : copy pairs (idx n) (gluing.chart ((m : ℤ) + 1) baseLevel) = y n m := by
        simp only [copy, DoubleJones.Data.chart, hslot_base, y]
      exact heq ▸ hmem
    exact ⟨y n m, hymU, n, m, rfl⟩
  obtain ⟨u, huA, hutend⟩ := hfu.closure_subset_seqClosure A hx₀_mem
  choose fn fm hfu_eq using huA
  by_cases hbdd : ∃ N : ℕ, ∀ k : ℕ, fn k ≤ N
  · obtain ⟨N, hN⟩ := hbdd
    let T : Set BernsteinTPDCorkscrew.Space :=
      insert .pos (range fun m : ℕ ↦ gluing.chart ((m : ℤ) + 1) baseLevel)
    have hTc : IsClosed T := by
      rw [← gluing.isQuotientMap.isClosed_preimage, DoubleJones.Raw.isClosed_iff]
      refine ⟨fun n ↦ ?_, fun _ ↦ ⟨0, fun n hn w hmem ↦ ?_⟩, fun h ↦ (h (Or.inl rfl)).elim⟩
      · by_cases hpos : 1 ≤ n
        · have hpre : DoubleJones.Raw.layer n ⁻¹' (gluing.quotient ⁻¹' T) = {baseLevel} := by
            ext w
            simp only [mem_preimage, mem_singleton_iff, T, mem_insert_iff, mem_range,
              DoubleJones.Data.quotient, DoubleJones.Data.chart, hslot_base]
            constructor
            · rintro (h | ⟨m, hm⟩)
              · cases h
              · exact (DoubleJones.Space.point.inj hm).2.symm
            · rintro rfl
              right
              refine ⟨(n - 1).toNat, ?_⟩
              have heq : (((n - 1).toNat : ℤ) + 1) = n := by omega
              rw [heq, hslot_base]
          rw [hpre]; exact isClosed_singleton
        · have hpre : DoubleJones.Raw.layer n ⁻¹' (gluing.quotient ⁻¹' T) = ∅ := by
            ext w
            simp only [mem_preimage, mem_empty_iff_false, iff_false, T, mem_insert_iff, mem_range,
              DoubleJones.Data.quotient, DoubleJones.Data.chart, hslot_base]
            rintro (h | ⟨m, hm⟩)
            · cases h
            · have h1 := (DoubleJones.Space.point.inj hm).1
              have h2 := (DoubleJones.Space.point.inj hm).2
              subst h2
              rw [hslot_base n] at h1
              omega
          rw [hpre]; exact isClosed_empty
      · simp only [mem_preimage, T, mem_insert_iff, mem_range,
          DoubleJones.Data.quotient, DoubleJones.Data.chart, hslot_base] at hmem
        rcases hmem with h | ⟨m, hm⟩
        · cases h
        · have h1 := (DoubleJones.Space.point.inj hm).1
          have h2 := (DoubleJones.Space.point.inj hm).2
          subst h2
          rw [hslot_base n] at h1
          omega
    let F : Set TopologyByExample.HewittBernsteinTPD.Space :=
      ⋃ j ∈ Finset.range (N + 1), copy pairs (idx j) '' T
    have hFc : IsClosed F :=
      (Finset.finite_toSet _).isClosed_biUnion fun j _ ↦
        (TopologyByExample.HewittBernsteinTPD.isClosedMap_copy (idx j)) T hTc
    have huF : ∀ k, u k ∈ F := fun k ↦ by
      rw [hfu_eq k]
      refine mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_of_le (hN k))) ?_
      exact ⟨gluing.chart ((fm k : ℤ) + 1) baseLevel, Or.inr (mem_range_self _), by
        simp only [copy, DoubleJones.Data.chart, hslot_base, y]⟩
    have hx₀F : x₀ ∈ F := hFc.mem_of_tendsto hutend (Eventually.of_forall huF)
    obtain ⟨j, -, t, htT, ht⟩ := mem_iUnion₂.mp hx₀F
    rcases htT with rfl | ⟨m, rfl⟩
    · have : copy pairs (idx j) .pos = x j := Condensed.ext (by simp [idx, copy])
      exact hx_ne j (this.symm.trans ht)
    · have hlevel :=
        congrArg (fun z : TopologyByExample.HewittBernsteinTPD.Space ↦ z.toPoint.level) ht
      simp only [copy, DoubleJones.Data.chart, hslot_base, x₀] at hlevel
      omega
  · push Not at hbdd
    have hnext (k : ℕ) : ∃ k' : ℕ, k < k' ∧ fn k < fn k' := by
      let M := (Finset.range (k + 1)).sup fn
      obtain ⟨k', hk'⟩ := hbdd M
      refine ⟨k', ?_, lt_of_le_of_lt
        (Finset.le_sup (f := fn) (Finset.mem_range.mpr (Nat.lt_succ_self k))) hk'⟩
      by_contra! hle
      exact hk'.not_ge (Finset.le_sup (f := fn) (Finset.mem_range.mpr (Nat.lt_succ_of_le hle)))
    let φ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hnext prev).choose
    have hφ_strict : StrictMono φ :=
      strictMono_nat_of_lt_succ fun k ↦ (hnext (φ k)).choose_spec.1
    have hfn_strict : StrictMono (fn ∘ φ) :=
      strictMono_nat_of_lt_succ fun k ↦ (hnext (φ k)).choose_spec.2
    have hsub_cl : IsClosed (range (u ∘ φ)) := by
      apply isClosed_of_injOn_index
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hidx_eq
      change (u (φ a)).toPoint.index = (u (φ b)).toPoint.index at hidx_eq
      rw [hfu_eq (φ a), hfu_eq (φ b)] at hidx_eq
      have hab : a = b := hfn_strict.injective (hidx_inj hidx_eq)
      rw [hab]
    have hx₀_mem' : x₀ ∈ range (u ∘ φ) :=
      hsub_cl.mem_of_tendsto (hutend.comp hφ_strict.tendsto_atTop)
        (Eventually.of_forall fun k ↦ mem_range_self k)
    obtain ⟨k, hk⟩ := hx₀_mem'
    change u (φ k) = x₀ at hk
    rw [hfu_eq (φ k)] at hk
    have hlevel :=
      congrArg (fun z : TopologyByExample.HewittBernsteinTPD.Space ↦ z.toPoint.level) hk
    dsimp only [y, x₀] at hlevel
    omega

end HewittBernsteinTPD

/-! ## 12. `HewittStarIndiscreteTail` -/

namespace HewittStarIndiscreteTail

open TopologyByExample.HewittStarIndiscreteTail (BaseSpace starAttach starEnum anchorPt blownPt
  proj of continuous_proj continuous_of of_injective proj_surjective)
open HewittBaseCondensation (RawPoint base copy bandMap closedEmbedding_bandMap
  range_base_union_iUnion_band isClosed_iff continuous_copy continuous_base cardinal_rawPoint)
open BernsteinNiemytzkiCorkscrew (gluing)

theorem cardinal_eq_continuum :
    Cardinal.mk TopologyByExample.HewittStarIndiscreteTail = Cardinal.continuum := by
  have hBase : #BaseSpace = 𝔠 := by
    let e1 : BaseSpace ≃ RawPoint unitInterval :=
      ⟨fun x ↦ x.toRaw, fun r ↦ ⟨r⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [Cardinal.mk_congr e1, cardinal_rawPoint, Cardinal.mk_sum, Cardinal.mk_real,
      Cardinal.lift_uzero, Cardinal.lift_uzero]
    have hI : #unitInterval ≤ 𝔠 := (Cardinal.mk_subtype_le _).trans Cardinal.mk_real.le
    exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum hI
  let e : TopologyByExample.HewittStarIndiscreteTail ≃ Option BaseSpace :=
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
  rw [Cardinal.mk_congr e, Cardinal.mk_option, hBase]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)

theorem coherentSpace : CoherentSpace TopologyByExample.HewittStarIndiscreteTail := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hsat_eq (K : Set TopologyByExample.HewittStarIndiscreteTail) (hS : IsSaturated K) :
      K = proj ⁻¹' (proj '' K) := by
    ext x
    constructor
    · exact fun hx ↦ ⟨x, hx, rfl⟩
    · rintro ⟨y, hy, hyx⟩
      refine isSaturated_iff_forall_specLE.mp hS y hy x ?_
      rw [specLE_iff_forall_isOpen]
      intro U hUo hyU
      obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.mp hUo
      change proj x ∈ V
      rwa [← hyx]
  have hK1' : IsCompact (proj '' K₁) := hK₁.image continuous_proj
  have hK2' : IsCompact (proj '' K₂) := hK₂.image continuous_proj
  have hT2 : T2Space BaseSpace := inferInstance
  have hinter : IsCompact (proj '' K₁ ∩ proj '' K₂) := hK1'.inter hK2'
  have hEq : K₁ ∩ K₂ = proj ⁻¹' (proj '' K₁ ∩ proj '' K₂) := by
    rw [preimage_inter, ← hsat_eq K₁ hS₁, ← hsat_eq K₂ hS₂]
  rw [hEq]
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  have hex : ∀ i, ∃ V : Set BaseSpace, IsOpen V ∧ proj ⁻¹' V = U i :=
    fun i ↦ isOpen_induced_iff.mp (hUo i)
  choose V hVo hVU using hex
  have hcovV : proj '' K₁ ∩ proj '' K₂ ⊆ ⋃ i, V i := by
    intro y hy
    have hmem : of y ∈ ⋃ i, U i := hcov (by simpa [proj] using hy)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
    rw [← hVU i] at hi
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨F, hF⟩ := hinter.elim_finite_subcover V hVo hcovV
  refine ⟨F, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hF hx)
  obtain ⟨hiF, hxi⟩ := mem_iUnion.mp hi
  exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hiF, by rw [← hVU i]; exact hxi⟩⟩

theorem sequentialSpace : SequentialSpace TopologyByExample.HewittStarIndiscreteTail := by
  have hSeqBase : SequentialSpace BaseSpace := by
    have : FirstCountableTopology Niemytzki := inferInstance
    have : SequentialSpace BernsteinNiemytzkiCorkscrew.Space := sequentialSpace_doubleJones gluing
    refine ⟨fun F hF ↦ ?_⟩
    rw [HewittBaseCondensation.isClosed_iff]
    refine ⟨(hF.preimage continuous_base.seqContinuous).isClosed,
      fun i ↦ (hF.preimage (continuous_copy i).seqContinuous).isClosed⟩
  refine ⟨fun F hF ↦ ?_⟩
  have hinsep : Inseparable (of blownPt) .twin := by
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.mp hU
    rfl
  have hEq : F = proj ⁻¹' (of ⁻¹' F) := by
    ext x
    cases x with
    | of y => rfl
    | twin =>
      simp only [mem_preimage, proj]
      constructor
      · intro htwin
        exact hF (fun _ ↦ htwin)
          (tendsto_const_nhds.mono_right hinsep.symm.specializes.nhds_le_nhds)
      · intro hof
        exact hF (fun _ ↦ hof) (tendsto_const_nhds.mono_right hinsep.specializes.nhds_le_nhds)
  rw [hEq]
  exact ((hF.preimage continuous_of.seqContinuous).isClosed).preimage continuous_proj

private theorem closedEmbedding_niemytzki :
    IsClosedEmbedding (fun y : Niemytzki ↦
      of (bandMap starAttach 0 ⟨Sum.inr 0, y⟩)) := by
  have h1 : IsClosedEmbedding (fun y : Niemytzki ↦ bandMap starAttach 0 ⟨Sum.inr 0, y⟩) :=
    (closedEmbedding_bandMap 0).comp
      (IsClosedEmbedding.sigmaMk (σ := fun _ : unitInterval ⊕ ℝ ↦ Niemytzki) (i := Sum.inr 0))
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_of.comp h1.continuous) (of_injective.comp h1.injective) fun F hF ↦ ?_
  have hcl : IsClosed ((fun y : Niemytzki ↦ bandMap starAttach 0 ⟨Sum.inr 0, y⟩) '' F) :=
    h1.isClosedMap F hF
  have hEq : (fun y : Niemytzki ↦ of (bandMap starAttach 0 ⟨Sum.inr 0, y⟩)) '' F =
      proj ⁻¹' ((fun y : Niemytzki ↦ bandMap starAttach 0 ⟨Sum.inr 0, y⟩) '' F) := by
    ext x
    cases x with
    | of z =>
      simp only [mem_image, mem_preimage, proj]
      exact ⟨fun ⟨y, hy, h⟩ ↦ ⟨y, hy, of_injective h⟩, fun ⟨y, hy, h⟩ ↦ ⟨y, hy, congrArg of h⟩⟩
    | twin =>
      simp only [mem_image, mem_preimage, proj]
      constructor
      · rintro ⟨_, _, h⟩; cases h
      · rintro ⟨y, _, h⟩
        have := congrArg HewittBaseCondensation.Condensed.toRaw h
        cases this
  rw [hEq]
  exact hcl.preimage continuous_proj

theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace TopologyByExample.HewittStarIndiscreteTail := fun _ ↦
  Niemytzki.not_countablyParacompactSpace closedEmbedding_niemytzki.countablyParacompactSpace

theorem not_metacompactSpace :
    ¬MetacompactSpace TopologyByExample.HewittStarIndiscreteTail := by
  intro _
  have : MetacompactSpace Niemytzki := closedEmbedding_niemytzki.metacompactSpace
  let A : Set Niemytzki := range Niemytzki.axisPt
  have hAc : IsClosed A := by
    simpa only [image_univ] using BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image univ
  have hAd : DiscreteTopology A := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, x, rfl⟩
    refine isOpen_induced_iff.mpr ⟨insert (Niemytzki.axisPt x) (Niemytzki.disc x 1),
      Niemytzki.isOpen_insert_disc x one_pos, ?_⟩
    ext ⟨q, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · rintro (h1 | h2)
      · exact Subtype.ext h1
      · exact (Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]) h2).elim
    · intro h
      exact Or.inl (congrArg Subtype.val h)
  have hAu : ¬A.Countable := fun hc ↦
    not_countable (α := ℝ) (countable_univ_iff.mp (by
      simpa [A] using hc.preimage BernsteinNiemytzkiCorkscrew.axisPt_injective))
  exact not_metacompact_of_separable_closed_discrete_uncountable hAc hAd hAu this

theorem not_limitPointCompact :
    ¬∀ s : Set TopologyByExample.HewittStarIndiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro hlpc
  let f : ℕ → TopologyByExample.HewittStarIndiscreteTail :=
    fun n ↦ of (bandMap starAttach 0 ⟨Sum.inr 0, Niemytzki.axisPt (n : ℝ)⟩)
  have hf_inj : Function.Injective f := fun a b h ↦ by
    have h1 := closedEmbedding_niemytzki.injective h
    exact Nat.cast_injective (BernsteinNiemytzkiCorkscrew.axisPt_injective h1)
  have hinf : (range f).Infinite := infinite_range_of_injective hf_inj
  obtain ⟨x, hx⟩ := hlpc (range f) hinf
  -- Every subset of `range f` is closed in `HewittStarIndiscreteTail`!
  have hcl_sub (S : Set TopologyByExample.HewittStarIndiscreteTail) (hS : S ⊆ range f) :
      IsClosed S := by
    let T : Set ℝ := (fun n : ℕ ↦ (n : ℝ)) '' (f ⁻¹' S)
    have hA : IsClosed (Niemytzki.axisPt '' T) :=
      BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image T
    have hEq : (fun y : Niemytzki ↦ of (bandMap starAttach 0 ⟨Sum.inr 0, y⟩)) ''
        (Niemytzki.axisPt '' T) = S := by
      ext z
      constructor
      · rintro ⟨_, ⟨_, ⟨n, hnS, rfl⟩, rfl⟩, rfl⟩
        exact hnS
      · intro hzS
        obtain ⟨n, rfl⟩ := hS hzS
        exact ⟨Niemytzki.axisPt (n : ℝ), ⟨(n : ℝ), ⟨n, hzS, rfl⟩, rfl⟩, rfl⟩
    rw [← hEq]
    exact closedEmbedding_niemytzki.isClosedMap _ hA
  have hcl_diff : IsClosed (range f \ {x}) := hcl_sub _ sdiff_subset
  rw [accPt_principal_iff_clusterPt, clusterPt_iff_nonempty] at hx
  have hopen : IsOpen ((range f \ {x})ᶜ) := hcl_diff.isOpen_compl
  have hxmem : x ∈ (range f \ {x})ᶜ := fun h ↦ h.2 rfl
  obtain ⟨z, hz1, hz2⟩ := hx (hopen.mem_nhds hxmem) Subset.rfl
  exact hz1 hz2

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TopologyByExample.HewittStarIndiscreteTail := by
  intro ⟨S, hSc, htd⟩
  let hit : Set ℝ := {r : ℝ | ∃ z ∈ S, match proj z with
    | ⟨.cork (Sum.inr r') _ _⟩ => r' = r
    | _ => False}
  have hhit_c : hit.Countable := by
    let g : TopologyByExample.HewittStarIndiscreteTail → Option ℝ := fun z ↦
      match proj z with
      | ⟨.cork (Sum.inr r) _ _⟩ => some r
      | _ => none
    have hsub : hit ⊆ (fun r ↦ some r) ⁻¹' (g '' S) := by
      rintro r ⟨z, hzS, hz⟩
      refine ⟨z, hzS, ?_⟩
      dsimp only [g]
      cases h : proj z with
      | mk raw =>
        rw [h] at hz
        cases raw with
        | base _ => exact hz.elim
        | cork i _ _ =>
          cases i with
          | inl _ => exact hz.elim
          | inr r' => exact congrArg some hz
    exact ((hSc.image g).preimage (Option.some_injective _)).mono hsub
  have hex : ∃ r : ℝ, r ∉ hit := by
    by_contra! hall
    exact not_countable (α := ℝ) (countable_univ_iff.mp (hhit_c.mono fun r _ ↦ hall r))
  obtain ⟨r, hr⟩ := hex
  let φ : Niemytzki → TopologyByExample.HewittStarIndiscreteTail :=
    fun y ↦ of (bandMap starAttach 0 ⟨Sum.inr r, y⟩)
  have hφ_cont : Continuous φ :=
    continuous_of.comp ((closedEmbedding_bandMap 0).continuous.comp continuous_sigmaMk)
  have hφ_sub : range φ ⊆ Sᶜ := by
    rintro _ ⟨y, rfl⟩ hmem
    exact hr ⟨_, hmem, rfl⟩
  have hφ_pre : IsPreconnected (range φ) := by
    rw [← image_univ]
    exact isPreconnected_univ.image φ hφ_cont.continuousOn
  have heq := htd _ hφ_sub hφ_pre (mem_range_self (Niemytzki.axisPt 0))
    (mem_range_self (Niemytzki.axisPt 1))
  have h1 := of_injective heq
  have h2 := (closedEmbedding_bandMap 0).injective h1
  have h3 : Niemytzki.axisPt 0 = Niemytzki.axisPt 1 := by
    have := congrArg Sigma.snd h2
    simpa only using this
  exact zero_ne_one (BernsteinNiemytzkiCorkscrew.axisPt_injective h3)

private theorem niemytzki_snd_eq_zero_of_mem_H {y : Niemytzki} (hH : y ∈ gluing.H) :
    y.toPlane.2 = 0 := by
  obtain ⟨x, -, rfl⟩ := hH
  simp only [Niemytzki.toPlane_axisPt]

private theorem niemytzki_snd_eq_zero_of_mem_K {y : Niemytzki} (hK : y ∈ gluing.K) :
    y.toPlane.2 = 0 := by
  obtain ⟨x, -, rfl⟩ := hK
  simp only [Niemytzki.toPlane_axisPt]

theorem not_secondCategory :
    ¬¬IsMeagre (univ : Set TopologyByExample.HewittStarIndiscreteTail) := by
  rw [not_not]
  have hpull (F : Set BaseSpace) (hFc : IsClosed F) (hint : interior F = ∅) :
      IsMeagre (proj ⁻¹' F) := by
    refine (isNowhereDense_of_closed_interior_empty (hFc.preimage continuous_proj) ?_).isMeagre
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp
      (isOpen_interior (s := proj ⁻¹' F))
    have hVsub : V ⊆ F := fun y hy ↦ by
      have hmem' : of y ∈ interior (proj ⁻¹' F) := by rw [← hVeq]; exact hy
      exact (interior_subset hmem' : of y ∈ proj ⁻¹' F)
    have hmem : proj x ∈ interior F := interior_maximal hVsub hVo (by rw [← hVeq] at hx; exact hx)
    rw [hint] at hmem
    exact hmem
  have huniv : (univ : Set TopologyByExample.HewittStarIndiscreteTail) =
      proj ⁻¹' (range (base starAttach)) ∪ ⋃ n : ℤ, proj ⁻¹' (range (bandMap starAttach n)) := by
    ext x
    simp only [mem_univ, mem_union, mem_preimage, mem_iUnion, true_iff]
    have hmem : proj x ∈ range (base starAttach) ∪ ⋃ n : ℤ, range (bandMap starAttach n) := by
      rw [range_base_union_iUnion_band]
      trivial
    simpa only [mem_union, mem_iUnion] using hmem
  rw [huniv]
  refine (hpull _ HewittBaseCondensation.isClosedEmbedding_base.isClosed_range ?_).union
    (isMeagre_iUnion fun n ↦ hpull _ (closedEmbedding_bandMap n).isClosed_range ?_)
  · -- `interior (range (base starAttach)) = ∅`
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨t, ht⟩ := interior_subset hz
    have hex_attach : ∃ s : unitInterval, s ≠ 0 ∧ s ≠ 1 ∧
        base starAttach s ∈ interior (range (base starAttach)) := by
      by_cases ht0 : t = 0
      · subst ht0
        have hopenI : IsOpen (base starAttach ⁻¹' interior (range (base starAttach))) :=
          isOpen_interior.preimage continuous_base
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopenI 0
          (show base starAttach 0 ∈ interior (range (base starAttach)) by rw [ht]; exact hz)
        let s : unitInterval := ⟨min (ε / 2) (1 / 2), by positivity,
          (min_le_right _ _).trans (by norm_num)⟩
        refine ⟨s, fun h ↦ ?_, fun h ↦ ?_, hball ?_⟩
        · have := congrArg Subtype.val h
          dsimp only [Icc.coe_zero, s] at this
          linarith [lt_min (half_pos hε) (show (0 : ℝ) < 1 / 2 by norm_num)]
        · have := congrArg Subtype.val h
          dsimp only [Icc.coe_one, s] at this
          linarith [min_le_right (ε / 2) (1 / 2)]
        · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have hpos : (0 : ℝ) < min (ε / 2) (1 / 2) := lt_min (half_pos hε) (by norm_num)
          change |min (ε / 2) (1 / 2) - 0| < ε
          rw [sub_zero, abs_of_pos hpos]
          linarith [min_le_left (ε / 2) (1 / 2)]
      · by_cases ht1 : t = 1
        · subst ht1
          have hopenI : IsOpen (base starAttach ⁻¹' interior (range (base starAttach))) :=
            isOpen_interior.preimage continuous_base
          obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopenI 1
            (show base starAttach 1 ∈ interior (range (base starAttach)) by rw [ht]; exact hz)
          let s : unitInterval := ⟨1 - min (ε / 2) (1 / 2),
            by linarith [min_le_right (ε / 2) (1 / 2)],
            by linarith [lt_min (half_pos hε) (show (0 : ℝ) < 1 / 2 by norm_num)]⟩
          refine ⟨s, fun h ↦ ?_, fun h ↦ ?_, hball ?_⟩
          · have := congrArg Subtype.val h
            dsimp only [Icc.coe_zero, s] at this
            linarith [min_le_right (ε / 2) (1 / 2)]
          · have := congrArg Subtype.val h
            dsimp only [Icc.coe_one, s] at this
            linarith [lt_min (half_pos hε) (show (0 : ℝ) < 1 / 2 by norm_num)]
          · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            have hpos : (0 : ℝ) < min (ε / 2) (1 / 2) := lt_min (half_pos hε) (by norm_num)
            change |1 - min (ε / 2) (1 / 2) - 1| < ε
            rw [sub_sub_cancel_left, abs_neg, abs_of_pos hpos]
            linarith [min_le_left (ε / 2) (1 / 2)]
        · exact ⟨t, ht0, ht1, ht ▸ hz⟩
    obtain ⟨s, hs0, hs1, hsint⟩ := hex_attach
    let i := starEnum.symm ⟨.base s, fun h ↦ hs0 (by cases h; rfl), fun h ↦ hs1 (by cases h; rfl)⟩
    have hipos : copy starAttach i .pos = base starAttach s :=
      HewittBaseCondensation.Condensed.ext (by change (starEnum i).val = .base s; simp [i])
    have hraw : IsOpen (gluing.quotient ⁻¹'
        (copy starAttach i ⁻¹' interior (range (base starAttach)))) :=
      isOpen_coinduced.mp (isOpen_interior.preimage (continuous_copy i))
    have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
        (copy starAttach i ⁻¹' interior (range (base starAttach))) := by
      change copy starAttach i .pos ∈ interior (range (base starAttach))
      exact hipos.symm ▸ hsint
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.2 hpos
    obtain ⟨t', ht'⟩ := interior_subset (hN N le_rfl (Niemytzki.axisPt 0))
    have := congrArg HewittBaseCondensation.Condensed.toRaw ht'
    cases this
  · -- `interior (range (bandMap starAttach n)) = ∅`
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    obtain ⟨⟨i₀, y₀⟩, hy₀⟩ := interior_subset hz
    have hne0 : z.toRaw ≠ .base (0 : unitInterval) := fun h ↦ by
      rw [← hy₀] at h; cases h
    have hne1 : z.toRaw ≠ .base (1 : unitInterval) := fun h ↦ by
      rw [← hy₀] at h; cases h
    let j := starEnum.symm ⟨z.toRaw, hne0, hne1⟩
    have hjpos : copy starAttach j .pos = z :=
      HewittBaseCondensation.Condensed.ext (by change (starEnum j).val = z.toRaw; simp [j])
    have hraw : IsOpen (gluing.quotient ⁻¹'
        (copy starAttach j ⁻¹' interior (range (bandMap starAttach n)))) :=
      isOpen_coinduced.mp (isOpen_interior.preimage (continuous_copy j))
    have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
        (copy starAttach j ⁻¹' interior (range (bandMap starAttach n))) := by
      change copy starAttach j .pos ∈ interior (range (bandMap starAttach n))
      exact hjpos.symm ▸ hz
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.2 hpos
    let m : ℤ := max N (max n (-n) + 3)
    let p₂ : Niemytzki := Niemytzki.ofPlane (0, 2)
    have hmem : copy starAttach j (gluing.chart m p₂) ∈ range (bandMap starAttach n) :=
      interior_subset (hN m (le_max_left _ _) p₂)
    obtain ⟨⟨i', y'⟩, heq⟩ := hmem
    have hraw_eq := congrArg HewittBaseCondensation.Condensed.toRaw heq
    have hlevel : gluing.slot n y' = gluing.slot m p₂ :=
      (RawPoint.cork.inj hraw_eq).2.1
    have hp2_notH : p₂ ∉ gluing.H := fun hH ↦ by
      have h2 : p₂.toPlane.2 = 0 := niemytzki_snd_eq_zero_of_mem_H hH
      have : p₂.toPlane = (0, 2) := Niemytzki.toPlane_ofPlane (by norm_num)
      rw [this] at h2; norm_num at h2
    have hp2_notK : p₂ ∉ gluing.K := fun hK ↦ by
      have h2 : p₂.toPlane.2 = 0 := niemytzki_snd_eq_zero_of_mem_K hK
      have : p₂.toPlane = (0, 2) := Niemytzki.toPlane_ofPlane (by norm_num)
      rw [this] at h2; norm_num at h2
    have hslot_m : gluing.slot m p₂ = m := by
      simp only [DoubleJones.Data.slot, hp2_notH, hp2_notK, ↓reduceIte]
    rw [hslot_m] at hlevel
    have hbound : gluing.slot n y' ≤ max n (-n) + 1 := by
      simp only [DoubleJones.Data.slot]
      split_ifs <;> omega
    have hmn : max n (-n) + 3 ≤ m := le_max_right _ _
    omega

theorem not_ccc :
    ¬∀ S : Set (Set TopologyByExample.HewittStarIndiscreteTail),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let p₂ : Niemytzki := Niemytzki.ofPlane (0, 2)
  let B₀ : Set Niemytzki := {y : Niemytzki | dist y.toPlane (0, 2) < 1 / 2}
  have hB₀o : IsOpen B₀ :=
    isOpen_lt (Niemytzki.continuous_toPlane.dist continuous_const) continuous_const
  have hB₀_pos (y : Niemytzki) (hy : y ∈ B₀) : 0 < y.toPlane.2 := by
    have h1 : |y.toPlane.2 - 2| ≤ dist y.toPlane (0, 2) := Real.dist_eq _ _ ▸ le_max_right _ _
    have h2 : dist y.toPlane (0, 2) < 1 / 2 := hy
    linarith [abs_le.mp h1]
  have hB₀_disjH : Disjoint B₀ gluing.H := Set.disjoint_left.mpr fun y hy hH ↦ by
    linarith [niemytzki_snd_eq_zero_of_mem_H hH, hB₀_pos y hy]
  have hB₀_disjK : Disjoint B₀ gluing.K := Set.disjoint_left.mpr fun y hy hK ↦ by
    linarith [niemytzki_snd_eq_zero_of_mem_K hK, hB₀_pos y hy]
  let stage : ℝ → ℕ → Set BaseSpace := fun r ↦
    Nat.rec
      {x | match x.toRaw with
        | .cork j m y => j = Sum.inr r ∧ m = 0 ∧ y ∈ B₀
        | .base _ => False}
      fun _ prev ↦ prev ∪ {x | match x.toRaw with
        | .cork j m _ => 2 ≤ m ∧ ⟨(starAttach j).1⟩ ∈ prev
        | .base _ => False}
  let V (r : ℝ) : Set BaseSpace := ⋃ k : ℕ, stage r k
  have hdisj_stage : ∀ N : ℕ, ∀ k₁ k₂ : ℕ, k₁ + k₂ ≤ N →
      ∀ r s : ℝ, r ≠ s → Disjoint (stage r k₁) (stage s k₂) := by
    intro N
    induction N with
    | zero =>
      intro k₁ k₂ hle r s hrs
      have hk1 : k₁ = 0 := by omega
      have hk2 : k₂ = 0 := by omega
      subst hk1; subst hk2
      rw [Set.disjoint_left]
      rintro ⟨raw⟩ hxr hxs
      cases raw with
      | base _ => exact hxr
      | cork j m y => exact hrs (Sum.inr.inj (hxr.1.symm.trans hxs.1))
    | succ N ih =>
      intro k₁ k₂ hle r s hrs
      rw [Set.disjoint_left]
      rintro ⟨raw⟩ hxr hxs
      cases k₁ with
      | zero =>
        cases k₂ with
        | zero =>
          cases raw with
          | base _ => exact hxr
          | cork j m y => exact hrs (Sum.inr.inj (hxr.1.symm.trans hxs.1))
        | succ k₂' =>
          rcases hxs with hxs' | hxs2
          · exact Set.disjoint_left.mp (ih 0 k₂' (by omega) r s hrs) hxr hxs'
          · cases raw with
            | base _ => exact hxs2
            | cork j m y =>
              have hm0 : m = 0 := hxr.2.1
              have hm2 : 2 ≤ m := hxs2.1
              omega
      | succ k₁' =>
        rcases hxr with hxr' | hxr2
        · exact Set.disjoint_left.mp (ih k₁' k₂ (by omega) r s hrs) hxr' hxs
        · cases k₂ with
          | zero =>
            cases raw with
            | base _ => exact hxr2
            | cork j m y =>
              have hm0 : m = 0 := hxs.2.1
              have hm2 : 2 ≤ m := hxr2.1
              omega
          | succ k₂' =>
            rcases hxs with hxs' | hxs2
            · exact Set.disjoint_left.mp (ih (k₁' + 1) k₂' (by omega) r s hrs) (Or.inr hxr2) hxs'
            · cases raw with
              | base _ => exact hxr2
              | cork j m y =>
                exact Set.disjoint_left.mp (ih k₁' k₂' (by omega) r s hrs) hxr2.2 hxs2.2
  have hV_disj : Pairwise fun r s : ℝ ↦ Disjoint (V r) (V s) := by
    intro r s hrs
    rw [Set.disjoint_left]
    intro x hxr hxs
    obtain ⟨k₁, hk₁⟩ := mem_iUnion.mp hxr
    obtain ⟨k₂, hk₂⟩ := mem_iUnion.mp hxs
    exact Set.disjoint_left.mp (hdisj_stage (k₁ + k₂) k₁ k₂ le_rfl r s hrs) hk₁ hk₂
  have hV_noBase (r : ℝ) (t : unitInterval) : base starAttach t ∉ V r := by
    intro hmem
    obtain ⟨k, hk⟩ := mem_iUnion.mp hmem
    induction k with
    | zero => exact hk
    | succ k ih =>
      rcases hk with hk' | hk2
      · exact ih hk'
      · exact hk2
  have hV_open (r : ℝ) : IsOpen (V r) := by
    rw [HewittBaseCondensation.isOpen_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base starAttach ⁻¹' V r = ∅ := by
        ext t; simp only [mem_preimage, hV_noBase r t, mem_empty_iff_false]
      rw [hpre]; exact isOpen_empty
    · classical
      let S₁ : Set BernsteinNiemytzkiCorkscrew.Space :=
        if j = Sum.inr r then {t | match t with
          | .neg => False
          | .pos => False
          | .point m y => m = 0 ∧ y ∈ B₀} else ∅
      let S₂ : Set BernsteinNiemytzkiCorkscrew.Space :=
        if ⟨(starAttach j).1⟩ ∈ V r then {t | match t with
          | .neg => False
          | .pos => True
          | .point m _ => 2 ≤ m} else ∅
      have hpre : copy starAttach j ⁻¹' V r = S₁ ∪ S₂ := by
        ext t
        cases t with
        | neg =>
          simp only [mem_preimage, mem_union, S₁, S₂]
          change anchorPt ∈ V r ↔ _
          have hna : anchorPt ∉ V r := hV_noBase r 1
          simp only [hna, mem_ite_empty_right, mem_ofPred_eq, and_false, or_self]
        | pos =>
          simp only [mem_preimage, mem_union, S₁, S₂]
          change ⟨(starAttach j).1⟩ ∈ V r ↔ _
          by_cases h1 : ⟨(starAttach j).1⟩ ∈ V r <;> simp [h1]
        | point m y =>
          simp only [mem_preimage, mem_union, S₁, S₂]
          change (⟨.cork j m y⟩ : BaseSpace) ∈ V r ↔ _
          constructor
          · intro hmem
            obtain ⟨k, hk⟩ := mem_iUnion.mp hmem
            induction k with
            | zero =>
              rcases hk with ⟨hj, hm, hy⟩
              left; simp only [hj, ↓reduceIte, hm, mem_ofPred_eq, hy, and_self]
            | succ k ih =>
              rcases hk with hk' | ⟨hm2, hp1⟩
              · exact ih hk'
              · right
                have hp1' : ⟨(starAttach j).1⟩ ∈ V r := mem_iUnion.mpr ⟨k, hp1⟩
                simp only [hp1', ↓reduceIte, mem_ofPred_eq, hm2]
          · rintro (h1 | h2)
            · split_ifs at h1 with hj
              · exact mem_iUnion.mpr ⟨0, hj, h1.1, h1.2⟩
              · exact h1.elim
            · split_ifs at h2 with hp1
              · obtain ⟨k, hk⟩ := mem_iUnion.mp hp1
                exact mem_iUnion.mpr ⟨k + 1, Or.inr ⟨h2, hk⟩⟩
              · exact h2.elim
      rw [hpre]
      have h1 : IsOpen S₁ := by
        dsimp only [S₁]; split_ifs
        · exact isOpen_openBall_level gluing hB₀o hB₀_disjH hB₀_disjK
        · exact isOpen_empty
      have h2 : IsOpen S₂ := by
        dsimp only [S₂]; split_ifs
        · exact isOpen_posTail_doubleJones gluing
        · exact isOpen_empty
      exact h1.union h2
  let U (r : ℝ) : Set TopologyByExample.HewittStarIndiscreteTail := proj ⁻¹' V r
  have hU_mem (r : ℝ) : of ⟨.cork (Sum.inr r) 0 p₂⟩ ∈ U r := by
    refine mem_iUnion.mpr ⟨0, rfl, rfl, ?_⟩
    have hp2 : p₂.toPlane = (0, 2) :=
      Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ (0, 2).2 by norm_num)
    simp only [one_div, mem_ofPred_eq, hp2, dist_self, inv_pos, Nat.ofNat_pos, B₀]
  have hU_disj : Pairwise fun r s : ℝ ↦ Disjoint (U r) (U s) := fun r s hrs ↦
    (hV_disj hrs).preimage proj
  have hU_inj : Function.Injective U := fun r s heq ↦ by
    by_contra hrs
    exact Set.disjoint_left.mp (hU_disj hrs) (hU_mem r) (heq ▸ hU_mem r)
  have hSc : (range U).Countable := by
    apply hccc (range U)
    · rintro _ ⟨r, rfl⟩
      exact ⟨(hV_open r).preimage continuous_proj, ⟨_, hU_mem r⟩⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq]
      exact hU_disj fun h ↦ hne (h ▸ rfl)
  exact not_countable (α := ℝ) (countable_univ_iff.mp (by
    have hpre := hSc.preimage hU_inj
    rwa [preimage_range] at hpre))

private theorem isClosed_starTail_union (s : ℕ → unitInterval) (hs0 : ∀ n, s n ≠ 0)
    (hs1 : ∀ n, s n ≠ 1) (p₂ : Niemytzki) (hslot_p2 : ∀ k : ℤ, gluing.slot k p₂ = k) (N : ℕ) :
    let idx (n : ℕ) : unitInterval ⊕ ℝ :=
      starEnum.symm ⟨.base (s n), fun h ↦ hs0 n (RawPoint.base.inj h),
        fun h ↦ hs1 n (RawPoint.base.inj h)⟩
    let T : Set BernsteinNiemytzkiCorkscrew.Space :=
      insert .pos (range fun m : ℕ ↦ gluing.chart ((m : ℤ) + 1) p₂)
    IsClosed (⋃ j ∈ Finset.range (N + 1), copy starAttach (idx j) '' T) := by
  intro idx T
  have hTc : IsClosed T := by
    rw [← gluing.isQuotientMap.isClosed_preimage, DoubleJones.Raw.isClosed_iff]
    refine ⟨fun n ↦ ?_, fun _ ↦ ⟨0, fun n hn w hmem ↦ ?_⟩, fun h ↦ (h (Or.inl rfl)).elim⟩
    · by_cases hpos : 1 ≤ n
      · have hpre : DoubleJones.Raw.layer n ⁻¹' (gluing.quotient ⁻¹' T) = {p₂} := by
          ext w
          simp only [mem_preimage, mem_singleton_iff, T, mem_insert_iff, mem_range,
            DoubleJones.Data.quotient, DoubleJones.Data.chart, hslot_p2]
          constructor
          · rintro (h | ⟨m, hm⟩)
            · cases h
            · exact (DoubleJones.Space.point.inj hm).2.symm
          · rintro rfl
            right
            refine ⟨(n - 1).toNat, ?_⟩
            have heq : (((n - 1).toNat : ℤ) + 1) = n := by omega
            rw [heq, hslot_p2]
        rw [hpre]; exact isClosed_singleton
      · have hpre : DoubleJones.Raw.layer n ⁻¹' (gluing.quotient ⁻¹' T) = ∅ := by
          ext w
          simp only [mem_preimage, mem_empty_iff_false, iff_false, T, mem_insert_iff, mem_range,
            DoubleJones.Data.quotient, DoubleJones.Data.chart, hslot_p2]
          rintro (h | ⟨m, hm⟩)
          · cases h
          · have h1 := (DoubleJones.Space.point.inj hm).1
            have h2 := (DoubleJones.Space.point.inj hm).2
            subst h2; rw [hslot_p2 n] at h1; omega
        rw [hpre]; exact isClosed_empty
    · simp only [mem_preimage, T, mem_insert_iff, mem_range,
        DoubleJones.Data.quotient, DoubleJones.Data.chart, hslot_p2] at hmem
      rcases hmem with h | ⟨m, hm⟩
      · cases h
      · have h1 := (DoubleJones.Space.point.inj hm).1
        have h2 := (DoubleJones.Space.point.inj hm).2
        subst h2; rw [hslot_p2 n] at h1; omega
  let F : Set BaseSpace := ⋃ j ∈ Finset.range (N + 1), copy starAttach (idx j) '' T
  have hpos_idx (j : ℕ) : copy starAttach (idx j) .pos = base starAttach (s j) :=
    HewittBaseCondensation.Condensed.ext
      (by change (starEnum (idx j)).val = .base (s j); simp [idx])
  rw [HewittBaseCondensation.isClosed_iff]
  refine ⟨?_, fun i ↦ ?_⟩
  · have hsub : base starAttach ⁻¹' F ⊆ s '' (Finset.range (N + 1) : Set ℕ) := by
      intro t ht
      obtain ⟨j, hj, u, huT, hu⟩ := mem_iUnion₂.mp ht
      rcases huT with rfl | ⟨m, rfl⟩
      · exact ⟨j, hj, HewittBaseCondensation.base_injective ((hpos_idx j).symm.trans hu)⟩
      · have := congrArg HewittBaseCondensation.Condensed.toRaw hu; cases this
    exact (((Finset.finite_toSet _).image s).subset hsub).isClosed
  · by_cases hi : ∃ j ∈ Finset.range (N + 1), idx j = i
    · obtain ⟨j, hj, rfl⟩ := hi
      have hEq : copy starAttach (idx j) ⁻¹' F = T := by
        ext u
        constructor
        · intro hu
          obtain ⟨j', -, v, hvT, hv⟩ := mem_iUnion₂.mp hu
          cases u with
          | neg =>
            rcases hvT with rfl | ⟨m, rfl⟩
            · exact (hs1 j' (HewittBaseCondensation.base_injective
                ((hpos_idx j').symm.trans hv))).elim
            · have := congrArg HewittBaseCondensation.Condensed.toRaw hv; cases this
          | pos => exact Or.inl rfl
          | point l w =>
            rcases hvT with rfl | ⟨m, rfl⟩
            · have := congrArg HewittBaseCondensation.Condensed.toRaw ((hpos_idx j').symm.trans hv)
              cases this
            · have hlw := RawPoint.cork.inj (congrArg HewittBaseCondensation.Condensed.toRaw hv)
              right; refine ⟨m, ?_⟩
              simp only [DoubleJones.Data.chart, hslot_p2]
              rw [← hslot_p2 ((m : ℤ) + 1), hlw.2.1, hlw.2.2]
        · intro hu; exact mem_biUnion hj ⟨u, hu, rfl⟩
      rw [hEq]; exact hTc
    · have hsub : copy starAttach i ⁻¹' F ⊆ {.pos} := by
        intro u hu
        obtain ⟨j', hj', v, hvT, hv⟩ := mem_iUnion₂.mp hu
        cases u with
        | neg =>
          rcases hvT with rfl | ⟨m, rfl⟩
          · exact (hs1 j' (HewittBaseCondensation.base_injective
              ((hpos_idx j').symm.trans hv))).elim
          · have := congrArg HewittBaseCondensation.Condensed.toRaw hv; cases this
        | pos => rfl
        | point l w =>
          rcases hvT with rfl | ⟨m, rfl⟩
          · have := congrArg HewittBaseCondensation.Condensed.toRaw ((hpos_idx j').symm.trans hv)
            cases this
          · exact (hi ⟨j', hj', (RawPoint.cork.inj
              (congrArg HewittBaseCondensation.Condensed.toRaw hv)).1⟩).elim
      exact ((finite_singleton _).subset hsub).isClosed

theorem not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace TopologyByExample.HewittStarIndiscreteTail := by
  intro hfu
  let s (n : ℕ) : unitInterval :=
    ⟨1 - 1 / ((n : ℝ) + 2), by
      have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
        one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith, by
      have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith⟩
  have hs0 (n : ℕ) : s n ≠ 0 := fun h ↦ by
    have hval : (s n).val = (0 : unitInterval).val := congrArg Subtype.val h
    have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
      one_div_le_one_div_of_le (by norm_num) (by linarith)
    change 1 - 1 / ((n : ℝ) + 2) = 0 at hval
    linarith
  have hs1 (n : ℕ) : s n ≠ 1 := fun h ↦ by
    have hval : (s n).val = (1 : unitInterval).val := congrArg Subtype.val h
    have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    change 1 - 1 / ((n : ℝ) + 2) = 1 at hval
    linarith
  have hs_inj : Function.Injective s := fun a b h ↦ by
    have hval : (s a).val = (s b).val := congrArg Subtype.val h
    change 1 - 1 / ((a : ℝ) + 2) = 1 - 1 / ((b : ℝ) + 2) at hval
    have hinv : (1 : ℝ) / ((a : ℝ) + 2) = 1 / ((b : ℝ) + 2) := by linarith
    have heq : (a : ℝ) + 2 = (b : ℝ) + 2 := by
      rw [one_div, one_div, inv_inj] at hinv; exact hinv
    have hcast : (a : ℝ) = (b : ℝ) := by linarith
    exact Nat.cast_injective hcast
  let idx (n : ℕ) : unitInterval ⊕ ℝ :=
    starEnum.symm ⟨.base (s n), fun h ↦ hs0 n (RawPoint.base.inj h),
      fun h ↦ hs1 n (RawPoint.base.inj h)⟩
  have hidx_inj : Function.Injective idx := fun a b h ↦ by
    have h1 := congrArg Subtype.val (starEnum.symm.injective h)
    exact hs_inj (RawPoint.base.inj h1)
  let p₂ : Niemytzki := Niemytzki.ofPlane (0, 2)
  have hslot_p2 (k : ℤ) : gluing.slot k p₂ = k := by
    have hnotH : p₂ ∉ gluing.H := fun hH ↦ by
      have h2 := niemytzki_snd_eq_zero_of_mem_H hH
      have : p₂.toPlane = (0, 2) := Niemytzki.toPlane_ofPlane (by norm_num)
      rw [this] at h2; norm_num at h2
    have hnotK : p₂ ∉ gluing.K := fun hK ↦ by
      have h2 := niemytzki_snd_eq_zero_of_mem_K hK
      have : p₂.toPlane = (0, 2) := Niemytzki.toPlane_ofPlane (by norm_num)
      rw [this] at h2; norm_num at h2
    simp only [DoubleJones.Data.slot, hnotH, hnotK, ↓reduceIte]
  let y (n m : ℕ) : TopologyByExample.HewittStarIndiscreteTail :=
    of ⟨.cork (idx n) ((m : ℤ) + 1) p₂⟩
  let A : Set TopologyByExample.HewittStarIndiscreteTail := {z | ∃ n m : ℕ, z = y n m}
  have hanchor_mem : of anchorPt ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo haU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
    have hI : IsOpen (base starAttach ⁻¹' V) := hVo.preimage continuous_base
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hI 1 haU
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
    have hsnV : base starAttach (s n) ∈ V := by
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      simp only [s, Set.Icc.coe_one, sub_sub_cancel_left, abs_neg, abs_of_pos hpos]
      rw [div_lt_iff₀ (by positivity)]
      have : 1 / ε < (n : ℝ) + 2 := lt_of_lt_of_le hn (by linarith)
      have := (div_lt_iff₀ hε).mp this
      linarith
    have hraw : IsOpen (gluing.quotient ⁻¹' (copy starAttach (idx n) ⁻¹' V)) :=
      isOpen_coinduced.mp (hVo.preimage (continuous_copy (idx n)))
    have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹' (copy starAttach (idx n) ⁻¹' V) := by
      change copy starAttach (idx n) .pos ∈ V
      have heq : copy starAttach (idx n) .pos = base starAttach (s n) :=
        HewittBaseCondensation.Condensed.ext
          (by change (starEnum (idx n)).val = .base (s n); simp [idx])
      exact heq.symm ▸ hsnV
    obtain ⟨M, hM⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.2 hpos
    let m : ℕ := M.toNat
    have hmM : M ≤ (m : ℤ) + 1 := (Int.self_le_toNat M).trans (by omega)
    have hmem := hM ((m : ℤ) + 1) hmM p₂
    change copy starAttach (idx n) (gluing.chart ((m : ℤ) + 1) p₂) ∈ V at hmem
    have heq : copy starAttach (idx n) (gluing.chart ((m : ℤ) + 1) p₂) =
        ⟨.cork (idx n) ((m : ℤ) + 1) p₂⟩ := by
      simp only [copy, DoubleJones.Data.chart, hslot_p2]
    refine ⟨y n m, ?_, n, m, rfl⟩
    change proj (y n m) ∈ V
    dsimp only [proj, y]
    rwa [← heq]
  obtain ⟨u, huA, hutend⟩ := hfu.closure_subset_seqClosure A hanchor_mem
  choose fn fm hfu_eq using huA
  by_cases hbdd : ∃ N : ℕ, ∀ k : ℕ, fn k ≤ N
  · obtain ⟨N, hN⟩ := hbdd
    let T : Set BernsteinNiemytzkiCorkscrew.Space :=
      insert .pos (range fun m : ℕ ↦ gluing.chart ((m : ℤ) + 1) p₂)
    let F : Set BaseSpace := ⋃ j ∈ Finset.range (N + 1), copy starAttach (idx j) '' T
    have hFc : IsClosed F := isClosed_starTail_union s hs0 hs1 p₂ hslot_p2 N
    have huF : ∀ k, u k ∈ proj ⁻¹' F := fun k ↦ by
      rw [hfu_eq k]
      refine mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_of_le (hN k))) ?_
      exact ⟨gluing.chart ((fm k : ℤ) + 1) p₂, Or.inr (mem_range_self _), by
        simp only [copy, DoubleJones.Data.chart, hslot_p2, proj, y]⟩
    have haF : anchorPt ∈ F :=
      (hFc.preimage continuous_proj).mem_of_tendsto hutend (Eventually.of_forall huF)
    obtain ⟨j, -, t, htT, ht⟩ := mem_iUnion₂.mp haF
    rcases htT with rfl | ⟨m, rfl⟩
    · have : copy starAttach (idx j) .pos = base starAttach (s j) :=
        HewittBaseCondensation.Condensed.ext
          (by change (starEnum (idx j)).val = .base (s j); simp [idx])
      exact hs1 j (HewittBaseCondensation.base_injective (this.symm.trans ht))
    · have := congrArg HewittBaseCondensation.Condensed.toRaw ht
      cases this
  · push Not at hbdd
    have hnext (k : ℕ) : ∃ k' : ℕ, k < k' ∧ fn k < fn k' := by
      let M := (Finset.range (k + 1)).sup fn
      obtain ⟨k', hk'⟩ := hbdd M
      refine ⟨k', ?_, lt_of_le_of_lt
        (Finset.le_sup (f := fn) (Finset.mem_range.mpr (Nat.lt_succ_self k))) hk'⟩
      by_contra! hle
      exact hk'.not_ge (Finset.le_sup (f := fn) (Finset.mem_range.mpr (Nat.lt_succ_of_le hle)))
    let φ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hnext prev).choose
    have hφ_strict : StrictMono φ :=
      strictMono_nat_of_lt_succ fun k ↦ (hnext (φ k)).choose_spec.1
    have hfn_strict : StrictMono (fn ∘ φ) :=
      strictMono_nat_of_lt_succ fun k ↦ (hnext (φ k)).choose_spec.2
    let S_base : Set BaseSpace := range (fun k : ℕ ↦ proj (u (φ k)))
    have hS_cl : IsClosed S_base := by
      rw [HewittBaseCondensation.isClosed_iff]
      refine ⟨?_, fun j ↦ ?_⟩
      · have hpre : base starAttach ⁻¹' S_base = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false, S_base, mem_range]
          rintro ⟨k, hk⟩
          rw [hfu_eq (φ k)] at hk
          have := congrArg HewittBaseCondensation.Condensed.toRaw hk
          cases this
        rw [hpre]; exact isClosed_empty
      · -- At most ONE `k` has `idx (fn (φ k)) = j`, so `copy starAttach j ⁻¹' S_base` is finite!
        have hfin : (copy starAttach j ⁻¹' S_base).Finite := by
          have hsub : copy starAttach j ⁻¹' S_base ⊆
              ({.neg, .pos} : Set BernsteinNiemytzkiCorkscrew.Space) ∪
              {t | ∃ k : ℕ, idx (fn (φ k)) = j ∧
                t = .point ((fm (φ k) : ℤ) + 1) p₂} := by
            rintro t ⟨k, hk⟩
            dsimp only at hk
            rw [hfu_eq (φ k)] at hk
            cases t with
            | neg => exact Or.inl (Or.inl rfl)
            | pos => exact Or.inl (Or.inr rfl)
            | point l w =>
              right
              have hraw := congrArg HewittBaseCondensation.Condensed.toRaw hk
              cases hraw
              exact ⟨k, rfl, rfl⟩
          refine (((finite_singleton _).insert _).union ?_).subset hsub
          refine Set.Subsingleton.finite ?_
          rintro _ ⟨k₁, h1, rfl⟩ _ ⟨k₂, h2, rfl⟩
          have heq : k₁ = k₂ := hfn_strict.injective (hidx_inj (h1.trans h2.symm))
          subst heq
          rfl
        exact hfin.isClosed
    have ha_mem : anchorPt ∈ S_base :=
      (hS_cl.preimage continuous_proj).mem_of_tendsto (hutend.comp hφ_strict.tendsto_atTop)
        (Eventually.of_forall fun k ↦ mem_range_self k)
    obtain ⟨k, hk⟩ := ha_mem
    dsimp only at hk
    rw [hfu_eq (φ k)] at hk
    have := congrArg HewittBaseCondensation.Condensed.toRaw hk
    cases this

end HewittStarIndiscreteTail

end TopologyByExample.MediumCluster7MainClosures

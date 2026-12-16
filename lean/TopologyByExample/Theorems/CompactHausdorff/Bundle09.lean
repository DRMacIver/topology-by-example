/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Sort
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle10
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Theorems.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.CompactHausdorff.Bundle06
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Theorems.CompactHausdorff.Bundle09`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
section _Consolidated_001

/-!
# Batch 7 literature theorems for compact Hausdorff spaces

This file formalizes four established theorems about compact Hausdorff spaces from set-theoretic
topology:

1. **Jones's lemma for scattered spaces and `2^{ℵ₀} < 2^{ℵ₁}` strengthenings**:
   * `scattered_not_hereditarilySeparable_exists_discrete_omegaOne` (ZFC): every scattered space
     that is not hereditarily separable contains a discrete subspace of cardinality `ℵ₁`.
   * `separable_scattered_completelyNormal_hereditarilySeparable_of_not_two_pow_aleph_one_eq_c`
     and `ch_separable_scattered_completelyNormal_hereditarilySeparable`: under `2^{ℵ₁} ≠ 𝔠`
     (in particular under `CH`), every separable scattered completely normal space is hereditarily
     separable.
   * `compact_t2_separable_completelyNormal_countablyTight_of_not_two_pow_aleph_one_eq_continuum`:
     under `2^{ℵ₁} ≠ 𝔠`, every separable completely normal compact Hausdorff space is countably
     tight.
2. **Šapirovskiĭ (1972) / Juhász (1971)**:
   * `maAlephOne_compact_t2_ccc_countablyTight_separable`: under `MA(ℵ₁)`, every compact Hausdorff
     space with the countable chain condition and countable tightness is separable.
3. **Szentmiklóssy (1980, Theorem 2.2)**:
   * `maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal`: under `MA(ℵ₁)`, every
     hereditarily separable compact Hausdorff space is perfectly normal (no compact S-spaces).
4. **Sharp tower-number cardinality bound for non-sequentially-compact compacta**:
   * `two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact` (ZFC): every compact Hausdorff space
     that is not sequentially compact has cardinality at least `2 ^ 𝔱`.
   * Corollaries under `𝔱 = 𝔠`, `𝔭 = 𝔠`, `MA(σ-centred)`, and `2^{ℵ₁} ≠ 𝔠`: every compact
     Hausdorff space of cardinality at most `𝔠` is sequentially compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

/-! ## Part 1: Jones's lemma for scattered spaces and `2^{ℵ₁} ≠ 𝔠` bounds -/

/-- Every nonempty subset of a scattered space has a relatively isolated point. -/
private theorem exists_isolated_in_of_scattered {X : Type u} [TopologicalSpace X]
    [ScatteredSpace X] {T : Set X} (hT : T.Nonempty) :
    ∃ x ∈ T, ∃ U : Set X, IsOpen U ∧ U ∩ T = {x} := by
  have hnot : ¬Preperfect T := fun hp ↦
    hT.ne_empty (ScatteredSpace.eq_empty_of_preperfect T hp)
  have hex : ∃ x ∈ T, ¬AccPt x (𝓟 T) := by
    by_contra hall
    push Not at hall
    exact hnot hall
  obtain ⟨x, hxT, hnotacc⟩ := hex
  rw [AccPt, nhdsWithin, inf_assoc, inf_principal] at hnotacc
  change ¬ClusterPt x (𝓟 ({x}ᶜ ∩ T)) at hnotacc
  rw [clusterPt_principal_iff] at hnotacc
  push Not at hnotacc
  obtain ⟨W, hWnhds, hWemp⟩ := hnotacc
  obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.1 hWnhds
  refine ⟨x, hxT, U, hUo, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hyU, hyT⟩
    by_contra hyx
    have hmem : y ∈ W ∩ ({x}ᶜ ∩ T) := ⟨hUW hyU, hyx, hyT⟩
    exact (not_nonempty_iff_eq_empty.2 hWemp) ⟨y, hmem⟩
  · rintro rfl
    exact ⟨hxU, hxT⟩

/-- Every scattered space that is not hereditarily separable contains a discrete subspace of
cardinality `ℵ₁` (ZFC). -/
theorem scattered_not_hereditarilySeparable_exists_discrete_omegaOne {X : Type u}
    [TopologicalSpace X] [ScatteredSpace X] (hnhs : ¬HereditarilySeparableSpace X) :
    ∃ s : Set X, DiscreteTopology s ∧ #s = Cardinal.lift.{u, 0} (aleph 1) := by
  classical
  have hns : ∃ S : Set X, ¬SeparableSpace S := by
    by_contra hall
    push Not at hall
    exact hnhs ⟨hall⟩
  obtain ⟨S, hSns⟩ := hns
  have hSnonempty_diff : ∀ C ⊆ S, C.Countable → (S \ closure C).Nonempty := by
    intro C hCS hCcnt
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    apply hSns
    refine ⟨⟨Subtype.val ⁻¹' C, hCcnt.preimage Subtype.val_injective, ?_⟩⟩
    rw [dense_iff_closure_eq]
    ext ⟨y, hyS⟩
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff]
    intro V hVo hyV
    obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.1 hVo
    obtain ⟨z, hzO, hzC⟩ := mem_closure_iff.1 (hemp hyS) O hOo hyV
    exact ⟨⟨z, hCS hzC⟩, hzO, hzC⟩
  let recStep (α : OmegaOne) (f : ∀ β < α, X × Set X) : X × Set X :=
    let C : Set X := range fun β : Iio α ↦ (f β.val β.property).1
    let T : Set X := S \ closure C
    if hT : T.Nonempty then
      let h1 := exists_isolated_in_of_scattered hT
      let x := Classical.choose h1
      let h2 := Classical.choose_spec h1
      let U := Classical.choose h2.2
      (x, U)
    else (Classical.choose (hSnonempty_diff ∅ (empty_subset S) countable_empty), Set.univ)
  let seq : OmegaOne → X × Set X := wellFounded_lt.fix recStep
  have hseq_eq : ∀ α : OmegaOne, seq α = recStep α (fun β _ ↦ seq β) :=
    fun α ↦ wellFounded_lt.fix_eq recStep α
  let x : OmegaOne → X := fun α ↦ (seq α).1
  let U : OmegaOne → Set X := fun α ↦ (seq α).2
  have hinv : ∀ α : OmegaOne,
      x α ∈ S \ closure (x '' Iio α) ∧ IsOpen (U α) ∧
      U α ∩ (S \ closure (x '' Iio α)) = {x α} := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hCeq : (range fun β : Iio α ↦ (seq β.val).1) = x '' Iio α := by
        ext z; simp [x]
      have hCsub : x '' Iio α ⊆ S := by
        rintro _ ⟨β, hβα, rfl⟩
        exact (ih β (mem_Iio.1 hβα)).1.1
      have hTne : (S \ closure (range fun β : Iio α ↦ (seq β.val).1)).Nonempty := by
        rw [hCeq]
        exact hSnonempty_diff (x '' Iio α) hCsub ((OmegaOne.countable_Iio α).image x)
      have hspec := Classical.choose_spec (exists_isolated_in_of_scattered hTne)
      have hU_spec := Classical.choose_spec hspec.2
      have hxeq : x α = Classical.choose (exists_isolated_in_of_scattered hTne) := by
        change (seq α).1 = _
        rw [hseq_eq α]
        simp only [recStep, hTne, ↓reduceDIte]
      have hUeq : U α = Classical.choose hspec.2 := by
        change (seq α).2 = _
        rw [hseq_eq α]
        simp only [recStep, hTne, ↓reduceDIte]
      rw [hxeq, hUeq, ← hCeq]
      exact ⟨hspec.1, hU_spec.1, hU_spec.2⟩
  have hx_inj : Injective x := by
    intro α β hEq
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact False.elim ((hinv β).1.2 (subset_closure ⟨α, mem_Iio.2 hlt, hEq⟩))
    · rfl
    · exact False.elim ((hinv α).1.2 (subset_closure ⟨β, mem_Iio.2 hgt, hEq.symm⟩))
  have hdisc : DiscreteTopology (range x) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨U α ∩ (closure (x '' Iio α))ᶜ, (hinv α).2.1.inter isClosed_closure.isOpen_compl, ?_⟩
    ext ⟨y, β, rfl⟩
    simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hUβ, hnotcl⟩
      have hmem : x β ∈ U α ∩ (S \ closure (x '' Iio α)) := ⟨hUβ, (hinv β).1.1, hnotcl⟩
      rw [(hinv α).2.2, mem_singleton_iff] at hmem
      exact Subtype.ext hmem
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      subst hβα
      have hmem : x β ∈ U β ∩ (S \ closure (x '' Iio β)) := by
        rw [(hinv β).2.2]; exact mem_singleton _
      exact ⟨hmem.1, hmem.2.2⟩
  refine ⟨range x, hdisc, ?_⟩
  have h1 := (Equiv.ofInjective x hx_inj).symm.lift_cardinal_eq
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  simpa only [Cardinal.lift_id', hΩ] using h1

/-- Under `2^{ℵ₁} ≠ 𝔠`, every separable scattered completely normal space is hereditarily
separable (Jones's lemma for scattered spaces). -/
theorem separable_scattered_completelyNormal_hereditarilySeparable_of_not_two_pow_aleph_one_eq_c
    {X : Type u} [TopologicalSpace X] [SeparableSpace X] [ScatteredSpace X]
    [CompletelyNormalSpace X] (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    HereditarilySeparableSpace X := by
  by_contra hnhs
  obtain ⟨s, hdisc, hmk⟩ := scattered_not_hereditarilySeparable_exists_discrete_omegaOne hnhs
  have hbound : (2 : Cardinal.{u}) ^ #s ≤ (𝔠 : Cardinal.{u}) :=
    two_pow_mk_le_continuum_of_completelyNormalSpace
  rw [hmk] at hbound
  have hle : (2 : Cardinal.{0}) ^ aleph 1 ≤ 𝔠 := Cardinal.lift_le.1 (by
    simpa only [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] using hbound)
  have hge : (𝔠 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ aleph 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero Cardinal.aleph0_lt_aleph_one.le
  exact h (le_antisymm hle hge)

/-- Under `CH`, every separable scattered completely normal space is hereditarily separable. -/
theorem ch_separable_scattered_completelyNormal_hereditarilySeparable
    {X : Type u} [TopologicalSpace X] [SeparableSpace X] [ScatteredSpace X]
    [CompletelyNormalSpace X] (hCH : Cardinal.continuum.{0} = aleph 1) :
    HereditarilySeparableSpace X :=
  separable_scattered_completelyNormal_hereditarilySeparable_of_not_two_pow_aleph_one_eq_c
    (fun h ↦ (Cardinal.cantor (aleph 1)).ne' (hCH ▸ h))

/-- Under `2^{ℵ₁} ≠ 𝔠`, every separable completely normal compact Hausdorff space has countable
tightness (Arhangel'skiĭ's free-sequence theorem + Jones's lemma). -/
theorem compact_t2_separable_completelyNormal_countablyTight_of_not_two_pow_aleph_one_eq_continuum
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X] (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    CountablyTightSpace X := by
  by_contra hnt
  have hle :=
    compact_t2_separable_completelyNormal_not_countablyTight_two_pow_aleph_one_le_continuum hnt
  have hge : (𝔠 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ aleph 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero Cardinal.aleph0_lt_aleph_one.le
  exact h (le_antisymm hle hge)

/-- Every countable subset of `OmegaOne` has a strict upper bound. -/
private theorem omegaOne_exists_gt_of_countable {s : Set OmegaOne} (hs : s.Countable) :
    ∃ γ : OmegaOne, ∀ a ∈ s, a < γ := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  exact ⟨Order.succ b, fun a ha ↦ lt_of_le_of_lt (hb ha) (Order.lt_succ b)⟩

/-! ## Part 2: Šapirovskiĭ (1972) / Juhász (1971) — `MA(ℵ₁) ⊢ Cmp ∧ T₂ ∧ ccc ∧ t ≤ ω ⇒ Sep` -/

section SapirovskiiMA

/-- Helper: in a compact `T₂` ccc space `X`, given a nonempty open set `O` with no nonempty
separable open subset, for any countable set `C` there exists a sequence `U : ℕ → Set X` of
nonempty open sets with `closure (U n) ⊆ O \ closure C` whose union is dense in `O`. -/
private theorem exists_dense_open_seq_avoiding_countable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {O : Set X} (hOo : IsOpen O)
    (hOne : O.Nonempty) (hOnosep : ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V)
    {C : Set X} (hCcnt : C.Countable) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧ closure (U n) ⊆ O \ closure C) ∧
      ∀ W ⊆ O, IsOpen W → W.Nonempty → ∃ n, (W ∩ U n).Nonempty := by
  classical
  have hOnondense : ∀ V ⊆ O, IsOpen V → V.Nonempty → (V \ closure C).Nonempty := by
    intro V hVO hVo hVne
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    apply hOnosep V hVO hVo hVne
    refine ⟨⟨Subtype.val ⁻¹' C, hCcnt.preimage Subtype.val_injective, ?_⟩⟩
    rw [dense_iff_closure_eq]
    ext ⟨y, hyV⟩
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff]
    intro W hWo hyW
    obtain ⟨G, hGo, rfl⟩ := isOpen_induced_iff.1 hWo
    obtain ⟨z, ⟨hzG, hzV⟩, hzC⟩ :=
      mem_closure_iff.1 (hemp hyV) (G ∩ V) (hGo.inter hVo) ⟨hyW, hyV⟩
    exact ⟨⟨z, hzV⟩, hzG, hzC⟩
  let ℱ : Set (Set (Set X)) :=
    {ℳ | (∀ U ∈ ℳ, IsOpen U ∧ U.Nonempty ∧ closure U ⊆ O \ closure C) ∧ ℳ.PairwiseDisjoint id}
  obtain ⟨ℳ, hℳmax⟩ : ∃ ℳ, Maximal (· ∈ ℱ) ℳ := by
    apply zorn_subset ℱ
    intro c hcS hch
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro U ⟨s, hs, hUs⟩; exact (hcS hs).1 U hUs
    · rintro U ⟨s, hs, hUs⟩ V ⟨t, ht, hVt⟩ hne
      rcases hch.total hs ht with h | h
      · exact (hcS ht).2 (h hUs) hVt hne
      · exact (hcS hs).2 hUs (h hVt) hne
  have hℳprop := hℳmax.1
  have hℳdense : ∀ W ⊆ O, IsOpen W → W.Nonempty → ∃ U ∈ ℳ, (W ∩ U).Nonempty := by
    intro W hWO hWo hWne
    obtain ⟨y, hyW, hynotC⟩ := hOnondense W hWO hWo hWne
    have hnhd : W ∩ (closure C)ᶜ ∈ 𝓝 y :=
      (hWo.inter isClosed_closure.isOpen_compl).mem_nhds ⟨hyW, hynotC⟩
    obtain ⟨K, hKnhd, hKc, hKsub⟩ := exists_mem_nhds_isClosed_subset hnhd
    obtain ⟨V, hVK, hVo, hyV⟩ := mem_nhds_iff.1 hKnhd
    have hVcl : closure V ⊆ O \ closure C :=
      ((closure_minimal hVK hKc).trans hKsub).trans (inter_subset_inter_left _ hWO)
    by_contra hno
    push Not at hno
    have hVdisj : ∀ U ∈ ℳ, Disjoint V U := fun U hU ↦
      disjoint_left.2 fun z hzV hzU ↦ by
        have hmem : z ∈ W ∩ U := ⟨(hKsub (hVK hzV)).1, hzU⟩
        rw [hno U hU] at hmem
        exact hmem
    have hVnot : V ∉ ℳ := fun hV ↦
      (disjoint_left.1 (hVdisj V hV) hyV hyV).elim
    have hins : insert V ℳ ∈ ℱ := by
      refine ⟨?_, ?_⟩
      · rintro U (rfl | hU)
        · exact ⟨hVo, ⟨y, hyV⟩, hVcl⟩
        · exact hℳprop.1 U hU
      · intro U hU U' hU' hne
        rcases hU with rfl | hU <;> rcases hU' with rfl | hU'
        · exact (hne rfl).elim
        · exact hVdisj U' hU'
        · exact (hVdisj U hU).symm
        · exact hℳprop.2 hU hU' hne
    exact hVnot (hℳmax.2 hins (subset_insert V ℳ) (mem_insert V ℳ))
  have hℳne : ℳ.Nonempty := by
    obtain ⟨U, hU, _⟩ := hℳdense O subset_rfl hOo hOne
    exact ⟨U, hU⟩
  have hℳcnt : ℳ.Countable :=
    hccc ℳ (fun U hU ↦ ⟨(hℳprop.1 U hU).1, (hℳprop.1 U hU).2.1⟩) hℳprop.2
  have : Countable ℳ := hℳcnt.to_subtype
  have : Nonempty ℳ := hℳne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat ℳ
  refine ⟨fun n ↦ (e n).val, fun n ↦ hℳprop.1 (e n).val (e n).property, fun W hWO hWo hWne ↦ ?_⟩
  obtain ⟨U, hUℳ, hWU⟩ := hℳdense W hWO hWo hWne
  obtain ⟨n, hn⟩ := he ⟨U, hUℳ⟩
  refine ⟨n, ?_⟩
  dsimp only
  rwa [congrArg Subtype.val hn]

/-- Forcing poset for Šapirovskiĭ's theorem (`Type 0`): finite sets of pairs `(α, n)` whose indexed
open sets have nonempty intersection inside `O`. -/
private structure SapCond {X : Type u} (O : Set X) (U : OmegaOne → ℕ → Set X) where
  S : Finset (OmegaOne × ℕ)
  hne : (O ∩ ⋂ i ∈ S, U i.1 i.2).Nonempty

private instance instPreorderSapCond {X : Type u} (O : Set X) (U : OmegaOne → ℕ → Set X) :
    Preorder (SapCond O U) where
  le p q := p.S ⊆ q.S
  le_refl _ := subset_rfl
  le_trans _ _ _ h1 h2 := h1.trans h2

private lemma sapCond_ccc {X : Type u} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {O : Set X} (hOo : IsOpen O) {U : OmegaOne → ℕ → Set X} (hUo : ∀ α n, IsOpen (U α n)) :
    SetTheory.CCC (SapCond O U) := by
  classical
  intro A hA
  let W : SapCond O U → Set X := fun p ↦ O ∩ ⋂ i ∈ p.S, U i.1 i.2
  have hWo : ∀ p, IsOpen (W p) := fun p ↦
    hOo.inter (isOpen_biInter_finset fun i _ ↦ hUo i.1 i.2)
  have hdisj : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (W p) (W q) := by
    intro p hp q hq hpq
    rw [disjoint_left]
    intro z hzp hzq
    have hne : (O ∩ ⋂ i ∈ p.S ∪ q.S, U i.1 i.2).Nonempty := by
      refine ⟨z, hzp.1, mem_iInter₂.2 fun i hi ↦ ?_⟩
      rcases Finset.mem_union.1 hi with hip | hiq
      · exact mem_iInter₂.1 hzp.2 i hip
      · exact mem_iInter₂.1 hzq.2 i hiq
    exact hA p hp q hq hpq ⟨⟨p.S ∪ q.S, hne⟩, Finset.subset_union_left, Finset.subset_union_right⟩
  have hWA_cnt : (W '' A).Countable := by
    refine hccc (W '' A) ?_ ?_
    · rintro _ ⟨p, _, rfl⟩; exact ⟨hWo p, p.hne⟩
    · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne
      exact hdisj p hp q hq (fun h ↦ hne (congrArg W h))
  have hWinj : InjOn W A := by
    intro p hp q hq hEq
    by_contra hne
    obtain ⟨z, hz⟩ := p.hne
    exact disjoint_left.1 (hdisj p hp q hq hne) hz (hEq ▸ hz)
  exact countable_of_injective_of_countable_image hWinj hWA_cnt

end SapirovskiiMA

/-- **Šapirovskiĭ (1972) / Juhász (1971)**: under `MA(ℵ₁)`, every compact Hausdorff space with the
countable chain condition and countable tightness is separable. -/
theorem maAlephOne_compact_t2_ccc_countablyTight_separable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) : SeparableSpace X := by
  classical
  by_contra hns
  -- Step 1: Extract a nonempty open `O ⊆ X` with no nonempty separable open subset.
  let ℱsep : Set (Set (Set X)) :=
    {ℳ | (∀ V ∈ ℳ, IsOpen V ∧ V.Nonempty ∧ SeparableSpace V) ∧ ℳ.PairwiseDisjoint id}
  obtain ⟨ℳsep, hℳmax⟩ : ∃ ℳ, Maximal (· ∈ ℱsep) ℳ := by
    apply zorn_subset ℱsep
    intro c hcS hch
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro V ⟨s, hs, hVs⟩; exact (hcS hs).1 V hVs
    · rintro V ⟨s, hs, hVs⟩ W ⟨t, ht, hWt⟩ hne
      rcases hch.total hs ht with h | h
      · exact (hcS ht).2 (h hVs) hWt hne
      · exact (hcS hs).2 hVs (h hWt) hne
  have hℳcnt : ℳsep.Countable :=
    hccc ℳsep (fun V hV ↦ ⟨(hℳmax.1.1 V hV).1, (hℳmax.1.1 V hV).2.1⟩) hℳmax.1.2
  have hWsep : ∃ D : Set X, D.Countable ∧ ⋃₀ ℳsep ⊆ closure D := by
    have hex : ∀ V : ℳsep, ∃ D : Set X, D.Countable ∧ V.val ⊆ closure D := fun V ↦ by
      have : SeparableSpace V.val := (hℳmax.1.1 V.val V.property).2.2
      obtain ⟨D, hDc, hDd⟩ := exists_countable_dense V.val
      refine ⟨Subtype.val '' D, hDc.image _, fun y hyV ↦ mem_closure_iff.2 fun G hGo hyG ↦ ?_⟩
      obtain ⟨⟨z, hzV⟩, hzG, hzD⟩ :=
        hDd.inter_open_nonempty (Subtype.val ⁻¹' G) (hGo.preimage continuous_subtypeVal)
          ⟨⟨y, hyV⟩, hyG⟩
      exact ⟨z, hzG, ⟨⟨z, hzV⟩, hzD, rfl⟩⟩
    choose D hDc hDsub using hex
    have : Countable ℳsep := hℳcnt.to_subtype
    refine ⟨⋃ V : ℳsep, D V, countable_iUnion hDc, fun y ⟨V, hV, hyV⟩ ↦ ?_⟩
    exact closure_mono (subset_iUnion D ⟨V, hV⟩) (hDsub ⟨V, hV⟩ hyV)
  obtain ⟨Dsep, hDsep_cnt, hDsep_cov⟩ := hWsep
  let O : Set X := (closure Dsep)ᶜ
  have hOo : IsOpen O := isClosed_closure.isOpen_compl
  have hOne : O.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    exact hns ⟨⟨Dsep, hDsep_cnt, dense_iff_closure_eq.2 hemp⟩⟩
  have hOnosep : ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V := by
    intro V hVO hVo hVne hVsep
    have hVdisj : ∀ U ∈ ℳsep, Disjoint V U := fun U hU ↦
      disjoint_left.2 fun z hzV hzU ↦
        hVO hzV (hDsep_cov (mem_sUnion.2 ⟨U, hU, hzU⟩))
    have hVnot : V ∉ ℳsep := fun hV ↦ by
      obtain ⟨z, hz⟩ := hVne
      exact disjoint_left.1 (hVdisj V hV) hz hz
    have hins : insert V ℳsep ∈ ℱsep := by
      refine ⟨?_, ?_⟩
      · rintro U (rfl | hU)
        · exact ⟨hVo, hVne, hVsep⟩
        · exact hℳmax.1.1 U hU
      · intro U hU U' hU' hne
        rcases hU with rfl | hU <;> rcases hU' with rfl | hU'
        · exact (hne rfl).elim
        · exact hVdisj U' hU'
        · exact (hVdisj U hU).symm
        · exact hℳmax.1.2 hU hU' hne
    exact hVnot (hℳmax.2 hins (subset_insert V ℳsep) (mem_insert V ℳsep))
  -- Step 2: Transfinite recursion of length `ω₁` building `(U α : ℕ → Set X, E α : Set X)`.
  let recStep (α : OmegaOne) (f : ∀ β < α, (ℕ → Set X) × Set X) : (ℕ → Set X) × Set X :=
    let elem (i : Iio α × ℕ) : Set X := (f i.1.val i.1.property).1 i.2
    let pick (S : Finset (Iio α × ℕ)) : Set X :=
      if h : (O ∩ ⋂ i ∈ S, elem i).Nonempty then {Classical.choose h} else ∅
    let E : Set X := ⋃ S : Finset (Iio α × ℕ), pick S
    let Dlt : Set X := E ∪ ⋃ β : Iio α, (f β.val β.property).2
    let U : ℕ → Set X :=
      if hcnt : Dlt.Countable then
        Classical.choose (exists_dense_open_seq_avoiding_countable hccc hOo hOne hOnosep hcnt)
      else fun _ ↦ O
    (U, E)
  let seq : OmegaOne → (ℕ → Set X) × Set X := wellFounded_lt.fix recStep
  have hseq_eq : ∀ α : OmegaOne, seq α = recStep α (fun β _ ↦ seq β) :=
    fun α ↦ wellFounded_lt.fix_eq recStep α
  let U : OmegaOne → ℕ → Set X := fun α ↦ (seq α).1
  let E : OmegaOne → Set X := fun α ↦ (seq α).2
  have hEeq : ∀ α : OmegaOne, E α = ⋃ S : Finset (Iio α × ℕ),
      (if h : (O ∩ ⋂ i ∈ S, U i.1.val i.2).Nonempty then {Classical.choose h} else ∅) := by
    intro α
    change (seq α).2 = _
    rw [hseq_eq α]
  have hEcnt : ∀ α : OmegaOne, (E α).Countable := by
    intro α
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    rw [hEeq α]
    refine countable_iUnion fun S ↦ ?_
    split_ifs
    · exact countable_singleton _
    · exact countable_empty
  have hDlt_cnt : ∀ α : OmegaOne, (E α ∪ ⋃ β : Iio α, E β.val).Countable := by
    intro α
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    exact (hEcnt α).union (countable_iUnion fun β ↦ hEcnt β.val)
  have hU_spec : ∀ α : OmegaOne,
      (∀ n, IsOpen (U α n) ∧ (U α n).Nonempty ∧
        closure (U α n) ⊆ O \ closure (E α ∪ ⋃ β : Iio α, E β.val)) ∧
      ∀ W ⊆ O, IsOpen W → W.Nonempty → ∃ n, (W ∩ U α n).Nonempty := by
    intro α
    have hcnt := hDlt_cnt α
    have hUeq : U α =
        Classical.choose (exists_dense_open_seq_avoiding_countable hccc hOo hOne hOnosep hcnt) := by
      change (seq α).1 = _
      rw [hseq_eq α]
      dsimp only [recStep]
      have hcnt' : ((⋃ S : Finset (Iio α × ℕ),
          if h : (O ∩ ⋂ i ∈ S, U i.1.val i.2).Nonempty then {Classical.choose h} else ∅) ∪
          ⋃ β : Iio α, E β.val).Countable := hEeq α ▸ hcnt
      change (if h : ((⋃ S : Finset (Iio α × ℕ),
          if h : (O ∩ ⋂ i ∈ S, U i.1.val i.2).Nonempty then {Classical.choose h} else ∅) ∪
          ⋃ β : Iio α, E β.val).Countable then _ else _) = _
      rw [dite_eq_left_of_eq_true (eq_true hcnt')]
      congr 1
      simp only [hEeq α]
      rfl
    rw [hUeq]
    exact Classical.choose_spec
      (exists_dense_open_seq_avoiding_countable hccc hOo hOne hOnosep hcnt)
  -- Step 3: Apply `MA(ℵ₁)` to `SapCond O U`.
  have : Nonempty (SapCond O U) := ⟨⟨∅, by simpa using hOne⟩⟩
  have hCCC : SetTheory.CCC (SapCond O U) :=
    sapCond_ccc hccc hOo (fun α n ↦ (hU_spec α).1 n |>.1)
  let dset (α : OmegaOne) : Set (SapCond O U) := {p | ∃ n : ℕ, (α, n) ∈ p.S}
  let 𝒟 : Set (Set (SapCond O U)) := range dset
  have h𝒟 : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨α, rfl⟩
    refine ⟨fun p q hpq ⟨n, hn⟩ ↦ ⟨n, hpq hn⟩, fun p ↦ ?_⟩
    have hWp_open : IsOpen (O ∩ ⋂ i ∈ p.S, U i.1 i.2) :=
      hOo.inter (isOpen_biInter_finset fun i _ ↦ (hU_spec i.1).1 i.2 |>.1)
    obtain ⟨n, z, hzW, hzU⟩ := (hU_spec α).2 _ inter_subset_left hWp_open p.hne
    have hne' : (O ∩ ⋂ i ∈ insert (α, n) p.S, U i.1 i.2).Nonempty := by
      refine ⟨z, hzW.1, mem_iInter₂.2 fun i hi ↦ ?_⟩
      rcases Finset.mem_insert.1 hi with rfl | hip
      · exact hzU
      · exact mem_iInter₂.1 hzW.2 i hip
    exact ⟨⟨insert (α, n) p.S, hne'⟩, ⟨n, Finset.mem_insert_self _ _⟩, Finset.subset_insert _ _⟩
  have h𝒟_card : #𝒟 ≤ aleph 1 :=
    (Cardinal.mk_range_le).trans (le_of_eq TodorcevicStrongSSpace.cardinality)
  obtain ⟨G, hGfilt, hGmeet⟩ := hMA (SapCond O U) hCCC 𝒟 h𝒟 h𝒟_card
  -- Step 4: Compactness + countable tightness yields a contradiction.
  let D : Set X := ⋃ α : OmegaOne, E α
  have hmeetD : ∀ p : SapCond O U, ((O ∩ ⋂ i ∈ p.S, U i.1 i.2) ∩ D).Nonempty := by
    intro p
    have hbdd : ∃ γ : OmegaOne, ∀ i ∈ p.S, i.1 < γ := by
      rcases p.S.eq_empty_or_nonempty with hemp | hne
      · exact ⟨⊥, fun i hi ↦ (Finset.notMem_empty i (hemp ▸ hi)).elim⟩
      · let m := (p.S.image Prod.fst).max' (hne.image _)
        refine ⟨Order.succ m, fun i hi ↦ lt_of_le_of_lt ?_ (Order.lt_succ m)⟩
        exact Finset.le_max' _ _ (Finset.mem_image_of_mem _ hi)
    obtain ⟨γ, hγ⟩ := hbdd
    let S' : Finset (Iio γ × ℕ) :=
      p.S.attach.image fun i ↦ (⟨i.val.1, mem_Iio.2 (hγ i.val i.property)⟩, i.val.2)
    have hIntEq : (O ∩ ⋂ i ∈ S', U i.1.val i.2) = (O ∩ ⋂ i ∈ p.S, U i.1 i.2) := by
      ext z
      simp only [mem_inter_iff, mem_iInter, S', Finset.mem_image, Finset.mem_attach, true_and,
        Subtype.exists]
      constructor
      · rintro ⟨hzO, h⟩
        refine ⟨hzO, fun i hi ↦ h (⟨i.1, mem_Iio.2 (hγ i hi)⟩, i.2) ⟨i, hi, rfl⟩⟩
      · rintro ⟨hzO, h⟩
        refine ⟨hzO, fun j ⟨i, hi, hji⟩ ↦ ?_⟩
        subst hji
        exact h i hi
    have hne' : (O ∩ ⋂ i ∈ S', U i.1.val i.2).Nonempty := hIntEq.symm ▸ p.hne
    refine ⟨Classical.choose hne', hIntEq ▸ Classical.choose_spec hne', mem_iUnion.2 ⟨γ, ?_⟩⟩
    rw [hEeq γ]
    refine mem_iUnion.2 ⟨S', ?_⟩
    simp only [hne', ↓reduceDIte, mem_singleton_iff]
  have hdir : Directed (· ⊇ ·) (fun p : G ↦ closure ((O ∩ ⋂ i ∈ p.val.S, U i.1 i.2) ∩ D)) := by
    intro p₁ p₂
    obtain ⟨q, hqG, hp₁q, hp₂q⟩ := hGfilt.2.1 p₁.val p₁.property p₂.val p₂.property
    refine ⟨⟨q, hqG⟩, closure_mono (inter_subset_inter_left _ (inter_subset_inter_right _ ?_)),
      closure_mono (inter_subset_inter_left _ (inter_subset_inter_right _ ?_))⟩
    · exact biInter_subset_biInter_left hp₁q
    · exact biInter_subset_biInter_left hp₂q
  have : Nonempty G := hGfilt.1.to_subtype
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun p : G ↦ closure ((O ∩ ⋂ i ∈ p.val.S, U i.1 i.2) ∩ D)) hdir
    (fun p ↦ (hmeetD p.val).mono subset_closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  have hzD : z ∈ closure D := by
    obtain ⟨p₀, hp₀G⟩ := hGfilt.1
    exact closure_mono inter_subset_right (mem_iInter.1 hz ⟨p₀, hp₀G⟩)
  obtain ⟨C, hCD, hCcnt, hzC⟩ := CountablyTightSpace.out D z hzD
  have hCidx : ∀ c : C, ∃ α : OmegaOne, c.val ∈ E α := fun c ↦ mem_iUnion.1 (hCD c.property)
  choose idx hidx using hCidx
  have hidx_cnt : (range idx).Countable := by
    have : Countable C := hCcnt.to_subtype
    exact countable_range idx
  obtain ⟨α, hα⟩ := omegaOne_exists_gt_of_countable hidx_cnt
  have hCsub : C ⊆ E α ∪ ⋃ β : Iio α, E β.val := fun c hc ↦
    Or.inr (mem_iUnion.2 ⟨⟨idx ⟨c, hc⟩, mem_Iio.2 (hα _ (mem_range_self _))⟩, hidx ⟨c, hc⟩⟩)
  have hzF : z ∈ closure (E α ∪ ⋃ β : Iio α, E β.val) := closure_mono hCsub hzC
  obtain ⟨p, hpG, n, hn⟩ := hGmeet (dset α) ⟨α, rfl⟩
  have hzU : z ∈ closure (U α n) := by
    have hsub : (O ∩ ⋂ i ∈ p.S, U i.1 i.2) ∩ D ⊆ U α n :=
      inter_subset_left.trans (inter_subset_right.trans (biInter_subset_of_mem hn))
    exact closure_mono hsub (mem_iInter.1 hz ⟨p, hpG⟩)
  exact ((hU_spec α).1 n |>.2.2 hzU).2 hzF

/-! ## Part 3: Szentmiklóssy (1980, Theorem 2.2) — `MA(ℵ₁) ⊢ Cmp ∧ T₂ ∧ hSep ⇒ T₆*` -/

section SzentmiklossyMA

/-- By Malyhin's theorem, every finite power `Fin m → X` of a compact Hausdorff countably tight
space has countable tightness. -/
private theorem pi_fin_countablyTight_of_compact_t2 {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] (m : ℕ) :
    CountablyTightSpace (Fin m → X) := by
  induction m with
  | zero =>
    refine ⟨fun A p hp ↦ ⟨A, subset_rfl, Set.to_countable A, hp⟩⟩
  | succ m ih =>
    have : CountablyTightSpace (Fin m → X) := ih
    have : CountablyTightSpace (X × (Fin m → X)) := product_countablyTight_of_compact_t2
    let e : (X × (Fin m → X)) ≃ₜ (Fin (m + 1) → X) :=
      { toFun := fun p ↦ Fin.cons p.1 p.2
        invFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        left_inv := fun ⟨a, g⟩ ↦ by ext <;> simp
        right_inv := fun f ↦ by
          funext i
          refine Fin.cases ?_ ?_ i <;> simp
        continuous_toFun := continuous_pi fun i ↦
          Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i
        continuous_invFun :=
          (continuous_apply 0).prodMk (continuous_pi fun j ↦ continuous_apply j.succ) }
    refine ⟨fun A p hp ↦ ?_⟩
    have hp' : e.symm p ∈ closure (e.symm '' A) := by
      rw [← e.symm.image_closure]
      exact mem_image_of_mem _ hp
    obtain ⟨C, hCA, hCcnt, hCcl⟩ := CountablyTightSpace.out (e.symm '' A) (e.symm p) hp'
    refine ⟨e '' C, ?_, hCcnt.image _, ?_⟩
    · rintro _ ⟨y, hyC, rfl⟩
      obtain ⟨a, haA, rfl⟩ := hCA hyC
      simpa using haA
    · have := e.image_closure C ▸ mem_image_of_mem e hCcl
      simpa using this

/-- If a space is not hereditarily Lindelöf, it contains a right-separated `ω₁`-sequence
`x : OmegaOne → X` with open neighbourhoods `U α ∋ x α` avoiding `x β` for all `β > α`. -/
private theorem exists_rightSeparated_of_not_hereditarilyLindelof {X : Type u} [TopologicalSpace X]
    (hnhl : ¬HereditarilyLindelofSpace X) :
    ∃ (x : OmegaOne → X) (U : OmegaOne → Set X),
      (∀ α, IsOpen (U α) ∧ x α ∈ U α) ∧ ∀ α β, α < β → x β ∉ U α := by
  classical
  have hex : ∃ S : Set X, ¬IsLindelof S := by
    by_contra hall
    push Not at hall
    exact hnhl ⟨fun S _ ↦ hall S⟩
  obtain ⟨S, hSnl⟩ := hex
  have hcov : ∃ (𝒰 : Set (Set X)), (∀ V ∈ 𝒰, IsOpen V) ∧ S ⊆ ⋃₀ 𝒰 ∧
      ∀ 𝒱 ⊆ 𝒰, 𝒱.Countable → ¬(S ⊆ ⋃₀ 𝒱) := by
    by_contra hall
    push Not at hall
    apply hSnl
    rw [isLindelof_iff_countable_subcover]
    intro ι V hVo hScov
    obtain ⟨𝒱, h𝒱sub, h𝒱cnt, hScov'⟩ := hall (range V)
      (by rintro _ ⟨i, rfl⟩; exact hVo i) (by rwa [sUnion_range])
    have hpick : ∀ W : 𝒱, ∃ i : ι, V i = W.val := fun W ↦ h𝒱sub W.property
    choose idx hidx using hpick
    have : Countable 𝒱 := h𝒱cnt.to_subtype
    refine ⟨range idx, countable_range idx, fun y hyS ↦ ?_⟩
    obtain ⟨W, hW𝒱, hyW⟩ := mem_sUnion.1 (hScov' hyS)
    exact mem_iUnion₂.2 ⟨idx ⟨W, hW𝒱⟩, mem_range_self _, by rwa [hidx ⟨W, hW𝒱⟩]⟩
  obtain ⟨𝒰, h𝒰o, hScov, hnocnt⟩ := hcov
  have hneS : S.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    exact hnocnt ∅ (empty_subset _) countable_empty (hemp ▸ empty_subset _)
  let recStep (α : OmegaOne) (f : ∀ β < α, X × Set X) : X × Set X :=
    let 𝒱 : Set (Set X) := range fun β : Iio α ↦ (f β.val β.property).2
    if h : (S \ ⋃₀ 𝒱).Nonempty then
      let y := Classical.choose h
      let hV : ∃ V ∈ 𝒰, y ∈ V := mem_sUnion.1 (hScov (Classical.choose_spec h).1)
      (y, Classical.choose hV)
    else (Classical.choose hneS, Set.univ)
  let seq : OmegaOne → X × Set X := wellFounded_lt.fix recStep
  have hseq_eq : ∀ α : OmegaOne, seq α = recStep α (fun β _ ↦ seq β) :=
    fun α ↦ wellFounded_lt.fix_eq recStep α
  let x : OmegaOne → X := fun α ↦ (seq α).1
  let U : OmegaOne → Set X := fun α ↦ (seq α).2
  have hinv : ∀ α : OmegaOne,
      x α ∈ S ∧ U α ∈ 𝒰 ∧ x α ∈ U α ∧ ∀ β < α, x α ∉ U β := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      let 𝒱 : Set (Set X) := range fun β : Iio α ↦ (seq β.val).2
      have h𝒱sub : 𝒱 ⊆ 𝒰 := by
        rintro _ ⟨β, rfl⟩
        exact (ih β.val (mem_Iio.1 β.property)).2.1
      have h𝒱cnt : 𝒱.Countable := by
        have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact countable_range _
      have hne : (S \ ⋃₀ 𝒱).Nonempty := by
        by_contra hemp
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
        exact hnocnt 𝒱 h𝒱sub h𝒱cnt hemp
      have hyspec := Classical.choose_spec hne
      have hVex : ∃ V ∈ 𝒰, Classical.choose hne ∈ V := mem_sUnion.1 (hScov hyspec.1)
      have hVspec := Classical.choose_spec hVex
      have hseq_val : seq α = (Classical.choose hne, Classical.choose hVex) := by
        rw [hseq_eq α]
        dsimp only [recStep]
        change (if h : (S \ ⋃₀ 𝒱).Nonempty then _ else _) = _
        rw [dite_eq_left_of_eq_true (eq_true hne)]
      have hxeq : x α = Classical.choose hne := congrArg Prod.fst hseq_val
      have hUeq : U α = Classical.choose hVex := congrArg Prod.snd hseq_val
      refine ⟨hxeq ▸ hyspec.1, hUeq ▸ hVspec.1, by rw [hxeq, hUeq]; exact hVspec.2,
        fun β hβα hmem ↦ hyspec.2 (mem_sUnion.2 ⟨U β, ⟨⟨β, mem_Iio.2 hβα⟩, rfl⟩, hxeq ▸ hmem⟩)⟩
  exact ⟨x, U, fun α ↦ ⟨h𝒰o _ (hinv α).2.1, (hinv α).2.2.1⟩, fun α β hαβ ↦ (hinv β).2.2.2 α hαβ⟩

/-- Forcing poset (`Type 0`) for Szentmiklóssy's theorem. -/
private structure SzentCond {X : Type u} [TopologicalSpace X] (x : OmegaOne → X)
    (B : OmegaOne → ℕ → Set X) where
  dom : Finset OmegaOne
  fn : OmegaOne → ℕ
  hzero : ∀ α ∉ dom, fn α = 0
  hsep : ∀ α ∈ dom, ∀ β ∈ dom, α < β → x α ∉ closure (B β (fn β))

private instance instPreorderSzentCond {X : Type u} [TopologicalSpace X] (x : OmegaOne → X)
    (B : OmegaOne → ℕ → Set X) : Preorder (SzentCond x B) where
  le p q := p.dom ⊆ q.dom ∧ ∀ α ∈ p.dom, q.fn α = p.fn α
  le_refl _ := ⟨subset_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h1 h2 := ⟨h1.1.trans h2.1, fun α hα ↦ (h2.2 α (h1.1 hα)).trans (h1.2 α hα)⟩

private instance instNonemptySzentCond {X : Type u} [TopologicalSpace X] (x : OmegaOne → X)
    (B : OmegaOne → ℕ → Set X) : Nonempty (SzentCond x B) :=
  ⟨⟨∅, fun _ ↦ 0, fun _ _ ↦ rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩⟩

private lemma szentCond_ext {X : Type u} [TopologicalSpace X] {x : OmegaOne → X}
    {B : OmegaOne → ℕ → Set X} {p q : SzentCond x B} (hdom : p.dom = q.dom)
    (hfn : ∀ α ∈ p.dom, p.fn α = q.fn α) : p = q := by
  cases p with
  | mk dom₁ fn₁ hzero₁ hsep₁ =>
    cases q with
    | mk dom₂ fn₂ hzero₂ hsep₂ =>
      simp only at hdom hfn
      subst hdom
      have hfeq : fn₁ = fn₂ := funext fun α ↦ by
        by_cases hα : α ∈ dom₁
        · exact hfn α hα
        · rw [hzero₁ α hα, hzero₂ α hα]
      subst hfeq
      rfl

/-- Two incompatible conditions in `SzentCond` whose petals satisfy `p.dom \ Δf < q.dom \ Δf`
and that agree on `Δf` must have a separation failure from `p`'s petal to `q`'s petal. -/
private lemma szentCond_petal_incomp {X : Type u} [TopologicalSpace X] {x : OmegaOne → X}
    {B : OmegaOne → ℕ → Set X} {p q : SzentCond x B} {Δf : Finset OmegaOne}
    (hincomp : ¬SetTheory.Compatible p q) (hinter : p.dom ∩ q.dom = Δf)
    (hagree : ∀ a ∈ p.dom ∩ q.dom, p.fn a = q.fn a)
    (hord : ∀ a ∈ p.dom, ∀ b ∈ q.dom \ Δf, a < b) :
    ∃ a ∈ p.dom \ Δf, ∃ b ∈ q.dom \ Δf, x a ∈ closure (B b (q.fn b)) := by
  classical
  let rdom : Finset OmegaOne := p.dom ∪ q.dom
  let rfn : OmegaOne → ℕ := fun a ↦ if a ∈ p.dom then p.fn a else q.fn a
  have hrsep_fail : ¬∀ a ∈ rdom, ∀ b ∈ rdom, a < b → x a ∉ closure (B b (rfn b)) := by
    intro hrsep
    have hrzero : ∀ a ∉ rdom, rfn a = 0 := fun a ha ↦ by
      have ha1 : a ∉ p.dom := fun h ↦ ha (Finset.mem_union_left _ h)
      have ha2 : a ∉ q.dom := fun h ↦ ha (Finset.mem_union_right _ h)
      simp only [rfn, ha1, ↓reduceIte, q.hzero a ha2]
    let r : SzentCond x B := ⟨rdom, rfn, hrzero, hrsep⟩
    have hle1 : p ≤ r :=
      ⟨Finset.subset_union_left, fun a ha ↦ by simp only [r, rfn, ha, ↓reduceIte]⟩
    have hle2 : q ≤ r := ⟨Finset.subset_union_right, fun a ha ↦ by
      dsimp only [r, rfn]
      split_ifs with ha1
      · exact hagree a (Finset.mem_inter.2 ⟨ha1, ha⟩)
      · rfl⟩
    exact hincomp ⟨r, hle1, hle2⟩
  push Not at hrsep_fail
  obtain ⟨a, ha, b, hb, hab, hmem⟩ := hrsep_fail
  have hnot_both_p : ¬(a ∈ p.dom ∧ b ∈ p.dom) := by
    rintro ⟨ha1, hb1⟩
    simp only [rfn, hb1, ↓reduceIte] at hmem
    exact p.hsep a ha1 b hb1 hab hmem
  have hnot_both_q : ¬(a ∈ q.dom ∧ b ∈ q.dom) := by
    rintro ⟨ha2, hb2⟩
    have hrb : rfn b = q.fn b := by
      dsimp only [rfn]
      split_ifs with hb1
      · exact hagree b (Finset.mem_inter.2 ⟨hb1, hb2⟩)
      · rfl
    rw [hrb] at hmem
    exact q.hsep a ha2 b hb2 hab hmem
  have hap : a ∈ p.dom \ Δf := by
    rcases Finset.mem_union.1 ha with ha1 | ha2
    · refine Finset.mem_sdiff.2 ⟨ha1, fun haΔ ↦ ?_⟩
      have ha2 : a ∈ q.dom := (Finset.mem_inter.1 (hinter.symm ▸ haΔ)).2
      rcases Finset.mem_union.1 hb with hb1 | hb2
      · exact hnot_both_p ⟨ha1, hb1⟩
      · exact hnot_both_q ⟨ha2, hb2⟩
    · rcases Finset.mem_union.1 hb with hb1 | hb2
      · have hanot1 : a ∉ p.dom := fun h ↦ hnot_both_p ⟨h, hb1⟩
        have haΔ : a ∉ Δf := fun h ↦ hanot1 (Finset.mem_inter.1 (hinter.symm ▸ h)).1
        have hba : b < a := hord b hb1 a (Finset.mem_sdiff.2 ⟨ha2, haΔ⟩)
        exact (hab.trans hba |> lt_irrefl _).elim
      · exact (hnot_both_q ⟨ha2, hb2⟩).elim
  have hbq : b ∈ q.dom \ Δf := by
    rcases Finset.mem_union.1 hb with hb1 | hb2
    · exact (hnot_both_p ⟨(Finset.mem_sdiff.1 hap).1, hb1⟩).elim
    · refine Finset.mem_sdiff.2 ⟨hb2, fun hbΔ ↦ ?_⟩
      exact hnot_both_p ⟨(Finset.mem_sdiff.1 hap).1, (Finset.mem_inter.1 (hinter.symm ▸ hbΔ)).1⟩
  have hbnotp : b ∉ p.dom := fun hb1 ↦
    (Finset.mem_sdiff.1 hbq).2 (hinter ▸ Finset.mem_inter.2 ⟨hb1, (Finset.mem_sdiff.1 hbq).1⟩)
  simp only [rfn, hbnotp, ↓reduceIte] at hmem
  exact ⟨a, hap, b, hbq, hmem⟩

/-- Every uncountable antichain in `SzentCond x B` yields a `Δ`-system of `ω₁` disjoint petals
of constant size `m ≥ 1` with `max G_ξ < min G_η` for `ξ < η` and identical `fn` on the root. -/
private theorem exists_omegaOne_petals_of_uncountable_antichain {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} {B : OmegaOne → ℕ → Set X} {A : Set (SzentCond x B)}
    (hA : SetTheory.IsForcingAntichain A) (hAnc : ¬A.Countable) :
    ∃ (m : ℕ) (p : OmegaOne → SzentCond x B) (α : OmegaOne → Fin m → OmegaOne),
      (∀ ξ η, ξ < η → ∀ i j, α ξ i < α η j) ∧
      (∀ ξ η, ξ < η → ∃ i j : Fin m, x (α ξ i) ∈ closure (B (α η j) ((p η).fn (α η j)))) := by
  classical
  have hfiber_cnt : ∀ F : Finset OmegaOne, {p : SzentCond x B | p.dom = F}.Countable := fun F ↦ by
    let φ : {p : SzentCond x B | p.dom = F} → (F → ℕ) := fun p a ↦ p.val.fn a.val
    have hφinj : Injective φ := fun p q hEq ↦ Subtype.ext <|
      szentCond_ext (p.property.trans q.property.symm)
        fun a ha ↦ congrFun hEq ⟨a, p.property ▸ ha⟩
    exact countable_coe_iff.1 (Function.Injective.countable hφinj)
  let E : Set (Set OmegaOne) := (fun p : SzentCond x B ↦ (p.dom : Set OmegaOne)) '' A
  have hEnc : ¬E.Countable := fun hEc ↦ hAnc <| by
    have hsub : A ⊆ ⋃ s ∈ E, {p : SzentCond x B | (p.dom : Set OmegaOne) = s} := fun p hp ↦
      mem_iUnion₂.2 ⟨(p.dom : Set OmegaOne), ⟨p, hp, rfl⟩, rfl⟩
    refine (hEc.biUnion fun s hs ↦ ?_).mono hsub
    obtain ⟨p₀, -, rfl⟩ := hs
    exact (hfiber_cnt p₀.dom).mono fun p hp ↦ Finset.coe_injective hp
  obtain ⟨C, hCE, hCnc, Δ, hΔfin, hΔpair⟩ :=
    SetTheory.exists_uncountable_delta_system E
      (by rintro _ ⟨p, _, rfl⟩; exact p.dom.finite_toSet) hEnc
  have hpickC : ∀ s : C, ∃ p ∈ A, (p.dom : Set OmegaOne) = s.val := fun s ↦ hCE s.property
  choose qC hqCA hqCdom using hpickC
  let Δf : Finset OmegaOne := hΔfin.toFinset
  have hΔf_coe : (Δf : Set OmegaOne) = Δ := hΔfin.coe_toFinset
  let tag : C → (Δf → ℕ) × ℕ := fun s ↦ (fun a ↦ (qC s).fn a.val, ((qC s).dom \ Δf).card)
  have hex_fiber : ∃ t : (Δf → ℕ) × ℕ, ¬{s : C | tag s = t}.Countable := by
    by_contra hall
    push Not at hall
    apply hCnc
    have hsub : (Set.univ : Set C) ⊆ ⋃ t, {s : C | tag s = t} := fun s _ ↦
      mem_iUnion.2 ⟨tag s, rfl⟩
    exact countable_coe_iff.1 (countable_univ_iff.1 ((countable_iUnion hall).mono hsub))
  obtain ⟨⟨g, m⟩, hfib_nc⟩ := hex_fiber
  let A₂ : Set C := {s : C | tag s = (g, m)}
  have hA₂_disj : ∀ s ∈ A₂, ∀ t ∈ A₂, s ≠ t → Disjoint ((qC s).dom \ Δf) ((qC t).dom \ Δf) := by
    intro s _ t _ hst
    rw [Finset.disjoint_left]
    intro a has hat
    have hvalne : s.val ≠ t.val := fun h ↦ hst (Subtype.ext h)
    have hinter : (qC s).dom ∩ (qC t).dom = Δf := by
      apply Finset.coe_injective
      rw [Finset.coe_inter, hqCdom s, hqCdom t, hΔpair s.val s.property t.val t.property hvalne,
        hΔf_coe]
    have haΔ : a ∈ Δf := hinter ▸ Finset.mem_inter.2 ⟨(Finset.mem_sdiff.1 has).1,
      (Finset.mem_sdiff.1 hat).1⟩
    exact (Finset.mem_sdiff.1 has).2 haΔ
  have hpet_ne : ∀ s ∈ A₂, ((qC s).dom \ Δf).Nonempty := by
    intro s hs
    by_contra hemp
    rw [Finset.not_nonempty_iff_eq_empty] at hemp
    have hm0 : m = 0 := by
      have := (congrArg Prod.snd hs).symm
      simpa [tag, hemp] using this
    apply hfib_nc
    have hsub : A₂ ⊆ {s} := fun t ht ↦ by
      have ht0 : ((qC t).dom \ Δf).card = 0 := hm0 ▸ congrArg Prod.snd ht
      have htsub : (qC t).dom ⊆ Δf := Finset.sdiff_eq_empty_iff_subset.1 (Finset.card_eq_zero.1 ht0)
      have hssub : (qC s).dom ⊆ Δf := Finset.sdiff_eq_empty_iff_subset.1 hemp
      by_contra hts
      have hinter : (qC t).dom ∩ (qC s).dom = Δf := by
        apply Finset.coe_injective
        rw [Finset.coe_inter, hqCdom t, hqCdom s, hΔpair t.val t.property s.val s.property
          (fun h ↦ hts (Subtype.ext h)), hΔf_coe]
      have hteq : (qC t).dom = Δf :=
        Finset.Subset.antisymm htsub (hinter ▸ Finset.inter_subset_left)
      have hseq : (qC s).dom = Δf :=
        Finset.Subset.antisymm hssub (hinter ▸ Finset.inter_subset_right)
      exact hts (Subtype.ext (by rw [← hqCdom t, ← hqCdom s, hteq, hseq]))
    exact (countable_singleton s).mono hsub
  have hex_above : ∀ γ : OmegaOne, ∃ s ∈ A₂, ∀ a ∈ (qC s).dom \ Δf, γ < a := by
    intro γ
    by_contra hall
    push Not at hall
    have hpick : ∀ s : A₂, ∃ a : Iic γ, a.val ∈ (qC s.val).dom \ Δf := fun s ↦ by
      obtain ⟨a, ha, haγ⟩ := hall s.val s.property
      exact ⟨⟨a, mem_Iic.2 haγ⟩, ha⟩
    choose a ha using hpick
    have hainj : Injective a := by
      intro s t hEq
      by_contra hne
      have hvalne : s.val ≠ t.val := fun h ↦ hne (Subtype.ext h)
      exact Finset.disjoint_left.1 (hA₂_disj s.val s.property t.val t.property hvalne)
        (ha s) (hEq ▸ ha t)
    have hIic_cnt : (Iic γ).Countable := by
      have : Iic γ = insert γ (Iio γ) := by ext b; simp [le_iff_eq_or_lt]
      rw [this]
      exact (OmegaOne.countable_Iio γ).insert γ
    have : Countable (Iic γ) := hIic_cnt.to_subtype
    exact hfib_nc (countable_coe_iff.1 (Function.Injective.countable hainj))
  have hA₂ne : A₂.Nonempty := by
    obtain ⟨s, hs, _⟩ := hex_above ⊥
    exact ⟨s, hs⟩
  let recStep (ξ : OmegaOne) (f : ∀ η < ξ, C) : C :=
    let prev : Set OmegaOne := ⋃ η : Iio ξ, ((qC (f η.val η.property)).dom : Set OmegaOne)
    if hcnt : prev.Countable then
      let γ := Classical.choose (omegaOne_exists_gt_of_countable hcnt)
      Classical.choose (hex_above γ)
    else Classical.choose hA₂ne
  let sseq : OmegaOne → C := wellFounded_lt.fix recStep
  have hsseq_eq : ∀ ξ : OmegaOne, sseq ξ = recStep ξ (fun η _ ↦ sseq η) :=
    fun ξ ↦ wellFounded_lt.fix_eq recStep ξ
  have hprev_cnt : ∀ ξ : OmegaOne,
      (⋃ η : Iio ξ, ((qC (sseq η.val)).dom : Set OmegaOne)).Countable := by
    intro ξ
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact countable_iUnion fun η ↦ (qC (sseq η.val)).dom.countable_toSet
  have hsseq_inv : ∀ ξ : OmegaOne, sseq ξ ∈ A₂ ∧
      ∀ η < ξ, ∀ a ∈ (qC (sseq η)).dom, ∀ b ∈ (qC (sseq ξ)).dom \ Δf, a < b := by
    intro ξ
    have hcnt := hprev_cnt ξ
    have hEq : sseq ξ = Classical.choose (hex_above
        (Classical.choose (omegaOne_exists_gt_of_countable hcnt))) := by
      rw [hsseq_eq ξ]
      simp only [recStep, hcnt, ↓reduceDIte]
    have hspec := Classical.choose_spec (hex_above
      (Classical.choose (omegaOne_exists_gt_of_countable hcnt)))
    have hγ := Classical.choose_spec (omegaOne_exists_gt_of_countable hcnt)
    rw [hEq]
    refine ⟨hspec.1, fun η hηξ a ha b hb ↦ ?_⟩
    exact (hγ a (mem_iUnion.2 ⟨⟨η, mem_Iio.2 hηξ⟩, ha⟩)).trans (hspec.2 b hb)
  let p : OmegaOne → SzentCond x B := fun ξ ↦ qC (sseq ξ)
  have hcard : ∀ ξ : OmegaOne, ((p ξ).dom \ Δf).card = m := fun ξ ↦
    congrArg Prod.snd (hsseq_inv ξ).1
  let α : OmegaOne → Fin m → OmegaOne := fun ξ i ↦
    ((p ξ).dom \ Δf).orderEmbOfFin (hcard ξ) i
  have hα_mem : ∀ ξ i, α ξ i ∈ (p ξ).dom \ Δf := fun ξ i ↦
    Finset.orderEmbOfFin_mem _ (hcard ξ) i
  refine ⟨m, p, α, fun ξ η hξη i j ↦
    (hsseq_inv η).2 ξ hξη (α ξ i) (Finset.mem_sdiff.1 (hα_mem ξ i)).1 (α η j) (hα_mem η j),
    fun ξ η hξη ↦ ?_⟩
  have hsne : sseq ξ ≠ sseq η := fun hEq ↦ by
    obtain ⟨a, ha⟩ := hpet_ne (sseq ξ) (hsseq_inv ξ).1
    exact lt_irrefl a ((hsseq_inv η).2 ξ hξη a (Finset.mem_sdiff.1 ha).1 a (hEq ▸ ha))
  have hinter : (p ξ).dom ∩ (p η).dom = Δf := by
    apply Finset.coe_injective
    rw [Finset.coe_inter, hqCdom (sseq ξ), hqCdom (sseq η),
      hΔpair (sseq ξ).val (sseq ξ).property (sseq η).val (sseq η).property
        (fun h ↦ hsne (Subtype.ext h)), hΔf_coe]
  have hpne : p ξ ≠ p η := fun hEq ↦ hsne (Subtype.ext (by
    rw [← hqCdom (sseq ξ), ← hqCdom (sseq η)]
    exact congrArg (fun q : SzentCond x B ↦ (q.dom : Set OmegaOne)) hEq))
  have hagree : ∀ a ∈ (p ξ).dom ∩ (p η).dom, (p ξ).fn a = (p η).fn a := fun a ha ↦ by
    rw [hinter] at ha
    have h1 : (p ξ).fn a = g ⟨a, ha⟩ := congrFun (congrArg Prod.fst (hsseq_inv ξ).1) ⟨a, ha⟩
    have h2 : (p η).fn a = g ⟨a, ha⟩ := congrFun (congrArg Prod.fst (hsseq_inv η).1) ⟨a, ha⟩
    exact h1.trans h2.symm
  obtain ⟨a, haξ, b, hbη, hmem⟩ := szentCond_petal_incomp
    (hA (p ξ) (hqCA (sseq ξ)) (p η) (hqCA (sseq η)) hpne) hinter hagree ((hsseq_inv η).2 ξ hξη)
  have hsurj_a : a ∈ range (α ξ) := by
    dsimp only [α]; rw [Finset.range_orderEmbOfFin]; exact haξ
  have hsurj_b : b ∈ range (α η) := by
    dsimp only [α]; rw [Finset.range_orderEmbOfFin]; exact hbη
  obtain ⟨i, rfl⟩ := hsurj_a
  obtain ⟨j, rfl⟩ := hsurj_b
  exact ⟨i, j, hmem⟩

/-- The forcing poset `SzentCond x B` satisfies the countable chain condition whenever `X` is
compact Hausdorff of countable tightness and `closure (B α n) ⊆ U α` for right-separated
`(x, U)`. -/
private theorem szentCond_ccc {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] {x : OmegaOne → X} {U : OmegaOne → Set X}
    {B : OmegaOne → ℕ → Set X} (hUo : ∀ α, IsOpen (U α))
    (hright : ∀ α β, α < β → x β ∉ U α) (hBU : ∀ α n, closure (B α n) ⊆ U α) :
    SetTheory.CCC (SzentCond x B) := by
  classical
  intro A hA
  by_contra hAnc
  obtain ⟨m, p, α, hαlt, hincomp⟩ := exists_omegaOne_petals_of_uncountable_antichain hA hAnc
  have : CountablyTightSpace (Fin m → X) := pi_fin_countablyTight_of_compact_t2 m
  let z : OmegaOne → (Fin m → X) := fun ξ i ↦ x (α ξ i)
  obtain ⟨q, hq⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun γ : OmegaOne ↦ closure (z '' Ici γ))
    (fun γ₁ γ₂ ↦ ⟨max γ₁ γ₂,
      closure_mono (image_mono (Ici_subset_Ici.2 (le_max_left _ _))),
      closure_mono (image_mono (Ici_subset_Ici.2 (le_max_right _ _)))⟩)
    (fun γ ↦ ⟨z γ, subset_closure ⟨γ, mem_Ici.2 le_rfl, rfl⟩⟩)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  have hq_all : q ∈ closure (range z) := by
    have hbot : q ∈ closure (z '' Ici (⊥ : OmegaOne)) := mem_iInter.1 hq ⊥
    have hIci : Ici (⊥ : OmegaOne) = Set.univ := eq_univ_of_forall fun _ ↦ mem_Ici.2 bot_le
    simpa [hIci] using hbot
  obtain ⟨C, hCz, hCcnt, hqC⟩ := CountablyTightSpace.out (range z) q hq_all
  have hpick : ∀ c : C, ∃ ξ : OmegaOne, z ξ = c.val := fun c ↦ hCz c.property
  choose idx hidx using hpick
  have hidx_cnt : (range idx).Countable := by
    have : Countable C := hCcnt.to_subtype
    exact countable_range idx
  obtain ⟨η, hη⟩ := omegaOne_exists_gt_of_countable hidx_cnt
  let K : Set (Fin m → X) :=
    ⋃ i : Fin m, ⋃ j : Fin m, {w : Fin m → X | w i ∈ closure (B (α η j) ((p η).fn (α η j)))}
  let O : Set (Fin m → X) :=
    ⋃ i : Fin m, ⋃ j : Fin m, {w : Fin m → X | w i ∈ U (α η j)}
  have hKc : IsClosed K :=
    isClosed_iUnion_of_finite fun i ↦ isClosed_iUnion_of_finite fun j ↦
      isClosed_closure.preimage (continuous_apply i)
  have hOo : IsOpen O :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ (hUo (α η j)).preimage (continuous_apply i)
  have hKO : K ⊆ O :=
    iUnion_mono fun i ↦ iUnion_mono fun j ↦ fun _ hw ↦ hBU (α η j) ((p η).fn (α η j)) hw
  have hCK : C ⊆ K := fun c hc ↦ by
    have hξlt : idx ⟨c, hc⟩ < η := hη _ (mem_range_self _)
    obtain ⟨i, j, hij⟩ := hincomp (idx ⟨c, hc⟩) η hξlt
    change (⟨c, hc⟩ : C).val ∈ K
    rw [← hidx ⟨c, hc⟩]
    exact mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨j, hij⟩⟩
  have hqO : q ∈ O := hKO (closure_minimal hCK hKc hqC)
  have hq_tail : q ∈ closure (z '' Ici (Order.succ η)) := mem_iInter.1 hq (Order.succ η)
  obtain ⟨w, hwO, ⟨ζ, hζge, rfl⟩⟩ := mem_closure_iff.1 hq_tail O hOo hqO
  obtain ⟨i, hi⟩ := mem_iUnion.1 hwO
  obtain ⟨j, hj⟩ := mem_iUnion.1 hi
  have hηζ : η < ζ := lt_of_lt_of_le (Order.lt_succ η) (mem_Ici.1 hζge)
  exact hright (α η j) (α ζ i) (hαlt η ζ hηζ j i) hj

end SzentmiklossyMA

/-- **Szentmiklóssy (1980, Theorem 2.2)**: under `MA(ℵ₁)`, every hereditarily separable compact
Hausdorff space is perfectly normal (there are no compact S-spaces). -/
theorem maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [HereditarilySeparableSpace X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) : PerfectlyNormalSpace X := by
  classical
  by_contra hnpn
  have hnhl : ¬HereditarilyLindelofSpace X := fun _ ↦
    hnpn perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  obtain ⟨x, U, hU, hright⟩ := exists_rightSeparated_of_not_hereditarilyLindelof hnhl
  have hx_inj : Injective x := by
    intro α β hEq
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact False.elim (hright α β hlt (hEq ▸ (hU α).2))
    · rfl
    · exact False.elim (hright β α hgt (hEq.symm ▸ (hU β).2))
  -- Shrink each `U α` to `U' α` with `closure (U' α) ⊆ U α`.
  have hshrink : ∀ α : OmegaOne, ∃ V : Set X, IsOpen V ∧ x α ∈ V ∧ closure V ⊆ U α := fun α ↦ by
    obtain ⟨K, hKnhd, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset ((hU α).1.mem_nhds (hU α).2)
    obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
    exact ⟨V, hVo, hxV, (closure_minimal hVK hKc).trans hKU⟩
  choose U' hU'o hxU' hU'cl using hshrink
  -- For each `α` and `β < α`, pick open `W α β ∋ x α` with `x β ∉ closure (W α β)`.
  have hsepW : ∀ (α : OmegaOne) (β : Iio α),
      ∃ V : Set X, IsOpen V ∧ x α ∈ V ∧ x β.val ∉ closure V := fun α β ↦ by
    have hne : x α ≠ x β.val := fun h ↦ (ne_of_gt (mem_Iio.1 β.property)) (hx_inj h)
    obtain ⟨K, hKnhd, hKc, hKsub⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_singleton.isOpen_compl.mem_nhds hne)
    obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
    exact ⟨V, hVo, hxV, fun hmem ↦ (hKsub (closure_minimal hVK hKc hmem)) rfl⟩
  choose W hWo hxW hWnot using hsepW
  -- Enumerate `Finset (Iio α)` by `e α : ℕ → Finset (Iio α)` and define `B α n`.
  have henum : ∀ α : OmegaOne, ∃ e : ℕ → Finset (Iio α), Surjective e := fun α ↦ by
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    exact exists_surjective_nat (Finset (Iio α))
  choose e he using henum
  let B : OmegaOne → ℕ → Set X := fun α n ↦ U' α ∩ ⋂ β ∈ e α n, W α β
  have hBo : ∀ α n, IsOpen (B α n) := fun α n ↦
    (hU'o α).inter (isOpen_biInter_finset fun β _ ↦ hWo α β)
  have hxB : ∀ α n, x α ∈ B α n := fun α n ↦
    ⟨hxU' α, mem_iInter₂.2 fun β _ ↦ hxW α β⟩
  have hBU : ∀ α n, closure (B α n) ⊆ U α := fun α n ↦
    (closure_mono inter_subset_left).trans (hU'cl α)
  -- Apply `MA(ℵ₁)` to `SzentCond x B`.
  have hCCC : SetTheory.CCC (SzentCond x B) :=
    szentCond_ccc (fun α ↦ (hU α).1) hright hBU
  let dset (γ : OmegaOne) : Set (SzentCond x B) := {p | ∃ α, γ ≤ α ∧ α ∈ p.dom}
  let 𝒟 : Set (Set (SzentCond x B)) := range dset
  have h𝒟 : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨γ, rfl⟩
    refine ⟨fun p q hpq ⟨α, hγα, hαp⟩ ↦ ⟨α, hγα, hpq.1 hαp⟩, fun p ↦ ?_⟩
    let M : Finset OmegaOne := insert γ p.dom
    let α : OmegaOne := Order.succ (M.max' (Finset.insert_nonempty _ _))
    have hγα : γ ≤ α := (Finset.le_max' M γ (Finset.mem_insert_self _ _)).trans (Order.le_succ _)
    have hdomlt : ∀ β ∈ p.dom, β < α := fun β hβ ↦
      lt_of_le_of_lt (Finset.le_max' M β (Finset.mem_insert_of_mem hβ)) (Order.lt_succ _)
    have hαnot : α ∉ p.dom := fun h ↦ lt_irrefl α (hdomlt α h)
    let F : Finset (Iio α) :=
      p.dom.attach.image fun β ↦ ⟨β.val, mem_Iio.2 (hdomlt β.val β.property)⟩
    obtain ⟨n, hn⟩ := he α F
    let qfn : OmegaOne → ℕ := fun δ ↦ if δ = α then n else p.fn δ
    have hqzero : ∀ δ ∉ insert α p.dom, qfn δ = 0 := fun δ hδ ↦ by
      have h1 : δ ≠ α := fun h ↦ hδ (h ▸ Finset.mem_insert_self _ _)
      have h2 : δ ∉ p.dom := fun h ↦ hδ (Finset.mem_insert_of_mem h)
      simp only [qfn, h1, ↓reduceIte, p.hzero δ h2]
    have hqsep : ∀ δ₁ ∈ insert α p.dom, ∀ δ₂ ∈ insert α p.dom, δ₁ < δ₂ →
        x δ₁ ∉ closure (B δ₂ (qfn δ₂)) := by
      intro δ₁ hδ₁ δ₂ hδ₂ hlt
      rcases Finset.mem_insert.1 hδ₂ with rfl | hδ₂p
      · rcases Finset.mem_insert.1 hδ₁ with rfl | hδ₁p
        · exact (lt_irrefl _ hlt).elim
        · simp only [qfn, ↓reduceIte]
          have hmemF : (⟨δ₁, mem_Iio.2 hlt⟩ : Iio α) ∈ e α n := by
            rw [hn]
            exact Finset.mem_image.2 ⟨⟨δ₁, hδ₁p⟩, Finset.mem_attach _ _, rfl⟩
          exact fun hcl ↦ hWnot α ⟨δ₁, mem_Iio.2 hlt⟩
            (closure_mono (inter_subset_right.trans (biInter_subset_of_mem hmemF)) hcl)
      · rcases Finset.mem_insert.1 hδ₁ with rfl | hδ₁p
        · exact ((hdomlt δ₂ hδ₂p).trans hlt |> lt_irrefl _).elim
        · have hne : δ₂ ≠ α := ne_of_lt (hdomlt δ₂ hδ₂p)
          simp only [qfn, hne, ↓reduceIte]
          exact p.hsep δ₁ hδ₁p δ₂ hδ₂p hlt
    refine ⟨⟨insert α p.dom, qfn, hqzero, hqsep⟩, ⟨α, hγα, Finset.mem_insert_self _ _⟩,
      Finset.subset_insert _ _, fun δ hδ ↦ ?_⟩
    have hne : δ ≠ α := ne_of_lt (hdomlt δ hδ)
    simp only [qfn, hne, ↓reduceIte]
  have h𝒟_card : #𝒟 ≤ aleph 1 :=
    (Cardinal.mk_range_le).trans (le_of_eq TodorcevicStrongSSpace.cardinality)
  obtain ⟨G, hGfilt, hGmeet⟩ := hMA (SzentCond x B) hCCC 𝒟 h𝒟 h𝒟_card
  -- Extract the uncountable discrete subspace `S_X := x '' S`.
  let S : Set OmegaOne := ⋃ p ∈ G, (p.dom : Set OmegaOne)
  have hSnc : ¬S.Countable := fun hScnt ↦ by
    obtain ⟨γ, hγ⟩ := omegaOne_exists_gt_of_countable hScnt
    obtain ⟨p, hpG, α, hγα, hαp⟩ := hGmeet (dset γ) ⟨γ, rfl⟩
    exact (lt_of_lt_of_le (hγ α (mem_iUnion₂.2 ⟨p, hpG, hαp⟩)) hγα |> lt_irrefl _)
  have hdisc : DiscreteTopology (x '' S) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, hαS, rfl⟩
    obtain ⟨p, hpG, hαp⟩ := mem_iUnion₂.1 hαS
    rw [isOpen_induced_iff]
    refine ⟨B α (p.fn α), hBo α (p.fn α), ?_⟩
    ext ⟨_, β, hβS, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro hmem
      rcases lt_trichotomy β α with hlt | rfl | hgt
      · obtain ⟨q, hqG, hβq⟩ := mem_iUnion₂.1 hβS
        obtain ⟨r, -, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
        have hfn : r.fn α = p.fn α := hpr.2 α hαp
        exact False.elim (r.hsep β (hqr.1 hβq) α (hpr.1 hαp) hlt
          (hfn.symm ▸ subset_closure hmem))
      · rfl
      · exact False.elim (hright α β hgt (hBU α (p.fn α) (subset_closure hmem)))
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      subst hβα
      exact hxB β (p.fn β)
  -- Contradict `HereditarilySeparableSpace X`.
  have : SeparableSpace (x '' S) := HereditarilySeparableSpace.out (x '' S)
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (x '' S)
  have hDall : D = Set.univ := by
    ext y
    simp only [mem_univ, iff_true]
    have hopen : IsOpen ({y} : Set (x '' S)) := isOpen_discrete {y}
    obtain ⟨z, hz1, hz2⟩ := hDdense.inter_open_nonempty {y} hopen (singleton_nonempty y)
    rwa [mem_singleton_iff.1 hz1] at hz2
  have hXScnt : (x '' S).Countable := by
    have : Countable (x '' S) := countable_univ_iff.1 (hDall ▸ hDcnt)
    exact countable_coe_iff.1 this
  exact hSnc ((hXScnt.preimage hx_inj).mono (subset_preimage_image x S))

/-! ## Part 4: Sharp `2 ^ 𝔱 ≤ |X|` cardinality bound for non-sequentially-compact compacta -/

section TowerSeqCompact

/-- Splitting lemma: if `x : ℕ → X` has no convergent subsequence in a compact Hausdorff space,
every infinite `B ⊆ ℕ` splits into two infinite subsets whose images have disjoint closures. -/
private theorem exists_disjoint_closure_split {X : Type u} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] {x : ℕ → X}
    (hno : ∀ (y : X) (φ : ℕ → ℕ), StrictMono φ → ¬Tendsto (x ∘ φ) atTop (𝓝 y))
    {B : Set ℕ} (hB : B.Infinite) :
    ∃ B₀ B₁ : Set ℕ, B₀ ⊆ B ∧ B₁ ⊆ B ∧ B₀.Infinite ∧ B₁.Infinite ∧
      Disjoint (closure (x '' B₀)) (closure (x '' B₁)) := by
  classical
  let e : ℕ → ℕ := Nat.nth (· ∈ B)
  have he_mono : StrictMono e := Nat.nth_strictMono hB
  have he_mem : ∀ n, e n ∈ B := Nat.nth_mem_of_infinite hB
  have hcl₀ : ∃ y₀ : X, ClusterPt y₀ (map (x ∘ e) atTop) := by
    obtain ⟨y₀, _, hy₀⟩ := isCompact_univ.exists_clusterPt (f := map (x ∘ e) atTop)
      (le_principal_iff.2 (Filter.mem_map.2 (Filter.Eventually.of_forall fun _ ↦ mem_univ _)))
    exact ⟨y₀, hy₀⟩
  obtain ⟨y₀, hy₀⟩ := hcl₀
  have hnot_tend : ¬Tendsto (x ∘ e) atTop (𝓝 y₀) := hno y₀ e he_mono
  rw [tendsto_nhds] at hnot_tend
  push Not at hnot_tend
  obtain ⟨W, hWo, hy₀W, hnot_ev⟩ := hnot_tend
  rw [Filter.mem_atTop_sets] at hnot_ev
  push Not at hnot_ev
  let B' : Set ℕ := {k ∈ B | x k ∉ W}
  have hB'inf : B'.Infinite := by
    refine infinite_of_forall_exists_gt fun N ↦ ?_
    obtain ⟨m, hm, hxm⟩ := hnot_ev (N + 1)
    exact ⟨e m, ⟨he_mem m, hxm⟩, lt_of_lt_of_le (Nat.lt_succ_self N) (hm.trans (he_mono.id_le m))⟩
  let e' : ℕ → ℕ := Nat.nth (· ∈ B')
  have he'_mem : ∀ n, e' n ∈ B' := Nat.nth_mem_of_infinite hB'inf
  obtain ⟨y₁, _, hy₁⟩ := isCompact_univ.exists_clusterPt (f := map (x ∘ e') atTop)
    (le_principal_iff.2 (Filter.mem_map.2 (Filter.Eventually.of_forall fun _ ↦ mem_univ _)))
  have hy₀_ne_y₁ : y₀ ≠ y₁ := by
    rintro rfl
    have h1 := hy₁.neBot
    have hdisj : (𝓝 y₀ ⊓ map (x ∘ e') atTop) ≤ 𝓟 ∅ := by
      have hWmem : W ∈ 𝓝 y₀ := hWo.mem_nhds hy₀W
      have hWc : Wᶜ ∈ map (x ∘ e') atTop :=
        Filter.mem_map.2 (Filter.Eventually.of_forall fun n ↦ (he'_mem n).2)
      exact le_principal_iff.2 (by
        have := Filter.inter_mem (Filter.mem_inf_of_left hWmem) (Filter.mem_inf_of_right hWc)
        rwa [inter_compl_self] at this)
    exact h1.ne (le_bot_iff.1 (by simpa using hdisj))
  obtain ⟨V₀, V₁, hV₀o, hV₁o, hy₀V₀, hy₁V₁, hVdisj⟩ := t2_separation hy₀_ne_y₁
  obtain ⟨K₀, hK₀nhd, hK₀c, hK₀V₀⟩ := exists_mem_nhds_isClosed_subset (hV₀o.mem_nhds hy₀V₀)
  obtain ⟨K₁, hK₁nhd, hK₁c, hK₁V₁⟩ := exists_mem_nhds_isClosed_subset (hV₁o.mem_nhds hy₁V₁)
  obtain ⟨U₀, hU₀K₀, hU₀o, hy₀U₀⟩ := mem_nhds_iff.1 hK₀nhd
  obtain ⟨U₁, hU₁K₁, hU₁o, hy₁U₁⟩ := mem_nhds_iff.1 hK₁nhd
  let B₀ : Set ℕ := {k ∈ B | x k ∈ U₀}
  let B₁ : Set ℕ := {k ∈ B | x k ∈ U₁}
  have hB₀inf : B₀.Infinite := by
    refine infinite_of_forall_exists_gt fun N ↦ ?_
    have hfreq : ∃ᶠ m in atTop, x (e m) ∈ U₀ := by
      rw [clusterPt_iff_frequently] at hy₀
      exact (hy₀ U₀ (hU₀o.mem_nhds hy₀U₀)).mono fun _ h ↦ h
    rw [Filter.frequently_atTop] at hfreq
    obtain ⟨m, hm, hxm⟩ := hfreq (N + 1)
    exact ⟨e m, ⟨he_mem m, hxm⟩, lt_of_lt_of_le (Nat.lt_succ_self N) (hm.trans (he_mono.id_le m))⟩
  have hB₁inf : B₁.Infinite := by
    refine infinite_of_forall_exists_gt fun N ↦ ?_
    have hfreq : ∃ᶠ m in atTop, x (e' m) ∈ U₁ := by
      rw [clusterPt_iff_frequently] at hy₁
      exact (hy₁ U₁ (hU₁o.mem_nhds hy₁U₁)).mono fun _ h ↦ h
    rw [Filter.frequently_atTop] at hfreq
    obtain ⟨m, hm, hxm⟩ := hfreq (N + 1)
    exact ⟨e' m, ⟨(he'_mem m).1, hxm⟩,
      lt_of_lt_of_le (Nat.lt_succ_self N) (hm.trans ((Nat.nth_strictMono hB'inf).id_le m))⟩
  have hcl₀' : closure (x '' B₀) ⊆ V₀ :=
    (closure_mono (by rintro _ ⟨n, hn, rfl⟩; exact hn.2)).trans
      ((closure_minimal hU₀K₀ hK₀c).trans hK₀V₀)
  have hcl₁' : closure (x '' B₁) ⊆ V₁ :=
    (closure_mono (by rintro _ ⟨n, hn, rfl⟩; exact hn.2)).trans
      ((closure_minimal hU₁K₁ hK₁c).trans hK₁V₁)
  exact ⟨B₀, B₁, fun _ h ↦ h.1, fun _ h ↦ h.1, hB₀inf, hB₁inf, hVdisj.mono hcl₀' hcl₁'⟩

/-- Every strictly almost decreasing family of infinite subsets of `ℕ` indexed by a proper initial
segment `Iio α` of `towerLength.ToType` admits an infinite pseudo-intersection. -/
private theorem exists_pseudoIntersection_Iio_towerLength (α : towerLength.ToType)
    {T : Iio α → Set ℕ} (hinf : ∀ β, (T β).Infinite)
    (hanti : ∀ β₁ β₂ : Iio α, β₁ ≤ β₂ → T β₂ ⊆* T β₁)
    (hstrict : ∀ β₁ β₂ : Iio α, β₁ < β₂ → (T β₁ \ T β₂).Infinite) :
    ∃ Y : Set ℕ, Y.Infinite ∧ ∀ β : Iio α, Y ⊆* T β := by
  by_contra hno
  push Not at hno
  have hT : IsTower T := {
    infinite := hinf
    almostSubset_of_le := fun _ _ h ↦ hanti _ _ h
    infinite_sdiff_of_lt := fun _ _ h ↦ hstrict _ _ h
    exists_not_almostSubset := hno
  }
  have hle : 𝔱 ≤ #(Iio α) := towerNumber_le_mk hT
  have hlt : #(Iio α) < 𝔱 := by
    have hord : towerOrd α < Cardinal.ord 𝔱 := ord_towerNumber.symm ▸ towerOrd_lt_towerLength α
    have hcard : (towerOrd α).card < 𝔱 := Cardinal.lt_ord.1 hord
    have hsub : #(Iio α) ≤ #(towerOrd α).ToType := by
      refine Cardinal.mk_le_of_injective (f := fun β : Iio α ↦
        Ordinal.ToType.mk ⟨towerOrd β.val, towerOrd_lt_towerOrd.2 (mem_Iio.1 β.property)⟩) ?_
      intro β₁ β₂ hEq
      have h1 := Ordinal.ToType.mk.injective hEq
      exact Subtype.ext (towerOrd_injective (Subtype.mk.inj h1))
    rw [Cardinal.mk_toType] at hsub
    exact lt_of_le_of_lt hsub hcard
  exact (not_lt_of_ge hle) hlt

private lemma isSuccLimit_towerLength : Order.IsSuccLimit towerLength := by
  rw [← ord_towerNumber]
  exact Cardinal.isSuccLimit_ord aleph0_lt_towerNumber.le

private def towerBot : towerLength.ToType :=
  Ordinal.ToType.mk ⟨0, isSuccLimit_towerLength.bot_lt⟩

private def towerSucc (α : towerLength.ToType) : towerLength.ToType :=
  Ordinal.ToType.mk ⟨Order.succ (towerOrd α),
    isSuccLimit_towerLength.succ_lt (towerOrd_lt_towerLength α)⟩

private lemma towerBot_le (α : towerLength.ToType) : towerBot ≤ α := by
  rw [← towerOrd_le_towerOrd]
  simp [towerBot]

private lemma lt_towerSucc (α : towerLength.ToType) : α < towerSucc α := by
  rw [← towerOrd_lt_towerOrd]
  simp [towerSucc]

private lemma towerSucc_le_iff {α β : towerLength.ToType} : towerSucc α ≤ β ↔ α < β := by
  rw [← towerOrd_le_towerOrd, ← towerOrd_lt_towerOrd]
  simp [towerSucc]

private lemma towerSucc_injective : Injective towerSucc := by
  intro α β hEq
  have h1 := congrArg towerOrd hEq
  simp only [towerSucc, towerOrd_mk] at h1
  exact towerOrd_injective (Order.succ_injective h1)

/-- The tail cluster set of a sequence `x : ℕ → X` along a subset `B ⊆ ℕ`. -/
private def tailCluster {X : Type u} [TopologicalSpace X] (x : ℕ → X) (B : Set ℕ) : Set X :=
  ⋂ n : ℕ, closure (x '' (B ∩ Ici n))

private lemma isClosed_tailCluster {X : Type u} [TopologicalSpace X] (x : ℕ → X) (B : Set ℕ) :
    IsClosed (tailCluster x B) :=
  isClosed_iInter fun _ ↦ isClosed_closure

private lemma tailCluster_nonempty {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (x : ℕ → X) {B : Set ℕ} (hB : B.Infinite) : (tailCluster x B).Nonempty := by
  refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n : ℕ ↦ closure (x '' (B ∩ Ici n)))
    (fun n ↦ closure_mono (image_mono
      (inter_subset_inter_right B (Ici_subset_Ici.2 (Nat.le_succ n)))))
    (fun n ↦ ?_) (isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  obtain ⟨k, hkB, hkn⟩ := hB.exists_gt n
  exact ⟨x k, subset_closure ⟨k, ⟨hkB, hkn.le⟩, rfl⟩⟩

private lemma tailCluster_mono {X : Type u} [TopologicalSpace X] (x : ℕ → X)
    {B C : Set ℕ} (hBC : B ⊆* C) : tailCluster x B ⊆ tailCluster x C := fun y hy ↦ by
  rw [tailCluster, mem_iInter] at hy ⊢
  intro m
  obtain ⟨N, hN⟩ := hBC.bddAbove
  have hsub : B ∩ Ici (max m (N + 1)) ⊆ C ∩ Ici m := fun n ⟨hnB, hnle⟩ ↦
    ⟨by by_contra hnC; have := hN ⟨hnB, hnC⟩; have := (le_max_right m (N + 1)).trans hnle; omega,
     (le_max_left m (N + 1)).trans hnle⟩
  exact closure_mono (image_mono hsub) (hy (max m (N + 1)))

private lemma tailCluster_subset_closure {X : Type u} [TopologicalSpace X] (x : ℕ → X) (B : Set ℕ) :
    tailCluster x B ⊆ closure (x '' B) := fun _ hy ↦
  closure_mono (image_mono inter_subset_left) (mem_iInter.1 hy 0)

private lemma exists_no_conv_subseq {X : Type u} [TopologicalSpace X] (hns : ¬SeqCompactSpace X) :
    ∃ x : ℕ → X, ∀ (y : X) (φ : ℕ → ℕ), StrictMono φ → ¬Tendsto (x ∘ φ) atTop (𝓝 y) := by
  by_contra h
  push Not at h
  apply hns
  rw [seqCompactSpace_iff]
  intro x _
  obtain ⟨y, φ, hφ, hy⟩ := h x
  exact ⟨y, mem_univ y, φ, hφ, hy⟩

end TowerSeqCompact

/-- **Sharp ZFC cardinality lower bound for non-sequentially-compact compacta**: every compact
Hausdorff space that is not sequentially compact has cardinality at least `2 ^ 𝔱` (generalizing
`2 ^ ℵ₁ ≤ |X|` to the tower number `𝔱`). -/
theorem two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hns : ¬SeqCompactSpace X) :
    (2 : Cardinal.{u}) ^ Cardinal.lift.{u, 0} 𝔱 ≤ #X := by
  classical
  obtain ⟨x, hxno⟩ := exists_no_conv_subseq hns
  let I := towerLength.ToType
  let restrict : I → (I → Bool) → (I → Bool) := fun α f β ↦ if β < α then f β else false
  let splitPair : Set ℕ → Set ℕ × Set ℕ := fun B ↦
    if hB : B.Infinite then
      let h := exists_disjoint_closure_split hxno hB
      (h.choose, h.choose_spec.choose)
    else (∅, ∅)
  have hsplit_spec : ∀ {B : Set ℕ}, B.Infinite →
      (splitPair B).1 ⊆ B ∧ (splitPair B).2 ⊆ B ∧
      (splitPair B).1.Infinite ∧ (splitPair B).2.Infinite ∧
      Disjoint (closure (x '' (splitPair B).1)) (closure (x '' (splitPair B).2)) := by
    intro B hB
    dsimp only [splitPair]
    rw [dite_eq_left_of_eq_true (eq_true hB)]
    exact (exists_disjoint_closure_split hxno hB).choose_spec.choose_spec
  let A : I → (I → Bool) → Set ℕ :=
    wellFounded_lt.fix fun α rec f ↦
      let f' := restrict α f
      if h0 : α = towerBot then Set.univ
      else if hsucc : ∃ β : I, α = towerSucc β then
        let β := hsucc.choose
        have hβα : β < α := hsucc.choose_spec ▸ lt_towerSucc β
        let B := rec β hβα f'
        if f' β then (splitPair B).2 else (splitPair B).1
      else
        let T : Iio α → Set ℕ := fun β ↦ rec β.val β.property f'
        if h : (∀ β : Iio α, (T β).Infinite) ∧
            (∀ β₁ β₂ : Iio α, β₁ ≤ β₂ → T β₂ ⊆* T β₁) ∧
            (∀ β₁ β₂ : Iio α, β₁ < β₂ → (T β₁ \ T β₂).Infinite) then
          (exists_pseudoIntersection_Iio_towerLength α h.1 h.2.1 h.2.2).choose
        else ∅
  have hA_dep : ∀ (α : I) (f g : I → Bool), (∀ β < α, f β = g β) → A α f = A α g := by
    intro α f g hfg
    have hres : restrict α f = restrict α g := funext fun β ↦ by
      dsimp only [restrict]; split_ifs with hβα
      · exact hfg β hβα
      · rfl
    dsimp only [A]; rw [WellFounded.fix_eq]; simp only [hres]
  have hA_succ : ∀ (β : I) (f : I → Bool),
      A (towerSucc β) f = if f β then (splitPair (A β f)).2 else (splitPair (A β f)).1 := by
    intro β f
    have h0 : towerSucc β ≠ towerBot := ne_of_gt (lt_of_le_of_lt (towerBot_le β) (lt_towerSucc β))
    have hsucc : ∃ γ : I, towerSucc β = towerSucc γ := ⟨β, rfl⟩
    have hγ : hsucc.choose = β := towerSucc_injective hsucc.choose_spec.symm
    have hres : A β (restrict (towerSucc β) f) = A β f :=
      hA_dep β _ _ fun δ hδ ↦ by
        simp only [restrict, hδ.trans (lt_towerSucc β), ↓reduceIte]
    have hfβ : restrict (towerSucc β) f β = f β := by
      simp only [restrict, lt_towerSucc β, ↓reduceIte]
    dsimp only [A]
    rw [WellFounded.fix_eq, dite_eq_right_of_eq_false (eq_false h0),
      dite_eq_left_of_eq_true (eq_true hsucc)]
    simp only [hγ, hfβ]
    change (if f β then (splitPair (A β (restrict (towerSucc β) f))).2
        else (splitPair (A β (restrict (towerSucc β) f))).1) = _
    rw [hres]
  have hA_props : ∀ (α : I) (f : I → Bool),
      (A α f).Infinite ∧ (∀ β ≤ α, A α f ⊆* A β f) ∧ (∀ β < α, (A β f \ A α f).Infinite) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro f
      by_cases h0 : α = towerBot
      · subst h0
        have hEq : A towerBot f = Set.univ := by
          dsimp only [A]; rw [WellFounded.fix_eq]; simp
        rw [hEq]
        refine ⟨infinite_univ, fun β hβ ↦ ?_, fun β hβ ↦ ?_⟩
        · have : β = towerBot := le_antisymm hβ (towerBot_le β)
          subst this; exact hEq.symm ▸ AlmostSubset.rfl
        · exact False.elim ((not_lt_of_ge (towerBot_le β)) hβ)
      · by_cases hsucc : ∃ β : I, α = towerSucc β
        · rcases hsucc with ⟨β, rfl⟩
          have hβα : β < towerSucc β := lt_towerSucc β
          have hβih := ih β hβα f
          have hsp := hsplit_spec hβih.1
          have hdisj12 : Disjoint (splitPair (A β f)).1 (splitPair (A β f)).2 :=
            disjoint_left.2 fun k hk1 hk2 ↦
              disjoint_left.1 hsp.2.2.2.2 (subset_closure ⟨k, hk1, rfl⟩)
                (subset_closure ⟨k, hk2, rfl⟩)
          have hsub : A (towerSucc β) f ⊆ A β f := by
            rw [hA_succ β f]; cases f β
            · exact hsp.1
            · exact hsp.2.1
          have hsdiff_inf : (A β f \ A (towerSucc β) f).Infinite := by
            rw [hA_succ β f]; cases f β
            · exact hsp.2.2.2.1.mono fun k hk ↦ ⟨hsp.2.1 hk, disjoint_right.1 hdisj12 hk⟩
            · exact hsp.2.2.1.mono fun k hk ↦ ⟨hsp.1 hk, disjoint_left.1 hdisj12 hk⟩
          refine ⟨?_, fun γ hγ ↦ ?_, fun γ hγ ↦ ?_⟩
          · rw [hA_succ β f]; cases f β
            · exact hsp.2.2.1
            · exact hsp.2.2.2.1
          · rcases hγ.eq_or_lt with rfl | hγlt
            · exact AlmostSubset.rfl
            · have hγβ : γ ≤ β := by
                by_contra hlt; push Not at hlt
                exact (not_lt_of_ge (towerSucc_le_iff.2 hlt)) hγlt
              exact (almostSubset_of_subset hsub).trans (hβih.2.1 γ hγβ)
          · have hγβ : γ ≤ β := by
              by_contra hlt; push Not at hlt
              exact (not_lt_of_ge (towerSucc_le_iff.2 hlt)) hγ
            have hfin_drop : (A β f \ A γ f).Finite := almostSubset_iff.1 (hβih.2.1 γ hγβ)
            have hinf_sub : ((A β f \ A (towerSucc β) f) \ (A β f \ A γ f)).Infinite :=
              hsdiff_inf.sdiff hfin_drop
            refine Set.Infinite.mono ?_ hinf_sub
            intro k hk
            exact ⟨by by_contra hnot; exact hk.2 ⟨hk.1.1, hnot⟩, hk.1.2⟩
        · have hres_eq : ∀ β : Iio α, A β.val (restrict α f) = A β.val f := fun β ↦
            hA_dep β.val _ _ fun δ hδ ↦ by
              simp only [restrict, hδ.trans β.property, ↓reduceIte]
          have hok : (∀ β : Iio α, (A β.val (restrict α f)).Infinite) ∧
              (∀ β₁ β₂ : Iio α, β₁ ≤ β₂ → A β₂.val (restrict α f) ⊆* A β₁.val (restrict α f)) ∧
              (∀ β₁ β₂ : Iio α, β₁ < β₂ →
                (A β₁.val (restrict α f) \ A β₂.val (restrict α f)).Infinite) :=
            ⟨fun β ↦ (ih β.val β.property (restrict α f)).1,
             fun β₁ β₂ hle ↦ (ih β₂.val β₂.property (restrict α f)).2.1 β₁.val hle,
             fun β₁ β₂ hlt ↦ (ih β₂.val β₂.property (restrict α f)).2.2 β₁.val hlt⟩
          have hAeq : A α f =
              (exists_pseudoIntersection_Iio_towerLength α hok.1 hok.2.1 hok.2.2).choose := by
            dsimp only [A]
            rw [WellFounded.fix_eq, dite_eq_right_of_eq_false (eq_false h0),
              dite_eq_right_of_eq_false (eq_false hsucc)]
            exact dite_eq_left_of_eq_true (eq_true hok)
          have hspec :=
            (exists_pseudoIntersection_Iio_towerLength α hok.1 hok.2.1 hok.2.2).choose_spec
          refine ⟨hAeq ▸ hspec.1, fun β hβ ↦ ?_, fun β hβ ↦ ?_⟩
          · rcases hβ.eq_or_lt with rfl | hβlt
            · exact AlmostSubset.rfl
            · rw [hAeq]; simpa only [hres_eq ⟨β, hβlt⟩] using hspec.2 ⟨β, hβlt⟩
          · have hβs_lt : towerSucc β < α := by
              rcases lt_or_eq_of_le (towerSucc_le_iff.2 hβ) with hlt | hEq
              · exact hlt
              · exact (hsucc ⟨β, hEq.symm⟩).elim
            have h1 : (A β f \ A (towerSucc β) f).Infinite :=
              (ih (towerSucc β) hβs_lt f).2.2 β (lt_towerSucc β)
            have h2 : (A α f \ A (towerSucc β) f).Finite := by
              rw [hAeq]
              exact almostSubset_iff.1 (by
                simpa only [hres_eq ⟨towerSucc β, hβs_lt⟩] using hspec.2 ⟨towerSucc β, hβs_lt⟩)
            have hinf_sub : ((A β f \ A (towerSucc β) f) \ (A α f \ A (towerSucc β) f)).Infinite :=
              h1.sdiff h2
            refine Set.Infinite.mono ?_ hinf_sub
            intro k hk
            exact ⟨hk.1.1, fun hka ↦ hk.2 ⟨hka, hk.1.2⟩⟩
  -- Build distinct cluster points for each branch `f : I → Bool`.
  have hbranch : ∀ f : I → Bool, (⋂ α : I, tailCluster x (A α f)).Nonempty := fun f ↦
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun α : I ↦ tailCluster x (A α f))
      (fun α₁ α₂ ↦ ⟨max α₁ α₂,
        tailCluster_mono x ((hA_props (max α₁ α₂) f).2.1 α₁ (le_max_left _ _)),
        tailCluster_mono x ((hA_props (max α₁ α₂) f).2.1 α₂ (le_max_right _ _))⟩)
      (fun α ↦ tailCluster_nonempty x (hA_props α f).1)
      (fun α ↦ (isClosed_tailCluster x (A α f)).isCompact)
      (fun α ↦ isClosed_tailCluster x (A α f))
  choose y hy using hbranch
  have hy_inj : Injective y := by
    intro f g hfg
    by_contra hne
    have hdiff : {α : I | f α ≠ g α}.Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      apply hne
      funext α
      by_contra hα
      have : α ∈ {α : I | f α ≠ g α} := hα
      rw [hemp] at this
      exact this
    let γ : I := wellFounded_lt.min _ hdiff
    have hγne : f γ ≠ g γ := wellFounded_lt.min_mem _ hdiff
    have hlt_eq : ∀ β < γ, f β = g β := fun β hβ ↦ by
      by_contra hβne
      exact wellFounded_lt.not_lt_min _ hβne hβ
    have hAγ : A γ f = A γ g := hA_dep γ f g hlt_eq
    have hsp := hsplit_spec (hA_props γ f).1
    have hyf : y f ∈ closure (x '' A (towerSucc γ) f) :=
      tailCluster_subset_closure x _ (mem_iInter.1 (hy f) (towerSucc γ))
    have hyg : y g ∈ closure (x '' A (towerSucc γ) g) :=
      tailCluster_subset_closure x _ (mem_iInter.1 (hy g) (towerSucc γ))
    rw [hA_succ γ f] at hyf
    rw [hA_succ γ g, ← hAγ] at hyg
    rw [hfg] at hyf
    cases hfγ : f γ <;> cases hgγ : g γ
    · exact hγne (hfγ.trans hgγ.symm)
    · simp only [hfγ, hgγ, Bool.false_eq_true, ↓reduceIte] at hyf hyg
      exact (disjoint_left.1 hsp.2.2.2.2) hyf hyg
    · simp only [hfγ, hgγ, Bool.false_eq_true, ↓reduceIte] at hyf hyg
      exact (disjoint_left.1 hsp.2.2.2.2) hyg hyf
    · exact hγne (hfγ.trans hgγ.symm)
  have hlift : Cardinal.lift.{u, 0} #(I → Bool) ≤ Cardinal.lift.{0, u} #X :=
    Cardinal.lift_mk_le'.2 ⟨⟨y, hy_inj⟩⟩
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool,
    mk_toType_towerLength, Cardinal.lift_uzero, Cardinal.lift_power, Cardinal.lift_ofNat] at hlift
  exact hlift

/-- Under `𝔱 = 𝔠`, every compact Hausdorff space of cardinality at most `𝔠` is sequentially
compact. -/
theorem towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (ht : TopologyByExample.towerNumber = Cardinal.continuum)
    (hcard : CardinalityAtMostContinuum X) : SeqCompactSpace X := by
  by_contra hns
  have h1 := two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact hns
  rw [ht, Cardinal.lift_continuum] at h1
  exact not_lt_of_ge (h1.trans hcard) (Cardinal.cantor 𝔠)

/-- Under `𝔭 = 𝔠`, every compact Hausdorff space of cardinality at most `𝔠` is sequentially
compact. -/
theorem pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hp : CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum)
    (hcard : CardinalityAtMostContinuum X) : SeqCompactSpace X :=
  towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
    (CardinalCharacteristics.towerNumber_eq_continuum_of_p_eq_c hp) hcard

/-- Under `MA(σ-centred)`, every compact Hausdorff space of cardinality at most `𝔠` is sequentially
compact. -/
theorem maSigmaCentred_compact_t2_cardAtMostContinuum_seqCompact {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hcard : CardinalityAtMostContinuum X) : SeqCompactSpace X :=
  pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
    (SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hMA) hcard

/-- Under `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff space of cardinality at most `𝔠` is sequentially
compact. -/
theorem not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum))
    (hcard : CardinalityAtMostContinuum X) : SeqCompactSpace X := by
  by_contra hns
  have h1 := two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact hns
  have h2 : (2 : Cardinal.{u}) ^ Cardinal.lift.{u, 0} (aleph 1) ≤ #X :=
    (Cardinal.power_le_power_left two_ne_zero
      (Cardinal.lift_le.2 aleph_one_le_towerNumber)).trans h1
  have hle : (2 : Cardinal.{0}) ^ aleph 1 ≤ 𝔠 := Cardinal.lift_le.1 (by
    simpa only [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] using
      h2.trans hcard)
  have hge : (𝔠 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ aleph 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero Cardinal.aleph0_lt_aleph_one.le
  exact h (le_antisymm hle hge)

end TopologyByExample.CompactHausdorff

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
section _Consolidated_002

/-!
# Batch 9 literature exclusion theorems for compact Hausdorff spaces

This file formalizes exclusion theorems for compact Hausdorff spaces — in particular completely
normal ccc compacta and Corson compacta — across ZFC, `2^{ℵ₁} ≠ 𝔠` (and its strengthenings `CH`
and `◇`), and `MA(ℵ₁)`:

1. **Šapirovskiĭ's bounds for completely normal ccc compacta (ZFC)**:
   * `compact_t2_completelyNormal_ccc_weightAtMostContinuum`: every compact Hausdorff completely
     normal space satisfying the countable chain condition has weight at most `𝔠`.
   * `weightAtMostContinuum_ccc_card_regularOpen_le_continuum` and
     `compact_t2_completelyNormal_ccc_card_regularOpen_le_continuum`: every ccc space of weight at
     most `𝔠` — and hence every compact Hausdorff completely normal ccc space — has at most `𝔠`
     regular open sets.
2. **Countable spread and hereditary Lindelöfness of Corson compacta under `2^{ℵ₁} ≠ 𝔠`**:
   * `two_pow_mk_discrete_le_card_regularOpen_of_completelyNormal` (ZFC): in any completely normal
     space, every discrete subset `D` satisfies `2 ^ #D ≤ |RO(X)|`.
   * `compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c`: under
     `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff completely normal ccc space has countable spread (every
     discrete subspace is countable).
   * `not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight` (and its `CH`
     corollary): under `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff completely normal ccc space has
     countable tightness (combining countable spread with Arhangel'skiĭ's free-sequence theorem).
   * `exists_uncountable_discrete_of_hereditarilyMetaLindelof_not_hereditarilyLindelof` and
     `corsonCompact_hereditarilyLindelof_of_discrete_countable` (ZFC): via Yakovlev's theorem,
     every Corson compactum of countable spread is hereditarily Lindelöf.
   * `not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof`,
     `not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal`, and
     `not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact` (with `CH`
     and `◇` corollaries): under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is
     hereditarily Lindelöf, perfectly normal, and hereditarily paracompact.
3. **Hereditary paracompactness reduction and `MA(ℵ₁)` for ccc Corson compacta**:
   * `hereditarilyParacompactSpace_iff_open_paracompact` (ZFC): a space is hereditarily paracompact
     if and only if every open subspace is paracompact.
   * `maAlephOne_corsonCompact_ccc_metrizable`,
     `maAlephOne_corsonCompact_ccc_perfectlyNormal`, and
     `maAlephOne_corsonCompact_ccc_hereditarilyParacompact`: under `MA(ℵ₁)`, every ccc Corson
     compactum is metrizable (hence perfectly normal and hereditarily paracompact).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

/-! ## Part 1: Šapirovskiĭ's weight and regular-open bounds (ZFC) -/

/-- In a ccc space, every family of open sets contains a countable subfamily whose union is dense
in the union of the whole family. -/
private theorem ccc_exists_countable_dense_subfamily_b9 {X : Type u} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {𝒰 : Set (Set X)} (h𝒰o : ∀ U ∈ 𝒰, IsOpen U) :
    ∃ 𝒞 ⊆ 𝒰, 𝒞.Countable ∧ ⋃₀ 𝒰 ⊆ closure (⋃₀ 𝒞) := by
  classical
  let Good : Set (Set X) := {V : Set X | IsOpen V ∧ V.Nonempty ∧ ∃ U ∈ 𝒰, V ⊆ U}
  obtain ⟨M, ⟨hMG, hMdisj⟩, hMmax⟩ :=
    zorn_subset {M : Set (Set X) | M ⊆ Good ∧ M.PairwiseDisjoint id} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun M hMc ↦ (hc hMc).1, ?_⟩,
        fun M hMc ↦ subset_sUnion_of_mem hMc⟩
      intro U₁ hU₁ U₂ hU₂ hne
      rcases mem_sUnion.1 hU₁ with ⟨M₁, hM₁c, hU₁M₁⟩
      rcases mem_sUnion.1 hU₂ with ⟨M₂, hM₂c, hU₂M₂⟩
      rcases hchain.total hM₁c hM₂c with h12 | h21
      · exact (hc hM₂c).2 (h12 hU₁M₁) hU₂M₂ hne
      · exact (hc hM₁c).2 hU₁M₁ (h21 hU₂M₂) hne
  have hMc : M.Countable := hccc M (fun V hVM ↦ ⟨(hMG hVM).1, (hMG hVM).2.1⟩) hMdisj
  have hpick : ∀ V : M, ∃ U ∈ 𝒰, V.val ⊆ U := fun V ↦ (hMG V.property).2.2
  choose Uof hUof𝒰 hVsubU using hpick
  let 𝒞 : Set (Set X) := range Uof
  have h𝒞c : 𝒞.Countable := by
    have : Countable M := hMc.to_subtype
    exact countable_range Uof
  refine ⟨𝒞, by rintro _ ⟨V, rfl⟩; exact hUof𝒰 V, h𝒞c, fun x hx ↦ ?_⟩
  rcases mem_sUnion.1 hx with ⟨U, hU𝒰, hxU⟩
  rw [mem_closure_iff]
  intro O hOo hxO
  by_contra hno
  let V : Set X := O ∩ U
  have hVgood : V ∈ Good := ⟨hOo.inter (h𝒰o U hU𝒰), ⟨x, hxO, hxU⟩, U, hU𝒰, inter_subset_right⟩
  have hdisj : ∀ W ∈ M, Disjoint V W := fun W hWM ↦ by
    rw [disjoint_left]
    intro y hyV hyW
    have hy𝒞 : y ∈ ⋃₀ 𝒞 := mem_sUnion.2 ⟨Uof ⟨W, hWM⟩, ⟨⟨W, hWM⟩, rfl⟩, hVsubU ⟨W, hWM⟩ hyW⟩
    exact hno ⟨y, hyV.1, hy𝒞⟩
  have hM' : insert V M ⊆ Good ∧ (insert V M).PairwiseDisjoint id := by
    refine ⟨insert_subset hVgood hMG, ?_⟩
    rw [pairwiseDisjoint_insert]
    exact ⟨hMdisj, fun W hWM _ ↦ hdisj W hWM⟩
  have hVM : V ∈ M := (hMmax hM' (subset_insert V M)) (mem_insert V M)
  have hx𝒞 : x ∈ ⋃₀ 𝒞 := mem_sUnion.2 ⟨Uof ⟨V, hVM⟩, ⟨⟨V, hVM⟩, rfl⟩, hVsubU ⟨V, hVM⟩ ⟨hxO, hxU⟩⟩
  exact hno ⟨x, hxO, hx𝒞⟩

/-- **Šapirovskiĭ's weight bound for completely normal ccc compacta (ZFC)**: every compact
Hausdorff completely normal space satisfying the countable chain condition has weight at most
`𝔠`. -/
theorem compact_t2_completelyNormal_ccc_weightAtMostContinuum {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : WeightAtMostContinuum X :=
  compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum hccc
    (fun hβ ↦ containsBetaNat_not_completelyNormal (X := X) (h := hβ) inferInstance)

/-- Every ccc space of weight at most `𝔠` has at most `𝔠` regular open sets (ZFC). -/
theorem weightAtMostContinuum_ccc_card_regularOpen_le_continuum {X : Type u} [TopologicalSpace X]
    [hw : WeightAtMostContinuum X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    #{U : Set X // interior (closure U) = U} ≤ Cardinal.lift.{u, 0} Cardinal.continuum := by
  classical
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := hw.out
  let regOpen : (ULift.{u} ℕ → Option ℬ) → Set X := fun f ↦
    interior (closure (⋃ n : ULift.{u} ℕ, match f n with | some B => B.val | none => ∅))
  have hmem_range : ∀ U : {U : Set X // interior (closure U) = U}, U.val ∈ range regOpen := by
    intro U
    have hUo : IsOpen U.val := U.property ▸ isOpen_interior
    let 𝒰 : Set (Set X) := {B ∈ ℬ | B ⊆ U.val}
    have h𝒰o : ∀ B ∈ 𝒰, IsOpen B := fun B hB ↦ hℬbasis.isOpen hB.1
    have h𝒰cov : ⋃₀ 𝒰 = U.val := by
      refine Subset.antisymm (sUnion_subset fun B hB ↦ hB.2) fun x hxU ↦ ?_
      obtain ⟨B, hBℬ, hxB, hBU⟩ := hℬbasis.exists_subset_of_mem_open hxU hUo
      exact mem_sUnion.2 ⟨B, ⟨hBℬ, hBU⟩, hxB⟩
    obtain ⟨𝒞, h𝒞𝒰, h𝒞c, h𝒞dense⟩ := ccc_exists_countable_dense_subfamily_b9 hccc h𝒰o
    have hclEq : closure (⋃₀ 𝒞) = closure U.val := by
      apply Subset.antisymm
      · exact closure_mono (sUnion_subset fun B hB ↦ (h𝒞𝒰 hB).2)
      · exact closure_minimal (h𝒰cov ▸ h𝒞dense) isClosed_closure
    have hf_ex : ∃ f : ULift.{u} ℕ → Option ℬ,
        (⋃ n : ULift.{u} ℕ, match f n with | some B => B.val | none => ∅) = ⋃₀ 𝒞 := by
      by_cases h𝒞ne : 𝒞.Nonempty
      · have : Countable 𝒞 := h𝒞c.to_subtype
        have : Nonempty 𝒞 := h𝒞ne.to_subtype
        obtain ⟨enum, henum⟩ := exists_surjective_nat 𝒞
        refine ⟨fun n ↦ some ⟨(enum n.down).val, (h𝒞𝒰 (enum n.down).property).1⟩, ?_⟩
        ext z
        simp only [mem_iUnion, mem_sUnion]
        constructor
        · rintro ⟨n, hz⟩
          exact ⟨(enum n.down).val, (enum n.down).property, hz⟩
        · rintro ⟨B, hB𝒞, hzB⟩
          obtain ⟨k, hk⟩ := henum ⟨B, hB𝒞⟩
          exact ⟨ULift.up k, by rwa [congrArg Subtype.val hk]⟩
      · have h𝒞e : 𝒞 = ∅ := not_nonempty_iff_eq_empty.1 h𝒞ne
        subst h𝒞e
        exact ⟨fun _ ↦ none, by simp⟩
    obtain ⟨f, hfEq⟩ := hf_ex
    refine ⟨f, ?_⟩
    change interior (closure _) = U.val
    rw [hfEq, hclEq, U.property]
  choose φ hφ using hmem_range
  have hφ_inj : Injective φ := fun U₁ U₂ hEq ↦ Subtype.ext <| by
    rw [← hφ U₁, ← hφ U₂, hEq]
  have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
  have hOpt : #(Option ℬ) ≤ (𝔠 : Cardinal.{u}) := by
    rw [Cardinal.mk_option]
    calc
      #ℬ + 1 ≤ 𝔠 + 𝔠 :=
        add_le_add hℬcard (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le
  rw [Cardinal.lift_continuum]
  calc
    #{U : Set X // interior (closure U) = U} ≤ #(ULift.{u} ℕ → Option ℬ) :=
      Cardinal.mk_le_of_injective hφ_inj
    _ = #(Option ℬ) ^ #(ULift.{u} ℕ) := by
      rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    _ = #(Option ℬ) ^ (ℵ₀ : Cardinal.{u}) := by rw [hnat]
    _ ≤ (𝔠 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) := Cardinal.power_le_power_right hOpt
    _ = (2 ^ (ℵ₀ : Cardinal.{u})) ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ ((ℵ₀ : Cardinal.{u}) * ℵ₀) := by rw [← Cardinal.power_mul]
    _ = 2 ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mul_eq_self le_rfl]
    _ = (𝔠 : Cardinal.{u}) := Cardinal.two_power_aleph0

/-- **Šapirovskiĭ's regular-open bound (ZFC)**: every compact Hausdorff completely normal space
satisfying the countable chain condition has at most `𝔠` regular open sets. -/
theorem compact_t2_completelyNormal_ccc_card_regularOpen_le_continuum {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    #{U : Set X // interior (closure U) = U} ≤ Cardinal.lift.{u, 0} Cardinal.continuum := by
  have : WeightAtMostContinuum X :=
    compact_t2_completelyNormal_ccc_weightAtMostContinuum hccc
  exact weightAtMostContinuum_ccc_card_regularOpen_le_continuum hccc

/-! ## Part 2: Complete normality, countable spread, and Corson compacta under `2^{ℵ₁} ≠ 𝔠` -/

/-- For any set `U`, `interior (closure U)` is regular open. -/
private lemma interior_closure_regularOpen {X : Type u} [TopologicalSpace X] (U : Set X) :
    interior (closure (interior (closure U))) = interior (closure U) := by
  apply Subset.antisymm
  · exact interior_mono (closure_minimal interior_subset isClosed_closure)
  · exact interior_maximal subset_closure isOpen_interior

/-- In any completely normal space `X`, every discrete subset `D` satisfies
`2 ^ #D ≤ |RO(X)|` (ZFC). -/
theorem two_pow_mk_discrete_le_card_regularOpen_of_completelyNormal {X : Type u}
    [TopologicalSpace X] [hcn : CompletelyNormalSpace X] {D : Set X} [hdisc : DiscreteTopology D] :
    (2 : Cardinal.{u}) ^ #D ≤ #{U : Set X // interior (closure U) = U} := by
  classical
  have hiso : ∀ d : D, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = {d} := fun d ↦
    isOpen_induced_iff.1 (isOpen_discrete ({d} : Set D))
  choose Oof hOof hOeq using hiso
  have hsep : ∀ A : Set D, ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ Subtype.val '' A ⊆ U ∧ Subtype.val '' Aᶜ ⊆ V ∧ Disjoint U V := by
    intro A
    have h1 : Disjoint (closure (Subtype.val '' A)) (Subtype.val '' Aᶜ) := by
      rw [disjoint_left]
      rintro _ hx ⟨d, hd, rfl⟩
      have hdO : d.val ∈ Oof d := by
        have : d ∈ Subtype.val ⁻¹' Oof d := (hOeq d).symm ▸ mem_singleton d
        exact this
      obtain ⟨y, hyO, ⟨a, haA, rfl⟩⟩ := mem_closure_iff.1 hx (Oof d) (hOof d) hdO
      have had : a = d := mem_singleton_iff.1 (hOeq d ▸ hyO)
      exact hd (had ▸ haA)
    have h2 : Disjoint (Subtype.val '' A) (closure (Subtype.val '' Aᶜ)) := by
      rw [disjoint_left]
      rintro _ ⟨a, haA, rfl⟩ hx
      have haO : a.val ∈ Oof a := by
        have : a ∈ Subtype.val ⁻¹' Oof a := (hOeq a).symm ▸ mem_singleton a
        exact this
      obtain ⟨y, hyO, ⟨d, hdAc, rfl⟩⟩ := mem_closure_iff.1 hx (Oof a) (hOof a) haO
      have hda : d = a := mem_singleton_iff.1 (hOeq a ▸ hyO)
      exact hdAc (hda.symm ▸ haA)
    have hdisj := hcn.completely_normal h1 h2
    obtain ⟨S, hS, T, hT, hST⟩ := Filter.disjoint_iff.1 hdisj
    refine ⟨interior S, interior T, isOpen_interior, isOpen_interior, ?_, ?_,
      hST.mono interior_subset interior_subset⟩
    · intro x hx
      exact mem_interior_iff_mem_nhds.2 (mem_nhdsSet_iff_forall.1 hS x hx)
    · intro x hx
      exact mem_interior_iff_mem_nhds.2 (mem_nhdsSet_iff_forall.1 hT x hx)
  choose Uof Vof hUo hVo hAU hAV hUV using hsep
  let φ : Set D → {U : Set X // interior (closure U) = U} :=
    fun A ↦ ⟨interior (closure (Uof A)), interior_closure_regularOpen (Uof A)⟩
  have hφ_inj : Injective φ := by
    intro A₁ A₂ hEq
    have hW : interior (closure (Uof A₁)) = interior (closure (Uof A₂)) := congrArg Subtype.val hEq
    have hsub : ∀ {B₁ B₂ : Set D},
        interior (closure (Uof B₁)) = interior (closure (Uof B₂)) → B₁ ⊆ B₂ := by
      intro B₁ B₂ hEqB d hd₁
      by_contra hd₂
      have hmem₁ : d.val ∈ interior (closure (Uof B₁)) :=
        interior_maximal subset_closure (hUo B₁) (hAU B₁ ⟨d, hd₁, rfl⟩)
      have hmem₂ : d.val ∈ closure (Uof B₂) := interior_subset (hEqB ▸ hmem₁)
      have hmemV : d.val ∈ Vof B₂ := hAV B₂ ⟨d, hd₂, rfl⟩
      exact disjoint_left.1 ((hUV B₂).closure_left (hVo B₂)) hmem₂ hmemV
    exact Subset.antisymm (hsub hW) (hsub hW.symm)
  calc
    (2 : Cardinal.{u}) ^ #D = #(Set D) := (Cardinal.mk_set (α := D)).symm
    _ ≤ #{U : Set X // interior (closure U) = U} := Cardinal.mk_le_of_injective hφ_inj

/-- Under `2^{ℵ₁} ≠ 𝔠`, every discrete subset of a compact Hausdorff completely normal ccc space
is countable (countable spread). -/
theorem compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum))
    {D : Set X} [DiscreteTopology D] : D.Countable := by
  by_contra hnc
  have hgt : (ℵ₀ : Cardinal.{u}) < #D := by
    by_contra hle
    exact hnc (Cardinal.le_aleph0_iff_set_countable.1 (not_lt.1 hle))
  have hale1 : Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤ #D := by
    have hsucc : Order.succ (ℵ₀ : Cardinal.{u}) ≤ #D := Order.succ_le_of_lt hgt
    have hEq : Order.succ (ℵ₀ : Cardinal.{u}) = Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
      rw [← Cardinal.succ_aleph0, Cardinal.lift_succ, Cardinal.lift_aleph0]
    exact hEq ▸ hsucc
  have hbound : (2 : Cardinal.{u}) ^ Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤
      Cardinal.lift.{u, 0} Cardinal.continuum :=
    (Cardinal.power_le_power_left two_ne_zero hale1).trans <|
      (two_pow_mk_discrete_le_card_regularOpen_of_completelyNormal (D := D)).trans
        (compact_t2_completelyNormal_ccc_card_regularOpen_le_continuum hccc)
  have hle : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 ≤ 𝔠 := Cardinal.lift_le.1 (by
    simpa only [Cardinal.lift_power, Cardinal.lift_ofNat] using hbound)
  have hge : (𝔠 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero Cardinal.aleph0_lt_aleph_one.le
  exact h (le_antisymm hle hge)

/-- Under `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff completely normal space satisfying the countable
chain condition is countably tight (combining Šapirovskiĭ's regular-open bound, countable spread,
and Arhangel'skiĭ's free-sequence theorem). -/
theorem not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    CountablyTightSpace X := by
  by_contra hnt
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hnt
  have hx_not_cl : ∀ α : OmegaOne, x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := by
    intro α hmem
    have hsplit : x '' {β : OmegaOne | β ≠ α} = (x '' Iio α) ∪ (x '' Ioi α) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_union, mem_Iio, mem_Ioi]
      constructor
      · rintro ⟨β, hβα, rfl⟩
        rcases lt_or_gt_of_ne hβα with hlt | hgt
        · exact Or.inl ⟨β, hlt, rfl⟩
        · exact Or.inr ⟨β, hgt, rfl⟩
      · rintro (⟨β, hlt, rfl⟩ | ⟨β, hgt, rfl⟩)
        · exact ⟨β, ne_of_lt hlt, rfl⟩
        · exact ⟨β, ne_of_gt hgt, rfl⟩
    rw [hsplit, closure_union] at hmem
    rcases hmem with hleft | hright
    · exact disjoint_left.1 (hx α) hleft (subset_closure ⟨α, mem_Ici.2 le_rfl, rfl⟩)
    · have hIoi : Ioi α = Ici (Order.succ α) := by
        ext β; simp only [mem_Ioi, mem_Ici]; exact Order.succ_le_iff.symm
      rw [hIoi] at hright
      exact disjoint_left.1 (hx (Order.succ α))
        (subset_closure ⟨α, mem_Iio.2 (Order.lt_succ α), rfl⟩) hright
  have hx_inj : Injective x := by
    intro α β hEq
    by_contra hne
    exact hx_not_cl β (subset_closure ⟨α, hne, hEq⟩)
  have : DiscreteTopology (range x) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, rfl⟩
    have hnot : x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := hx_not_cl α
    rw [isOpen_induced_iff]
    refine ⟨(closure (x '' {β : OmegaOne | β ≠ α}))ᶜ, isClosed_closure.isOpen_compl, ?_⟩
    ext ⟨y, β, rfl⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    constructor
    · intro hmem
      by_contra hne
      exact hmem (subset_closure ⟨β, fun heq ↦ hne (Subtype.ext (congrArg x heq)), rfl⟩)
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      subst hβα
      exact hnot
  have hcnt : (range x).Countable :=
    compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c hccc h
  have hle : #(range x) ≤ (ℵ₀ : Cardinal.{u}) := Cardinal.le_aleph0_iff_set_countable.2 hcnt
  have hmk : #(range x) = Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
    have h1 := (Equiv.ofInjective x hx_inj).symm.lift_cardinal_eq
    have hΩ : #OmegaOne = Cardinal.aleph 1 := TodorcevicStrongSSpace.cardinality
    simpa only [Cardinal.lift_id', hΩ] using h1
  rw [hmk] at hle
  have hle0 : Cardinal.aleph 1 ≤ (ℵ₀ : Cardinal.{0}) :=
    Cardinal.lift_le.1 (by simpa only [Cardinal.lift_aleph0] using hle)
  exact not_le_of_gt Cardinal.aleph0_lt_aleph_one hle0

/-- Under `CH`, every compact Hausdorff completely normal ccc space is countably tight. -/
theorem ch_compact_t2_ccc_completelyNormal_countablyTight
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CountablyTightSpace X :=
  not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight hccc
    (fun h ↦ (Cardinal.cantor (Cardinal.aleph 1)).ne' (hCH ▸ h))

/-- Every hereditarily meta-Lindelöf space that is not hereditarily Lindelöf contains an
uncountable discrete subspace (of cardinality `ℵ₁`) (ZFC). -/
theorem exists_uncountable_discrete_of_hereditarilyMetaLindelof_not_hereditarilyLindelof
    {X : Type u} [TopologicalSpace X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) →
      ∃ (κ : Type u) (V : κ → Set X),
        (∀ k, IsOpen (V k)) ∧ (∀ k, ∃ U ∈ 𝒰, V k ⊆ U) ∧
        (∀ x : X, {k : κ | x ∈ V k}.Countable) ∧ (⋃ k, V k) = ⋃₀ 𝒰)
    (hnhl : ¬HereditarilyLindelofSpace X) :
    ∃ D : Set X, DiscreteTopology D ∧ #D = Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
  classical
  have hex : ∃ S : Set X, ¬IsLindelof S := by
    by_contra hall
    push Not at hall
    exact hnhl ⟨fun S _ ↦ hall S⟩
  obtain ⟨S, hSnl⟩ := hex
  have hcov : ∃ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) ∧ S ⊆ ⋃₀ 𝒰 ∧
      ∀ 𝒱 ⊆ 𝒰, 𝒱.Countable → ¬(S ⊆ ⋃₀ 𝒱) := by
    by_contra hall
    push Not at hall
    apply hSnl
    rw [isLindelof_iff_countable_subcover]
    intro ι U hUo hScov
    obtain ⟨𝒱, h𝒱sub, h𝒱cnt, hScov'⟩ := hall (range U)
      (by rintro _ ⟨i, rfl⟩; exact hUo i) (by rwa [sUnion_range])
    have hpick : ∀ W : 𝒱, ∃ i : ι, U i = W.val := fun W ↦ h𝒱sub W.property
    choose idx hidx using hpick
    have : Countable 𝒱 := h𝒱cnt.to_subtype
    refine ⟨range idx, countable_range idx, fun y hyS ↦ ?_⟩
    obtain ⟨W, hW𝒱, hyW⟩ := mem_sUnion.1 (hScov' hyS)
    exact mem_iUnion₂.2 ⟨idx ⟨W, hW𝒱⟩, mem_range_self _, by rwa [hidx ⟨W, hW𝒱⟩]⟩
  obtain ⟨𝒰, h𝒰o, hScov, hnocnt⟩ := hcov
  obtain ⟨κ, V, hVo, hVref, hVpc, hVcov⟩ := hml 𝒰 h𝒰o
  choose Uof hUof𝒰 hVsubU using hVref
  have hSsubV : S ⊆ ⋃ k : κ, V k := hVcov.symm ▸ hScov
  have hne_diff : ∀ K : Set κ, K.Countable → (S \ ⋃ k ∈ K, V k).Nonempty := by
    intro K hKcnt
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    apply hnocnt (Uof '' K) (by rintro _ ⟨k, _, rfl⟩; exact hUof𝒰 k) (hKcnt.image Uof)
    intro y hyS
    obtain ⟨k, hkK, hyVk⟩ := mem_iUnion₂.1 (hemp hyS)
    exact mem_sUnion.2 ⟨Uof k, ⟨k, hkK, rfl⟩, hVsubU k hyVk⟩
  let recStep (α : OmegaOne) (f : ∀ β < α, X) : X :=
    let K : Set κ := ⋃ β : Iio α, {k : κ | f β.val β.property ∈ V k}
    if h : (S \ ⋃ k ∈ K, V k).Nonempty then Classical.choose h
    else Classical.choose (hne_diff ∅ countable_empty)
  let x : OmegaOne → X := wellFounded_lt.fix recStep
  have hx_eq : ∀ α : OmegaOne, x α = recStep α (fun β _ ↦ x β) :=
    fun α ↦ wellFounded_lt.fix_eq recStep α
  have hx_prop : ∀ α : OmegaOne,
      x α ∈ S ∧ ∀ β < α, ∀ k : κ, x β ∈ V k → x α ∉ V k := by
    intro α
    let K : Set κ := ⋃ β : Iio α, {k : κ | x β.val ∈ V k}
    have hKcnt : K.Countable := by
      have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      exact countable_iUnion fun β ↦ hVpc (x β.val)
    have hne : (S \ ⋃ k ∈ K, V k).Nonempty := hne_diff K hKcnt
    have hspec := Classical.choose_spec hne
    have hval : x α = Classical.choose hne := by
      rw [hx_eq α]
      dsimp only [recStep]
      exact dite_eq_left_of_eq_true (eq_true hne)
    rw [hval]
    refine ⟨hspec.1, fun β hβα k hβVk hαVk ↦ hspec.2 ?_⟩
    exact mem_iUnion₂.2 ⟨k, mem_iUnion.2 ⟨⟨β, mem_Iio.2 hβα⟩, hβVk⟩, hαVk⟩
  have hpickV : ∀ α : OmegaOne, ∃ k : κ, x α ∈ V k := fun α ↦
    mem_iUnion.1 (hSsubV (hx_prop α).1)
  choose kof hkof using hpickV
  have huniq : ∀ α β : OmegaOne, x β ∈ V (kof α) → β = α := by
    intro α β hmem
    rcases lt_trichotomy β α with hlt | rfl | hgt
    · exact ((hx_prop α).2 β hlt (kof α) hmem (hkof α)).elim
    · rfl
    · exact ((hx_prop β).2 α hgt (kof α) (hkof α) hmem).elim
  have hx_inj : Injective x := fun α β hEq ↦ huniq β α (hEq ▸ hkof β)
  have hdisc : DiscreteTopology (range x) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨V (kof α), hVo (kof α), ?_⟩
    ext ⟨_, β, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro hmem
      exact Subtype.ext (congrArg x (huniq α β hmem))
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      exact hβα ▸ hkof α
  refine ⟨range x, hdisc, ?_⟩
  have h1 := (Equiv.ofInjective x hx_inj).symm.lift_cardinal_eq
  have hΩ : #OmegaOne = Cardinal.aleph 1 := TodorcevicStrongSSpace.cardinality
  simpa only [Cardinal.lift_id', hΩ] using h1

/-- Every Corson compactum of countable spread (every discrete subspace is countable) is
hereditarily Lindelöf (ZFC, via Yakovlev's theorem). -/
theorem corsonCompact_hereditarilyLindelof_of_discrete_countable {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X] (hspread : ∀ D : Set X, DiscreteTopology D → D.Countable) :
    HereditarilyLindelofSpace X := by
  by_contra hnhl
  have hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) →
      ∃ (κ : Type u) (V : κ → Set X),
        (∀ k, IsOpen (V k)) ∧ (∀ k, ∃ U ∈ 𝒰, V k ⊆ U) ∧
        (∀ x : X, {k : κ | x ∈ V k}.Countable) ∧ (⋃ k, V k) = ⋃₀ 𝒰 := by
    intro 𝒰 h𝒰o
    obtain ⟨κ, V, hVo, hVref, hVpc, hVcov⟩ :=
      corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰) (U := Subtype.val)
        (fun U ↦ h𝒰o U.val U.property)
    refine ⟨κ, V, hVo, fun k ↦ ?_, hVpc, by simpa only [sUnion_eq_iUnion] using hVcov⟩
    obtain ⟨U, hsub⟩ := hVref k
    exact ⟨U.val, U.property, hsub⟩
  obtain ⟨D, hdisc, hmk⟩ :=
    exists_uncountable_discrete_of_hereditarilyMetaLindelof_not_hereditarilyLindelof hml hnhl
  have hDcnt : D.Countable := hspread D hdisc
  have hle : Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤ (ℵ₀ : Cardinal.{u}) :=
    hmk ▸ Cardinal.le_aleph0_iff_set_countable.2 hDcnt
  have h0 : Cardinal.aleph 1 ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.lift_le.1 (by
    simpa only [Cardinal.lift_aleph0] using hle)
  exact not_lt_of_ge h0 Cardinal.aleph0_lt_aleph_one

/-- Under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is hereditarily Lindelöf. -/
theorem not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    HereditarilyLindelofSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  exact corsonCompact_hereditarilyLindelof_of_discrete_countable fun D hdisc ↦
    @compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c X _ _ _ _
      hccc h D hdisc

/-- Under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is perfectly normal. -/
theorem not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    PerfectlyNormalSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : HereditarilyLindelofSpace X :=
    not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof hccc h
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- Under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is hereditarily
paracompact. -/
theorem not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    HereditarilyParacompactSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : HereditarilyLindelofSpace X :=
    not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof hccc h
  exact hereditarilyLindelof_regular_hereditarilyParacompact

/-- Under `CH`, every completely normal ccc Corson compactum is perfectly normal. -/
theorem ch_corson_ccc_completelyNormal_perfectlyNormal
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PerfectlyNormalSpace X :=
  not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal hccc
    (fun h ↦ (Cardinal.cantor (Cardinal.aleph 1)).ne' (hCH ▸ h))

/-- Under `CH`, every completely normal ccc Corson compactum is hereditarily paracompact. -/
theorem ch_corson_ccc_completelyNormal_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilyParacompactSpace X :=
  not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact hccc
    (fun h ↦ (Cardinal.cantor (Cardinal.aleph 1)).ne' (hCH ▸ h))

/-- Under `◇`, every completely normal ccc Corson compactum is perfectly normal. -/
theorem diamond_corson_ccc_completelyNormal_perfectlyNormal
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hDiam : OrdinalCombinatorics.Diamond) :
    PerfectlyNormalSpace X :=
  ch_corson_ccc_completelyNormal_perfectlyNormal hccc (SetTheory.ch_of_diamond hDiam)

/-- Under `◇`, every completely normal ccc Corson compactum is hereditarily paracompact. -/
theorem diamond_corson_ccc_completelyNormal_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hDiam : OrdinalCombinatorics.Diamond) :
    HereditarilyParacompactSpace X :=
  ch_corson_ccc_completelyNormal_hereditarilyParacompact hccc (SetTheory.ch_of_diamond hDiam)

/-! ## Part 3: Open-subspace paracompactness reduction and `MA(ℵ₁)` for ccc Corson compacta -/

/-- A topological space is hereditarily paracompact if and only if every open subspace is
paracompact (ZFC). -/
theorem hereditarilyParacompactSpace_iff_open_paracompact {X : Type u} [TopologicalSpace X] :
    HereditarilyParacompactSpace X ↔ ∀ U : Set X, IsOpen U → ParacompactSpace U := by
  constructor
  · intro h U _
    exact h.out U
  · intro hopen
    refine ⟨fun S ↦ ⟨fun α s hs hcov ↦ ?_⟩⟩
    have hOex : ∀ i : α, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = s i := fun i ↦
      isOpen_induced_iff.1 (hs i)
    choose O hOo hOeq using hOex
    let W : Set X := ⋃ i : α, O i
    have hWo : IsOpen W := isOpen_iUnion hOo
    have : ParacompactSpace W := hopen W hWo
    have hWcov : (⋃ i : α, (Subtype.val ⁻¹' O i : Set W)) = Set.univ := by
      ext ⟨x, hxW⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 hxW
    obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun i ↦ (Subtype.val ⁻¹' O i : Set W))
        (fun i ↦ (hOo i).preimage continuous_subtypeVal) hWcov
    have hSW : S ⊆ W := by
      intro x hxS
      have hmem : (⟨x, hxS⟩ : S) ∈ ⋃ i : α, s i := hcov.symm ▸ mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
      rw [← hOeq i] at hi
      exact mem_iUnion.2 ⟨i, hi⟩
    let emb : S → W := fun x ↦ ⟨x.val, hSW x.property⟩
    have hemb_cont : Continuous emb := continuous_subtypeVal.subtype_mk _
    refine ⟨β, fun j ↦ emb ⁻¹' t j, fun j ↦ (hto j).preimage hemb_cont, ?_, ?_, fun j ↦ ?_⟩
    · ext x
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (htcov.symm ▸ mem_univ (emb x))
    · intro x
      obtain ⟨u, hu, hfin⟩ := htlf (emb x)
      refine ⟨emb ⁻¹' u, hemb_cont.continuousAt hu, hfin.subset ?_⟩
      rintro j ⟨y, hy1, hy2⟩
      exact ⟨emb y, hy1, hy2⟩
    · obtain ⟨i, hi⟩ := htref j
      refine ⟨i, fun x hx ↦ ?_⟩
      rw [← hOeq i]
      exact hi hx

/-- Under `MA(ℵ₁)`, every Corson compactum satisfying the countable chain condition is
metrizable (combining Šapirovskiĭ's theorem with `corsonCompact_separable_metrizable`). -/
theorem maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    MetrizableSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : FrechetUrysohnSpace X := corsonCompact_frechetUrysohn
  have : CountablyTightSpace X := sequential_countablyTight
  have : SeparableSpace X := maAlephOne_compact_t2_ccc_countablyTight_separable hccc hMA
  exact corsonCompact_separable_metrizable

/-- Under `MA(ℵ₁)`, every Corson compactum satisfying the countable chain condition is perfectly
normal. -/
theorem maAlephOne_corsonCompact_ccc_perfectlyNormal {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    PerfectlyNormalSpace X := by
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii hccc hMA
  let := metrizableSpaceMetric X
  infer_instance

/-- Under `MA(ℵ₁)`, every Corson compactum satisfying the countable chain condition is
hereditarily paracompact. -/
theorem maAlephOne_corsonCompact_ccc_hereditarilyParacompact {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    HereditarilyParacompactSpace X := by
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii hccc hMA
  exact metrizable_hereditarilyParacompact

end TopologyByExample.CompactHausdorff

end

end _Consolidated_002

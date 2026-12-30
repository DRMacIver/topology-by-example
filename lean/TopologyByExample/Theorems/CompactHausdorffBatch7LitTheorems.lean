/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import Mathlib.Tactic.Lemma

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
   * The same argument applies to regular spaces with a family of `ℵ₁` neighbourhood covers
     detecting convergence of ultrafilters.
3. **Szentmiklóssy (1980, Theorem 2.2)**:
   * `maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal`: under `MA(ℵ₁)`, every
     hereditarily separable compact Hausdorff space is perfectly normal (no compact S-spaces).
4. **Sharp tower-number cardinality bound for non-sequentially-compact compacta**:
   * `two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact` (ZFC): every compact Hausdorff space
     that is not sequentially compact has cardinality at least `2 ^ 𝔱`.
   * Corollaries under `𝔱 = 𝔠`, `𝔭 = 𝔠`, `MA(σ-centred)`, and `2^{ℵ₁} ≠ 𝔠`: every compact
     Hausdorff space of cardinality at most `𝔠` is sequentially compact.

This file was written by Gemini (Google's AI model) and updated by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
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
        ext z; simp only [mem_range, Subtype.exists, mem_Iio, exists_prop, mem_image, x]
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

/-- Helper: in a regular ccc space `X`, given a nonempty open set `O` with no nonempty
separable open subset, for any countable set `C` there exists a sequence `U : ℕ → Set X` of
nonempty open sets with `closure (U n) ⊆ O \ closure C` whose union is dense in `O`.
Each also fits inside a member of a prescribed neighbourhood cover. -/
private theorem exists_dense_open_seq_avoiding_countable {X : Type u} [TopologicalSpace X]
    [RegularSpace X]
    (A : X → Set X) (ha : ∀ x, A x ∈ 𝓝 x)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {O : Set X} (hOo : IsOpen O)
    (hOne : O.Nonempty) (hOnosep : ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V)
    {C : Set X} (hCcnt : C.Countable) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧
      closure (U n) ⊆ O \ closure C ∧ ∃ x, U n ⊆ A x) ∧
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
    {ℳ | (∀ U ∈ ℳ, IsOpen U ∧ U.Nonempty ∧ closure U ⊆ O \ closure C ∧ ∃ x, U ⊆ A x) ∧
      ℳ.PairwiseDisjoint id}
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
    obtain ⟨K, hKnhd, hKc, hKsub⟩ := exists_mem_nhds_isClosed_subset (inter_mem hnhd (ha y))
    obtain ⟨V, hVK, hVo, hyV⟩ := mem_nhds_iff.1 hKnhd
    have hVcl : closure V ⊆ O \ closure C :=
      ((closure_minimal hVK hKc).trans (hKsub.trans inter_subset_left)).trans
        (inter_subset_inter_left _ hWO)
    by_contra hno
    push Not at hno
    have hVdisj : ∀ U ∈ ℳ, Disjoint V U := fun U hU ↦
      disjoint_left.2 fun z hzV hzU ↦ by
        have hmem : z ∈ W ∩ U := ⟨(hKsub (hVK hzV)).1.1, hzU⟩
        rw [hno U hU] at hmem
        exact hmem
    have hVnot : V ∉ ℳ := fun hV ↦
      (disjoint_left.1 (hVdisj V hV) hyV hyV).elim
    have hins : insert V ℳ ∈ ℱ := by
      refine ⟨?_, ?_⟩
      · rintro U (rfl | hU)
        · exact ⟨hVo, ⟨y, hyV⟩, hVcl, y, hVK.trans (hKsub.trans inter_subset_right)⟩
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

/-- The sampling step in the MA argument. Each new countable sample can be
restricted to a dense set prescribed by the previous samples. This also lets
us control the fibres of a map when working with radial compacta.
The open sets at stage `α` each refine a member of the `α`th cover, so an
ultrafilter through the generic filter converges. -/
private theorem ma_sample_of_covers {X : Type u} [TopologicalSpace X] [RegularSpace X]
    (A : OmegaOne → X → Set X) (ha : ∀ α x, A α x ∈ 𝓝 x)
    (hc : ∀ f : Ultrafilter X, (∀ α, ∃ x, A α x ∈ f) → ∃ z, (f : Filter X) ≤ 𝓝 z)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    {O : Set X} (hOo : IsOpen O) (hOne : O.Nonempty)
    (hOnosep : ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V)
    (good : Set X → Set X) (hg : ∀ C : Set X, C.Countable → Dense (good C)) :
    ∃ (E : OmegaOne → Set X) (z : X), (∀ α, (E α).Countable) ∧
      (∀ α, E α ⊆ O ∩ good (⋃ β : Iio α, E β.val)) ∧ z ∈ closure (⋃ α, E α) ∧
      ∀ C ⊆ ⋃ α, E α, C.Countable → z ∉ closure C := by
  classical
  let pick (V C : Set X) : Set X :=
    if h : (V ∩ good C).Nonempty then {h.choose} else ∅
  -- Transfinite recursion of length `ω₁` building `(U α : ℕ → Set X, E α : Set X)`.
  let recStep (α : OmegaOne) (f : ∀ β < α, (ℕ → Set X) × Set X) : (ℕ → Set X) × Set X :=
    let elem (i : Iio α × ℕ) : Set X := (f i.1.val i.1.property).1 i.2
    let prev := ⋃ β : Iio α, (f β.val β.property).2
    let E := ⋃ S : Finset (Iio α × ℕ), pick (O ∩ ⋂ i ∈ S, elem i) prev
    let Dlt : Set X := E ∪ ⋃ β : Iio α, (f β.val β.property).2
    let U : ℕ → Set X :=
      if hcnt : Dlt.Countable then
        Classical.choose (exists_dense_open_seq_avoiding_countable
          (A α) (ha α) hccc hOo hOne hOnosep hcnt)
      else fun _ ↦ O
    (U, E)
  let seq : OmegaOne → (ℕ → Set X) × Set X := wellFounded_lt.fix recStep
  have hseq_eq : ∀ α : OmegaOne, seq α = recStep α (fun β _ ↦ seq β) :=
    fun α ↦ wellFounded_lt.fix_eq recStep α
  let U : OmegaOne → ℕ → Set X := fun α ↦ (seq α).1
  let E : OmegaOne → Set X := fun α ↦ (seq α).2
  have hEeq : ∀ α : OmegaOne, E α = ⋃ S : Finset (Iio α × ℕ),
      pick (O ∩ ⋂ i ∈ S, U i.1.val i.2) (⋃ β : Iio α, E β.val) := by
    intro α
    change (seq α).2 = _
    rw [hseq_eq α]
  have hEcnt : ∀ α : OmegaOne, (E α).Countable := by
    intro α
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    rw [hEeq α]
    refine countable_iUnion fun S ↦ ?_
    unfold pick
    split_ifs
    · exact countable_singleton _
    · exact countable_empty
  have hDlt_cnt : ∀ α : OmegaOne, (E α ∪ ⋃ β : Iio α, E β.val).Countable := by
    intro α
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    exact (hEcnt α).union (countable_iUnion fun β ↦ hEcnt β.val)
  have hU_spec : ∀ α : OmegaOne,
      (∀ n, IsOpen (U α n) ∧ (U α n).Nonempty ∧
        closure (U α n) ⊆ O \ closure (E α ∪ ⋃ β : Iio α, E β.val) ∧
        ∃ x, U α n ⊆ A α x) ∧
      ∀ W ⊆ O, IsOpen W → W.Nonempty → ∃ n, (W ∩ U α n).Nonempty := by
    intro α
    have hcnt := hDlt_cnt α
    have hUeq : U α =
        Classical.choose (exists_dense_open_seq_avoiding_countable
          (A α) (ha α) hccc hOo hOne hOnosep hcnt) := by
      change (seq α).1 = _
      rw [hseq_eq α]
      dsimp only [recStep]
      rw [← hEeq α, dite_eq_left hcnt]
    rw [hUeq]
    exact Classical.choose_spec
      (exists_dense_open_seq_avoiding_countable
          (A α) (ha α) hccc hOo hOne hOnosep hcnt)
  -- Apply `MA(ℵ₁)` to `SapCond O U`.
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
  -- Find a point avoiding the closure of every countable subsample.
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
    have hOp : IsOpen (O ∩ ⋂ i ∈ S', U i.1.val i.2) :=
      hOo.inter (isOpen_biInter_finset fun i _ ↦ ((hU_spec i.1.val).1 i.2).1)
    have hgood := (hg _ ((hDlt_cnt γ).mono subset_union_right)).inter_open_nonempty _ hOp hne'
    refine ⟨hgood.choose, hIntEq ▸ hgood.choose_spec.1, mem_iUnion.2 ⟨γ, ?_⟩⟩
    rw [hEeq γ]
    exact mem_iUnion.2 ⟨S', by simp only [pick, dite_eq_left hgood, mem_singleton_iff]⟩
  let B (p : G) := (O ∩ ⋂ i ∈ p.val.S, U i.1 i.2) ∩ D
  have hdir : Directed (· ⊇ ·) B := by
    intro p₁ p₂
    obtain ⟨q, hqG, hp₁q, hp₂q⟩ := hGfilt.2.1 p₁.val p₁.property p₂.val p₂.property
    refine ⟨⟨q, hqG⟩, inter_subset_inter_left _ (inter_subset_inter_right _ ?_),
      inter_subset_inter_left _ (inter_subset_inter_right _ ?_)⟩
    · exact biInter_subset_biInter_left hp₁q
    · exact biInter_subset_biInter_left hp₂q
  have : Nonempty G := hGfilt.1.to_subtype
  have hbase := hasBasis_iInf_principal hdir
  have : (⨅ p : G, 𝓟 (B p)).NeBot := hbase.neBot_iff.mpr fun {p} _ ↦ hmeetD p.val
  let f := Ultrafilter.of (⨅ p : G, 𝓟 (B p))
  have hB (p : G) : B p ∈ (f : Filter X) :=
    Ultrafilter.of_le _ (hbase.mem_iff.mpr ⟨p, trivial, subset_rfl⟩)
  obtain ⟨z, hlim⟩ := hc f fun α ↦ by
    obtain ⟨p, hp, n, hn⟩ := hGmeet (dset α) ⟨α, rfl⟩
    obtain ⟨x, hx⟩ := ((hU_spec α).1 n).2.2.2
    refine ⟨x, mem_of_superset (hB ⟨p, hp⟩) ?_⟩
    exact inter_subset_left.trans (inter_subset_right.trans ((biInter_subset_of_mem hn).trans hx))
  have hz (p : G) : z ∈ closure (B p) :=
    mem_closure_iff_nhds.mpr fun _ hs ↦ nonempty_of_mem (inter_mem (hlim hs) (hB p))
  have hzD : z ∈ closure D := by
    obtain ⟨p₀, hp₀G⟩ := hGfilt.1
    exact closure_mono inter_subset_right (hz ⟨p₀, hp₀G⟩)
  refine ⟨E, z, hEcnt, ?_, hzD, ?_⟩
  · intro α
    rw [hEeq α]
    apply iUnion_subset
    intro S
    unfold pick
    split
    · rename_i h
      exact singleton_subset_iff.mpr ⟨h.choose_spec.1.1, h.choose_spec.2⟩
    · exact empty_subset _
  intro C hCD hCcnt hzC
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
    exact closure_mono hsub (hz ⟨p, hpG⟩)
  exact ((hU_spec α).1 n |>.2.2.1 hzU).2 hzF

/-- The compact case of the sampling lemma, used in `CompactRadialMA`. -/
private theorem ma_sample {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    {O : Set X} (hOo : IsOpen O) (hOne : O.Nonempty)
    (hOnosep : ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V)
    (good : Set X → Set X) (hg : ∀ C : Set X, C.Countable → Dense (good C)) :
    ∃ (E : OmegaOne → Set X) (z : X), (∀ α, (E α).Countable) ∧
      (∀ α, E α ⊆ O ∩ good (⋃ β : Iio α, E β.val)) ∧ z ∈ closure (⋃ α, E α) ∧
      ∀ C ⊆ ⋃ α, E α, C.Countable → z ∉ closure C :=
  ma_sample_of_covers (fun _ _ ↦ Set.univ) (fun _ _ ↦ univ_mem) (fun f ↦ by
    obtain ⟨z, _, hz⟩ := isCompact_univ.ultrafilter_le_nhds' f univ_mem
    exact fun _ ↦ ⟨z, hz⟩) hccc hMA hOo hOne hOnosep good hg

/-- Under Martin's axiom at `ℵ₁`, a regular ccc space of countable tightness is separable
if there are `ℵ₁` neighbourhood covers testing convergence of ultrafilters. -/
theorem maAlephOne_covers_ccc_countablyTight_separable {X : Type u} [TopologicalSpace X]
    [RegularSpace X] [CountablyTightSpace X]
    (A : OmegaOne → X → Set X) (ha : ∀ α x, A α x ∈ 𝓝 x)
    (hc : ∀ f : Ultrafilter X, (∀ α, ∃ x, A α x ∈ f) → ∃ z, (f : Filter X) ≤ 𝓝 z)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) : SeparableSpace X := by
  classical
  by_contra hns
  -- Extract a nonempty open `O ⊆ X` with no nonempty separable open subset.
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
  obtain ⟨E, z, _, _, hz, havoid⟩ :=
    ma_sample_of_covers A ha hc hccc hMA hOo hOne hOnosep (fun _ ↦ univ)
      (fun _ _ ↦ dense_univ)
  obtain ⟨C, hC, hc, hzC⟩ := CountablyTightSpace.out (⋃ α, E α) z hz
  exact havoid C hC hc hzC

/-- **Šapirovskiĭ (1972) / Juhász (1971)**: under `MA(ℵ₁)`, every compact Hausdorff space with the
countable chain condition and countable tightness is separable. -/
theorem maAlephOne_compact_t2_ccc_countablyTight_separable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) : SeparableSpace X :=
  maAlephOne_covers_ccc_countablyTight_separable (fun _ _ ↦ Set.univ)
    (fun _ _ ↦ univ_mem) (fun f ↦ by
      obtain ⟨z, _, hz⟩ := isCompact_univ.ultrafilter_le_nhds' f univ_mem
      exact fun _ ↦ ⟨z, hz⟩) hccc hMA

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
      simpa only [Homeomorph.apply_symm_apply] using haA
    · have := e.image_closure C ▸ mem_image_of_mem e hCcl
      simpa only [Homeomorph.apply_symm_apply] using this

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
      have : Iic γ = insert γ (Iio γ) := by ext b; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]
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
    simpa only [hIci, image_univ] using hbot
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
  simp only [towerBot, towerOrd_mk, zero_le]

private lemma lt_towerSucc (α : towerLength.ToType) : α < towerSucc α := by
  rw [← towerOrd_lt_towerOrd]
  simp only [towerSucc, succ_eq_add_one, towerOrd_mk, lt_add_iff_pos_right, lt_one_iff]

private lemma towerSucc_le_iff {α β : towerLength.ToType} : towerSucc α ≤ β ↔ α < β := by
  rw [← towerOrd_le_towerOrd, ← towerOrd_lt_towerOrd]
  simp only [towerSucc, succ_eq_add_one, towerOrd_mk, add_one_le_iff, towerOrd_lt_towerOrd]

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
          dsimp only [A]; rw [WellFounded.fix_eq]; simp only [↓reduceDIte]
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

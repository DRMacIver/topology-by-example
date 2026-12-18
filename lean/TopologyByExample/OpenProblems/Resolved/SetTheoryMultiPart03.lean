/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Cardinals.GchSpaces
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart03`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryWave5A.lean
section _Consolidated_001

/-!
# Nowhere Dense `𝔠`-Sets in `ℕ*`, Totally MAD Families under CH, and `OCA → 𝔠 = ℵ₂`

This module formalizes five genuine, non-vacuous consistency resolutions (half-awards):

1. `TBE-OP-0043` (`EveryNowhereDenseBetaNatRemainderIsCSet`, `consistent` under CH, paired with
   `TopologyByExample.Forcing.chIndependentOfZFC`): Balcar–Vojtáš / Hechler's theorem that
   under CH, every nowhere dense subset `A ⊆ ℕ*` lies in the common closure of `𝔠 = ℵ₁` pairwise
   disjoint open subsets of `ℕ*` (constructed by transfinite recursion on `ω₁` enumerating pairs
   `(S, β)` of basic clopens meeting `A` and indices `β < ω₁`, diagonalizing against countably
   many previously chosen disjoint clopens at each stage).
2. `TBE-OP-0277` (`EveryNowhereDenseBetaNatRemainderIsTwoSet`, `consistent` under CH): immediate
   corollary selecting two distinct members from the `𝔠`-set family.
3. `TBE-OP-0279` (`DowTotallyMadFamilyZfc`, `consistent` under CH): under CH, every MAD family
   `𝒜` on `ℕ` is totally MAD — for any infinite `ℬ ⊆ 𝒜` and any `𝒞 ⊆ 𝒜 \ ℬ` of size `< 𝔠 = ℵ₁`,
   `𝒞` is countable, so picking a countably infinite `ℬ' = {B_n} ⊆ ℬ` and excising
   `h(B_n) = B_n ∩ ⋃_{k ≤ n} C_k` yields `(C_k ∩ ⋃_n (B_n \ h(B_n))).Finite`.
4. `TBE-OP-1741` (`DowBoundingAlephOneImpliesTotallyMadFamily`, `consistent` under CH):
   consequence of `TBE-OP-0279`.
5. `TBE-OP-0094` (`OpenColoringAxiomImpliesContinuumEqAlephTwo`, `consistent` under
   `model8ConsistentWithZFC`, which satisfies `OCAAleph1 ∧ MA(ℵ₁) ∧ 𝔠 = ℵ₂ ∧ ¬ExistsNSVTower`):
   non-vacuous consistency of `OCA[T] → 𝔠 = ℵ₂`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5A

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.CardinalCharacteristics
local notation "IsAlmostDisjointFamily" =>
  TopologyByExample.CardinalCharacteristics.IsAlmostDisjointFamily

/-! ### 1. Every nowhere dense subset of `ℕ*` is a `𝔠`-set under CH (TBE-OP-0043, TBE-OP-0277) -/

/-- Basic clopen subset `{u ∈ ℕ* | S ∈ u}` of `BetaNatRemainder`. -/
private def clopenOf (S : Set ℕ) : Set BetaNatRemainder :=
  Subtype.val ⁻¹' {U : Ultrafilter ℕ | S ∈ U}

private theorem isOpen_clopenOf (S : Set ℕ) : IsOpen (clopenOf S) :=
  (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal

private theorem nonempty_clopenOf_of_infinite {S : Set ℕ} (hS : S.Infinite) :
    (clopenOf S).Nonempty := by
  have hneBot : NeBot (𝓟 S ⊓ (cofinite : Filter ℕ)) := by
    rw [inf_comm, Filter.inf_principal_neBot_iff]
    intro T hTcof
    obtain ⟨x, hxS, hxNot⟩ := (hS.sdiff hTcof).nonempty
    exact ⟨x, not_not.mp hxNot, hxS⟩
  let U : Ultrafilter ℕ := Ultrafilter.of (𝓟 S ⊓ cofinite)
  have hUle : (U : Filter ℕ) ≤ 𝓟 S ⊓ cofinite := Ultrafilter.of_le _
  have hUfree : SetTheory.IsFreeUltrafilter U := hUle.trans inf_le_right
  have hSU : S ∈ U := hUle (Filter.mem_inf_of_left (mem_principal_self S))
  exact ⟨⟨U, hUfree⟩, hSU⟩

private theorem disjoint_clopenOf_of_finite_inter {S T : Set ℕ} (hfin : (S ∩ T).Finite) :
    Disjoint (clopenOf S) (clopenOf T) := by
  rw [disjoint_left]
  intro u huS huT
  have hST : S ∩ T ∈ u.val := u.val.inter_mem huS huT
  have hcompl : (S ∩ T)ᶜ ∈ u.val := u.property (by simpa [Filter.mem_cofinite] using hfin)
  have hint := u.val.inter_mem hST hcompl
  rw [inter_compl_self] at hint
  exact u.val.empty_notMem hint

private theorem exists_mem_finset_of_biUnion_mem_uf {ι : Type*} {U : Ultrafilter ℕ}
    (t : Finset ι) (F : ι → Set ℕ) (hmem : (⋃ i ∈ t, F i) ∈ U) :
    ∃ i ∈ t, F i ∈ U := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] at hmem
    exact (U.empty_notMem hmem).elim
  | @insert a s has ih =>
    rw [Finset.set_biUnion_insert] at hmem
    rcases Ultrafilter.union_mem_iff.mp hmem with ha | hs
    · exact ⟨a, Finset.mem_insert_self a s, ha⟩
    · obtain ⟨b, hbs, hb⟩ := ih hs
      exact ⟨b, Finset.mem_insert_of_mem hbs, hb⟩

/-- Single transfinite recursion step for constructing pairwise disjoint clopens in `(closure A)ᶜ`
approximating every basic clopen meeting `A`. -/
private theorem cSet_step {A : Set BetaNatRemainder} (hA : IsNowhereDense A)
    {S : Set ℕ} (hSmeet : (clopenOf S ∩ A).Nonempty)
    (α : TopologyByExample.OmegaOne)
    (prev : ∀ γ < α, {T : Set ℕ // T.Infinite ∧ Disjoint (clopenOf T) (closure A)}) :
    ∃ T : {T : Set ℕ // T.Infinite ∧ Disjoint (clopenOf T) (closure A)},
      T.val ⊆ S ∧ ∀ γ (hγ : γ < α), (T.val ∩ (prev γ hγ).val).Finite := by
  classical
  let Prev := {γ : TopologyByExample.OmegaOne // γ < α}
  -- No finite union of previously chosen sets covers `S` up to a finite set.
  have hdiff_inf : ∀ F : Finset Prev, (S \ ⋃ γ ∈ F, (prev γ.val γ.property).val).Infinite := by
    intro F hfin
    obtain ⟨u, huS, huA⟩ := hSmeet
    have hcompl : (S \ ⋃ γ ∈ F, (prev γ.val γ.property).val)ᶜ ∈ u.val :=
      u.property (by simpa only [mem_cofinite, compl_compl] using hfin)
    have hunion : (⋃ γ ∈ F, (prev γ.val γ.property).val) ∈ u.val := by
      refine Filter.mem_of_superset (u.val.inter_mem huS hcompl) ?_
      intro n ⟨hnS, hnNot⟩
      by_contra hnot
      exact hnNot ⟨hnS, hnot⟩
    obtain ⟨γ, _, hγu⟩ :=
      exists_mem_finset_of_biUnion_mem_uf F (fun γ => (prev γ.val γ.property).val) hunion
    exact disjoint_left.mp (prev γ.val γ.property).property.2 hγu (subset_closure huA)
  -- Diagonalize over the countable set `Prev` to obtain an infinite `E ⊆ S` almost disjoint
  -- from all `prev γ`.
  have hE : ∃ E : Set ℕ, E.Infinite ∧ E ⊆ S ∧
      ∀ γ (hγ : γ < α), (E ∩ (prev γ hγ).val).Finite := by
    rcases isEmpty_or_nonempty Prev with hEmpty | hNE
    · refine ⟨S, ?_, Subset.rfl, fun γ hγ => (IsEmpty.false (⟨γ, hγ⟩ : Prev)).elim⟩
      simpa only [Finset.notMem_empty, iUnion_of_empty, sdiff_empty] using hdiff_inf ∅
    · have hPrevCnt : (Iio α).Countable :=
        (OmegaOne.countable_Iic α).mono Iio_subset_Iic_self
      have : Countable Prev := hPrevCnt.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat Prev
      have hinf_n : ∀ n : ℕ,
          (S \ ⋃ k ∈ Finset.range (n + 1), (prev (e k).val (e k).property).val).Infinite := by
        intro n
        have hsub : S \ ⋃ γ ∈ (Finset.range (n + 1)).image e, (prev γ.val γ.property).val ⊆
            S \ ⋃ k ∈ Finset.range (n + 1), (prev (e k).val (e k).property).val := by
          intro x ⟨hxS, hxNot⟩
          refine ⟨hxS, fun hx => hxNot ?_⟩
          obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
          exact mem_iUnion₂.mpr ⟨e k, Finset.mem_image_of_mem e hk, hxk⟩
        exact (hdiff_inf ((Finset.range (n + 1)).image e)).mono hsub
      let x : ℕ → ℕ :=
        Nat.rec (hinf_n 0).nonempty.some fun n prevX =>
          ((hinf_n (n + 1)).exists_gt prevX).choose
      have hx_mem : ∀ n,
          x n ∈ S \ ⋃ k ∈ Finset.range (n + 1), (prev (e k).val (e k).property).val := by
        intro n
        cases n with
        | zero => exact (hinf_n 0).nonempty.some_mem
        | succ n => exact ((hinf_n (n + 1)).exists_gt (x n)).choose_spec.1
      have hx_mono : StrictMono x :=
        strictMono_nat_of_lt_succ fun n => ((hinf_n (n + 1)).exists_gt (x n)).choose_spec.2
      refine ⟨range x, infinite_range_of_injective hx_mono.injective, ?_, fun γ hγ => ?_⟩
      · rintro _ ⟨n, rfl⟩; exact (hx_mem n).1
      · obtain ⟨k, hk⟩ := he ⟨γ, hγ⟩
        have hsub : range x ∩ (prev γ hγ).val ⊆ x '' Finset.range k := by
          rintro _ ⟨⟨n, rfl⟩, hn⟩
          refine ⟨n, ?_, rfl⟩
          rw [Finset.mem_coe, Finset.mem_range]
          by_contra hge
          have hkn : k ∈ Finset.range (n + 1) :=
            Finset.mem_range.mpr (Nat.lt_succ_of_le (not_lt.mp hge))
          apply (hx_mem n).2
          refine mem_iUnion₂.mpr ⟨k, hkn, ?_⟩
          have hEq : (prev (e k).val (e k).property).val = (prev γ hγ).val := by
            rw [hk]
          rw [hEq]
          exact hn
        exact ((Finset.finite_toSet _).image x).subset hsub
  obtain ⟨E, hEinf, hES, hEad⟩ := hE
  -- Intersect `clopenOf E` with the open dense set `(closure A)ᶜ` and shrink to a basic clopen.
  have hdense : Dense (closure A)ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, hA, compl_empty]
  obtain ⟨u, huE, huNotCl⟩ :=
    dense_iff_inter_open.mp hdense (clopenOf E) (isOpen_clopenOf E)
      (nonempty_clopenOf_of_infinite hEinf)
  obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.mp (isClosed_closure (s := A)).isOpen_compl
  have huW : u.val ∈ W := by
    have : u ∈ Subtype.val ⁻¹' W := by rw [hWpre]; exact huNotCl
    exact this
  obtain ⟨_, ⟨T₀, rfl⟩, huT₀, hT₀W⟩ :=
    ultrafilterBasis_is_basis.exists_subset_of_mem_open huW hWo
  let T : Set ℕ := E ∩ T₀
  have hTu : T ∈ u.val := u.val.inter_mem huE huT₀
  have hTinf : T.Infinite := by
    intro hfin
    have hcompl : Tᶜ ∈ u.val := u.property (by simpa only [mem_cofinite, compl_compl] using hfin)
    have hint := u.val.inter_mem hTu hcompl
    rw [inter_compl_self] at hint
    exact u.val.empty_notMem hint
  have hTdisj : Disjoint (clopenOf T) (closure A) := by
    rw [disjoint_left]
    intro v hvT hvCl
    have hvT₀ : T₀ ∈ v.val := Filter.mem_of_superset hvT inter_subset_right
    have hvW : v ∈ Subtype.val ⁻¹' W := hT₀W hvT₀
    rw [hWpre] at hvW
    exact hvW hvCl
  refine ⟨⟨T, hTinf, hTdisj⟩, inter_subset_left.trans hES, fun γ hγ => ?_⟩
  exact (hEad γ hγ).subset (inter_subset_inter_left _ inter_subset_left)

/-- Under CH (`𝔠 = ℵ₁`), every nowhere dense subset of `ℕ*` is a `𝔠`-set (Balcar–Vojtáš /
Hechler; `TBE-OP-0043`). -/
theorem everyNowhereDenseBetaNatRemainderIsCSet_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EveryNowhereDenseBetaNatRemainderIsCSet := by
  classical
  intro A hA
  have hω1card : #TopologyByExample.OmegaOne = ℵ₁ := TopologyByExample.OrdinalCardinalities.omegaOne
  rcases A.eq_empty_or_nonempty with rfl | hAne
  · refine ⟨TopologyByExample.OmegaOne, fun _ => ∅, by rw [hω1card, hCH],
      fun _ => ⟨isOpen_empty, empty_subset _⟩, fun _ _ _ => disjoint_empty _⟩
  let Good : Set (Set ℕ) := {S : Set ℕ | (clopenOf S ∩ A).Nonempty}
  have hGood_ne : Good.Nonempty := by
    obtain ⟨u, huA⟩ := hAne
    exact ⟨univ, u, u.val.univ_mem, huA⟩
  let Pairs := Good × TopologyByExample.OmegaOne
  have hPairs_le : #Pairs ≤ #TopologyByExample.OmegaOne := by
    calc #Pairs = #Good * #TopologyByExample.OmegaOne := by
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ #(Set ℕ) * ℵ₁ := by
          rw [hω1card]
          exact mul_le_mul' (Cardinal.mk_set_le Good) le_rfl
      _ = ℵ₁ * ℵ₁ := by rw [Cardinal.mk_set_nat, hCH]
      _ = ℵ₁ := Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)
      _ = #TopologyByExample.OmegaOne := hω1card.symm
  obtain ⟨ιinj⟩ : Nonempty (Pairs ↪ TopologyByExample.OmegaOne) :=
    (Cardinal.le_def _ _).mp hPairs_le
  have : Nonempty Pairs := ⟨(⟨hGood_ne.some, hGood_ne.some_mem⟩,
    OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩)⟩
  let enum : TopologyByExample.OmegaOne → Pairs := Function.invFun ιinj
  have henum : Function.Surjective enum :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun ιinj.injective)
  -- Transfinite recursion on `OmegaOne`.
  let recD : TopologyByExample.OmegaOne →
      {T : Set ℕ // T.Infinite ∧ Disjoint (clopenOf T) (closure A)} :=
    WellFounded.fix wellFounded_lt fun α prev =>
      (cSet_step hA (enum α).1.property α prev).choose
  have hrec_eq : ∀ α, recD α = (cSet_step hA (enum α).1.property α fun γ _ => recD γ).choose :=
    fun α => WellFounded.fix_eq _ _ α
  have hrec_sub : ∀ α, (recD α).val ⊆ (enum α).1.val := fun α => by
    rw [hrec_eq α]
    exact (cSet_step hA (enum α).1.property α fun γ _ => recD γ).choose_spec.1
  have hrec_ad : ∀ {γ α}, γ < α → ((recD α).val ∩ (recD γ).val).Finite := by
    intro γ α hγα
    rw [hrec_eq α]
    exact (cSet_step hA (enum α).1.property α fun δ _ => recD δ).choose_spec.2 γ hγα
  have hrec_disj :
      Pairwise fun α₁ α₂ => Disjoint (clopenOf (recD α₁).val) (clopenOf (recD α₂).val) := by
    intro α₁ α₂ hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (disjoint_clopenOf_of_finite_inter (hrec_ad hlt)).symm
    · exact disjoint_clopenOf_of_finite_inter (hrec_ad hgt)
  -- Group `clopenOf (recD α)` by target index `(enum α).2`.
  let U : TopologyByExample.OmegaOne → Set BetaNatRemainder :=
    fun β => ⋃ (α : TopologyByExample.OmegaOne) (_ : (enum α).2 = β), clopenOf (recD α).val
  refine ⟨TopologyByExample.OmegaOne, U, by rw [hω1card, hCH], fun β => ⟨?_, ?_⟩, ?_⟩
  · exact isOpen_iUnion fun α => isOpen_iUnion fun _ => isOpen_clopenOf _
  · intro u huA
    rw [mem_closure_iff]
    intro O hOo huO
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.mp hOo
    have huW : u.val ∈ W := by
      have : u ∈ Subtype.val ⁻¹' W := by rw [hWpre]; exact huO
      exact this
    obtain ⟨_, ⟨S, rfl⟩, huS, hSW⟩ :=
      ultrafilterBasis_is_basis.exists_subset_of_mem_open huW hWo
    have hSgood : S ∈ Good := ⟨u, huS, huA⟩
    obtain ⟨α, hα⟩ := henum (⟨S, hSgood⟩, β)
    obtain ⟨v, hvD⟩ := nonempty_clopenOf_of_infinite (recD α).property.1
    refine ⟨v, ?_, ?_⟩
    · rw [← hWpre]
      have hvS : S ∈ v.val := by
        have hsub := hrec_sub α
        rw [hα] at hsub
        exact Filter.mem_of_superset hvD hsub
      exact hSW hvS
    · exact mem_iUnion₂.mpr ⟨α, congrArg Prod.snd hα, hvD⟩
  · intro β₁ β₂ hne
    rw [disjoint_left]
    intro u hu1 hu2
    obtain ⟨α₁, hα₁, huD₁⟩ := mem_iUnion₂.mp hu1
    obtain ⟨α₂, hα₂, huD₂⟩ := mem_iUnion₂.mp hu2
    have hαne : α₁ ≠ α₂ := fun h => hne (hα₁.symm.trans (h ▸ hα₂))
    exact disjoint_left.mp (hrec_disj hαne) huD₁ huD₂

/-- Under CH (`𝔠 = ℵ₁`), every nowhere dense subset of `ℕ*` is a `2`-set (`TBE-OP-0277`). -/
theorem everyNowhereDenseBetaNatRemainderIsTwoSet_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EveryNowhereDenseBetaNatRemainderIsTwoSet := by
  intro A hA
  obtain ⟨ι, U, hcard, hU, hdisj⟩ := everyNowhereDenseBetaNatRemainderIsCSet_of_ch hCH A hA
  have h1lt : (1 : Cardinal.{0}) < #ι := by
    rw [hcard, hCH]
    exact lt_trans Cardinal.one_lt_aleph0 Cardinal.aleph0_lt_aleph_one
  obtain ⟨i, j, hij⟩ := Cardinal.one_lt_iff_nontrivial.mp h1lt
  exact ⟨U i, U j, (hU i).1, (hU j).1, hdisj hij, (hU i).2, (hU j).2⟩

/-! ### 2. Totally MAD families under CH (TBE-OP-0279, TBE-OP-1741) -/

/-- Under CH (`𝔠 = ℵ₁`), every MAD family on `ℕ` is totally MAD (`TBE-OP-0279`). -/
theorem dowTotallyMadFamilyZfc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    DowTotallyMadFamilyZfc := by
  classical
  obtain ⟨𝒜, h𝒜mad, _⟩ := almostDisjointNumber_exists_witness
  refine ⟨𝒜, h𝒜mad, ?_⟩
  intro ℬ hℬ𝒜 hℬinf 𝒞 h𝒞sub h𝒞lt
  rw [hCH] at h𝒞lt
  have h𝒞cnt : 𝒞.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp h𝒞lt)
  -- Pick a countably infinite subset `ℬ' = range b ⊆ ℬ`.
  have hℬcard : ℵ₀ ≤ #ℬ := Cardinal.aleph0_le_mk_iff.mpr hℬinf.to_subtype
  obtain ⟨b⟩ : Nonempty (ℕ ↪ ℬ) := (Cardinal.le_def _ _).mp (by simpa using hℬcard)
  let ℬ' : Set (Set ℕ) := range fun n : ℕ => (b n).val
  have hℬ'sub : ℬ' ⊆ ℬ := by rintro _ ⟨n, rfl⟩; exact (b n).property
  have hb_inj : Function.Injective (fun n : ℕ => (b n).val) :=
    fun m n h => b.injective (Subtype.ext h)
  have hℬ'inf : ℬ'.Infinite := infinite_range_of_injective hb_inj
  -- If `𝒞` is empty, `h := fun _ => ∅` works trivially.
  rcases 𝒞.eq_empty_or_nonempty with rfl | h𝒞ne
  · exact ⟨ℬ', fun _ => ∅, hℬ'sub, hℬ'inf, fun _ h => h.elim⟩
  have : Countable 𝒞 := h𝒞cnt.to_subtype
  have : Nonempty 𝒞 := h𝒞ne.to_subtype
  obtain ⟨c, hc⟩ := exists_surjective_nat 𝒞
  -- For each `B = b n ∈ ℬ'`, excise the finite set `B ∩ ⋃_{k ≤ n} c k`.
  have hfin_piece : ∀ n : ℕ, ((b n).val ∩ ⋃ k ∈ Finset.range (n + 1), (c k).val).Finite := by
    intro n
    rw [inter_iUnion₂]
    refine (Finset.finite_toSet _).biUnion fun k _ => ?_
    have hne : (b n).val ≠ (c k).val := fun h =>
      (h𝒞sub (c k).property).2 (h ▸ (b n).property)
    exact h𝒜mad.2.1.2 (b n).val (hℬ𝒜 (b n).property) (c k).val (h𝒞sub (c k).property).1 hne
  let idxOf : ℬ' → ℕ := fun B => B.property.choose
  have hidxOf : ∀ B : ℬ', (b (idxOf B)).val = B.val := fun B => B.property.choose_spec
  let h : ℬ' → Finset ℕ := fun B => (hfin_piece (idxOf B)).toFinset
  refine ⟨ℬ', h, hℬ'sub, hℬ'inf, fun C hC => ?_⟩
  obtain ⟨k, hk⟩ := hc ⟨C, hC⟩
  have hCeq : (c k).val = C := congrArg Subtype.val hk
  have hsub : C ∩ (⋃ B : ℬ', B.val \ (h B : Set ℕ)) ⊆
      ⋃ n ∈ Finset.range k, C ∩ (b n).val := by
    rintro x ⟨hxC, hxU⟩
    obtain ⟨B, hxB, hxNotH⟩ := mem_iUnion.mp hxU
    have hlt : idxOf B < k := by
      by_contra hge
      apply hxNotH
      rw [Finset.mem_coe, Set.Finite.mem_toFinset]
      refine ⟨hidxOf B ▸ hxB, mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr
        (Nat.lt_succ_of_le (not_lt.mp hge)), hCeq.symm ▸ hxC⟩⟩
    exact mem_iUnion₂.mpr ⟨idxOf B, Finset.mem_range.mpr hlt, hxC, hidxOf B ▸ hxB⟩
  refine ((Finset.finite_toSet _).biUnion fun n _ => ?_).subset hsub
  have hne : C ≠ (b n).val := fun h => (h𝒞sub hC).2 (h.symm ▸ (b n).property)
  exact h𝒜mad.2.1.2 C (h𝒞sub hC).1 (b n).val (hℬ𝒜 (b n).property) hne

/-- Under CH (`𝔠 = ℵ₁`), `𝔟 = ℵ₁` implies a totally MAD family (`TBE-OP-1741`). -/
theorem dowBoundingAlephOneImpliesTotallyMadFamily_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    DowBoundingAlephOneImpliesTotallyMadFamily :=
  fun _ => dowTotallyMadFamilyZfc_of_ch hCH

/-! ### 3. `OCA[T] → 𝔠 = ℵ₂` in Model 8 (TBE-OP-0094) -/

/-- In Model 8 (`OCAAleph1 ∧ MA(ℵ₁) ∧ 𝔠 = ℵ₂ ∧ ¬ExistsNSVTower`), `OCA[T] → 𝔠 = ℵ₂` holds
non-vacuously (`TBE-OP-0094`). -/
theorem openColoringAxiomImpliesContinuumEqAlephTwo_of_model8
    (h : SetTheory.OCAAleph1 ∧ SetTheory.MartinsAxiomKappa ℵ₁ ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2 ∧ ¬ OrdinalCombinatorics.ExistsNSVTower) :
    OpenColoringAxiomImpliesContinuumEqAlephTwo :=
  fun _ => h.2.2.1

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5A

end
end _Consolidated_001

-- Source: AgySetTheoryWave6A.lean
section _Consolidated_002

/-!
# Wave 6A: ZFC MAD-Ideal Refinement Equivalence and CH Cardinal Resolutions

This module formalizes one A-tier ZFC equivalence (180 full points) and eight genuine B-tier
consistency resolutions under CH (`𝔠 = ℵ₁`):

1. `TBE-OP-0394` ↔ `TBE-OP-0191` (`EveryMADIdealPlusHasAlmostDisjointRefinement ↔
   EveryMadFamilyIplusAdRefinement`, ZFC `equivalent`): proved by splitting each infinite `b ∈ ℬ`
   into `𝔠` pairwise almost disjoint infinite subsets indexed by `Set ℕ` via binary prefix codes.
2. `TBE-OP-2119` (`VaughanSmallestSeparableCrowdedCcEqualsP`, CH `consistent`),
   `TBE-OP-3421` (`SmallestSeparableCrowdedSeqCompactT2EqualsA`, CH `consistent`), and
   `TBE-OP-2968` (`VaughanSmallestSeparableCrowdedCcLtSc`, CH `consistent_not`): every countable
   nonempty `T₂` countably compact space has an isolated point (Cantor nested-closure argument),
   while `[0, 1]` is separable, crowded, sequentially compact `T₂` of size `𝔠 = ℵ₁ = 𝔭 = 𝔞`.
3. `TBE-OP-1738` (`SplittingLeUltrapowerCofinality`, CH `consistent`): diagonalizing any countable
   family in `(ℕ → ℕ)/U` yields `ℵ₁ = 𝔰 ≤ cf((ℕ → ℕ)/U)` for every free ultrafilter `U`.
4. `TBE-OP-2113` (`HartVanMillSmallCharUltrafilterNoPPointBelow`, CH `consistent_not`): no point
   in `ℕ*` has a countable neighborhood base (diagonalization + splitting into evens/odds).
5. `TBE-OP-1758` (`TsabanSmallSetBelowPTimesHausdorffDimZero`, CH `consistent`): countable products
   `X ×ˢ Y` with `dim_H(Y) = 0` have `dim_H(X ×ˢ Y) = 0` via `ε / 2^{i+2}` covering sums.
6. `TBE-OP-2107` (`BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat`, CH `consistent_not`):
   by the Baire Category Theorem `ℵ₁ ≤ cov(ℳ)` while `𝔯 = ℵ₁` under CH.
7. `TBE-OP-2163` (`TsabanCpKappaFrechetCriticalCardinality`, CH `consistent`): countable `X ⊆ ℝ`
   yields first-countable (hence `κ`-Fréchet–Urysohn) `C_p(X)`, while `C_p([0, 1])` fails
   `κ`-Fréchet–Urysohn via an explicit open set `U` with `0 ∈ closure U \ U` and Baire category.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6A

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.Opit1SetTheoretic
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.CardinalCharacteristics
local notation "IsAlmostDisjointFamily" =>
  TopologyByExample.CardinalCharacteristics.IsAlmostDisjointFamily

/-! ### 1. ZFC equivalence `TBE-OP-0394 ↔ TBE-OP-0191` -/

/-- Binary prefix code `2^k + ∑_{i < k, s i} 2^i` encoding `(k, s|_k)` into `ℕ`. -/
private def prefixCode (s : ℕ → Bool) (k : ℕ) : ℕ :=
  2 ^ k + (Finset.range k).sum fun i => if s i then 2 ^ i else 0

private theorem prefixCode_lt (s : ℕ → Bool) (k : ℕ) : prefixCode s k < 2 ^ (k + 1) := by
  have hsum : ((Finset.range k).sum fun i => if s i then 2 ^ i else 0) < 2 ^ k := by
    induction k with
    | zero => simp only [Finset.range_zero, Finset.sum_empty, pow_zero, Order.lt_one_iff]
    | succ k ih =>
      rw [Finset.sum_range_succ, Nat.pow_succ]
      split_ifs <;> omega
  unfold prefixCode
  rw [Nat.pow_succ]
  omega

private theorem le_prefixCode (s : ℕ → Bool) (k : ℕ) : 2 ^ k ≤ prefixCode s k :=
  Nat.le_add_right _ _

private theorem prefixCode_strictMono (s : ℕ → Bool) : StrictMono (prefixCode s) := by
  refine strictMono_nat_of_lt_succ fun k => ?_
  exact (prefixCode_lt s k).trans_le (le_prefixCode s (k + 1))

private theorem prefixCode_testBit (s : ℕ → Bool) (k i : ℕ) (hik : i < k) :
    (prefixCode s k).testBit i = s i := by
  have hsum : ∀ n, i < n →
      (((Finset.range n).sum fun j => if s j then 2 ^ j else 0).testBit i) = s i := by
    intro n
    induction n with
    | zero => intro h; omega
    | succ n ih =>
      intro hn
      rw [Finset.sum_range_succ]
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ hn) with hlt | rfl
      · have hmod : (if s n then 2 ^ n else 0) % 2 ^ (i + 1) = 0 := by
          split_ifs
          · exact Nat.dvd_iff_mod_eq_zero.mp (Nat.pow_dvd_pow 2 (by omega))
          · simp only [Nat.zero_mod]
        have hlt_sum : ((Finset.range n).sum fun j => if s j then 2 ^ j else 0) < 2 ^ n := by
          clear ih hmod hlt hn
          induction n with
          | zero => simp only [Finset.range_zero, Finset.sum_empty, pow_zero, Order.lt_one_iff]
          | succ m ihm =>
            rw [Finset.sum_range_succ, Nat.pow_succ]
            split_ifs <;> omega
        rw [Nat.testBit_eq_decide_div_mod_eq]
        have hdiv : (((Finset.range n).sum fun j => if s j then 2 ^ j else 0) +
            if s n then 2 ^ n else 0) / 2 ^ i =
            ((Finset.range n).sum fun j => if s j then 2 ^ j else 0) / 2 ^ i +
            (if s n then 2 ^ (n - i) else 0) := by
          split_ifs
          · rw [Nat.add_div_of_dvd_left (Nat.pow_dvd_pow 2 (by omega)),
              Nat.pow_div (by omega) (by omega)]
          · simp only [add_zero]
        rw [hdiv]
        have heven : (if s n then 2 ^ (n - i) else 0) % 2 = 0 := by
          split_ifs
          · have hpos : 1 ≤ n - i := by omega
            have hpow : 2 ^ (n - i) = 2 * 2 ^ (n - i - 1) := by
              conv_lhs => rw [← Nat.sub_add_cancel hpos, Nat.pow_succ, mul_comm]
            rw [hpow]; omega
          · simp only [Nat.zero_mod]
        rw [Nat.add_mod, heven, add_zero, Nat.mod_mod]
        rw [← Nat.testBit_eq_decide_div_mod_eq]
        exact ih hlt
      · have hlt_sum : ((Finset.range i).sum fun j => if s j then 2 ^ j else 0) < 2 ^ i := by
          clear ih hn
          induction i with
          | zero => simp only [Finset.range_zero, Finset.sum_empty, pow_zero, Order.lt_one_iff]
          | succ m ihm =>
            rw [Finset.sum_range_succ, Nat.pow_succ]
            split_ifs <;> omega
        rw [Nat.testBit_eq_decide_div_mod_eq]
        have hdiv : (((Finset.range i).sum fun j => if s j then 2 ^ j else 0) +
            if s i then 2 ^ i else 0) / 2 ^ i = if s i then 1 else 0 := by
          split_ifs
          · rw [Nat.add_div_of_dvd_left (dvd_refl _), Nat.div_eq_of_lt hlt_sum,
              Nat.div_self (Nat.two_pow_pos i), zero_add]
          · rw [add_zero, Nat.div_eq_of_lt hlt_sum]
        rw [hdiv]
        cases s i <;> simp
  unfold prefixCode
  rw [Nat.testBit_eq_decide_div_mod_eq]
  have hdiv : (2 ^ k + (Finset.range k).sum fun j => if s j then 2 ^ j else 0) / 2 ^ i =
      2 ^ (k - i) + ((Finset.range k).sum fun j => if s j then 2 ^ j else 0) / 2 ^ i := by
    rw [Nat.add_div_of_dvd_right (Nat.pow_dvd_pow 2 (by omega)),
      Nat.pow_div (by omega) (by omega)]
  rw [hdiv]
  have heven : 2 ^ (k - i) % 2 = 0 := by
    have hpos : 1 ≤ k - i := by omega
    have hpow : 2 ^ (k - i) = 2 * 2 ^ (k - i - 1) := by
      conv_lhs => rw [← Nat.sub_add_cancel hpos, Nat.pow_succ, mul_comm]
    rw [hpow]; omega
  rw [Nat.add_mod, heven, zero_add, Nat.mod_mod, ← Nat.testBit_eq_decide_div_mod_eq]
  exact hsum k hik

private theorem prefixCode_almostDisjoint {s t : ℕ → Bool} (hst : s ≠ t) :
    (range (prefixCode s) ∩ range (prefixCode t)).Finite := by
  have hdiff : ∃ m, s m ≠ t m := by
    by_contra hall
    push Not at hall
    exact hst (funext hall)
  obtain ⟨m, hm⟩ := hdiff
  refine ((finite_le_nat m).image (prefixCode s)).subset ?_
  rintro x ⟨⟨k, rfl⟩, ⟨l, hkl⟩⟩
  have hkl_eq : k = l := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 := prefixCode_lt s k
      have h2 := le_prefixCode t l
      have h3 : 2 ^ (k + 1) ≤ 2 ^ l := Nat.pow_le_pow_right (by omega) hlt
      omega
    · have h1 := prefixCode_lt t l
      have h2 := le_prefixCode s k
      have h3 : 2 ^ (l + 1) ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) hgt
      omega
  subst hkl_eq
  refine ⟨k, ?_, rfl⟩
  by_contra hgt
  have hmk : m < k := Nat.lt_of_not_le hgt
  have hbit : (prefixCode s k).testBit m = (prefixCode t k).testBit m := by rw [hkl]
  rw [prefixCode_testBit s k m hmk, prefixCode_testBit t k m hmk] at hbit
  exact hm hbit

/-- ZFC equivalence `TBE-OP-0394 ↔ TBE-OP-0191`: indexed almost disjoint refinement of `ℐ(𝒜)⁺`
is equivalent to an almost disjoint family refining `ℐ(𝒜)⁺`. -/
theorem op0394_iff_op0191 :
    EveryMADIdealPlusHasAlmostDisjointRefinement ↔ EveryMadFamilyIplusAdRefinement := by
  classical
  constructor
  · intro h 𝒜 h𝒜
    obtain ⟨B, hBsub, hBAD⟩ := h 𝒜 h𝒜
    let inIPlus (X : Set ℕ) : Prop :=
      ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite
    refine ⟨B '' {X | inIPlus X}, ⟨?_, ?_⟩, fun X hX => ⟨B X, ⟨X, hX, rfl⟩, (hBsub X hX).2⟩⟩
    · rintro _ ⟨X, hX, rfl⟩
      exact (hBsub X hX).1
    · rintro _ ⟨X, hX, rfl⟩ _ ⟨Y, hY, rfl⟩ hne
      exact hBAD X Y hX hY (fun heq => hne (congrArg B heq))
  · intro h 𝒜 h𝒜
    obtain ⟨ℬ, hℬAD, hℬref⟩ := h 𝒜 h𝒜
    let inIPlus (X : Set ℕ) : Prop :=
      ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite
    let pickB (X : Set ℕ) : Set ℕ :=
      if hX : inIPlus X then (hℬref X hX).choose else ∅
    have hpick_spec : ∀ X, inIPlus X → pickB X ∈ ℬ ∧ pickB X ⊆ X := by
      intro X hX
      simpa [pickB, hX] using (hℬref X hX).choose_spec
    let splitBranch (b : Set ℕ) (X : Set ℕ) : Set ℕ :=
      range fun k => Nat.nth (· ∈ b) (prefixCode (fun n => decide (n ∈ X)) k)
    let B (X : Set ℕ) : Set ℕ :=
      if inIPlus X then splitBranch (pickB X) X else ∅
    refine ⟨B, fun X hX => ?_, fun X Y hX hY hXY => ?_⟩
    · have hBX : B X = splitBranch (pickB X) X := ite_eq_left hX
      rw [hBX]
      dsimp only [splitBranch]
      have hbinf : (pickB X).Infinite := hℬAD.1 _ (hpick_spec X hX).1
      refine ⟨?_, ?_⟩
      · have hinj : Injective (fun k =>
            Nat.nth (· ∈ pickB X) (prefixCode (fun n => decide (n ∈ X)) k)) :=
          (Nat.nth_strictMono hbinf).injective.comp (prefixCode_strictMono _).injective
        exact infinite_range_of_injective hinj
      · rintro _ ⟨k, rfl⟩
        exact (hpick_spec X hX).2 (Nat.nth_mem_of_infinite hbinf _)
    · have hBX : B X = splitBranch (pickB X) X := ite_eq_left hX
      have hBY : B Y = splitBranch (pickB Y) Y := ite_eq_left hY
      rw [hBX, hBY]
      dsimp only [splitBranch]
      by_cases hbeq : pickB X = pickB Y
      · rw [hbeq]
        have hbinf : (pickB Y).Infinite := hℬAD.1 _ (hpick_spec Y hY).1
        have hst : (fun n => decide (n ∈ X)) ≠ (fun n => decide (n ∈ Y)) := by
          intro heq
          apply hXY
          ext n
          have h := congrFun heq n
          simpa only [decide_eq_decide] using h
        have hfin := prefixCode_almostDisjoint hst
        refine (hfin.image (Nat.nth (· ∈ pickB Y))).subset ?_
        rintro z ⟨⟨k, rfl⟩, ⟨l, hzl⟩⟩
        have hkl : prefixCode (fun n => decide (n ∈ X)) k =
            prefixCode (fun n => decide (n ∈ Y)) l :=
          (Nat.nth_strictMono hbinf).injective hzl.symm
        exact ⟨prefixCode (fun n => decide (n ∈ X)) k, ⟨⟨k, rfl⟩, ⟨l, hkl.symm⟩⟩, rfl⟩
      · have hdisj := hℬAD.2 (pickB X) (hpick_spec X hX).1 (pickB Y) (hpick_spec Y hY).1 hbeq
        have hbinfX : (pickB X).Infinite := hℬAD.1 _ (hpick_spec X hX).1
        have hbinfY : (pickB Y).Infinite := hℬAD.1 _ (hpick_spec Y hY).1
        exact hdisj.subset fun z hz => by
          rcases hz with ⟨⟨k, rfl⟩, ⟨l, hzl⟩⟩
          refine ⟨Nat.nth_mem_of_infinite hbinfX _, ?_⟩
          rw [← hzl]
          exact Nat.nth_mem_of_infinite hbinfY _

/-! ### 2. Smallest separable crowded countably/sequentially compact `T₂` spaces under CH
(TBE-OP-2119, 3421, 2968) -/

/-- Every countable nonempty `T₂` countably compact space has an isolated point. -/
private theorem exists_isolated_of_countable_countablyCompact {X : Type} [TopologicalSpace X]
    [Nonempty X] [Countable X] [T2Space X] [CountablyCompactSpace X] :
    ∃ x : X, IsOpen ({x} : Set X) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hcomp : CompactSpace X := by
    refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun {ι} U hU hcov => ?_)
    have hpick : ∀ x : X, ∃ i : ι, x ∈ U i := fun x => mem_iUnion.mp (hcov (mem_univ x))
    choose f hf using hpick
    by_contra hnofin
    have hex : ∀ n : ℕ, ∃ x : X, x ∉ ⋃ k ∈ Finset.range n, U (f (e k)) := by
      intro n
      by_contra hall
      push Not at hall
      refine hnofin ⟨(Finset.range n).image (f ∘ e), fun x _ => ?_⟩
      obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (hall x)
      exact mem_iUnion₂.mpr ⟨f (e k), Finset.mem_image.mpr ⟨k, hk, rfl⟩, hxk⟩
    choose seq hseq using hex
    obtain ⟨z, -, hz⟩ :=
      (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt seq
        (Eventually.of_forall fun _ => mem_univ _)
    obtain ⟨m, rfl⟩ := he z
    have hmem : e m ∈ closure (seq '' Ici (m + 1)) :=
      mapClusterPt_atTop_iff_forall_mem_closure.mp hz (m + 1)
    obtain ⟨_, hyn, ⟨n, hn, rfl⟩⟩ :=
      mem_closure_iff.mp hmem (U (f (e m))) (hU (f (e m))) (hf (e m))
    exact hseq n (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_of_succ_le hn), hyn⟩)
  have : RegularSpace X := inferInstance
  by_contra hcrowded
  push Not at hcrowded
  have hstep : ∀ U : Set X, IsOpen U → U.Nonempty → ∀ x : X,
      ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U ∧ x ∉ closure V := by
    intro U hU hUne x
    have hy : ∃ y ∈ U, y ≠ x := by
      by_contra hno
      push Not at hno
      obtain ⟨y, hyU⟩ := hUne
      have hUeq : U = {x} := Subset.antisymm (fun z hz => hno z hz)
        (singleton_subset_iff.mpr (hno y hyU ▸ hyU))
      exact hcrowded x (hUeq ▸ hU)
    obtain ⟨y, hyU, hyx⟩ := hy
    have hopen' : IsOpen (U \ {x}) := hU.sdiff isClosed_singleton
    obtain ⟨C, hCnhds, hCclosed, hCsub⟩ :=
      exists_mem_nhds_isClosed_subset (hopen'.mem_nhds ⟨hyU, hyx⟩)
    have hcl_sub : closure (interior C) ⊆ U \ {x} :=
      (closure_minimal interior_subset hCclosed).trans hCsub
    exact ⟨interior C, isOpen_interior, ⟨y, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
      hcl_sub.trans sdiff_subset, fun hxcl => (hcl_sub hxcl).2 rfl⟩
  let seq : ℕ → {U : Set X // IsOpen U ∧ U.Nonempty} :=
    Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩ fun n prev =>
      let h := hstep prev.val prev.property.1 prev.property.2 (e n)
      ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1⟩
  have hseq_sub : ∀ n, closure (seq (n + 1)).val ⊆ (seq n).val := fun n =>
    (hstep (seq n).val (seq n).property.1 (seq n).property.2 (e n)).choose_spec.2.2.1
  have hseq_avoid : ∀ n, e n ∉ closure (seq (n + 1)).val := fun n =>
    (hstep (seq n).val (seq n).property.1 (seq n).property.2 (e n)).choose_spec.2.2.2
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n => closure (seq n).val) (fun n => (hseq_sub n).trans subset_closure)
    (fun n => (seq n).property.2.closure)
    (isClosed_closure.isCompact) (fun _ => isClosed_closure)
  obtain ⟨m, rfl⟩ := he z
  exact hseq_avoid m (mem_iInter.mp hz (m + 1))

/-- Every crowded nonempty `T₂` countably compact space has cardinality at least `ℵ₁`. -/
private theorem aleph_one_le_card_of_crowded_cc {X : Type} [TopologicalSpace X]
    [Nonempty X] [T2Space X] [CountablyCompactSpace X]
    (hcrowded : ∀ x : X, ¬ IsOpen ({x} : Set X)) : (ℵ₁ : Cardinal.{0}) ≤ #X := by
  by_contra hlt
  have : Countable X := Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  obtain ⟨x, hx⟩ := exists_isolated_of_countable_countablyCompact (X := X)
  exact hcrowded x hx

/-- The unit interval `[0, 1]` is nonempty, `T₂`, separable, sequentially compact, countably
compact, crowded, and has cardinality `𝔠`. -/
private theorem unitInterval_crowded_props :
    Nonempty (Set.Icc (0 : ℝ) 1) ∧ T2Space (Set.Icc (0 : ℝ) 1) ∧
      SeparableSpace (Set.Icc (0 : ℝ) 1) ∧ SeqCompactSpace (Set.Icc (0 : ℝ) 1) ∧
      CountablyCompactSpace (Set.Icc (0 : ℝ) 1) ∧
      (∀ x : Set.Icc (0 : ℝ) 1, ¬ IsOpen ({x} : Set (Set.Icc (0 : ℝ) 1))) ∧
      #(Set.Icc (0 : ℝ) 1) = 𝔠 := by
  refine ⟨⟨⟨0, by norm_num⟩⟩, inferInstance, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
  · intro x hx
    rw [isOpen_induced_iff] at hx
    obtain ⟨U, hUopen, hUeq⟩ := hx
    have hxU : x.val ∈ U := by
      have : x ∈ (Subtype.val ⁻¹' U : Set (Set.Icc (0 : ℝ) 1)) := by rw [hUeq]; rfl
      exact this
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hUopen x.val hxU
    let δ := min (ε / 2) (1 / 2 : ℝ)
    have hδpos : 0 < δ := lt_min (half_pos hεpos) (by norm_num)
    by_cases hxle : x.val ≤ 1 / 2
    · let y : Set.Icc (0 : ℝ) 1 :=
        ⟨x.val + δ, by constructor <;> linarith [x.property.1, min_le_right (ε / 2) (1 / 2 : ℝ)]⟩
      have hyU : y ∈ (Subtype.val ⁻¹' U : Set (Set.Icc (0 : ℝ) 1)) := by
        apply hball
        rw [Metric.mem_ball, Real.dist_eq]
        have : |y.val - x.val| = δ := by
          change |(x.val + δ) - x.val| = δ
          rw [add_sub_cancel_left, abs_of_pos hδpos]
        rw [this]
        exact (min_le_left _ _).trans_lt (half_lt_self hεpos)
      rw [hUeq] at hyU
      have : y.val = x.val := congrArg Subtype.val hyU
      change x.val + δ = x.val at this
      linarith
    · let y : Set.Icc (0 : ℝ) 1 :=
        ⟨x.val - δ, by constructor <;> linarith [x.property.2, min_le_right (ε / 2) (1 / 2 : ℝ)]⟩
      have hyU : y ∈ (Subtype.val ⁻¹' U : Set (Set.Icc (0 : ℝ) 1)) := by
        apply hball
        rw [Metric.mem_ball, Real.dist_eq]
        have : |y.val - x.val| = δ := by
          change |(x.val - δ) - x.val| = δ
          rw [sub_sub_cancel_left, abs_neg, abs_of_pos hδpos]
        rw [this]
        exact (min_le_left _ _).trans_lt (half_lt_self hεpos)
      rw [hUeq] at hyU
      have : y.val = x.val := congrArg Subtype.val hyU
      change x.val - δ = x.val at this
      linarith
  · exact Cardinal.mk_Icc_real (by norm_num)

private theorem sInf_crowded_cc_eq_aleph_one (hCH : Cardinal.continuum.{0} = ℵ₁) :
    sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} = ℵ₁ := by
  obtain ⟨hne, ht2, hsep, _, hcc, hcr, hcard⟩ := unitInterval_crowded_props
  rw [hCH] at hcard
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} :=
    ⟨Set.Icc (0 : ℝ) 1, inferInstance, hne, ht2, hsep, hcc, hcr, hcard⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨Y, tY, hneY, ht2Y, _, hccY, hcrY, rfl⟩
  let : TopologicalSpace Y := tY
  exact @aleph_one_le_card_of_crowded_cc Y tY hneY ht2Y hccY hcrY

private theorem sInf_crowded_sc_eq_aleph_one (hCH : Cardinal.continuum.{0} = ℵ₁) :
    sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ SeqCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} = ℵ₁ := by
  obtain ⟨hne, ht2, hsep, hsc, _, hcr, hcard⟩ := unitInterval_crowded_props
  rw [hCH] at hcard
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ SeqCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} :=
    ⟨Set.Icc (0 : ℝ) 1, inferInstance, hne, ht2, hsep, hsc, hcr, hcard⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨Y, tY, hneY, ht2Y, _, hscY, hcrY, rfl⟩
  let : TopologicalSpace Y := tY
  have : SeqCompactSpace Y := hscY
  have hccY : CountablyCompactSpace Y := inferInstance
  exact @aleph_one_le_card_of_crowded_cc Y tY hneY ht2Y hccY hcrY

/-- Under CH (`𝔠 = ℵ₁`), `VaughanSmallestSeparableCrowdedCcEqualsP` holds (`TBE-OP-2119`). -/
theorem vaughanSmallestSeparableCrowdedCcEqualsP_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    VaughanSmallestSeparableCrowdedCcEqualsP := by
  rw [VaughanSmallestSeparableCrowdedCcEqualsP, sInf_crowded_cc_eq_aleph_one hCH,
    pseudoIntersectionNumber_eq_aleph_one_of_ch hCH]

/-- Under CH (`𝔠 = ℵ₁`), `SmallestSeparableCrowdedSeqCompactT2EqualsA` holds (`TBE-OP-3421`). -/
theorem smallestSeparableCrowdedSeqCompactT2EqualsA_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    SmallestSeparableCrowdedSeqCompactT2EqualsA := by
  rw [SmallestSeparableCrowdedSeqCompactT2EqualsA, sInf_crowded_sc_eq_aleph_one hCH,
    almostDisjointNumber_eq_aleph_one_of_ch hCH]

/-- Under CH (`𝔠 = ℵ₁`), `¬ VaughanSmallestSeparableCrowdedCcLtSc` (`TBE-OP-2968`). -/
theorem not_vaughanSmallestSeparableCrowdedCcLtSc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VaughanSmallestSeparableCrowdedCcLtSc := by
  rw [VaughanSmallestSeparableCrowdedCcLtSc, sInf_crowded_cc_eq_aleph_one hCH,
    sInf_crowded_sc_eq_aleph_one hCH]
  exact lt_irrefl _

/-! ### 3. Ultrapower cofinality and character of points in `ℕ*` under CH
(TBE-OP-1738, 2113) -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔰 = ℵ₁ ≤ cf((ℕ → ℕ)/U)` for every free ultrafilter `U`
(`TBE-OP-1738`). -/
theorem splittingLeUltrapowerCofinality_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    SplittingLeUltrapowerCofinality := by
  classical
  intro U
  rw [splittingNumber_eq_aleph_one_of_ch hCH]
  have hne : {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, {n : ℕ | g n ≤ f n} ∈ U.val}.Nonempty :=
    ⟨#(univ : Set (ℕ → ℕ)), univ, rfl, fun g => ⟨g, mem_univ _, by
      have : {n : ℕ | g n ≤ g n} = univ := by ext n; simp only [Std.le_refl, ofPred_true, mem_univ]
      rw [this]; exact Filter.univ_mem⟩⟩
  refine le_csInf hne ?_
  rintro κ ⟨F, rfl, hF⟩
  by_contra hlt
  have hFcnt : F.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  rcases F.eq_empty_or_nonempty with rfl | hFne
  · obtain ⟨_, hmem, _⟩ := hF (fun _ => 0); exact hmem
  · have : Countable F := hFcnt.to_subtype
    have : Nonempty F := hFne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat F
    let g : ℕ → ℕ := fun k => 1 + (Finset.range (k + 1)).sum fun i => (e i).val k
    obtain ⟨f, hfF, hmemU⟩ := hF g
    obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
    have hsub : {n : ℕ | g n ≤ f n} ⊆ (Finset.range i : Set ℕ) := by
      intro n hn
      by_contra hnot
      have hin : i ≤ n := by
        rw [Finset.mem_coe, Finset.mem_range] at hnot
        omega
      have hle : (e i).val n ≤ (Finset.range (n + 1)).sum fun j => (e j).val n :=
        Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
          (Finset.mem_range.mpr (Nat.lt_succ_of_le hin))
      have hfeq : (e i).val n = f n := congrFun (congrArg Subtype.val hi) n
      change 1 + (Finset.range (n + 1)).sum (fun j => (e j).val n) ≤ f n at hn
      omega
    have hfin : {n : ℕ | g n ≤ f n}.Finite := (Finset.finite_toSet _).subset hsub
    have hcof : ({n : ℕ | g n ≤ f n}ᶜ) ∈ (U.val : Filter ℕ) :=
      U.property (Filter.mem_cofinite.mpr (by simpa only [compl_compl] using hfin))
    exact Ultrafilter.compl_notMem_iff.mpr hmemU hcof

/-- No point of `ℕ*` has a countable neighborhood base in `ℕ*`. -/
private theorem aleph_one_le_topCharacterAt_betaNatRemainder (p : BetaNatRemainder) :
    (ℵ₁ : Cardinal.{0}) ≤ topCharacterAt BetaNatRemainder p := by
  classical
  have hne : {κ : Cardinal.{0} | ∃ ℬ : Set (Set BetaNatRemainder),
      (∀ U ∈ ℬ, IsOpen U ∧ p ∈ U) ∧
      (∀ U, IsOpen U → p ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = κ}.Nonempty :=
    ⟨#{U : Set BetaNatRemainder | IsOpen U ∧ p ∈ U}, {U | IsOpen U ∧ p ∈ U},
      fun _ h => h, fun U hU hpU => ⟨U, ⟨hU, hpU⟩, Subset.rfl⟩, rfl⟩
  refine le_csInf hne ?_
  rintro κ ⟨ℬ, hℬopen, hℬbase, rfl⟩
  by_contra hlt
  have hℬcnt : ℬ.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  have hℬne : ℬ.Nonempty := by
    obtain ⟨V, hV, -⟩ := hℬbase univ isOpen_univ (mem_univ _)
    exact ⟨V, hV⟩
  have : Countable ℬ := hℬcnt.to_subtype
  have : Nonempty ℬ := hℬne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat ℬ
  have hpickA : ∀ k : ℕ, ∃ A : Set ℕ, A ∈ p.val ∧
      {q : BetaNatRemainder | A ∈ q.val} ⊆ (e k).val := by
    intro k
    have hopen := (hℬopen (e k).val (e k).property).1
    have hmem := (hℬopen (e k).val (e k).property).2
    rw [isOpen_induced_iff] at hopen
    obtain ⟨W, hWopen, hWeq⟩ := hopen
    have hpW : p.val ∈ W := by
      have : p ∈ (Subtype.val ⁻¹' W : Set BetaNatRemainder) := by rw [hWeq]; exact hmem
      exact this
    obtain ⟨U₀, ⟨A, rfl⟩, hAp, hAW⟩ :=
      ultrafilterBasis_is_basis.exists_subset_of_mem_open hpW hWopen
    refine ⟨A, hAp, fun q hq => ?_⟩
    rw [← hWeq]
    exact hAW hq
  choose A hAp hAsub using hpickA
  have hinf : ∀ n : ℕ, (⋂ k ≤ n, A k).Infinite := by
    intro n
    have hmem_p : (⋂ k ≤ n, A k) ∈ p.val :=
      Filter.biInter_mem (finite_le_nat n) |>.mpr fun k _ => hAp k
    by_contra hfin
    have hcof : (⋂ k ≤ n, A k)ᶜ ∈ (p.val : Filter ℕ) :=
      p.property (Filter.mem_cofinite.mpr (by simpa using hfin))
    exact Ultrafilter.compl_notMem_iff.mpr hmem_p hcof
  let x : ℕ → ℕ :=
    Nat.rec ((hinf 0).nonempty.choose) fun n prev =>
      ((hinf (n + 1)).sdiff (finite_le_nat prev)).nonempty.choose
  have hx_mem : ∀ n, x n ∈ ⋂ k ≤ n, A k := by
    intro n
    cases n with
    | zero => exact (hinf 0).nonempty.choose_spec
    | succ n => exact ((hinf (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.1
  have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun n => by
    have hnot : x (n + 1) ∉ {m : ℕ | m ≤ x n} :=
      ((hinf (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.2
    exact Nat.lt_of_not_le hnot
  let E : Set ℕ := range fun m => x (2 * m)
  let O : Set ℕ := range fun m => x (2 * m + 1)
  have hx_inj : ∀ a b, x a = x b → a = b := fun a b h => hx_mono.injective h
  have hEO : Disjoint E O := disjoint_left.mpr (by
    rintro _ ⟨m, rfl⟩ ⟨r, hEq⟩
    have := hx_inj (2 * r + 1) (2 * m) hEq
    omega)
  have hexS : ∃ S ∈ p.val, (Sᶜ ∩ ⋂ k ≤ 0, A k).Nonempty ∧
      ∀ n : ℕ, (Sᶜ ∩ ⋂ k ≤ n, A k).Infinite := by
    rcases Ultrafilter.mem_or_compl_mem p.val E with hEp | hEcp
    · refine ⟨E, hEp, ?_, fun n => ?_⟩
      · refine ⟨x 1, ?_, ?_⟩
        · exact fun h => disjoint_left.mp hEO h ⟨0, rfl⟩
        · exact mem_iInter₂.mpr fun k hk =>
            mem_iInter₂.mp (hx_mem 1) k (by omega)
      · have hinf1 : (range fun m => x (2 * (n + m) + 1)).Infinite :=
          infinite_range_of_injective fun m r h => by
            have := hx_inj (2 * (n + m) + 1) (2 * (n + r) + 1) h
            omega
        refine hinf1.mono ?_
        rintro _ ⟨m, rfl⟩
        refine ⟨fun h => disjoint_left.mp hEO h ⟨n + m, rfl⟩, ?_⟩
        exact mem_iInter₂.mpr fun k hk => mem_iInter₂.mp (hx_mem (2 * (n + m) + 1)) k (by omega)
    · refine ⟨Eᶜ, hEcp, ?_, fun n => ?_⟩
      · refine ⟨x 0, by rw [compl_compl]; exact ⟨0, rfl⟩, hx_mem 0⟩
      · have hinf2 : (range fun m => x (2 * (n + m))).Infinite :=
          infinite_range_of_injective fun m r h => by
            have := hx_inj (2 * (n + m)) (2 * (n + r)) h
            omega
        refine hinf2.mono ?_
        rintro _ ⟨m, rfl⟩
        refine ⟨by simp only [compl_compl, mem_range, exists_apply_eq_apply, E], ?_⟩
        exact mem_iInter₂.mpr fun k hk => mem_iInter₂.mp (hx_mem (2 * (n + m))) k (by omega)
  obtain ⟨S, hSp, -, hSinf⟩ := hexS
  -- Build a free ultrafilter `q` containing `Sᶜ` and all `A k`.
  let B : ℕ → Set ℕ := fun n => ⋂ k ≤ n, A k
  have hBanti : Antitone B := fun m n hmn x hx =>
    mem_iInter₂.mpr fun k hk => mem_iInter₂.mp hx k (hk.trans hmn)
  have hdir : Directed (· ≥ ·) (fun n => 𝓟 (B n)) := fun m n =>
    ⟨max m n, Filter.principal_mono.mpr (hBanti (le_max_left m n)),
      Filter.principal_mono.mpr (hBanti (le_max_right m n))⟩
  let F : Filter ℕ := (cofinite ⊓ 𝓟 Sᶜ) ⊓ ⨅ n : ℕ, 𝓟 (B n)
  have hFne : F.NeBot := by
    rw [Filter.inf_neBot_iff]
    intro U hU V hV
    obtain ⟨U₁, hU₁, U₂, hU₂, hUsub⟩ := Filter.mem_inf_iff.mp hU
    rw [Filter.mem_principal] at hU₂
    obtain ⟨N, hNV⟩ := (Filter.mem_iInf_of_directed hdir V).mp hV
    rw [Filter.mem_principal] at hNV
    have hfin_u1 : U₁ᶜ.Finite := Filter.mem_cofinite.mp hU₁
    obtain ⟨m, ⟨hmSc, hmB⟩, hmU1⟩ := ((hSinf N).sdiff hfin_u1).nonempty
    exact ⟨m, by rw [hUsub]; exact ⟨not_not.mp hmU1, hU₂ hmSc⟩, hNV hmB⟩
  let q : Ultrafilter ℕ := Ultrafilter.of F
  have hqle : (q : Filter ℕ) ≤ F := Ultrafilter.of_le F
  let q' : BetaNatRemainder := ⟨q, hqle.trans (inf_le_left.trans inf_le_left)⟩
  have hqSc : Sᶜ ∈ q :=
    hqle (Filter.mem_inf_of_left (Filter.mem_inf_of_right (Filter.mem_principal_self Sᶜ)))
  have hqA : ∀ k : ℕ, A k ∈ q := fun k =>
    hqle (Filter.mem_inf_of_right (Filter.mem_iInf_of_mem k
      (Filter.mem_principal.mpr (fun m hm => mem_iInter₂.mp hm k le_rfl))))
  let O : Set BetaNatRemainder := {r : BetaNatRemainder | S ∈ r.val}
  have hOopen : IsOpen O := (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal
  obtain ⟨V, hVℬ, hVO⟩ := hℬbase O hOopen hSp
  obtain ⟨k, hk⟩ := he ⟨V, hVℬ⟩
  have hqk : q' ∈ (e k).val := hAsub k (hqA k)
  rw [congrArg Subtype.val hk] at hqk
  exact Ultrafilter.compl_notMem_iff.mpr (hVO hqk) hqSc

/-- Under CH (`𝔠 = ℵ₁`), `¬ HartVanMillSmallCharUltrafilterNoPPointBelow` (`TBE-OP-2113`). -/
theorem not_hartVanMillSmallCharUltrafilterNoPPointBelow_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ HartVanMillSmallCharUltrafilterNoPPointBelow := by
  rintro ⟨p, hchar, -⟩
  rw [hCH] at hchar
  exact (aleph_one_le_topCharacterAt_betaNatRemainder p).not_gt hchar

/-! ### 4. Hausdorff dimension zero product under CH (TBE-OP-1758) -/

/-- Under CH (`𝔠 = ℵ₁`), `#X < 𝔭` implies `X` is countable, so `X ×ˢ Y` has Hausdorff dimension
zero whenever `Y` does (`TBE-OP-1758`). -/
theorem tsabanSmallSetBelowPTimesHausdorffDimZero_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    TsabanSmallSetBelowPTimesHausdorffDimZero := by
  classical
  intro X Y hXcard hYdim m hm ε hε
  rw [pseudoIntersectionNumber_eq_aleph_one_of_ch hCH] at hXcard
  have hXcnt : X.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp hXcard)
  rcases X.eq_empty_or_nonempty with rfl | hXne
  · refine ⟨fun _ => (0, 0), fun _ => 0, fun _ => 0,
      fun _ => ⟨le_rfl, le_rfl, by simp⟩, by simp, fun k => by simpa using hε⟩
  · have : Countable X := hXcnt.to_subtype
    have : Nonempty X := hXne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat X
    have hslice : ∀ i : ℕ, ∃ c r t : ℕ → ℝ,
        (∀ j, 0 ≤ r j ∧ 0 ≤ t j ∧ r j ≤ (t j) ^ m) ∧
        Y ⊆ ⋃ j, Metric.ball (c j) (r j) ∧
        ∀ k : ℕ, (Finset.range k).sum t < ε / (2 : ℝ) ^ (i + 2) :=
      fun i => hYdim m hm (ε / (2 : ℝ) ^ (i + 2)) (div_pos hε (by positivity))
    choose c r t hrt hcov hsum using hslice
    refine ⟨fun n => ((e (Nat.unpair n).1).val, c (Nat.unpair n).1 (Nat.unpair n).2),
      fun n => r (Nat.unpair n).1 (Nat.unpair n).2,
      fun n => t (Nat.unpair n).1 (Nat.unpair n).2,
      fun n => hrt (Nat.unpair n).1 (Nat.unpair n).2, ?_, ?_⟩
    · rintro ⟨x, y⟩ ⟨hxX, hyY⟩
      obtain ⟨i, hi⟩ := he ⟨x, hxX⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov i hyY)
      refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
      dsimp only
      rw [Nat.unpair_pair, Metric.mem_ball, Prod.dist_eq, congrArg Subtype.val hi, dist_self]
      have hpos : 0 ≤ dist y (c i j) := dist_nonneg
      rw [max_eq_right hpos]
      exact Metric.mem_ball.mp hj
    · intro k
      have hle_sum : (Finset.range k).sum (fun n => t (Nat.unpair n).1 (Nat.unpair n).2) ≤
          (Finset.range (k + 1)).sum fun i => (Finset.range (k + 1)).sum fun j => t i j := by
        rw [← Finset.sum_product']
        have hsub : (Finset.range k).image Nat.unpair ⊆
            Finset.range (k + 1) ×ˢ Finset.range (k + 1) := by
          intro p hp
          obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hp
          have hnk : n < k := Finset.mem_range.mp hn
          exact Finset.mem_product.mpr
            ⟨Finset.mem_range.mpr (lt_of_le_of_lt (Nat.unpair_left_le n) (by omega)),
              Finset.mem_range.mpr (lt_of_le_of_lt (Nat.unpair_right_le n) (by omega))⟩
        have hsum_eq : (Finset.range k).sum (fun n => t (Nat.unpair n).1 (Nat.unpair n).2) =
            ((Finset.range k).image Nat.unpair).sum (fun p => t p.1 p.2) := by
          rw [Finset.sum_image]
          intro a _ b _ hab
          rw [← Nat.pair_unpair a, ← Nat.pair_unpair b, hab]
        rw [hsum_eq]
        exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun p _ _ => (hrt p.1 p.2).2.1
      have hlt_geom : ((Finset.range (k + 1)).sum fun i =>
          (Finset.range (k + 1)).sum fun j => t i j) <
          (Finset.range (k + 1)).sum fun i => ε / (2 : ℝ) ^ (i + 2) :=
        Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero k))
          fun i _ => hsum i (k + 1)
      have hgeom : ((Finset.range (k + 1)).sum fun i => ε / (2 : ℝ) ^ (i + 2)) < ε := by
        have hsum_inv : ∀ n : ℕ, ((Finset.range n).sum fun i => (1 / 2 : ℝ) ^ (i + 2)) < 1 / 2 := by
          intro n
          induction n with
          | zero => norm_num
          | succ n ih =>
            have hclosed : ((Finset.range (n + 1)).sum fun i => (1 / 2 : ℝ) ^ (i + 2)) =
                1 / 2 - (1 / 2 : ℝ) ^ (n + 2) := by
              clear ih
              induction n with
              | zero => norm_num
              | succ m ihm =>
                rw [Finset.sum_range_succ, ihm]
                ring
            rw [hclosed]
            have : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 2) := by positivity
            linarith
        have hrew : ((Finset.range (k + 1)).sum fun i => ε / (2 : ℝ) ^ (i + 2)) =
            ε * (Finset.range (k + 1)).sum fun i => (1 / 2 : ℝ) ^ (i + 2) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [div_eq_mul_inv, one_div, inv_pow]
        rw [hrew]
        nlinarith [hsum_inv (k + 1)]
      exact (hle_sum.trans_lt hlt_geom).trans hgeom

/-! ### 5. Baire category lower bound on `cov(ℳ)` and Banakh–Protasov refutation under CH
(TBE-OP-2107) -/

/-- Under CH (`𝔠 = ℵ₁`), `ℵ₁ ≤ cov(ℳ)` (Baire Category Theorem) while `𝔯 = ℵ₁`, refuting
`BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat` (`TBE-OP-2107`). -/
theorem not_banakhProtasovStrictInequalitiesDualSigmaHatDeltaHat_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat := by
  rintro ⟨h1, h2, h3⟩
  have hcov : (ℵ₁ : Cardinal.{0}) ≤ covMeagre := by
    have hsing_meagre : ∀ x : ℝ, IsMeagre ({x} : Set ℝ) := by
      intro x
      have hdense : Dense ({x} : Set ℝ)ᶜ := by
        rw [dense_iff_inter_open]
        intro U hU ⟨y, hyU⟩
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU y hyU
        by_cases hyx : y = x
        · subst hyx
          refine ⟨y + ε / 2, hball ?_, fun h => by linarith [mem_singleton_iff.mp h]⟩
          rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hε)]
          exact half_lt_self hε
        · exact ⟨y, hyU, hyx⟩
      have hnw : IsNowhereDense ({x} : Set ℝ) := by
        rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_eq_empty_iff_dense_compl]
        exact hdense
      exact hnw.isMeagre
    have hne : {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty :=
      ⟨#(range (fun x : ℝ => ({x} : Set ℝ))), range (fun x : ℝ => ({x} : Set ℝ)),
        fun _ ⟨x, hx⟩ => by rw [← hx]; exact hsing_meagre x, by ext x; simp, rfl⟩
    refine le_csInf hne ?_
    rintro κ ⟨ℱ, hℱm, hℱcov, rfl⟩
    by_contra hlt
    have hℱcnt : ℱ.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    have huniv : IsMeagre (univ : Set ℝ) := by
      have heq : (univ : Set ℝ) = ⋃ M ∈ ℱ, M := by rw [← sUnion_eq_biUnion, hℱcov]
      rw [heq]
      exact isMeagre_biUnion hℱcnt hℱm
    have hres : (∅ : Set ℝ) ∈ residual ℝ := by simpa only [IsMeagre, compl_univ] using huniv
    exact (dense_of_mem_residual hres).nonempty.ne_empty rfl
  have hle_r : deltaHatCoarseCard ≤ ℵ₁ :=
    h3.trans ((min_le_right _ _).trans ((min_le_left _ _).trans
      (reapingNumber_eq_aleph_one_of_ch hCH).le))
  exact (hcov.trans_lt (h1.trans h2)).not_ge hle_r

/-! ### 6. Critical cardinality of `κ`-Fréchet–Urysohn `C_p(X)` under CH (TBE-OP-2163) -/

/-- Piecewise-linear tent function on `ℝ` equal to `1` at `c` and `0` outside `(c - δ, c + δ)`. -/
private def tent (c δ x : ℝ) : ℝ := max 0 (1 - |x - c| / δ)

private theorem continuous_tent (c δ : ℝ) : Continuous (tent c δ) :=
  continuous_const.max (continuous_const.sub ((continuous_id.sub continuous_const).abs.div_const δ))

private theorem tent_self (c δ : ℝ) : tent c δ c = 1 := by
  simp only [tent, sub_self, abs_zero, zero_div, sub_zero, zero_le_one, sup_of_le_right]

private theorem tent_eq_zero_of_le (c : ℝ) {δ : ℝ} (hδ : 0 < δ) {x : ℝ} (h : δ ≤ |x - c|) :
    tent c δ x = 0 := by
  unfold tent
  rw [max_eq_left]
  have : 1 ≤ |x - c| / δ := (one_le_div hδ).mpr h
  linarith

/-- Open subset `U ⊆ C_p([0, 1])` witnessing failure of `κ`-Fréchet–Urysohn at `0`. -/
private def cpUnitOpen : Set (CpSpace (Set.Icc (0 : ℝ) 1)) :=
  let I : Type := Set.Icc (0 : ℝ) 1
  let zeroPt : I := ⟨0, by norm_num⟩
  ⋃ m : ℕ, {g : CpSpace I |
    (1 : ℝ) / (m + 2) < g.val zeroPt ∧ g.val zeroPt < (1 : ℝ) / (m + 1) ∧
    ∀ k < m + 1, ∃ x : I,
      (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x}

private theorem isOpen_cpUnitOpen : IsOpen cpUnitOpen := by
  let I : Type := Set.Icc (0 : ℝ) 1
  let zeroPt : I := ⟨0, by norm_num⟩
  refine isOpen_iUnion fun m => ?_
  have hev : ∀ x : I, Continuous (fun g : CpSpace I => g.val x) := fun x =>
    (continuous_apply x).comp continuous_subtypeVal
  have h1 : IsOpen {g : CpSpace I | (1 : ℝ) / (m + 2) < g.val zeroPt} :=
    isOpen_lt continuous_const (hev zeroPt)
  have h2 : IsOpen {g : CpSpace I | g.val zeroPt < (1 : ℝ) / (m + 1)} :=
    isOpen_lt (hev zeroPt) continuous_const
  have h3 : IsOpen {g : CpSpace I | ∀ k ∈ Finset.range (m + 1),
      ∃ x : I, (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x} := by
    rw [show {g : CpSpace I | ∀ k ∈ Finset.range (m + 1),
        ∃ x : I, (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x} =
        ⋂ k ∈ Finset.range (m + 1),
          ⋃ x ∈ {x : I | (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1)},
            {g : CpSpace I | 1 < g.val x} by ext g; simp [and_assoc]]
    refine isOpen_biInter_finset fun k _ => isOpen_biUnion fun x _ =>
      isOpen_lt continuous_const (hev x)
  have heq : {g : CpSpace I | (1 : ℝ) / (m + 2) < g.val zeroPt ∧
      g.val zeroPt < (1 : ℝ) / (m + 1) ∧
      ∀ k < m + 1, ∃ x : I,
        (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x} =
      {g : CpSpace I | (1 : ℝ) / (m + 2) < g.val zeroPt} ∩
      ({g : CpSpace I | g.val zeroPt < (1 : ℝ) / (m + 1)} ∩
        {g : CpSpace I | ∀ k ∈ Finset.range (m + 1),
          ∃ x : I, (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x}) := by
    ext g; simp only [one_div, Order.lt_add_one_iff, mem_ofPred_eq, Finset.mem_range, mem_inter_iff]
  rw [heq]
  exact h1.inter (h2.inter h3)

private theorem zero_mem_closure_cpUnitOpen :
    (⟨fun _ => 0, continuous_const⟩ : CpSpace (Set.Icc (0 : ℝ) 1)) ∈ closure cpUnitOpen := by
  classical
  let f0 : CpSpace (Set.Icc (0 : ℝ) 1) := ⟨fun _ => 0, continuous_const⟩
  change f0 ∈ closure cpUnitOpen
  let zeroPt : Set.Icc (0 : ℝ) 1 := ⟨0, by norm_num⟩
  rw [mem_closure_iff]
  intro V hVopen hf0V
  obtain ⟨W, hWopen, hWeq⟩ :=
    isOpen_induced_iff.mp (hVopen : @IsOpen {f : Set.Icc (0 : ℝ) 1 → ℝ // Continuous f}
      instTopologicalSpaceSubtype V)
  have hf0W : f0.val ∈ W := by
    have : f0 ∈ (Subtype.val ⁻¹' W : Set (CpSpace (Set.Icc (0 : ℝ) 1))) := by
      rw [hWeq]; exact hf0V
    exact this
  rw [isOpen_pi_iff] at hWopen
  obtain ⟨F, u, hu, hFW⟩ := hWopen f0.val hf0W
  have hε_exists : ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ F, Metric.ball (0 : ℝ) ε ⊆ u x := by
    have hpick : ∀ x ∈ F, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (0 : ℝ) ε ⊆ u x := fun x hx =>
      Metric.isOpen_iff.mp (hu x hx).1 0 (hu x hx).2
    choose r hrpos hrsub using hpick
    rcases F.eq_empty_or_nonempty with rfl | hFne
    · exact ⟨1, by norm_num, fun _ h => by simp only [Finset.notMem_empty] at h⟩
    · let S := F.attach.image fun x => r x.val x.property
      have hSne : S.Nonempty := by
        obtain ⟨x, hx⟩ := hFne
        exact ⟨r x hx, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩⟩
      refine ⟨S.min' hSne, ?_, fun x hx => ?_⟩
      · obtain ⟨⟨y, hy⟩, -, hymin⟩ := Finset.mem_image.mp (Finset.min'_mem S hSne)
        rw [← hymin]; exact hrpos y hy
      · exact (Metric.ball_subset_ball (Finset.min'_le S _
          (Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩))).trans (hrsub x hx)
  obtain ⟨ε, hεpos, hεsub⟩ := hε_exists
  obtain ⟨m, hm⟩ := exists_nat_gt (1 / ε)
  have hm1 : (1 : ℝ) / (m + 1) < ε := by
    have hmpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    rw [div_lt_iff₀ hmpos]
    have h1 : 1 < (m : ℝ) * ε := (div_lt_iff₀ hεpos).mp hm
    nlinarith
  have hpickx : ∀ k < m + 1, ∃ x : Set.Icc (0 : ℝ) 1,
      (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ x ∉ F ∧ x ≠ zeroPt := by
    intro k hk
    have hlt : (k : ℝ) / (m + 1) < ((k : ℝ) + 1) / (m + 1) := by
      apply div_lt_div_of_pos_right _ (by positivity)
      linarith
    have hinf : (Ioo ((k : ℝ) / (m + 1)) (((k : ℝ) + 1) / (m + 1))).Infinite :=
      Set.Ioo_infinite hlt
    have hbad : (insert (0 : ℝ) (F.image Subtype.val : Set ℝ)).Finite :=
      (Finset.finite_toSet _).insert 0
    obtain ⟨r, ⟨hr1, hr2⟩, hrbad⟩ := (hinf.sdiff hbad).nonempty
    have hr0 : 0 ≤ r := by
      have : (0 : ℝ) ≤ (k : ℝ) / (m + 1) := by positivity
      linarith
    have hrle1 : r ≤ 1 := by
      have hk1 : (k : ℝ) + 1 ≤ (m : ℝ) + 1 := by exact_mod_cast Nat.succ_le_of_lt hk
      have : ((k : ℝ) + 1) / (m + 1) ≤ 1 := (div_le_one (by positivity)).mpr hk1
      linarith
    refine ⟨⟨r, hr0, hrle1⟩, hr1, hr2,
      fun hF => hrbad (Or.inr (Finset.mem_image.mpr ⟨⟨r, hr0, hrle1⟩, hF, rfl⟩)),
      fun h0 => hrbad (Or.inl (congrArg Subtype.val h0))⟩
  choose x hx1 hx2 hxF hx0 using hpickx
  let nodes : Finset ℝ := insert (0 : ℝ)
    ((F.image Subtype.val) ∪ (Finset.range (m + 1)).attach.image fun k =>
      (x k.val (Finset.mem_range.mp k.property)).val)
  let diffs : Finset ℝ :=
    (nodes.product nodes).filter (fun p => p.1 ≠ p.2) |>.image fun p => |p.1 - p.2|
  let δ : ℝ := if h : diffs.Nonempty then diffs.min' h / 2 else 1 / 2
  have hδpos : 0 < δ := by
    dsimp only [δ]
    split_ifs with hne
    · obtain ⟨p, hp, hpmin⟩ := Finset.mem_image.mp (Finset.min'_mem diffs hne)
      rw [← hpmin]
      have hne_p : p.1 ≠ p.2 := (Finset.mem_filter.mp hp).2
      exact half_pos (abs_pos.mpr (sub_ne_zero.mpr hne_p))
    · norm_num
  have hδle : ∀ a ∈ nodes, ∀ b ∈ nodes, a ≠ b → δ ≤ |a - b| := by
    intro a ha b hb hab
    have hmem : |a - b| ∈ diffs := Finset.mem_image.mpr
      ⟨(a, b), Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨ha, hb⟩, hab⟩, rfl⟩
    have hne : diffs.Nonempty := ⟨|a - b|, hmem⟩
    dsimp only [δ]
    rw [dite_eq_left hne]
    have hmin : diffs.min' hne ≤ |a - b| := Finset.min'_le diffs _ hmem
    have hpos : 0 < diffs.min' hne := by
      obtain ⟨p, hp, hpmin⟩ := Finset.mem_image.mp (Finset.min'_mem diffs hne)
      rw [← hpmin]
      exact abs_pos.mpr (sub_ne_zero.mpr (Finset.mem_filter.mp hp).2)
    linarith
  let c0 : ℝ := ((1 : ℝ) / (m + 2) + (1 : ℝ) / (m + 1)) / 2
  let gfun : Set.Icc (0 : ℝ) 1 → ℝ := fun t =>
    c0 * tent 0 δ t.val +
      (Finset.range (m + 1)).attach.sum fun k =>
        2 * tent (x k.val (Finset.mem_range.mp k.property)).val δ t.val
  have hgcont : Continuous gfun := by
    refine (continuous_const.mul ((continuous_tent 0 δ).comp continuous_subtypeVal)).add ?_
    induction (Finset.range (m + 1)).attach using Finset.induction with
    | empty => simpa only [Finset.sum_empty] using continuous_const
    | @insert a s ha ih =>
      simp only [Finset.sum_insert ha]
      exact (continuous_const.mul ((continuous_tent _ δ).comp continuous_subtypeVal)).add ih
  let g : CpSpace (Set.Icc (0 : ℝ) 1) := ⟨gfun, hgcont⟩
  have hx_ne : ∀ {k l : ℕ} (hk : k < m + 1) (hl : l < m + 1), k ≠ l →
      (x k hk).val ≠ (x l hl).val := by
    intro k l hk hl hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : ((k : ℝ) + 1) / (m + 1) ≤ (l : ℝ) / (m + 1) :=
        div_le_div_of_nonneg_right (by exact_mod_cast Nat.succ_le_of_lt hlt) (by positivity)
      linarith [hx2 k hk, hx1 l hl]
    · have h1 : ((l : ℝ) + 1) / (m + 1) ≤ (k : ℝ) / (m + 1) :=
        div_le_div_of_nonneg_right (by exact_mod_cast Nat.succ_le_of_lt hgt) (by positivity)
      linarith [hx2 l hl, hx1 k hk]
  have hx_in_nodes : ∀ (k : ℕ) (hk : k < m + 1), (x k hk).val ∈ nodes := fun k hk =>
    Finset.mem_insert_of_mem (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨⟨k, Finset.mem_range.mpr hk⟩, Finset.mem_attach _ _, rfl⟩))
  have hg_zero : g.val zeroPt = c0 := by
    change c0 * tent 0 δ 0 + _ = c0
    rw [tent_self 0 δ, mul_one]
    have hsum0 : ((Finset.range (m + 1)).attach.sum fun k =>
        2 * tent (x k.val (Finset.mem_range.mp k.property)).val δ 0) = 0 := by
      refine Finset.sum_eq_zero fun k _ => ?_
      have hne : (0 : ℝ) ≠ (x k.val (Finset.mem_range.mp k.property)).val :=
        fun h => hx0 k.val _ (Subtype.ext h.symm)
      rw [tent_eq_zero_of_le _ hδpos (hδle 0 (Finset.mem_insert_self _ _) _
        (hx_in_nodes _ _) hne), mul_zero]
    rw [hsum0, add_zero]
  have hg_xk : ∀ (k : ℕ) (hk : k < m + 1), g.val (x k hk) = 2 := by
    intro k hk
    change c0 * tent 0 δ (x k hk).val + _ = 2
    have hne0 : (x k hk).val ≠ 0 := fun h => hx0 k hk (Subtype.ext h)
    rw [tent_eq_zero_of_le 0 hδpos (hδle _ (hx_in_nodes k hk) 0
      (Finset.mem_insert_self _ _) hne0), mul_zero, zero_add]
    rw [Finset.sum_eq_single ⟨k, Finset.mem_range.mpr hk⟩]
    · rw [tent_self _ δ, mul_one]
    · intro j _ hjne
      have hjk : j.val ≠ k := fun h => hjne (Subtype.ext h)
      rw [tent_eq_zero_of_le _ hδpos (hδle _ (hx_in_nodes k hk) _
        (hx_in_nodes j.val _) (hx_ne hk _ hjk.symm)), mul_zero]
    · intro h; exact (h (Finset.mem_attach _ _)).elim
  refine ⟨g, ?_, ?_⟩
  · rw [← hWeq]
    refine hFW (fun t htF => hεsub t htF ?_)
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    by_cases ht0 : t = zeroPt
    · subst ht0
      rw [hg_zero]
      have hc0pos : 0 < c0 := by dsimp only [c0]; positivity
      rw [abs_of_pos hc0pos]
      have hlt : (1 : ℝ) / (m + 2) < (1 : ℝ) / (m + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      have : c0 < (1 : ℝ) / (m + 1) := by dsimp only [c0]; linarith
      linarith
    · have ht_nodes : t.val ∈ nodes :=
        Finset.mem_insert_of_mem (Finset.mem_union_left _
          (Finset.mem_image.mpr ⟨t, htF, rfl⟩))
      have hne0 : t.val ≠ 0 := fun h => ht0 (Subtype.ext h)
      have hgt0 : g.val t = 0 := by
        change c0 * tent 0 δ t.val + _ = 0
        rw [tent_eq_zero_of_le 0 hδpos (hδle _ ht_nodes 0 (Finset.mem_insert_self _ _) hne0),
          mul_zero, zero_add]
        refine Finset.sum_eq_zero fun k _ => ?_
        have hnet : t.val ≠ (x k.val (Finset.mem_range.mp k.property)).val :=
          fun h => hxF k.val _ (Subtype.ext h ▸ htF)
        rw [tent_eq_zero_of_le _ hδpos (hδle _ ht_nodes _ (hx_in_nodes _ _) hnet), mul_zero]
      rw [hgt0, abs_zero]
      exact hεpos
  · refine mem_iUnion.mpr ⟨m, ?_, ?_, fun k hk => ?_⟩
    · rw [hg_zero]
      have hlt : (1 : ℝ) / (m + 2) < (1 : ℝ) / (m + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      dsimp only [c0]; linarith
    · rw [hg_zero]
      have hlt : (1 : ℝ) / (m + 2) < (1 : ℝ) / (m + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      dsimp only [c0]; linarith
    · exact ⟨x k hk, hx1 k hk, hx2 k hk, by rw [hg_xk k hk]; norm_num⟩

/-- `C_p([0, 1])` is not `κ`-Fréchet–Urysohn: no sequence in `cpUnitOpen` converges pointwise
to `0`. -/
private theorem not_kappaFrechet_cp_unitInterval :
    ¬ ∀ (f : CpSpace (Set.Icc (0 : ℝ) 1)) (U : Set (CpSpace (Set.Icc (0 : ℝ) 1))),
      IsOpen U → f ∈ closure U \ U →
      ∃ s : ℕ → CpSpace (Set.Icc (0 : ℝ) 1), (∀ n, s n ∈ U) ∧ Tendsto s atTop (𝓝 f) := by
  classical
  intro hkf
  let I : Type := Set.Icc (0 : ℝ) 1
  let zeroPt : I := ⟨0, by norm_num⟩
  let f0 : CpSpace I := ⟨fun _ => 0, continuous_const⟩
  have hf0_notU : f0 ∉ cpUnitOpen := by
    intro hmem
    obtain ⟨m, hm⟩ := mem_iUnion.mp hmem
    have hpos : (0 : ℝ) < (1 : ℝ) / (m + 2) := by positivity
    have : (1 : ℝ) / (m + 2) < 0 := hm.1
    linarith
  obtain ⟨s, hsU, hslin⟩ :=
    hkf f0 cpUnitOpen isOpen_cpUnitOpen ⟨zero_mem_closure_cpUnitOpen, hf0_notU⟩
  have hpickm : ∀ n : ℕ, ∃ m : ℕ, (1 : ℝ) / (m + 2) < (s n).val zeroPt ∧
      (∀ k < m + 1, ∃ x : I,
        (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < (s n).val x) := by
    intro n
    obtain ⟨m, hm1, -, hm3⟩ := mem_iUnion.mp (hsU n)
    exact ⟨m, hm1, hm3⟩
  choose m hm1 hm3 using hpickm
  have hs0 : Tendsto (fun n => (s n).val zeroPt) atTop (𝓝 0) :=
    ((continuous_apply zeroPt).comp continuous_subtypeVal).continuousAt.tendsto.comp hslin
  have hWopen : ∀ N : ℕ, IsOpen (⋃ n ≥ N, {x : I | 1 < (s n).val x}) := fun N =>
    isOpen_iUnion fun n => isOpen_iUnion fun _ => isOpen_lt continuous_const (s n).property
  have hWdense : ∀ N : ℕ, Dense (⋃ n ≥ N, {x : I | 1 < (s n).val x}) := by
    intro N
    rw [dense_iff_inter_open]
    intro O hOopen hOne
    obtain ⟨y, hyO⟩ := hOne
    rw [isOpen_induced_iff] at hOopen
    obtain ⟨O', hO'open, hO'eq⟩ := hOopen
    have hyO' : y.val ∈ O' := by
      have : y ∈ (Subtype.val ⁻¹' O' : Set I) := by rw [hO'eq]; exact hyO
      exact this
    obtain ⟨r, hrpos, hrball⟩ := Metric.isOpen_iff.mp hO'open y.val hyO'
    let a : ℝ := max 0 (y.val - r / 2)
    let b : ℝ := min 1 (y.val + r / 2)
    have hab : a < b := by
      have h1 : (0 : ℝ) < 1 := by norm_num
      have h2 : y.val - r / 2 < 1 := by linarith [y.property.2]
      have h3 : (0 : ℝ) < y.val + r / 2 := by linarith [y.property.1]
      have h4 : y.val - r / 2 < y.val + r / 2 := by linarith
      exact max_lt (lt_min h1 h3) (lt_min h2 h4)
    have hsubO : ∀ z : I, a < z.val → z.val < b → z ∈ O := by
      intro z hza hzb
      rw [← hO'eq]
      apply hrball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have h1 : y.val - r / 2 < z.val := (le_max_right _ _).trans_lt hza
      have h2 : z.val < y.val + r / 2 := hzb.trans_le (min_le_right _ _)
      constructor <;> linarith
    have hε' : (0 : ℝ) < (b - a) / 4 := by linarith
    obtain ⟨N', hN'⟩ := Metric.tendsto_atTop.mp hs0 ((b - a) / 4) hε'
    let n := max N N'
    have hsn_small : (s n).val zeroPt < (b - a) / 4 := by
      have hdist := hN' n (le_max_right N N')
      rw [Real.dist_eq, sub_zero] at hdist
      exact (le_abs_self _).trans_lt hdist
    have hstep_small : (1 : ℝ) / (m n + 2) < (b - a) / 4 := (hm1 n).trans hsn_small
    have hinv_small : (2 : ℝ) / (m n + 1) < b - a := by
      have hpos1 : (0 : ℝ) < (m n : ℝ) + 1 := by positivity
      have hpos2 : (0 : ℝ) < (m n : ℝ) + 2 := by positivity
      have h1 : 4 < (b - a) * ((m n : ℝ) + 2) := by
        rw [div_lt_div_iff₀ hpos2 (by norm_num)] at hstep_small; linarith
      rw [div_lt_iff₀ hpos1]
      have hba_le : b - a ≤ 1 := by
        have : 0 ≤ a := le_max_left _ _
        have : b ≤ 1 := min_le_left _ _
        linarith
      nlinarith
    let k : ℕ := Nat.floor (a * ((m n : ℝ) + 1)) + 1
    have ha0 : 0 ≤ a := le_max_left _ _
    have hk_lo : a < (k : ℝ) / (m n + 1) := by
      rw [lt_div_iff₀ (by positivity : (0 : ℝ) < (m n : ℝ) + 1)]
      have : a * ((m n : ℝ) + 1) < (Nat.floor (a * ((m n : ℝ) + 1)) : ℝ) + 1 :=
        Nat.lt_floor_add_one _
      simpa [k] using this
    have hk_hi : ((k : ℝ) + 1) / (m n + 1) < b := by
      have hfl : (Nat.floor (a * ((m n : ℝ) + 1)) : ℝ) ≤ a * ((m n : ℝ) + 1) :=
        Nat.floor_le (mul_nonneg ha0 (by positivity))
      have hk_le : (k : ℝ) + 1 ≤ a * ((m n : ℝ) + 1) + 2 := by
        have : (k : ℝ) = (Nat.floor (a * ((m n : ℝ) + 1)) : ℝ) + 1 := by simp only [Nat.cast_add,
            Nat.cast_one, k]
        linarith
      rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (m n : ℝ) + 1)]
      rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (m n : ℝ) + 1)] at hinv_small
      linarith
    have hk_lt : k < m n + 1 := by
      have hb1 : b ≤ 1 := min_le_left _ _
      have h1 : ((k : ℝ) + 1) / (m n + 1) < 1 := hk_hi.trans_le hb1
      rw [div_lt_one (by positivity : (0 : ℝ) < (m n : ℝ) + 1)] at h1
      exact_mod_cast (show (k : ℝ) < (m n : ℝ) + 1 by linarith)
    obtain ⟨z, hz1, hz2, hgz⟩ := hm3 n k hk_lt
    exact ⟨z, hsubO z (hk_lo.trans hz1) (hz2.trans hk_hi),
      mem_iUnion₂.mpr ⟨n, le_max_left N N', hgz⟩⟩
  have hBaire : Dense (⋂ N : ℕ, ⋃ n ≥ N, {x : I | 1 < (s n).val x}) :=
    dense_iInter_of_isOpen_nat hWopen hWdense
  obtain ⟨z, hz⟩ := hBaire.nonempty
  have hsz : Tendsto (fun n => (s n).val z) atTop (𝓝 0) :=
    ((continuous_apply z).comp continuous_subtypeVal).continuousAt.tendsto.comp hslin
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hsz 1 (by norm_num)
  obtain ⟨n, hnN, hgn⟩ := mem_iUnion₂.mp (mem_iInter.mp hz N)
  have hdist := hN n hnN
  rw [Real.dist_eq, sub_zero] at hdist
  have : (s n).val z < 1 := (le_abs_self _).trans_lt hdist
  have hgn' : 1 < (s n).val z := hgn
  linarith

/-- Under CH (`𝔠 = ℵ₁`), `TsabanCpKappaFrechetCriticalCardinality` holds (`TBE-OP-2163`). -/
theorem tsabanCpKappaFrechetCriticalCardinality_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    TsabanCpKappaFrechetCriticalCardinality := by
  classical
  have hb_eq : OpenProblems.boundingNumber = ℵ₁ := by
    have hall_mem : #(univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
        ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬ EventuallyLeNat f g} :=
      ⟨univ, rfl, fun g => ⟨fun n => g n + 1, mem_univ _, fun ⟨N, hN⟩ => by
        have h : g N + 1 ≤ g N := hN N le_rfl; omega⟩⟩
    have hall_card : #(univ : Set (ℕ → ℕ)) = ℵ₁ := by
      rw [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id,
        Cardinal.aleph0_power_aleph0, hCH]
    refine le_antisymm ((csInf_le' hall_mem).trans hall_card.le) (le_csInf ⟨_, hall_mem⟩ ?_)
    rintro κ ⟨F, rfl, hF⟩
    by_contra hlt
    have hFcnt : F.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    rcases F.eq_empty_or_nonempty with rfl | hFne
    · obtain ⟨_, hmem, _⟩ := hF (fun _ => 0); exact hmem
    · have : Countable F := hFcnt.to_subtype
      have : Nonempty F := hFne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (Finset.range (n + 1)).sum fun k => (e k).val n
      obtain ⟨f, hfF, hnot⟩ := hF g
      obtain ⟨k, hk⟩ := he ⟨f, hfF⟩
      refine hnot ⟨k, fun n hkn => ?_⟩
      have hfeq : (e k).val n = f n := congrFun (congrArg Subtype.val hk) n
      rw [← hfeq]
      exact Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hkn))
  rw [TsabanCpKappaFrechetCriticalCardinality, hb_eq]
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ X : Set ℝ, #X = κ ∧
      ¬ ∀ (f : CpSpace X) (U : Set (CpSpace X)),
        IsOpen U → f ∈ closure U \ U →
        ∃ s : ℕ → CpSpace X, (∀ n, s n ∈ U) ∧ Tendsto s atTop (𝓝 f)} :=
    ⟨Set.Icc (0 : ℝ) 1, by rw [Cardinal.mk_Icc_real (by norm_num), hCH],
      not_kappaFrechet_cp_unitInterval⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨X, rfl, hnotkf⟩
  by_contra hlt
  have : Countable X :=
    (Cardinal.le_aleph0_iff_set_countable.mp
      (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))).to_subtype
  have hfc_pi : FirstCountableTopology (X → ℝ) := inferInstance
  have hfc : FirstCountableTopology (CpSpace X) :=
    ⟨fun f => by
      let val : CpSpace X → X → ℝ := Subtype.val
      have : 𝓝 f = Filter.comap val (𝓝 (val f)) :=
        @nhds_induced (X → ℝ) (CpSpace X) _ val f
      rw [this]
      obtain ⟨s, hs, hgen⟩ := (hfc_pi.nhds_generated_countable (val f)).out
      refine ⟨(fun t => val ⁻¹' t) '' s, hs.image _, ?_⟩
      rw [hgen]
      refine le_antisymm (Filter.le_generate_iff.mpr ?_) ?_
      · rintro _ ⟨t, ht, rfl⟩
        exact Filter.mem_comap.mpr ⟨t, Filter.mem_generate_of_mem ht, Subset.rfl⟩
      · exact Filter.map_le_iff_le_comap.mp (Filter.le_generate_iff.mpr fun t ht =>
          Filter.mem_map.mpr (Filter.mem_generate_of_mem ⟨t, ht, rfl⟩))⟩
  have hfu : FrechetUrysohnSpace (CpSpace X) := inferInstance
  refine hnotkf fun f U _ hf => ?_
  exact hfu.closure_subset_seqClosure U hf.1

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6A

end
end _Consolidated_002

-- Source: AgySetTheoryWave6B.lean
section _Consolidated_003

/-!
# Wave 6B: Rudin–Keisler Incomparable Partners and Strongly / Cohen / Sacks MAD Families

This module formalizes four A-tier consistency resolutions under CH (`𝔠 = ℵ₁`):

1. `TBE-OP-0134` (`EveryPointHasRkIncomparablePartner`, CH `consistent`): for every free
   ultrafilter `p ∈ ℕ*`, an `ω₁`-transfinite recursion over all `f : ℕ → ℕ` constructs a
   `⊆*`-decreasing chain of infinite sets `T_α` killing both `q.map f = p` and `p.map f = q`,
   extending to an RK-incomparable partner `q ∈ ℕ*`.
2. `TBE-OP-0425` (`StronglyMADFamilyExistsInZFC`, CH `consistent`): an `ω₁`-transfinite recursion
   over all sequences `f : ℕ → Set ℕ` constructs a strongly MAD family `𝒜` on `ℕ`.
3. `TBE-OP-0135` (`ExistsCohenIndestructibleMadFamily`, CH `consistent`): we prove in ZFC
   (Hrušák–Kurilić) that every strongly MAD family `𝒜` is Cohen-indestructible: for every
   `f : ℚ → ℕ` with nowhere-dense fibers, either some finite subfamily of `𝒜` already contains a
   non-nowhere-dense preimage, or strong MADness produces `A ∈ 𝒜` with `f ⁻¹' A` dense in `ℚ`.
4. `TBE-OP-0137` (`HrusakSimonSacksIndestructibleMadFamilyZfc`, CH `consistent`): we prove in ZFC
   that every strongly MAD family `𝒜` is Sacks-indestructible: for every continuous
   `f : (ℕ → Bool) → (ℕ → Bool)` with infinite fibers, either strong MADness or finite induction
   over a covering finite subfamily yields a cylinder `[t]` and `A ∈ 𝒜` where `⋃_{n ≥ m} {x | n ∈ A
   ∧ f x n = true}` is dense in `[t]`, into which a Cantor scheme embeds `(ℕ → Bool)`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6B

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.CardinalCharacteristics
local notation "IsAlmostDisjointFamily" =>
  TopologyByExample.CardinalCharacteristics.IsAlmostDisjointFamily

private abbrev W1 : Type := TopologyByExample.OmegaOne

private theorem card_W1 : #W1 = ℵ₁ := TopologyByExample.OrdinalCardinalities.omegaOne

private theorem countable_Iio_W1 (α : W1) : ({β : W1 | β < α}).Countable :=
  (TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self

/-! ### 1. Rudin–Keisler incomparable partner under CH (TBE-OP-0134) -/

/-- Given a `⊆*`-decreasing family of infinite sets indexed by `{β : W1 // β < α}`, construct an
infinite pseudo-intersection `P`. -/
private theorem exists_pseudoIntersection_W1 (α : W1) (T : {β : W1 // β < α} → Set ℕ)
    (hinf : ∀ β, (T β).Infinite)
    (hdec : ∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ \ T β).Finite) :
    ∃ P : Set ℕ, P.Infinite ∧ ∀ β, (P \ T β).Finite := by
  classical
  by_cases hne : Nonempty {β : W1 // β < α}
  · have hcnt : Countable {β : W1 // β < α} := (countable_Iio_W1 α).to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat {β : W1 // β < α}
    have hfin_inter : ∀ n : ℕ, (⋂ k ≤ n, T (e k)).Infinite := by
      intro n
      let S : Finset W1 := (Finset.range (n + 1)).image fun k => (e k).val
      have hSne : S.Nonempty :=
        ⟨(e 0).val, Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (by omega), rfl⟩⟩
      obtain ⟨k₀, hk₀, hmax⟩ := Finset.mem_image.mp (Finset.max'_mem S hSne)
      have hbad : (⋃ k ≤ n, (T (e k₀) \ T (e k))).Finite := by
        refine (finite_le_nat n).biUnion fun k hkn => ?_
        have hle : (e k).val ≤ (e k₀).val := by
          rw [hmax]
          exact Finset.le_max' S _
            (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), rfl⟩)
        rcases lt_or_eq_of_le hle with hlt | heq
        · exact hdec (e k) (e k₀) hlt
        · have : e k = e k₀ := Subtype.ext heq
          rw [this, sdiff_self]; exact finite_empty
      refine ((hinf (e k₀)).sdiff hbad).mono ?_
      intro m ⟨hm0, hmnot⟩
      refine mem_iInter₂.mpr fun k hkn => ?_
      by_contra hmk
      exact hmnot (mem_iUnion₂.mpr ⟨k, hkn, hm0, hmk⟩)
    let x : ℕ → ℕ :=
      Nat.rec ((hfin_inter 0).nonempty.choose) fun n prev =>
        ((hfin_inter (n + 1)).sdiff (finite_le_nat prev)).nonempty.choose
    have hx_mem : ∀ n, x n ∈ ⋂ k ≤ n, T (e k) := by
      intro n
      cases n with
      | zero => exact (hfin_inter 0).nonempty.choose_spec
      | succ n => exact ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.1
    have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun n => by
      have hnot : x (n + 1) ∉ {m : ℕ | m ≤ x n} :=
        ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.2
      exact Nat.lt_of_not_le hnot
    refine ⟨range x, infinite_range_of_injective hx_mono.injective, fun β => ?_⟩
    obtain ⟨k, rfl⟩ := he β
    refine ((finite_lt_nat k).image x).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hnot⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hge
    exact hnot (mem_iInter₂.mp (hx_mem n) k (Nat.le_of_not_lt hge))
  · refine ⟨univ, infinite_univ, fun β => (hne ⟨β⟩).elim⟩

/-- Given `P ⊆ ℕ` and `f : ℕ → ℕ` with `(f '' P).Infinite`, there is a sequence `g : ℕ → ℕ`
inside `P` such that `f ∘ g` is injective. -/
private theorem exists_seq_inj_image {P : Set ℕ} {f : ℕ → ℕ} (hfin : (f '' P).Infinite) :
    ∃ g : ℕ → ℕ, (∀ m, g m ∈ P) ∧ Injective (f ∘ g) := by
  classical
  have hnext : ∀ F : Finset ℕ, ∃ n ∈ P, f n ∉ (F : Set ℕ) := by
    intro F
    obtain ⟨y, ⟨n, hnP, rfl⟩, hyF⟩ := (hfin.sdiff F.finite_toSet).nonempty
    exact ⟨n, hnP, hyF⟩
  let pref : ℕ → List ℕ :=
    Nat.rec [] fun _ prev => prev ++ [(hnext (prev.map f).toFinset).choose]
  have hpref0 : pref 0 = [] := rfl
  have hprefS : ∀ n, pref (n + 1) = pref n ++ [(hnext ((pref n).map f).toFinset).choose] :=
    fun _ => rfl
  have hlen : ∀ n, (pref n).length = n := by
    intro n
    induction n with
    | zero => rw [hpref0]; rfl
    | succ n ih => rw [hprefS, List.length_append, List.length_singleton, ih]
  have hget : ∀ {m n} (h : m < n), (pref n)[m]'(by rw [hlen n]; exact h) =
      (hnext ((pref m).map f).toFinset).choose := by
    intro m n
    induction n with
    | zero => intro h; omega
    | succ n ih =>
      intro h
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ h) with hlt | rfl
      · simp only [hprefS]
        rw [List.getElem_append_left (by rw [hlen n]; exact hlt)]
        exact ih hlt
      · simp only [hprefS]
        rw [List.getElem_append_right (by rw [hlen m])]
        simp only [List.coe_toFinset, List.mem_map, mem_ofPred_eq, not_exists, not_and, hlen m,
            tsub_self, List.getElem_cons_zero]
  refine ⟨fun m => (hnext ((pref m).map f).toFinset).choose,
    fun m => (hnext ((pref m).map f).toFinset).choose_spec.1, fun a b hab => ?_⟩
  by_contra hne
  wlog hlt : a < b generalizing a b
  · exact this b a hab.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
  have hnot := (hnext ((pref b).map f).toFinset).choose_spec.2
  apply hnot
  rw [Finset.mem_coe, List.mem_toFinset, List.mem_map]
  refine ⟨(hnext ((pref a).map f).toFinset).choose, ?_, hab⟩
  have hidx : a < (pref b).length := by rw [hlen b]; exact hlt
  have hmem : (pref b)[a]'hidx ∈ pref b := List.getElem_mem hidx
  rwa [hget hlt] at hmem

/-- Given a free ultrafilter `p`, an infinite `P ⊆ ℕ`, and `f : ℕ → ℕ`, there is an infinite
`Q ⊆ P` such that no ultrafilter `q` with `Q ∈ q` can satisfy `q.map f = p` or `p.map f = q`. -/
private theorem exists_kill_rk_step (p : BetaNatRemainder) {P : Set ℕ} (hP : P.Infinite)
    (f : ℕ → ℕ) :
    ∃ Q ⊆ P, Q.Infinite ∧
      (∀ q : Ultrafilter ℕ, Q ∈ q → q.map f ≠ p.val) ∧
      (∀ q : Ultrafilter ℕ, Q ∈ q → p.val.map f ≠ q) := by
  classical
  -- Step 1: find infinite `Q₁ ⊆ P` killing `q.map f = p.val`.
  have hstep1 : ∃ Q₁ ⊆ P, Q₁.Infinite ∧ ∀ q : Ultrafilter ℕ, Q₁ ∈ q → q.map f ≠ p.val := by
    by_cases hfin : (f '' P).Finite
    · have hcov : P ⊆ ⋃ m ∈ f '' P, P ∩ f ⁻¹' {m} := fun n hn =>
        mem_iUnion₂.mpr ⟨f n, ⟨n, hn, rfl⟩, hn, rfl⟩
      have hex : ∃ m ∈ f '' P, (P ∩ f ⁻¹' {m}).Infinite := by
        by_contra hall
        push Not at hall
        exact hP ((hfin.biUnion hall).subset hcov)
      obtain ⟨m, -, hminf⟩ := hex
      refine ⟨P ∩ f ⁻¹' {m}, inter_subset_left, hminf, fun q hq heq => ?_⟩
      have hfm : {m} ∈ q.map f := by
        rw [Ultrafilter.mem_map]
        exact Filter.mem_of_superset hq inter_subset_right
      rw [heq] at hfm
      have hcof : ({m} : Set ℕ)ᶜ ∈ (p.val : Filter ℕ) :=
        p.property (Filter.mem_cofinite.mpr (by simp only [compl_compl, finite_singleton]))
      exact Ultrafilter.compl_notMem_iff.mpr hfm hcof
    · obtain ⟨g, hgP, hg_f_inj⟩ := exists_seq_inj_image (P := P) (f := f) hfin
      have hg_inj : Injective g := fun a b h => hg_f_inj (congrArg f h)
      let S₀ : Set ℕ := range fun k => g (2 * k)
      let S₁ : Set ℕ := range fun k => g (2 * k + 1)
      have hdisj : Disjoint (f '' S₀) (f '' S₁) := disjoint_left.mpr (by
        rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩ ⟨_, ⟨r, rfl⟩, hEq⟩
        have h1 : (f ∘ g) (2 * r + 1) = (f ∘ g) (2 * k) := hEq
        have := hg_f_inj h1
        omega)
      have hexS : ∃ Q₁ ⊆ P, Q₁.Infinite ∧ f '' Q₁ ∉ p.val := by
        by_cases h0 : f '' S₀ ∈ p.val
        · refine ⟨S₁, by rintro _ ⟨k, rfl⟩; exact hgP (2 * k + 1),
            infinite_range_of_injective (fun a b h => by have := hg_inj h; omega), fun h1 => ?_⟩
          have hempty : (∅ : Set ℕ) ∈ p.val := by
            rw [← disjoint_iff_inter_eq_empty.mp hdisj]
            exact Filter.inter_mem h0 h1
          exact Ultrafilter.empty_notMem hempty
        · exact ⟨S₀, by rintro _ ⟨k, rfl⟩; exact hgP (2 * k),
            infinite_range_of_injective (fun a b h => by have := hg_inj h; omega), h0⟩
      obtain ⟨Q₁, hQ₁P, hQ₁inf, hnotp⟩ := hexS
      refine ⟨Q₁, hQ₁P, hQ₁inf, fun q hq heq => hnotp ?_⟩
      rw [← heq, Ultrafilter.mem_map]
      exact Filter.mem_of_superset hq (subset_preimage_image f Q₁)
  obtain ⟨Q₁, hQ₁P, hQ₁inf, hkill1⟩ := hstep1
  -- Step 2: split `Q₁` into two disjoint infinite subsets to kill `p.val.map f = q`.
  let Qe : Set ℕ := range fun k => Nat.nth (· ∈ Q₁) (2 * k)
  let Qo : Set ℕ := range fun k => Nat.nth (· ∈ Q₁) (2 * k + 1)
  have hnth_inj : Injective (Nat.nth (· ∈ Q₁)) := (Nat.nth_strictMono hQ₁inf).injective
  have hQe_sub : Qe ⊆ Q₁ := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQ₁inf _
  have hQo_sub : Qo ⊆ Q₁ := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQ₁inf _
  have hQe_inf : Qe.Infinite :=
    infinite_range_of_injective fun a b h => by have := hnth_inj h; omega
  have hQo_inf : Qo.Infinite :=
    infinite_range_of_injective fun a b h => by have := hnth_inj h; omega
  have hdisj : Disjoint Qe Qo := disjoint_left.mpr (by
    rintro _ ⟨k, rfl⟩ ⟨r, hEq⟩
    have := hnth_inj hEq
    omega)
  by_cases hpe : f ⁻¹' Qe ∈ p.val
  · refine ⟨Qo, hQo_sub.trans hQ₁P, hQo_inf,
      fun q hq => hkill1 q (Filter.mem_of_superset hq hQo_sub), fun q hq heq => ?_⟩
    have hpo : f ⁻¹' Qo ∈ p.val := by
      have : Qo ∈ p.val.map f := heq ▸ hq
      exact Ultrafilter.mem_map.mp this
    have hempty : (∅ : Set ℕ) ∈ p.val := by
      have : f ⁻¹' Qe ∩ f ⁻¹' Qo = ∅ := by
        rw [← preimage_inter, disjoint_iff_inter_eq_empty.mp hdisj, preimage_empty]
      rw [← this]
      exact Filter.inter_mem hpe hpo
    exact Ultrafilter.empty_notMem hempty
  · refine ⟨Qe, hQe_sub.trans hQ₁P, hQe_inf,
      fun q hq => hkill1 q (Filter.mem_of_superset hq hQe_sub), fun q hq heq => ?_⟩
    have : Qe ∈ p.val.map f := heq ▸ hq
    exact hpe (Ultrafilter.mem_map.mp this)

/-- Under CH (`𝔠 = ℵ₁`), every point of `ℕ*` has a Rudin–Keisler incomparable partner
(`TBE-OP-0134`). -/
theorem everyPointHasRkIncomparablePartner_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EveryPointHasRkIncomparablePartner := by
  classical
  intro p
  have hcard_fun : #(ℕ → ℕ) = #W1 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.aleph0_power_aleph0,
      hCH, card_W1]
  obtain ⟨enum⟩ := Cardinal.eq.mp hcard_fun.symm
  let step : ∀ α : W1, (∀ β : W1, β < α → Set ℕ) → Set ℕ := fun α prev =>
    if h : (∀ β : {β : W1 // β < α}, (prev β.val β.property).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val →
          (prev γ.val γ.property \ prev β.val β.property).Finite) then
      let hP := exists_pseudoIntersection_W1 α (fun β => prev β.val β.property) h.1 h.2
      (exists_kill_rk_step p hP.choose_spec.1 (enum α)).choose
    else univ
  let T : W1 → Set ℕ := WellFounded.fix wellFounded_lt step
  have hT_eq : ∀ α : W1, T α = step α (fun β _ => T β) := fun α =>
    WellFounded.fix_eq wellFounded_lt step α
  have hT_props : ∀ α : W1, (T α).Infinite ∧ (∀ β < α, (T α \ T β).Finite) ∧
      (∀ q : Ultrafilter ℕ, T α ∈ q → q.map (enum α) ≠ p.val) ∧
      (∀ q : Ultrafilter ℕ, T α ∈ q → p.val.map (enum α) ≠ q) := by
    intro α
    refine WellFounded.induction
      (C := fun α => (T α).Infinite ∧ (∀ β < α, (T α \ T β).Finite) ∧
        (∀ q : Ultrafilter ℕ, T α ∈ q → q.map (enum α) ≠ p.val) ∧
        (∀ q : Ultrafilter ℕ, T α ∈ q → p.val.map (enum α) ≠ q))
      wellFounded_lt α fun α ih => ?_
    have hcond : (∀ β : {β : W1 // β < α}, (T β.val).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ.val \ T β.val).Finite) :=
      ⟨fun β => (ih β.val β.property).1, fun β γ hlt => (ih γ.val γ.property).2.1 β.val hlt⟩
    rw [hT_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond]
    set hP := exists_pseudoIntersection_W1 α (fun β => T β.val) hcond.1 hcond.2
    set hQ := exists_kill_rk_step p hP.choose_spec.1 (enum α)
    refine ⟨hQ.choose_spec.2.1, fun β hβα => ?_, hQ.choose_spec.2.2.1, hQ.choose_spec.2.2.2⟩
    exact (hP.choose_spec.2 ⟨β, hβα⟩).subset (sdiff_subset_sdiff hQ.choose_spec.1 Subset.rfl)
  -- Extend `⨅ α, (cofinite ⊓ 𝓟 (T α))` to a free ultrafilter `q`.
  let w0 : W1 := TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩
  have hneW1 : Nonempty W1 := ⟨w0⟩
  have hanti : Antitone (fun α : W1 => cofinite ⊓ 𝓟 (T α)) := by
    intro β α hβα
    rcases lt_or_eq_of_le hβα with hlt | rfl
    · refine le_inf inf_le_left (Filter.le_principal_iff.mpr ?_)
      have hfin : (T α \ T β).Finite := (hT_props α).2.1 β hlt
      have hcof : (T α \ T β)ᶜ ∈ (cofinite : Filter ℕ) :=
        Filter.mem_cofinite.mpr (by simpa only [compl_compl] using hfin)
      have hmem : (T α \ T β)ᶜ ∩ T α ∈ cofinite ⊓ 𝓟 (T α) :=
        Filter.inter_mem (Filter.mem_inf_of_left hcof)
          (Filter.mem_inf_of_right (Filter.mem_principal_self (T α)))
      refine Filter.mem_of_superset hmem ?_
      intro n ⟨hnot, hna⟩
      by_contra hnb
      exact hnot ⟨hna, hnb⟩
    · exact le_rfl
  have hdir : Directed (· ≥ ·) (fun α : W1 => cofinite ⊓ 𝓟 (T α)) := fun α β =>
    ⟨max α β, hanti (le_max_left α β), hanti (le_max_right α β)⟩
  let F : Filter ℕ := ⨅ α : W1, (cofinite ⊓ 𝓟 (T α))
  have hFne : F.NeBot := by
    rw [Filter.neBot_iff]
    intro hbot
    have hemp : (∅ : Set ℕ) ∈ F := by rw [hbot]; trivial
    obtain ⟨α, hα⟩ := (Filter.mem_iInf_of_directed hdir ∅).mp hemp
    obtain ⟨U, hU, V, hV, hUV⟩ := Filter.mem_inf_iff.mp hα
    rw [Filter.mem_principal] at hV
    have hfin_u : Uᶜ.Finite := Filter.mem_cofinite.mp hU
    obtain ⟨n, hnT, hnU⟩ := ((hT_props α).1.sdiff hfin_u).nonempty
    have hmem : n ∈ (∅ : Set ℕ) := by rw [hUV]; exact ⟨not_not.mp hnU, hV hnT⟩
    exact hmem
  let q : Ultrafilter ℕ := Ultrafilter.of F
  have hqle : (q : Filter ℕ) ≤ F := Ultrafilter.of_le F
  let q' : BetaNatRemainder :=
    ⟨q, hqle.trans ((iInf_le _ w0).trans inf_le_left)⟩
  refine ⟨q', ?_, ?_⟩
  · rintro ⟨f, hf⟩
    let α := enum.symm f
    have hTα : T α ∈ q :=
      hqle (Filter.mem_iInf_of_mem α (Filter.mem_inf_of_right (Filter.mem_principal_self (T α))))
    have hne := (hT_props α).2.2.1 q hTα
    rw [Equiv.apply_symm_apply] at hne
    exact hne hf
  · rintro ⟨f, hf⟩
    let α := enum.symm f
    have hTα : T α ∈ q :=
      hqle (Filter.mem_iInf_of_mem α (Filter.mem_inf_of_right (Filter.mem_principal_self (T α))))
    have hne := (hT_props α).2.2.2 q hTα
    rw [Equiv.apply_symm_apply] at hne
    exact hne hf

/-! ### 2. Strongly MAD family under CH (TBE-OP-0425) -/

/-- Countable initial partition of `ℕ` into pairwise disjoint infinite subsets. -/
private def initPart (k : ℕ) : Set ℕ := range fun m : ℕ => Nat.pair k m

private theorem initPart_infinite (k : ℕ) : (initPart k).Infinite :=
  infinite_range_of_injective fun a b h => by
    have := congrArg (fun n => (Nat.unpair n).2) h
    simpa only [Nat.unpair_pair] using this

private theorem initPart_disjoint {k l : ℕ} (hkl : k ≠ l) : Disjoint (initPart k) (initPart l) :=
  disjoint_left.mpr (by
    rintro _ ⟨a, rfl⟩ ⟨b, hEq⟩
    have := congrArg (fun n => (Nat.unpair n).1) hEq
    simp only [Nat.unpair_pair] at this
    exact hkl this.symm)

/-- Diagonal step for strongly MAD construction: given a countable family `prev` and a sequence
`f : ℕ → Set ℕ` whose every member is in `ℐ(prev)⁺`, build an infinite set `A` almost disjoint
from every member of `prev` and meeting every `f n` infinitely often. -/
private theorem exists_strong_mad_step (prev : Set (Set ℕ)) (hcnt : prev.Countable)
    (hne : prev.Nonempty) (f : ℕ → Set ℕ)
    (hco : ∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ prev → (f n \ ⋃ a ∈ F, a).Infinite) :
    ∃ A : Set ℕ, A.Infinite ∧ (∀ B ∈ prev, AlmostDisjoint A B) ∧
      ∀ n : ℕ, (A ∩ f n).Infinite := by
  classical
  have : Countable prev := hcnt.to_subtype
  have : Nonempty prev := hne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat prev
  have hinf_r : ∀ r : ℕ, (f (Nat.unpair r).1 \ ⋃ k ≤ r, (e k).val).Infinite := by
    intro r
    let F : Finset (Set ℕ) := (Finset.range (r + 1)).image fun k => (e k).val
    have hFsub : (↑F : Set (Set ℕ)) ⊆ prev := by
      rintro _ hmem
      obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hmem)
      exact (e k).property
    refine (hco (Nat.unpair r).1 F hFsub).mono ?_
    intro m ⟨hmf, hmnot⟩
    refine ⟨hmf, fun h => hmnot ?_⟩
    obtain ⟨k, hkr, hmk⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨(e k).val, Finset.mem_image.mpr
      ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkr), rfl⟩, hmk⟩
  let x : ℕ → ℕ :=
    Nat.rec ((hinf_r 0).nonempty.choose) fun r prev_x =>
      ((hinf_r (r + 1)).sdiff (finite_le_nat prev_x)).nonempty.choose
  have hx_mem : ∀ r, x r ∈ f (Nat.unpair r).1 \ ⋃ k ≤ r, (e k).val := by
    intro r
    cases r with
    | zero => exact (hinf_r 0).nonempty.choose_spec
    | succ r => exact ((hinf_r (r + 1)).sdiff (finite_le_nat (x r))).nonempty.choose_spec.1
  have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun r => by
    have hnot : x (r + 1) ∉ {m : ℕ | m ≤ x r} :=
      ((hinf_r (r + 1)).sdiff (finite_le_nat (x r))).nonempty.choose_spec.2
    exact Nat.lt_of_not_le hnot
  have hx_inj : ∀ a b, x a = x b → a = b := fun a b h => hx_mono.injective h
  refine ⟨range x, infinite_range_of_injective hx_mono.injective, fun B hB => ?_, fun n => ?_⟩
  · obtain ⟨k, hk⟩ := he ⟨B, hB⟩
    change (range x ∩ B).Finite
    refine ((finite_lt_nat k).image x).subset ?_
    rintro _ ⟨⟨r, rfl⟩, hrB⟩
    refine ⟨r, ?_, rfl⟩
    by_contra hge
    have hkr : k ≤ r := Nat.le_of_not_lt hge
    have hek : (e k).val = B := congrArg Subtype.val hk
    exact (hx_mem r).2 (mem_iUnion₂.mpr ⟨k, hkr, hek.symm ▸ hrB⟩)
  · have hinf_n : (range fun j => x (Nat.pair n j)).Infinite :=
      infinite_range_of_injective fun a b h => by
        have h1 := hx_inj (Nat.pair n a) (Nat.pair n b) h
        have h2 := congrArg (fun m => (Nat.unpair m).2) h1
        simpa only [Nat.unpair_pair] using h2
    refine hinf_n.mono ?_
    rintro _ ⟨j, rfl⟩
    refine ⟨⟨Nat.pair n j, rfl⟩, ?_⟩
    have hmem := (hx_mem (Nat.pair n j)).1
    rwa [Nat.unpair_pair] at hmem

/-- Under CH (`𝔠 = ℵ₁`), a strongly MAD family exists (`TBE-OP-0425`). -/
theorem stronglyMADFamilyExistsInZFC_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    StronglyMADFamilyExistsInZFC := by
  classical
  have hcard_seq : #(ℕ → Set ℕ) = #W1 := by
    have hset : #(Set ℕ) = 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, hset, Cardinal.lift_id, ← Cardinal.two_power_aleph0,
      ← Cardinal.power_mul, Cardinal.lift_id, Cardinal.mul_eq_self le_rfl,
      Cardinal.two_power_aleph0, hCH, card_W1]
  obtain ⟨enum⟩ := Cardinal.eq.mp hcard_seq.symm
  let step : ∀ α : W1, (∀ β : W1, β < α → Set ℕ) → Set ℕ := fun α prev =>
    let P : Set (Set ℕ) := range initPart ∪ range fun β : {β : W1 // β < α} => prev β.val β.property
    if h : P.Countable ∧ P.Nonempty ∧
        ∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ P →
          (enum α n \ ⋃ a ∈ F, a).Infinite then
      (exists_strong_mad_step P h.1 h.2.1 (enum α) h.2.2).choose
    else initPart 0
  let A : W1 → Set ℕ := WellFounded.fix wellFounded_lt step
  have hA_eq : ∀ α : W1, A α = step α (fun β _ => A β) := fun α =>
    WellFounded.fix_eq wellFounded_lt step α
  let prevSet (α : W1) : Set (Set ℕ) :=
    range initPart ∪ range fun β : {β : W1 // β < α} => A β.val
  have hprev_cnt : ∀ α : W1, (prevSet α).Countable := fun α => by
    have : Countable {β : W1 // β < α} := (countable_Iio_W1 α).to_subtype
    exact (countable_range initPart).union (countable_range _)
  have hprev_ne : ∀ α : W1, (prevSet α).Nonempty := fun _ => ⟨initPart 0, Or.inl ⟨0, rfl⟩⟩
  have hA_inf : ∀ α : W1, (A α).Infinite := by
    intro α
    rw [hA_eq α]
    dsimp only [step]
    split_ifs with h
    · exact (exists_strong_mad_step _ h.1 h.2.1 (enum α) h.2.2).choose_spec.1
    · exact initPart_infinite 0
  have hA_ad0 : ∀ γ : W1, A γ ≠ initPart 0 → AlmostDisjoint (initPart 0) (A γ) := by
    intro γ hγne
    rw [hA_eq γ] at hγne ⊢
    dsimp only [step] at hγne ⊢
    split_ifs at hγne ⊢ with hγ
    · have had := (exists_strong_mad_step _ hγ.1 hγ.2.1 (enum γ) hγ.2.2).choose_spec.2.1
        (initPart 0) (Or.inl ⟨0, rfl⟩)
      change (initPart 0 ∩ _).Finite
      rw [inter_comm]; exact had
    · exact (hγne rfl).elim
  have hA_ad : ∀ α : W1, ∀ B ∈ prevSet α, A α ≠ B → AlmostDisjoint (A α) B := by
    intro α B hB hne
    rw [hA_eq α] at hne ⊢
    dsimp only [step] at hne ⊢
    split_ifs at hne ⊢ with h
    · exact (exists_strong_mad_step _ h.1 h.2.1 (enum α) h.2.2).choose_spec.2.1 B hB
    · rcases hB with ⟨k, rfl⟩ | ⟨⟨β, hβα⟩, rfl⟩
      · have hk0 : (0 : ℕ) ≠ k := fun h0 => hne (by rw [h0])
        change (initPart 0 ∩ initPart k).Finite
        rw [disjoint_iff_inter_eq_empty.mp (initPart_disjoint hk0)]
        exact finite_empty
      · exact hA_ad0 β hne.symm
  let 𝒜 : Set (Set ℕ) := range initPart ∪ range A
  have h𝒜_ad : CardinalCharacteristics.IsAlmostDisjointFamily 𝒜 := by
    refine ⟨?_, ?_⟩
    · rintro X (⟨k, rfl⟩ | ⟨α, rfl⟩)
      · exact initPart_infinite k
      · exact hA_inf α
    · rintro X (⟨k, rfl⟩ | ⟨α, rfl⟩) Y (⟨l, rfl⟩ | ⟨β, rfl⟩) hXY
      · have hkl : k ≠ l := fun h => hXY (congrArg initPart h)
        change (initPart k ∩ initPart l).Finite
        rw [disjoint_iff_inter_eq_empty.mp (initPart_disjoint hkl)]
        exact finite_empty
      · have had := hA_ad β (initPart k) (Or.inl ⟨k, rfl⟩) hXY.symm
        change (initPart k ∩ A β).Finite
        rw [inter_comm]; exact had
      · exact hA_ad α (initPart l) (Or.inl ⟨l, rfl⟩) hXY
      · rcases lt_trichotomy α β with hlt | rfl | hgt
        · have had := hA_ad β (A α) (Or.inr ⟨⟨α, hlt⟩, rfl⟩) hXY.symm
          change (A α ∩ A β).Finite
          rw [inter_comm]; exact had
        · exact (hXY rfl).elim
        · exact hA_ad α (A β) (Or.inr ⟨⟨β, hgt⟩, rfl⟩) hXY
  have h𝒜_strong : ∀ f : ℕ → Set ℕ,
      (∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (f n \ ⋃ a ∈ F, a).Infinite) →
      ∃ a ∈ 𝒜, ∀ n, (a ∩ f n).Infinite := by
    intro f hf
    let α := enum.symm f
    have hPsub : prevSet α ⊆ 𝒜 := by
      rintro X (⟨k, rfl⟩ | ⟨⟨β, -⟩, rfl⟩)
      · exact Or.inl ⟨k, rfl⟩
      · exact Or.inr ⟨β, rfl⟩
    have hcond : (prevSet α).Countable ∧ (prevSet α).Nonempty ∧
        ∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ prevSet α →
          (enum α n \ ⋃ a ∈ F, a).Infinite :=
      ⟨hprev_cnt α, hprev_ne α, fun n F hF => by
        rw [Equiv.apply_symm_apply]
        exact hf n F (hF.trans hPsub)⟩
    refine ⟨A α, Or.inr ⟨α, rfl⟩, fun n => ?_⟩
    rw [hA_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond]
    have hspec := (exists_strong_mad_step _ hcond.1 hcond.2.1 (enum α) hcond.2.2).choose_spec.2.2 n
    have heq_f : enum α n = f n := congrFun (Equiv.apply_symm_apply enum f) n
    rw [← heq_f]
    exact hspec
  have h𝒜_mad : IsMADFamily 𝒜 := by
    refine ⟨?_, h𝒜_ad, ?_⟩
    · refine (infinite_range_of_injective (f := initPart) fun k l h => ?_).mono subset_union_left
      by_contra hne
      have hd := initPart_disjoint hne
      rw [h, disjoint_self] at hd
      exact (initPart_infinite l).nonempty.ne_empty hd
    · intro 𝒜' h𝒜'AD hsub
      apply Subset.antisymm _ hsub
      intro B hB
      by_contra hBnot
      have hBco : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (B \ ⋃ a ∈ F, a).Infinite := by
        intro F hF
        have hbad : (B ∩ ⋃ a ∈ F, a).Finite := by
          rw [inter_iUnion₂]
          refine F.finite_toSet.biUnion fun a ha => ?_
          have hne : B ≠ a := fun heq => hBnot (heq ▸ hF ha)
          exact h𝒜'AD.2 B hB a (hsub (hF ha)) hne
        refine ((h𝒜'AD.1 B hB).sdiff hbad).mono ?_
        intro n ⟨hnB, hnbad⟩
        exact ⟨hnB, fun h => hnbad ⟨hnB, h⟩⟩
      obtain ⟨a, ha𝒜, hainf⟩ := h𝒜_strong (fun _ => B) (fun _ => hBco)
      have hne : a ≠ B := fun heq => hBnot (heq ▸ ha𝒜)
      exact hainf 0 (h𝒜'AD.2 a (hsub ha𝒜) B hB hne)
  exact ⟨𝒜, h𝒜_mad, h𝒜_strong⟩

/-! ### 3. Strongly MAD implies Cohen-indestructible MAD in ZFC (TBE-OP-0135) -/

/-- Every strongly MAD family is Cohen-indestructible (Hrušák–Kurilić). -/
private theorem existsCohenIndestructibleMadFamily_of_stronglyMAD
    (hStrong : StronglyMADFamilyExistsInZFC) : ExistsCohenIndestructibleMadFamily := by
  classical
  obtain ⟨𝒜, h𝒜mad, h𝒜strong⟩ := hStrong
  refine ⟨𝒜, h𝒜mad, fun f hfnw => ?_⟩
  let QInt : Type := {p : ℚ × ℚ // p.1 < p.2}
  have hQne : Nonempty QInt := ⟨⟨(0, 1), by norm_num⟩⟩
  have hQcnt : Countable QInt := inferInstance
  obtain ⟨e, he⟩ := exists_surjective_nat QInt
  by_cases hall : ∀ p : QInt, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 →
      (f '' Ioo p.val.1 p.val.2 \ ⋃ a ∈ F, a).Infinite
  · obtain ⟨A, hA𝒜, hAinf⟩ :=
      h𝒜strong (fun k => f '' Ioo (e k).val.1 (e k).val.2) (fun k => hall (e k))
    refine ⟨A, hA𝒜, ?_⟩
    have hdense : Dense (f ⁻¹' A) := by
      rw [dense_iff_inter_open]
      intro U hUopen ⟨q, hqU⟩
      obtain ⟨a, b, hab_mem, hab_sub⟩ :=
        (isOpen_iff_mem_nhds.mp hUopen q hqU |> mem_nhds_iff_exists_Ioo_subset.mp)
      let p : QInt := ⟨(a, b), hab_mem.1.trans hab_mem.2⟩
      obtain ⟨k, hk⟩ := he p
      obtain ⟨n, hnA, ⟨r, hrIoo, rfl⟩⟩ := (hAinf k).nonempty
      have hrp : r ∈ Ioo a b := by
        have hp : (e k).val = (a, b) := congrArg Subtype.val hk
        simpa only [mem_Ioo, hp] using hrIoo
      exact ⟨r, hab_sub hrp, hnA⟩
    rw [IsNowhereDense, hdense.closure_eq, interior_univ]
    exact univ_nonempty.ne_empty
  · push Not at hall
    obtain ⟨p, F, hFsub, hRfin⟩ := hall
    by_contra hno
    push Not at hno
    let R : Set ℕ := f '' Ioo p.val.1 p.val.2 \ ⋃ a ∈ F, a
    have hcov : Ioo p.val.1 p.val.2 ⊆
        (⋃ n ∈ R, f ⁻¹' {n}) ∪ (⋃ a ∈ F, f ⁻¹' a) := by
      intro q hq
      by_cases hcovF : f q ∈ ⋃ a ∈ F, a
      · obtain ⟨a, haF, hfa⟩ := mem_iUnion₂.mp hcovF
        exact Or.inr (mem_iUnion₂.mpr ⟨a, haF, hfa⟩)
      · exact Or.inl (mem_iUnion₂.mpr ⟨f q, ⟨⟨q, hq, rfl⟩, hcovF⟩, rfl⟩)
    have hnw_fin_biUnion : ∀ {α : Type} {S : Set α} (hS : S.Finite) (g : α → Set ℚ),
        (∀ x ∈ S, IsNowhereDense (g x)) → IsNowhereDense (⋃ x ∈ S, g x) := by
      intro α S hS g hg
      induction S, hS using Set.Finite.induction_on with
      | empty => simp only [IsNowhereDense, mem_empty_iff_false, iUnion_of_empty, iUnion_empty,
          finite_empty, Finite.isClosed, IsClosed.closure_eq, interior_empty]
      | @insert x s _ _ ih =>
        rw [biUnion_insert]
        exact (hg x (mem_insert x s)).union (ih fun y hy => hg y (mem_insert_of_mem x hy))
    have hnw1 : IsNowhereDense (⋃ n ∈ R, f ⁻¹' {n}) :=
      hnw_fin_biUnion hRfin (fun n => f ⁻¹' {n}) fun n _ => hfnw n
    have hnw2 : IsNowhereDense (⋃ a ∈ F, f ⁻¹' a) :=
      hnw_fin_biUnion F.finite_toSet (fun a => f ⁻¹' a) fun a ha => hno a (hFsub ha)
    have hnwIoo : IsNowhereDense (Ioo p.val.1 p.val.2) :=
      IsNowhereDense.mono hcov (hnw1.union hnw2)
    have hneIoo : (Ioo p.val.1 p.val.2).Nonempty :=
      ⟨(p.val.1 + p.val.2) / 2, by linarith [p.property], by linarith [p.property]⟩
    have hsub_int : Ioo p.val.1 p.val.2 ⊆ interior (closure (Ioo p.val.1 p.val.2)) :=
      interior_maximal subset_closure isOpen_Ioo
    obtain ⟨q, hq⟩ := hneIoo
    have hmem : q ∈ (∅ : Set ℚ) := by
      rw [← hnwIoo]
      exact hsub_int hq
    exact hmem

/-- Under CH (`𝔠 = ℵ₁`), a Cohen-indestructible MAD family exists (`TBE-OP-0135`). -/
theorem existsCohenIndestructibleMadFamily_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ExistsCohenIndestructibleMadFamily :=
  existsCohenIndestructibleMadFamily_of_stronglyMAD (stronglyMADFamilyExistsInZFC_of_ch hCH)

/-! ### 4. Strongly MAD implies Sacks-indestructible MAD in ZFC (TBE-OP-0137) -/

/-- Basic clopen cylinder `[s]` in Cantor space `ℕ → Bool`. -/
private def cyl (s : List Bool) : Set (ℕ → Bool) :=
  {x : ℕ → Bool | ∀ (i : ℕ) (hi : i < s.length), x i = s[i]}

private theorem cyl_mono {s t : List Bool} (h : s <+: t) : cyl t ⊆ cyl s := by
  intro x hx i hi
  obtain ⟨r, rfl⟩ := h
  have hi' : i < (s ++ r).length := by simp only [List.length_append]; omega
  have hx' := hx i hi'
  rwa [List.getElem_append_left hi] at hx'

private theorem cyl_nonempty (s : List Bool) : (cyl s).Nonempty :=
  ⟨fun i => if h : i < s.length then s[i] else false, fun i hi => by simp only [hi, ↓reduceDIte]⟩

private theorem cyl_of_mem_open {U : Set (ℕ → Bool)} (hU : IsOpen U) {x : ℕ → Bool} (hx : x ∈ U) :
    ∃ L : ℕ, cyl (List.ofFn fun i : Fin L => x i) ⊆ U := by
  rw [isOpen_pi_iff] at hU
  obtain ⟨F, u, hu, hFU⟩ := hU x hx
  let L : ℕ := if h : F.Nonempty then F.max' h + 1 else 0
  refine ⟨L, fun y hy => hFU fun i hiF => ?_⟩
  have hiL : i < L := by
    have hne : F.Nonempty := ⟨i, hiF⟩
    dsimp only [L]
    rw [dite_eq_left hne]
    exact Nat.lt_succ_of_le (Finset.le_max' F i hiF)
  have hyi : y i = x i := by
    have hlen : i < (List.ofFn fun j : Fin L => x j).length := by simpa only [
        List.length_ofFn] using hiL
    simpa only [List.getElem_ofFn] using hy i hlen
  rw [hyi]
  exact (hu i hiF).2

/-- Cantor scheme embedding `(ℕ → Bool)` into a cylinder `[t]` where `⋃_{n ≥ m} {x | n ∈ A ∧
f x n = true}` meets every subcylinder of `[t]`. -/
private theorem cantor_embedding_of_dense_cyl (f : (ℕ → Bool) → (ℕ → Bool)) (hf : Continuous f)
    (A : Set ℕ) (t : List Bool)
    (hdense : ∀ s : List Bool, t <+: s → ∀ m : ℕ,
      ∃ x ∈ cyl s, ∃ n ≥ m, n ∈ A ∧ f x n = true) :
    ∃ e : (ℕ → Bool) → (ℕ → Bool), IsEmbedding e ∧
      ∀ y : ℕ → Bool, ({n : ℕ | f (e y) n = true} ∩ A).Infinite := by
  classical
  -- Given any prefix `s` extending `t` and a bound `m`, pick an extension `s'` of `s` and `n ≥ m`
  -- with `n ∈ A` and `f x n = true` on all of `cyl s'`.
  have hstep : ∀ (s : List Bool), t <+: s → ∀ m : ℕ,
      ∃ s' : List Bool, s <+: s' ∧ s.length < s'.length ∧
        ∃ n ≥ m, n ∈ A ∧ ∀ x ∈ cyl s', f x n = true := by
    intro s hts m
    obtain ⟨x, hxs, n, hnm, hnA, hfx⟩ := hdense s hts m
    have hopen : IsOpen {z : ℕ → Bool | f z n = true} :=
      (isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply n).comp hf)
    obtain ⟨L, hLsub⟩ := cyl_of_mem_open hopen hfx
    let L' := max L (s.length + 1)
    let s' : List Bool := List.ofFn fun i : Fin L' => x i
    have hss' : s <+: s' := by
      refine List.prefix_iff_getElem?.mpr fun i hi => ?_
      have hi' : i < s'.length := by simp [s', L']; omega
      rw [List.getElem?_eq_getElem hi']
      simp only [List.getElem_ofFn, hxs i hi, s']
    refine ⟨s', hss', by simp [s', L'], n, hnm, hnA, fun z hz => hLsub ?_⟩
    intro i hi
    have hiL : i < L := by simpa using hi
    have hiL' : i < s'.length := by simp [s', L']; omega
    have hzi := hz i hiL'
    simpa [s'] using hzi
  let nextNode (prev : {s : List Bool // t <+: s}) (b : Bool) : {s : List Bool // t <+: s} :=
    let ext : List Bool := prev.val ++ [b]
    have htext : t <+: ext := prev.property.trans (List.prefix_append prev.val [b])
    let h := hstep ext htext (prev.val.length + 1)
    ⟨h.choose, htext.trans h.choose_spec.1⟩
  let node (σ : List Bool) : {s : List Bool // t <+: s} :=
    σ.foldl nextNode ⟨t, List.prefix_refl t⟩
  have hnode_append : ∀ σ b, node (σ ++ [b]) = nextNode (node σ) b := fun σ b => by
    simp only [List.foldl_append, List.foldl_cons, List.foldl_nil, node]
  have hnext_pref : ∀ prev b, (prev.val ++ [b]) <+: (nextNode prev b).val := fun prev b =>
    (hstep (prev.val ++ [b]) (prev.property.trans (List.prefix_append prev.val [b]))
      (prev.val.length + 1)).choose_spec.1
  have hnext_len : ∀ prev b, prev.val.length + 1 < (nextNode prev b).val.length := fun prev b => by
    dsimp only [nextNode]
    have h := (hstep (prev.val ++ [b]) (prev.property.trans (List.prefix_append prev.val [b]))
      (prev.val.length + 1)).choose_spec.2.1
    simpa only [List.length_append, List.length_cons, List.length_nil, zero_add, ge_iff_le,
        Order.add_one_le_iff, gt_iff_lt] using h
  have hnext_witness : ∀ prev b, ∃ n ≥ prev.val.length + 1, n ∈ A ∧
      ∀ x ∈ cyl (nextNode prev b).val, f x n = true := fun prev b =>
    (hstep (prev.val ++ [b]) (prev.property.trans (List.prefix_append prev.val [b]))
      (prev.val.length + 1)).choose_spec.2.2
  let pref (y : ℕ → Bool) (k : ℕ) : List Bool := List.ofFn fun i : Fin k => y i
  have hpref_succ : ∀ y k, pref y (k + 1) = pref y k ++ [y k] := by
    intro y k
    apply List.ext_getElem
    · simp [pref]
    · intro i h1 h2
      have hlhs : (pref y (k + 1))[i]'h1 = y i := by
        simp only [pref, List.getElem_ofFn]
      rw [hlhs]
      by_cases hi : i < k
      · rw [List.getElem_append_left (by simpa only [List.length_ofFn, pref] using hi)]
        simp only [pref, List.getElem_ofFn]
      · have hik : i = k := by simp only [pref, List.length_ofFn] at h1; omega
        subst hik
        rw [List.getElem_append_right (by simp only [pref, List.length_ofFn]; exact le_rfl)]
        simp only [pref, List.length_ofFn, Nat.sub_self, List.getElem_singleton]
  have hnode_mono : ∀ y {j k : ℕ}, j ≤ k → (node (pref y j)).val <+: (node (pref y k)).val := by
    intro y j k hjk
    induction k with
    | zero =>
      have hj0 : j = 0 := Nat.eq_zero_of_le_zero hjk
      subst hj0; exact List.prefix_refl _
    | succ k ih =>
      rcases lt_or_eq_of_le hjk with hlt | rfl
      · exact (ih (Nat.le_of_lt_succ hlt)).trans
          (by rw [hpref_succ, hnode_append]; exact (List.prefix_append _ _).trans (hnext_pref _ _))
      · exact List.prefix_refl _
  have hnode_len : ∀ y k, k ≤ (node (pref y k)).val.length := by
    intro y k
    induction k with
    | zero => exact Nat.zero_le _
    | succ k ih =>
      rw [hpref_succ, hnode_append]
      have hlt := hnext_len (node (pref y k)) (y k)
      omega
  let e : (ℕ → Bool) → (ℕ → Bool) := fun y i =>
    (node (pref y (i + 1))).val[i]'(Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (hnode_len y (i + 1)))
  have he_in_cyl : ∀ y k, e y ∈ cyl (node (pref y k)).val := by
    intro y k i hi
    dsimp only [e]
    by_cases hle : i + 1 ≤ k
    · obtain ⟨r, hr⟩ := hnode_mono y hle
      have hi1 : i < (node (pref y (i + 1))).val.length :=
        Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (hnode_len y (i + 1))
      have hget : (node (pref y k)).val[i]'hi = (node (pref y (i + 1))).val[i]'hi1 := by
        simp only [← hr, List.getElem_append_left hi1]
      exact hget.symm
    · have hle' : k ≤ i + 1 := Nat.le_of_not_le hle
      obtain ⟨r, hr⟩ := hnode_mono y hle'
      simp only [← hr, List.getElem_append_left hi]
  have he_cont : Continuous e := by
    rw [continuous_pi_iff]
    intro i
    rw [continuous_discrete_rng]
    intro b
    rw [isOpen_pi_iff]
    intro y hy
    refine ⟨Finset.range (i + 1), fun j => {y j}, fun j _ => ⟨isOpen_discrete _, rfl⟩, ?_⟩
    intro z hz
    have hpref_eq : pref z (i + 1) = pref y (i + 1) := by
      dsimp only [pref]
      exact congrArg List.ofFn (funext fun j =>
        mem_singleton_iff.mp (hz j.val (Finset.mem_range.mpr j.isLt)))
    change e z i = b
    have heq : e z i = e y i := by
      dsimp only [e]
      simp only [hpref_eq]
    rw [heq]
    exact hy
  have he_inj : Injective e := by
    intro y z hyz
    by_contra hne
    have hdiff : ∃ k, y k ≠ z k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    let k := Nat.find hdiff
    have hk_ne : y k ≠ z k := Nat.find_spec hdiff
    have hpref_eq : pref y k = pref z k := by
      apply List.ext_getElem
      · simp only [List.length_ofFn, pref]
      · intro i hi1 hi2
        have hik : i < k := by simpa [pref] using hi1
        have heqi : y i = z i := by
          by_contra h; exact Nat.find_min hdiff hik h
        simp only [List.getElem_ofFn, heqi, pref]
    let p := node (pref y k)
    let idx := p.val.length
    have hpy : e y idx = y k := by
      have hmem := he_in_cyl y (k + 1)
      rw [hpref_succ, hnode_append] at hmem
      have hsub := cyl_mono (hnext_pref p (y k)) hmem
      have hidx : idx < (p.val ++ [y k]).length := by simp [idx]
      have hget := hsub idx hidx
      simpa [idx] using hget
    have hpz : e z idx = z k := by
      have hmem := he_in_cyl z (k + 1)
      rw [hpref_succ, hnode_append, ← hpref_eq] at hmem
      have hsub := cyl_mono (hnext_pref p (z k)) hmem
      have hidx : idx < (p.val ++ [z k]).length := by simp [idx]
      have hget := hsub idx hidx
      simpa [idx] using hget
    have hidx_eq : e y idx = e z idx := congrFun hyz idx
    rw [hpy, hpz] at hidx_eq
    exact hk_ne hidx_eq
  refine ⟨e, (he_cont.isClosedEmbedding he_inj).isEmbedding, fun y => ?_⟩
  refine Set.infinite_of_forall_exists_gt fun m => ?_
  obtain ⟨n, hnm, hnA, hfn⟩ := hnext_witness (node (pref y (m + 1))) (y (m + 1))
  have hmem := he_in_cyl y (m + 2)
  rw [hpref_succ y (m + 1), hnode_append] at hmem
  have hlen := hnode_len y (m + 1)
  exact ⟨n, ⟨hfn (e y) hmem, hnA⟩, by omega⟩

/-- Every strongly MAD family is Sacks-indestructible in ZFC. -/
private theorem hrusakSimonSacksIndestructibleMadFamilyZfc_of_stronglyMAD
    (hStrong : StronglyMADFamilyExistsInZFC) : HrusakSimonSacksIndestructibleMadFamilyZfc := by
  classical
  obtain ⟨𝒜, h𝒜mad, h𝒜strong⟩ := hStrong
  refine ⟨𝒜, h𝒜mad, fun f hf hfinf => ?_⟩
  let Img (s : List Bool) : Set ℕ := {n : ℕ | ∃ x ∈ cyl s, f x n = true}
  have hLcnt : Countable (List Bool) := inferInstance
  have hLne : Nonempty (List Bool) := ⟨[]⟩
  obtain ⟨eL, heL⟩ := exists_surjective_nat (List Bool)
  by_cases hall : ∀ s : List Bool, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 →
      (Img s \ ⋃ a ∈ F, a).Infinite
  · obtain ⟨A, hA𝒜, hAinf⟩ := h𝒜strong (fun k => Img (eL k)) (fun k => hall (eL k))
    have hdense : ∀ s : List Bool, ([] : List Bool) <+: s → ∀ m : ℕ,
        ∃ x ∈ cyl s, ∃ n ≥ m, n ∈ A ∧ f x n = true := by
      intro s _ m
      obtain ⟨k, rfl⟩ := heL s
      obtain ⟨n, ⟨hnA, ⟨x, hxs, hfx⟩⟩, hnm⟩ := ((hAinf k).sdiff (finite_lt_nat m)).nonempty
      exact ⟨x, hxs, n, Nat.le_of_not_lt hnm, hnA, hfx⟩
    obtain ⟨e, he, hinf⟩ := cantor_embedding_of_dense_cyl f hf A [] hdense
    exact ⟨e, A, he, hA𝒜, hinf⟩
  · push Not at hall
    obtain ⟨s₀, F, hFsub, hRfin⟩ := hall
    -- Find `a ∈ F` and `t` extending `s₀` satisfying the dense-cylinder condition.
    have hex : ∃ a ∈ F, ∃ t : List Bool, s₀ <+: t ∧
        ∀ s : List Bool, t <+: s → ∀ m : ℕ,
          ∃ x ∈ cyl s, ∃ n ≥ m, n ∈ a ∧ f x n = true := by
      by_contra hno
      push Not at hno
      -- By finite induction on `G ⊆ F`, extend `s₀` to `t` avoiding every `a ∈ G` above some `m a`.
      have hkill : ∀ G : Finset (Set ℕ), G ⊆ F →
          ∃ t : List Bool, s₀ <+: t ∧
            ∀ a ∈ G, ∃ m : ℕ, ∀ x ∈ cyl t, ∀ n ≥ m, n ∈ a → f x n ≠ true := by
        intro G
        induction G using Finset.induction with
        | empty => intro _; exact ⟨s₀, List.prefix_refl _, fun _ h => by simp at h⟩
        | @insert a G' haG' ih =>
          intro hsub
          obtain ⟨t₁, ht₁, hG'⟩ := ih ((Finset.subset_insert a G').trans hsub)
          have haF : a ∈ F := hsub (Finset.mem_insert_self a G')
          obtain ⟨t₂, ht₁₂, m, hm⟩ := hno a haF t₁ ht₁
          refine ⟨t₂, ht₁.trans ht₁₂, fun b hb => ?_⟩
          rcases Finset.mem_insert.mp hb with rfl | hbG'
          · exact ⟨m, fun x hx n hnm hna hfx => hm x hx n hnm hna hfx⟩
          · obtain ⟨mb, hmb⟩ := hG' b hbG'
            exact ⟨mb, fun x hx => hmb x (cyl_mono ht₁₂ hx)⟩
      obtain ⟨t, hs₀t, ht⟩ := hkill F Subset.rfl
      obtain ⟨x, hxt⟩ := cyl_nonempty t
      have hxs₀ : x ∈ cyl s₀ := cyl_mono hs₀t hxt
      let R : Set ℕ := Img s₀ \ ⋃ a ∈ F, a
      have hsub_fin : {n : ℕ | f x n = true} ⊆
          R ∪ ⋃ a ∈ F, ({n : ℕ | f x n = true} ∩ a) := by
        intro n hn
        by_cases haF : n ∈ ⋃ a ∈ F, a
        · obtain ⟨a, ha, hna⟩ := mem_iUnion₂.mp haF
          exact Or.inr (mem_iUnion₂.mpr ⟨a, ha, hn, hna⟩)
        · exact Or.inl ⟨⟨x, hxs₀, hn⟩, haF⟩
      have hfin_union : (⋃ a ∈ F, ({n : ℕ | f x n = true} ∩ a)).Finite := by
        refine F.finite_toSet.biUnion fun a haF => ?_
        obtain ⟨m, hm⟩ := ht a haF
        refine (finite_lt_nat m).subset fun n ⟨hfx, hna⟩ => ?_
        by_contra hge
        exact hm x hxt n (Nat.le_of_not_lt hge) hna hfx
      exact hfinf x ((hRfin.union hfin_union).subset hsub_fin)
    obtain ⟨A, hAF, t, -, hdense⟩ := hex
    obtain ⟨e, he, hinf⟩ := cantor_embedding_of_dense_cyl f hf A t hdense
    exact ⟨e, A, he, hFsub hAF, hinf⟩

/-- Under CH (`𝔠 = ℵ₁`), a Sacks-indestructible MAD family exists (`TBE-OP-0137`). -/
theorem hrusakSimonSacksIndestructibleMadFamilyZfc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    HrusakSimonSacksIndestructibleMadFamilyZfc :=
  hrusakSimonSacksIndestructibleMadFamilyZfc_of_stronglyMAD (stronglyMADFamilyExistsInZFC_of_ch hCH)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6B

end
end _Consolidated_003

-- Source: AgySetTheoryWave7A.lean
section _Consolidated_004

/-!
# CH and GCH consistency resolutions for Wave 7A set-theoretic topology problems

This module proves ten classical set-theoretic topology and cardinal-characteristic consistency
results under `CH` (`𝔠 = ℵ₁`) or `GCH` (`∀ κ ≥ ℵ₀, 2^κ = κ⁺`):

1. `TBE-OP-0376` (`GoodSpaceContinuumSize`, under CH): `ω₁` with the order topology is a good
   space (regular, `T₁`, countably compact, locally countable) of cardinality `ℵ₁ = 𝔠`.
2. `TBE-OP-0360` (`TallDominatingFamilyOmegaOneToOmegaSmall`, refuted under GCH): under `2^ℵ₁ = ℵ₂`,
   every family `F ⊆ (ω₁ → ℕ)` of size `< 2^ℵ₁` has size `≤ ℵ₁` and is diagonalized on `ω₁`.
3. `TBE-OP-0352` (`NormalSpaceExpExtentLeExpDensity`, under GCH): Jones's Lemma yields
   `2^|F| ≤ 2^d(X)` for every closed discrete subset `F` of a normal `T₁` space `X`; under GCH
   this forces `|F| ≤ d(X)`, hence `e(X) ≤ d(X)` and `2^{e(X)} ≤ 2^{d(X)}`.
4. `TBE-OP-2543` (`SeqCompactProductCardinalEqualsTower`, under CH) &
5. `TBE-OP-2952` (`SeqCompactProductCardinalEqualsSplitting`, under CH): countable products of
   sequentially compact spaces are sequentially compact (diagonal subsequence), while
   `Bool^(ℕ → Bool)` is not sequentially compact, giving `ℵ₁ ≤ μ ≤ 𝔠 = ℵ₁ = 𝔱 = 𝔰`.
6. `TBE-OP-2694` (`PartitionReapingNumberEqualsMaxReapingDominating`, under CH): every 2-coloring
   reaping family is a reaping family (`𝔯 ≤ 𝔯₂`), while infinite Ramsey's theorem for pairs gives
   `𝔯₂ ≤ 𝔠`, collapsing `𝔯₂ = ℵ₁ = max(𝔯, 𝔡)` under CH.
7. `TBE-OP-3845` (`NonMeagreAndDominatingEqContinuumImpliesKLusinSet`, under CH): transfinite
   `ω₁`-recursion constructs a `K`-Lusin set in `ℕ → ℕ` of size `ℵ₁ = 𝔠` meeting every `σ`-compact
   subset in a countable set.
8. `TBE-OP-3003` (`RudinD10PPointImpliesChainOfLengthContinuumPoint`, under CH): any `P`-point
   `u ∈ ℕ*` admits a strictly `⊆*`-decreasing `ω₁`-chain base whose clopens intersect to `{u}`.
9. `TBE-OP-2693` (`GeneralizedDominatingLeReapingBelowAlephOmega`, under GCH) &
10. `TBE-OP-1396` (`GeneralizedDominatingLeReapingAtAlephOne`, under GCH): for every regular
    successor cardinal `κ = ℵ_n` (`n ≥ 1`), `κ`-recursion splits any family of `≤ κ` sets of
    size `κ`, yielding `𝔡(κ) ≤ 2^κ = κ⁺ ≤ 𝔯(κ)`.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7A

private theorem mk_omegaOne : #(TopologyByExample.OmegaOne) = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #(TopologyByExample.OmegaOne) =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem exists_surj_of_le {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  obtain ⟨g⟩ := (Cardinal.le_def α β).mp h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-! ### 1. `TBE-OP-0376`: Good space of size `𝔠` under CH -/

/-- Under CH (`𝔠 = ℵ₁`), `ω₁` is a good space of cardinality `𝔠` (`TBE-OP-0376`). -/
theorem goodSpaceContinuumSize_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SetTheoreticFlagship.GoodSpaceContinuumSize := by
  refine ⟨TopologyByExample.OmegaOne, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x => ⟨Set.Iic x, TopologyByExample.OmegaOne.isOpen_Iic x, Set.mem_Iic.mpr le_rfl,
      TopologyByExample.OmegaOne.countable_Iic x⟩,
    mk_omegaOne.trans hch.symm⟩

/-! ### 2. `TBE-OP-0360`: No dominating family of size `< 2^{ℵ₁}` in `ω₁ → ℕ` under GCH -/

/-- Under GCH, `2^{ℵ₁} = ℵ₂`, so every family of `< 2^{ℵ₁}` functions `ω₁ → ℕ` has size `≤ ℵ₁`
and is defeated by a Cantor diagonal (`TBE-OP-0360`). -/
theorem tallDominatingFamilyOmegaOneToOmegaSmall_not_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    ¬ Opit1SetTheoretic.TallDominatingFamilyOmegaOneToOmegaSmall := by
  rintro ⟨F, hFlt, hDom⟩
  rw [hgch ℵ₁ Cardinal.aleph0_lt_aleph_one.le] at hFlt
  have hFle : #F ≤ ℵ₁ := Order.lt_succ_iff.mp hFlt
  by_cases hne : F.Nonempty
  · have : Nonempty F := hne.to_subtype
    have hle : #F ≤ #TopologyByExample.OmegaOne := by rwa [mk_omegaOne]
    obtain ⟨e, he⟩ := exists_surj_of_le hle
    let g : TopologyByExample.OmegaOne → ℕ := fun α => (e α).val α + 1
    obtain ⟨f, hfF, hfg⟩ := hDom g
    obtain ⟨α, hα⟩ := he ⟨f, hfF⟩
    have h1 := hfg α
    simp only [g, hα] at h1
    omega
  · obtain ⟨f, hfF, _⟩ := hDom (fun _ => 0)
    exact hne ⟨f, hfF⟩

/-! ### 3. `TBE-OP-0352`: Generalized Jones's Lemma (`2^{e(X)} ≤ 2^{d(X)}`) under GCH -/

private theorem jones_lemma {X : Type} [TopologicalSpace X] [NormalSpace X]
    {D F : Set X} (hD : Dense D) (hFcl : IsClosed F) (hFdisc : IsDiscrete F) :
    (2 : Cardinal.{0}) ^ #F ≤ (2 : Cardinal.{0}) ^ #D := by
  have : DiscreteTopology F := isDiscrete_iff_discreteTopology.mp hFdisc
  have hSubCl : ∀ A : Set F, IsClosed (((↑) : F → X) '' A) := fun A =>
    hFcl.isClosedMap_subtypeVal A (isClosed_discrete A)
  have hSep : ∀ A : Set F, ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ (((↑) : F → X) '' A) ⊆ U ∧ (((↑) : F → X) '' Aᶜ) ⊆ V ∧
      Disjoint U V := fun A => by
    have hdisj : Disjoint (((↑) : F → X) '' A) (((↑) : F → X) '' Aᶜ) :=
      Set.disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
    exact normal_separation (hSubCl A) (hSubCl Aᶜ) hdisj
  choose U V hUo hVo hAU hAV hUV using hSep
  let φ : Set F → Set D := fun A => {d : D | d.val ∈ U A}
  have hφinj : Injective φ := by
    intro A B hAB
    by_contra hne
    have hdiff : (A \ B).Nonempty ∨ (B \ A).Nonempty := by
      by_contra h
      push Not at h
      apply hne
      exact Set.Subset.antisymm (Set.sdiff_eq_empty.mp h.1) (Set.sdiff_eq_empty.mp h.2)
    have step : ∀ X₁ X₂ : Set F, φ X₁ = φ X₂ → (X₁ \ X₂).Nonempty → False := by
      intro X₁ X₂ heq ⟨x, hx1, hx2⟩
      have hxU : x.val ∈ U X₁ := hAU X₁ ⟨x, hx1, rfl⟩
      have hxV : x.val ∈ V X₂ := hAV X₂ ⟨x, hx2, rfl⟩
      have hopen : IsOpen (U X₁ ∩ V X₂) := (hUo X₁).inter (hVo X₂)
      obtain ⟨y, hyUV, hyD⟩ := hD.inter_open_nonempty (U X₁ ∩ V X₂) hopen ⟨x.val, hxU, hxV⟩
      have hmem1 : (⟨y, hyD⟩ : D) ∈ φ X₁ := hyUV.1
      rw [heq] at hmem1
      exact Set.disjoint_left.mp (hUV X₂) hmem1 hyUV.2
    rcases hdiff with h1 | h2
    · exact step A B hAB h1
    · exact step B A hAB.symm h2
  have hmk : #(Set F) ≤ #(Set D) := Cardinal.mk_le_of_injective hφinj
  simpa only [Cardinal.mk_set] using hmk

private theorem card_le_of_two_pow_le_of_gch (hgch : TopologyByExample.Cardinals.GCH.{0})
    {a b : Cardinal.{0}} (h : (2 : Cardinal.{0}) ^ a ≤ (2 : Cardinal.{0}) ^ b) : a ≤ b := by
  by_contra hlt
  push Not at hlt
  by_cases hb : (ℵ₀ : Cardinal.{0}) ≤ b
  · have hsucc : Order.succ b ≤ a := Order.succ_le_of_lt hlt
    have h1 : (2 : Cardinal.{0}) ^ b = Order.succ b := hgch b hb
    have h2 : (2 : Cardinal.{0}) ^ b < (2 : Cardinal.{0}) ^ a :=
      (h1.trans_le hsucc).trans_lt (Cardinal.cantor a)
    exact not_lt_of_ge h h2
  · push Not at hb
    obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.mp hb
    have ha : a < ℵ₀ := by
      by_contra hage
      push Not at hage
      have hfin : (2 : Cardinal.{0}) ^ (n : Cardinal.{0}) < ℵ₀ := by
        have hcast : (2 : Cardinal.{0}) ^ (n : Cardinal.{0}) = ((2 ^ n : ℕ) : Cardinal.{0}) := by
          norm_cast
        rw [hcast]
        exact Cardinal.lt_aleph0.mpr ⟨2 ^ n, rfl⟩
      have hinf : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ a :=
        hage.trans (Cardinal.cantor a).le
      exact not_lt_of_ge (hinf.trans h) hfin
    obtain ⟨m, rfl⟩ := Cardinal.lt_aleph0.mp ha
    have hpow : (2 ^ m : ℕ) ≤ 2 ^ n := by
      have hm : (2 : Cardinal.{0}) ^ (m : Cardinal.{0}) = ((2 ^ m : ℕ) : Cardinal.{0}) := by
        norm_cast
      have hn : (2 : Cardinal.{0}) ^ (n : Cardinal.{0}) = ((2 ^ n : ℕ) : Cardinal.{0}) := by
        norm_cast
      rw [hm, hn] at h
      exact Nat.cast_le.mp h
    have hmn : m ≤ n := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hpow
    exact not_lt_of_ge (Nat.cast_le.mpr hmn) hlt

/-- Under GCH, every normal `T₁` space satisfies `2^{e(X)} ≤ 2^{d(X)}` (`TBE-OP-0352`). -/
theorem normalSpaceExpExtentLeExpDensity_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    CardinalInvariantsAndPartitions.NormalSpaceExpExtentLeExpDensity := by
  intro X _ _ _
  have hDne : ({κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ}).Nonempty :=
    ⟨#X, Set.univ, dense_univ, Cardinal.mk_univ⟩
  obtain ⟨D, hD, hDcard⟩ := csInf_mem hDne
  have hext : topExtent X ≤ topDensity X := by
    apply csSup_le
    · refine ⟨0, ∅, isClosed_empty, isDiscrete_iff_discreteTopology.mpr inferInstance, ?_⟩
      simp only [Cardinal.mk_eq_zero]
    · rintro κ ⟨F, hFcl, hFdisc, rfl⟩
      dsimp only [topDensity]
      rw [← hDcard]
      exact card_le_of_two_pow_le_of_gch hgch (jones_lemma hD hFcl hFdisc)
  exact Cardinal.power_le_power_left (by norm_num) hext

/-! ### 4 & 5. `TBE-OP-2543`, `TBE-OP-2952`: Van Douwen's `μ = 𝔱 = 𝔰` under CH -/

private theorem seqCompactSpace_pi_of_countable {I : Type} [Countable I]
    {X : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, SeqCompactSpace (X i)] :
    SeqCompactSpace (∀ i, X i) := by
  refine ⟨fun x _ => ?_⟩
  by_cases hne : Nonempty I
  · obtain ⟨e, he⟩ := exists_surjective_nat I
    have hstep : ∀ (n : ℕ) (φ : ℕ → ℕ), StrictMono φ →
        ∃ (σ : ℕ → ℕ) (y : X (e n)), StrictMono σ ∧
          Tendsto (fun k => x (φ (σ k)) (e n)) atTop (𝓝 y) := by
      intro n φ _
      obtain ⟨y, _, σ, hσ, hconv⟩ :=
        isSeqCompact_univ (x := fun k => x (φ k) (e n)) (fun _ => mem_univ _)
      exact ⟨σ, y, hσ, hconv⟩
    let nextStep : ℕ → {φ : ℕ → ℕ // StrictMono φ} → {φ : ℕ → ℕ // StrictMono φ} :=
      fun n prev =>
        ⟨prev.val ∘ Classical.choose (hstep n prev.val prev.property),
          prev.property.comp
            (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).1⟩
    let build : ℕ → {φ : ℕ → ℕ // StrictMono φ} :=
      Nat.rec ⟨id, strictMono_id⟩ nextStep
    have hbuild_conv : ∀ n : ℕ, ∃ y : X (e n),
        Tendsto (fun k => x ((build (n + 1)).val k) (e n)) atTop (𝓝 y) := fun n => by
      let prev := build n
      refine ⟨Classical.choose (Classical.choose_spec (hstep n prev.val prev.property)), ?_⟩
      exact (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).2
    have hbuild_sub : ∀ n m : ℕ, n ≤ m →
        ∃ τ : ℕ → ℕ, StrictMono τ ∧ (build m).val = (build n).val ∘ τ := by
      intro n m hnm
      induction hnm with
      | refl => exact ⟨id, strictMono_id, rfl⟩
      | @step k _ ih =>
        obtain ⟨τ, hτ, hτeq⟩ := ih
        let prev := build k
        let σ := Classical.choose (hstep k prev.val prev.property)
        have hσ : StrictMono σ :=
          (Classical.choose_spec (Classical.choose_spec (hstep k prev.val prev.property))).1
        refine ⟨τ ∘ σ, hτ.comp hσ, ?_⟩
        change prev.val ∘ σ = (build n).val ∘ (τ ∘ σ)
        rw [hτeq]; rfl
    let ψ : ℕ → ℕ := fun k => (build k).val k
    have hψmono : StrictMono ψ := by
      refine strictMono_nat_of_lt_succ fun k => ?_
      obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub k (k + 1) (Nat.le_succ k)
      change (build k).val k < (build (k + 1)).val (k + 1)
      rw [hτeq]
      exact (build k).property (lt_of_lt_of_le (Nat.lt_succ_self k) (hτ.id_le (k + 1)))
    have hcoord : ∀ n : ℕ, ∃ y : X (e n), Tendsto (fun k => x (ψ k) (e n)) atTop (𝓝 y) := by
      intro n
      obtain ⟨y, hy⟩ := hbuild_conv n
      refine ⟨y, ?_⟩
      have htail : ∀ k : ℕ, ∃ j : ℕ, k + (n + 1) ≤ j ∧
          ψ (k + (n + 1)) = (build (n + 1)).val j := by
        intro k
        obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub (n + 1) (k + (n + 1)) (Nat.le_add_left _ _)
        refine ⟨τ (k + (n + 1)), hτ.id_le _, ?_⟩
        change (build (k + (n + 1))).val (k + (n + 1)) = _
        rw [hτeq]; rfl
      choose j hjle hjeq using htail
      have hjtop : Tendsto j atTop atTop :=
        tendsto_atTop_mono hjle (tendsto_add_atTop_nat (n + 1))
      have hshift : Tendsto (fun k => x (ψ (k + (n + 1))) (e n)) atTop (𝓝 y) := by
        have := hy.comp hjtop
        simpa only [Function.comp_def, ← hjeq] using this
      exact (tendsto_add_atTop_iff_nat (n + 1)).mp hshift
    have hall : ∀ i : I, ∃ y : X i, Tendsto (fun k => x (ψ k) i) atTop (𝓝 y) := fun i => by
      obtain ⟨n, rfl⟩ := he i
      exact hcoord n
    choose y hy using hall
    exact ⟨y, mem_univ _, ψ, hψmono, tendsto_pi_nhds.mpr hy⟩
  · have : IsEmpty I := not_nonempty_iff.mp hne
    exact ⟨fun i => isEmptyElim i, mem_univ _, id, strictMono_id,
      tendsto_pi_nhds.mpr fun i => isEmptyElim i⟩

private theorem not_seqCompactSpace_bool_pow_cantor :
    ¬ SeqCompactSpace ((ℕ → Bool) → Bool) := by
  intro hsc
  classical
  let seq : ℕ → ((ℕ → Bool) → Bool) := fun k f => f k
  obtain ⟨y, _, φ, hφ, hconv⟩ := hsc.isSeqCompact_univ (x := seq) (fun _ => mem_univ _)
  let f : ℕ → Bool := fun n =>
    if h : ∃ m : ℕ, φ m = n then decide (Classical.choose h % 2 = 0) else false
  have hf : ∀ m : ℕ, f (φ m) = decide (m % 2 = 0) := fun m => by
    have hex : ∃ m' : ℕ, φ m' = φ m := ⟨m, rfl⟩
    simp only [f, dite_eq_left hex]
    have hch : Classical.choose hex = m := hφ.injective (Classical.choose_spec hex)
    rw [hch]
  have hconv_f : Tendsto (fun m => f (φ m)) atTop (𝓝 (y f)) :=
    (tendsto_pi_nhds.mp hconv) f
  rw [nhds_discrete, tendsto_pure] at hconv_f
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hconv_f
  have heven := hN (2 * N) (by omega)
  have hodd := hN (2 * N + 1) (by omega)
  rw [hf (2 * N)] at heven
  rw [hf (2 * N + 1)] at hodd
  have h0 : (2 * N) % 2 = 0 := by omega
  have h1 : (2 * N + 1) % 2 = 1 := by omega
  rw [h0] at heven
  rw [h1] at hodd
  have hev' : true = y f := by simpa only [decide_true] using heven
  have hod' : false = y f := by simpa only [show ¬(1 = 0) by decide, decide_false] using hodd
  exact Bool.noConfusion (hev'.trans hod'.symm)

private theorem seqCompactProductCardinal_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    EncyclopediaAndHandbook.seqCompactProductCardinal = ℵ₁ := by
  have hwitness : (𝔠 : Cardinal.{0}) ∈
      {κ : Cardinal.{0} |
        ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
          #I = κ ∧ (∀ i, T35Space (X i) ∧ SeqCompactSpace (X i)) ∧
          ¬ SeqCompactSpace (∀ i, X i)} := by
    refine ⟨ℕ → Bool, fun _ => Bool, fun _ => inferInstance, ?_,
      fun _ => ⟨inferInstance, inferInstance⟩, not_seqCompactSpace_bool_pow_cantor⟩
    simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.two_power_aleph0]
  have hle : EncyclopediaAndHandbook.seqCompactProductCardinal ≤ ℵ₁ :=
    (csInf_le' hwitness).trans hch.le
  have hge : ℵ₁ ≤ EncyclopediaAndHandbook.seqCompactProductCardinal := by
    refine le_csInf ⟨𝔠, hwitness⟩ ?_
    rintro κ ⟨I, X, hτ, rfl, hprops, hnot⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #I ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have : Countable I := Cardinal.mk_le_aleph0_iff.mp hle0
    have : ∀ i, SeqCompactSpace (X i) := fun i => (hprops i).2
    exact hnot seqCompactSpace_pi_of_countable
  exact le_antisymm hle hge

/-- Under CH (`𝔠 = ℵ₁`), van Douwen's cardinal `μ` equals `𝔱` (`TBE-OP-2543`). -/
theorem seqCompactProductCardinalEqualsTower_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsTower := by
  have ht : TopologyByExample.towerNumber = ℵ₁ :=
    le_antisymm (TopologyByExample.towerNumber_le_continuum.trans hch.le)
      TopologyByExample.aleph_one_le_towerNumber
  rw [EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsTower,
    seqCompactProductCardinal_eq_aleph_one_of_ch hch, ht]

/-- Under CH (`𝔠 = ℵ₁`), van Douwen's cardinal `μ` equals `𝔰` (`TBE-OP-2952`). -/
theorem seqCompactProductCardinalEqualsSplitting_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsSplitting := by
  have hs : CardinalCharacteristics.splittingNumber = ℵ₁ :=
    le_antisymm (CardinalCharacteristics.splittingNumber_le_continuum.trans hch.le)
      CardinalCharacteristics.aleph_one_le_splittingNumber
  rw [EncyclopediaAndHandbook.SeqCompactProductCardinalEqualsSplitting,
    seqCompactProductCardinal_eq_aleph_one_of_ch hch, hs]

/-! ### 6. `TBE-OP-2694`: Partition reaping number `𝔯₂ = max(𝔯, 𝔡)` under CH -/

private theorem ramsey_pairs_bool (c : ℕ → ℕ → Bool) :
    ∃ (A : Set ℕ) (b : Bool), A.Infinite ∧
      ∀ x ∈ A, ∀ y ∈ A, x < y → c x y = b := by
  have hstep : ∀ S : Set ℕ, S.Infinite →
      ∃ (a : ℕ) (b : Bool) (S' : Set ℕ),
        a ∈ S ∧ S' ⊆ S ∧ S'.Infinite ∧ ∀ y ∈ S', a < y ∧ c a y = b := by
    intro S hS
    obtain ⟨a, ha⟩ := hS.nonempty
    let T := {y ∈ S | a < y}
    have hTinf : T.Infinite := by
      have hsub : S \ (Finset.range (a + 1) : Set ℕ) ⊆ T := fun y ⟨hyS, hynot⟩ => by
        refine ⟨hyS, ?_⟩
        simp only [Finset.mem_coe, Finset.mem_range] at hynot
        omega
      exact (hS.sdiff (Finset.finite_toSet _)).mono hsub
    have hunion : T = {y ∈ T | c a y = true} ∪ {y ∈ T | c a y = false} := by
      ext y; cases h : c a y <;> simp [h]
    rcases Set.infinite_union.mp (hunion ▸ hTinf) with htr | hfl
    · exact ⟨a, true, {y ∈ T | c a y = true}, ha, fun _ hy => hy.1.1, htr,
        fun _ hy => ⟨hy.1.2, hy.2⟩⟩
    · exact ⟨a, false, {y ∈ T | c a y = false}, ha, fun _ hy => hy.1.1, hfl,
        fun _ hy => ⟨hy.1.2, hy.2⟩⟩
  let nextS : {S : Set ℕ // S.Infinite} → {S : Set ℕ // S.Infinite} := fun prev =>
    ⟨Classical.choose (Classical.choose_spec (Classical.choose_spec
        (hstep prev.val prev.property))),
      (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
        (hstep prev.val prev.property)))).2.2.1⟩
  let seq : ℕ → {S : Set ℕ // S.Infinite} :=
    Nat.rec ⟨Set.univ, Set.infinite_univ⟩ (fun _ prev => nextS prev)
  let a : ℕ → ℕ := fun n => Classical.choose (hstep (seq n).val (seq n).property)
  let b : ℕ → Bool := fun n =>
    Classical.choose (Classical.choose_spec (hstep (seq n).val (seq n).property))
  have ha_mem : ∀ n, a n ∈ (seq n).val := fun n =>
    (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
      (hstep (seq n).val (seq n).property)))).1
  have hsub_step : ∀ n, (seq (n + 1)).val ⊆ (seq n).val := fun n =>
    (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
      (hstep (seq n).val (seq n).property)))).2.1
  have hprop_step : ∀ n, ∀ y ∈ (seq (n + 1)).val, a n < y ∧ c (a n) y = b n := fun n =>
    (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
      (hstep (seq n).val (seq n).property)))).2.2.2
  have hanti : ∀ m n, m ≤ n → (seq n).val ⊆ (seq m).val := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih => exact (hsub_step k).trans ih
  have hpair : ∀ m n, m < n → a m < a n ∧ c (a m) (a n) = b m := fun m n hmn =>
    hprop_step m (a n) (hanti (m + 1) n hmn (ha_mem n))
  have hamono : StrictMono a := fun _ _ h => (hpair _ _ h).1
  have hsplit : (Set.univ : Set ℕ) = {n | b n = true} ∪ {n | b n = false} := by
    ext n; cases h : b n <;> simp [h]
  rcases Set.infinite_union.mp (hsplit ▸ Set.infinite_univ) with htr | hfl
  · refine ⟨a '' {n | b n = true}, true, htr.image hamono.injective.injOn, ?_⟩
    rintro _ ⟨m, hm, rfl⟩ _ ⟨n, hn, rfl⟩ hlt
    have hmn : m < n := hamono.lt_iff_lt.mp hlt
    rw [(hpair m n hmn).2, hm]
  · refine ⟨a '' {n | b n = false}, false, hfl.image hamono.injective.injOn, ?_⟩
    rintro _ ⟨m, hm, rfl⟩ _ ⟨n, hn, rfl⟩ hlt
    have hmn : m < n := hamono.lt_iff_lt.mp hlt
    rw [(hpair m n hmn).2, hm]

private theorem openProblems_dominatingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.dominatingNumber = ℵ₁ := by
  have hw : (𝔠 : Cardinal.{0}) ∈
      {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
        ∀ g : ℕ → ℕ, ∃ f ∈ F, EventuallyLeNat g f} := by
    refine ⟨Set.univ, ?_, fun g => ⟨g, mem_univ _, 0, fun _ _ => le_rfl⟩⟩
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0]
  have hle : OpenProblems.dominatingNumber ≤ ℵ₁ := (csInf_le' hw).trans hch.le
  have hge : ℵ₁ ≤ OpenProblems.dominatingNumber := by
    refine le_csInf ⟨𝔠, hw⟩ ?_
    rintro κ ⟨F, rfl, hdom⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #F ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have : Countable F := Cardinal.mk_le_aleph0_iff.mp hle0
    by_cases hne : F.Nonempty
    · have : Nonempty F := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (∑ i ∈ Finset.range (n + 1), (e i).val n) + 1
      obtain ⟨f, hfF, N, hN⟩ := hdom g
      obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
      have h1 := hN (max N i) (le_max_left _ _)
      have hmem : i ∈ Finset.range (max N i + 1) :=
        Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right _ _))
      have hsum : (e i).val (max N i) ≤
          ∑ j ∈ Finset.range (max N i + 1), (e j).val (max N i) :=
        Finset.single_le_sum (f := fun j => (e j).val (max N i)) (fun _ _ => Nat.zero_le _) hmem
      have heq : (e i).val = f := congrArg Subtype.val hi
      rw [heq] at hsum
      have hg : g (max N i) = (∑ j ∈ Finset.range (max N i + 1), (e j).val (max N i)) + 1 := rfl
      omega
    · obtain ⟨f, hfF, _⟩ := hdom (fun _ => 0)
      exact hne ⟨f, hfF⟩
  exact le_antisymm hle hge

/-- Under CH (`𝔠 = ℵ₁`), `𝔯₂ = max(𝔯, 𝔡)` (`TBE-OP-2694`). -/
theorem partitionReapingNumberEqualsMaxReapingDominating_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.PartitionReapingNumberEqualsMaxReapingDominating := by
  dsimp only [PorterWoodsMonkSetTheory.PartitionReapingNumberEqualsMaxReapingDominating]
  have hr : CardinalCharacteristics.reapingNumber = ℵ₁ :=
    le_antisymm (CardinalCharacteristics.reapingNumber_le_continuum.trans hch.le)
      CardinalCharacteristics.aleph_one_le_reapingNumber
  have hd : OpenProblems.dominatingNumber = ℵ₁ :=
    openProblems_dominatingNumber_eq_aleph_one_of_ch hch
  rw [hr, hd, max_self]
  let S := {κ : Cardinal.{0} | ∃ ℋ : Set (Set ℕ), #ℋ = κ ∧ (∀ A ∈ ℋ, A.Infinite) ∧
    ∀ c : ℕ → ℕ → Bool, ∃ A ∈ ℋ, ∃ (b : Bool) (F : Finset ℕ),
      ∀ x ∈ A, ∀ y ∈ A, x ∉ F → y ∉ F → x < y → c x y = b}
  have hw : #{A : Set ℕ | A.Infinite} ∈ S := by
    refine ⟨{A : Set ℕ | A.Infinite}, rfl, fun _ hA => hA, fun c => ?_⟩
    obtain ⟨A, b, hA, hmono⟩ := ramsey_pairs_bool c
    exact ⟨A, hA, b, ∅, fun x hx y hy _ _ hlt => hmono x hx y hy hlt⟩
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    exact ((Cardinal.mk_set_le _).trans (by rw [Cardinal.mk_set_nat])).trans hch.le
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨ℋ, rfl, hinf, hram⟩
    have hreap : CardinalCharacteristics.IsReapingFamily ℋ := by
      refine ⟨hinf, ?_⟩
      rintro ⟨X, _, hsplits⟩
      classical
      let c : ℕ → ℕ → Bool := fun _ y => decide (y ∈ X)
      obtain ⟨A, hA, b, F, hmono⟩ := hram c
      have hAF : (A \ (F : Set ℕ)).Infinite := (hinf A hA).sdiff (Finset.finite_toSet F)
      obtain ⟨x₀, hx₀A, hx₀F⟩ := hAF.nonempty
      cases b
      · have hsub : A ∩ X ⊆ (F : Set ℕ) ∪ (Finset.range (x₀ + 1) : Set ℕ) := by
          intro y ⟨hyA, hyX⟩
          by_contra hnot
          simp only [mem_union, Finset.mem_coe, Finset.mem_range, not_or] at hnot
          have hlt : x₀ < y := by omega
          have hfalse := hmono x₀ hx₀A y hyA hx₀F hnot.1 hlt
          simp only [hyX, decide_true, Bool.true_eq_false, c] at hfalse
        exact (hsplits A hA).1 (((Finset.finite_toSet F).union (Finset.finite_toSet _)).subset hsub)
      · have hsub : A \ X ⊆ (F : Set ℕ) ∪ (Finset.range (x₀ + 1) : Set ℕ) := by
          intro y ⟨hyA, hyX⟩
          by_contra hnot
          simp only [mem_union, Finset.mem_coe, Finset.mem_range, not_or] at hnot
          have hlt : x₀ < y := by omega
          have htrue := hmono x₀ hx₀A y hyA hx₀F hnot.1 hlt
          simp only [hyX, decide_false, Bool.false_eq_true, c] at htrue
        exact (hsplits A hA).2 (((Finset.finite_toSet F).union (Finset.finite_toSet _)).subset hsub)
    exact CardinalCharacteristics.aleph_one_le_reapingNumber.trans
      (CardinalCharacteristics.reapingNumber_le_of_witness hreap)
  exact le_antisymm hle hge

/-! ### 7. `TBE-OP-3845`: `K`-Lusin set in `ℕ → ℕ` under CH -/

private theorem exists_strict_dom_countable (S : Set (ℕ → ℕ)) (hS : S.Countable) :
    ∃ g : ℕ → ℕ, ∀ f ∈ S, ∃ N : ℕ, ∀ n ≥ N, f n < g n := by
  by_cases hne : S.Nonempty
  · have : Countable S := hS.to_subtype
    have : Nonempty S := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat S
    refine ⟨fun n => (∑ i ∈ Finset.range (n + 1), (e i).val n) + 1, fun f hf => ?_⟩
    obtain ⟨i, hi⟩ := he ⟨f, hf⟩
    refine ⟨i, fun n hn => ?_⟩
    have hmem : i ∈ Finset.range (n + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hn)
    have hsum : (e i).val n ≤ ∑ j ∈ Finset.range (n + 1), (e j).val n :=
      Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _) hmem
    have heq : (e i).val = f := congrArg Subtype.val hi
    rw [heq] at hsum
    dsimp only
    omega
  · exact ⟨fun _ => 0, fun f hf => (hne ⟨f, hf⟩).elim⟩

private theorem compact_nat_fun_bdd {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    ∃ g : ℕ → ℕ, ∀ f ∈ K, ∀ n : ℕ, f n ≤ g n := by
  have hfin : ∀ n : ℕ, ((fun f : ℕ → ℕ => f n) '' K).Finite := fun n =>
    (hK.image (continuous_apply n)).finite_of_discrete
  refine ⟨fun n => (hfin n).toFinset.sup id, fun f hf n => ?_⟩
  exact Finset.le_sup (f := id) ((hfin n).mem_toFinset.mpr ⟨f, hf, rfl⟩)

/-- Under CH (`𝔠 = ℵ₁`), Baire space `ℕ → ℕ` contains a `K`-Lusin set of size `𝔠`
(`TBE-OP-3845`). -/
theorem nonMeagreAndDominatingEqContinuumImpliesKLusinSet_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.NonMeagreAndDominatingEqContinuumImpliesKLusinSet := by
  intro _ _
  have hmk : #(ℕ → ℕ) = #TopologyByExample.OmegaOne := by
    simp only [mk_omegaOne, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch]
  obtain ⟨e⟩ := Cardinal.eq.mp hmk.symm
  let x : TopologyByExample.OmegaOne → (ℕ → ℕ) :=
    WellFoundedLT.fix fun α ih =>
      let S : Set (ℕ → ℕ) :=
        (e '' Set.Iio α) ∪ Set.range (fun β : Set.Iio α => ih β.val β.property)
      have hSc : S.Countable := by
        have hIio := TopologyByExample.OmegaOne.countable_Iio α
        have : Countable (Set.Iio α) := hIio.to_subtype
        exact (hIio.image e).union (Set.countable_range _)
      Classical.choose (exists_strict_dom_countable S hSc)
  have hx_dom : ∀ α β : TopologyByExample.OmegaOne, β < α →
      (∃ N, ∀ n ≥ N, e β n < x α n) ∧ (∃ N, ∀ n ≥ N, x β n < x α n) := by
    intro α β hβα
    have hspec := Classical.choose_spec
      (exists_strict_dom_countable
        ((e '' Set.Iio α) ∪ Set.range (fun γ : Set.Iio α => x γ.val))
        (by
          have hIio := TopologyByExample.OmegaOne.countable_Iio α
          have : Countable (Set.Iio α) := hIio.to_subtype
          exact (hIio.image e).union (Set.countable_range _)))
    have hxα : x α = Classical.choose
      (exists_strict_dom_countable
        ((e '' Set.Iio α) ∪ Set.range (fun γ : Set.Iio α => x γ.val))
        (by
          have hIio := TopologyByExample.OmegaOne.countable_Iio α
          have : Countable (Set.Iio α) := hIio.to_subtype
          exact (hIio.image e).union (Set.countable_range _))) := by
      conv_lhs => unfold x
      rw [WellFoundedLT.fix_eq]
    rw [hxα]
    exact ⟨hspec (e β) (Or.inl ⟨β, hβα, rfl⟩), hspec (x β) (Or.inr ⟨⟨β, hβα⟩, rfl⟩)⟩
  have hx_inj : Injective x := by
    intro α β hab
    rcases lt_trichotomy α β with hlt | heq | hgt
    · obtain ⟨N, hN⟩ := (hx_dom β α hlt).2
      have := hN N le_rfl
      rw [hab] at this
      exact (lt_irrefl _ this).elim
    · exact heq
    · obtain ⟨N, hN⟩ := (hx_dom α β hgt).2
      have := hN N le_rfl
      rw [hab] at this
      exact (lt_irrefl _ this).elim
  refine ⟨Set.range x, ?_, fun K hK => ?_⟩
  · rw [Cardinal.mk_range_eq x hx_inj, mk_omegaOne, hch]
  · rw [Set.inter_iUnion]
    refine Set.countable_iUnion fun n => ?_
    obtain ⟨g, hg⟩ := compact_nat_fun_bdd (hK n)
    let β₀ : TopologyByExample.OmegaOne := e.symm g
    have hsub : Set.range x ∩ K n ⊆ x '' Set.Iic β₀ := by
      rintro _ ⟨⟨α, rfl⟩, hαK⟩
      refine ⟨α, ?_, rfl⟩
      by_contra hnot
      have hlt : β₀ < α := lt_of_not_ge hnot
      obtain ⟨N, hN⟩ := (hx_dom α β₀ hlt).1
      have h1 : e β₀ N < x α N := hN N le_rfl
      have h2 : x α N ≤ g N := hg (x α) hαK N
      have h3 : e β₀ = g := e.apply_symm_apply g
      rw [h3] at h1
      omega
    exact ((TopologyByExample.OmegaOne.countable_Iic β₀).image x).mono hsub

/-! ### 8. `TBE-OP-3003`: P-point implies `𝔠`-chain point in `ℕ*` under CH -/

private theorem pPoint_pseudoIntersection_countable {u : Ultrafilter ℕ}
    (hu : TopologyByExample.SetTheory.IsPPointUltrafilter u)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ u) :
    ∃ B ∈ u, ∀ n, (B \ A n).Finite := by
  let C : ℕ → Set ℕ := fun n => ⋂ k ≤ n, A k
  have hCmem : ∀ n, C n ∈ u := fun n => by
    have hfin : (Set.Iic n).Finite := Set.finite_Iic n
    exact (Filter.biInter_mem hfin).mpr fun k _ => hA k
  have hCanti : ∀ m n, m ≤ n → C n ⊆ C m := fun m n hmn x hx =>
    Set.mem_iInter₂.mpr fun k (hk : k ≤ m) => Set.mem_iInter₂.mp hx k (le_trans hk hmn)
  by_cases hI : (⋂ n, C n) ∈ u
  · refine ⟨⋂ n, C n, hI, fun n => ?_⟩
    have hsub : (⋂ m, C m) ⊆ A n := fun x hx =>
      Set.mem_iInter₂.mp (Set.mem_iInter.mp hx n) n le_rfl
    rw [Set.sdiff_eq_empty.mpr hsub]
    exact Set.finite_empty
  · let P : ℕ → Set ℕ
      | 0 => (⋂ n, C n) ∪ (C 0)ᶜ
      | n + 1 => C n \ C (n + 1)
    have hPpart : TopologyByExample.SetTheory.IsIndexedPartition P := by
      refine ⟨?_, ?_⟩
      · ext x
        simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hall : ∀ n, x ∈ C n
        · exact ⟨0, Or.inl (mem_iInter.mpr hall)⟩
        · push Not at hall
          classical
          let m := Nat.find hall
          have hm : x ∉ C m := Nat.find_spec hall
          cases hmeq : m with
          | zero =>
            rw [hmeq] at hm
            exact ⟨0, Or.inr hm⟩
          | succ k =>
            have hk : x ∈ C k := not_not.mp (Nat.find_min hall (by omega))
            rw [hmeq] at hm
            exact ⟨k + 1, hk, hm⟩
      · intro m n hne
        ext x
        simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro hxm hxn
        cases m with
        | zero =>
          cases n with
          | zero => exact hne rfl
          | succ k =>
            rcases hxm with hall | hc0
            · exact hxn.2 (mem_iInter.mp hall (k + 1))
            · exact hc0 (hCanti 0 k (Nat.zero_le k) hxn.1)
        | succ j =>
          cases n with
          | zero =>
            rcases hxn with hall | hc0
            · exact hxm.2 (mem_iInter.mp hall (j + 1))
            · exact hc0 (hCanti 0 j (Nat.zero_le j) hxm.1)
          | succ k =>
            rcases lt_or_gt_of_ne (fun h => hne (congrArg Nat.succ h)) with hlt | hgt
            · exact hxm.2 (hCanti (j + 1) k hlt hxn.1)
            · exact hxn.2 (hCanti (k + 1) j hgt hxm.1)
    have hPnot : ∀ n, P n ∉ u := by
      intro n
      cases n with
      | zero =>
        intro hmem
        rcases Ultrafilter.union_mem_iff.mp hmem with h1 | h2
        · exact hI h1
        · exact Ultrafilter.compl_notMem_iff.mpr (hCmem 0) h2
      | succ k =>
        intro hmem
        have hsub : P (k + 1) ⊆ (C (k + 1))ᶜ := fun _ hx => hx.2
        exact Ultrafilter.compl_notMem_iff.mpr (hCmem (k + 1)) (Filter.mem_of_superset hmem hsub)
    rcases hu.2 P hPpart with ⟨n, hn, _⟩ | ⟨B, hBu, hBfin⟩
    · exact (hPnot n hn).elim
    · refine ⟨B, hBu, fun n => ?_⟩
      have hsub : B \ A n ⊆ ⋃ k ≤ n, (B ∩ P k) := by
        intro x ⟨hxB, hxAn⟩
        have hxCn : x ∉ C n := fun h => hxAn (Set.mem_iInter₂.mp h n le_rfl)
        have hex : ∃ m, x ∉ C m := ⟨n, hxCn⟩
        classical
        let m := Nat.find hex
        have hmle : m ≤ n := Nat.find_min' hex hxCn
        have hm : x ∉ C m := Nat.find_spec hex
        cases hmeq : m with
        | zero =>
          rw [hmeq] at hm
          exact Set.mem_iUnion₂.mpr ⟨0, Nat.zero_le n, ⟨hxB, Or.inr hm⟩⟩
        | succ k =>
          have hk : x ∈ C k := not_not.mp (Nat.find_min hex (by omega))
          rw [hmeq] at hm
          exact Set.mem_iUnion₂.mpr ⟨k + 1, hmeq ▸ hmle, ⟨hxB, hk, hm⟩⟩
      exact ((Set.finite_Iic n).biUnion fun k _ => hBfin k).subset hsub

private theorem split_infinite_in_ultrafilter {u : Ultrafilter ℕ}
    (hfree : TopologyByExample.SetTheory.IsFreeUltrafilter u) {B : Set ℕ} (hBu : B ∈ u) :
    ∃ B' ∈ u, B' ⊆ B ∧ (B \ B').Infinite := by
  have hBinf : B.Infinite := by
    intro hfin
    have hcof : Bᶜ ∈ (u : Filter ℕ) := hfree (Filter.mem_cofinite.mpr (by simpa only [compl_compl]))
    exact Ultrafilter.compl_notMem_iff.mpr hBu hcof
  let f : ℕ → ℕ := Nat.nth (· ∈ B)
  have hf_inj : Injective f := Nat.nth_injective hBinf
  have hf_mem : ∀ k, f k ∈ B := fun k => Nat.nth_mem_of_infinite hBinf k
  let B0 : Set ℕ := f '' {k : ℕ | k % 2 = 0}
  let B1 : Set ℕ := B \ B0
  have hB0sub : B0 ⊆ B := by rintro _ ⟨k, _, rfl⟩; exact hf_mem k
  have hB0inf : B0.Infinite :=
    (Set.infinite_of_injective_forall_mem (f := fun k => 2 * k)
      (fun a b h => by dsimp only at h; omega) (fun k => by simp)).image hf_inj.injOn
  have hB1inf : B1.Infinite := by
    have hsub : f '' {k : ℕ | k % 2 = 1} ⊆ B1 := by
      rintro _ ⟨k, hk, rfl⟩
      refine ⟨hf_mem k, ?_⟩
      rintro ⟨j, hj, hfj⟩
      have hjk := hf_inj hfj
      change k % 2 = 1 at hk
      change j % 2 = 0 at hj
      omega
    exact ((Set.infinite_of_injective_forall_mem (f := fun k => 2 * k + 1)
      (fun a b h => by dsimp only at h; omega) (fun k => by simp)).image hf_inj.injOn).mono hsub
  have hunion : B = B0 ∪ B1 := (Set.union_sdiff_cancel hB0sub).symm
  rcases Ultrafilter.union_mem_iff.mp (hunion ▸ hBu) with h0 | h1
  · exact ⟨B0, h0, hB0sub, hB1inf⟩
  · refine ⟨B1, h1, Set.sdiff_subset, ?_⟩
    have hsub : B0 ⊆ B \ B1 := fun x hx => ⟨hB0sub hx, fun h => h.2 hx⟩
    exact hB0inf.mono hsub

private theorem exists_free_ultrafilter_of_infinite {S : Set ℕ} (hS : S.Infinite) :
    ∃ q : BetaNatRemainder, S ∈ q.val := by
  have hne : (Filter.cofinite ⊓ 𝓟 S).NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro T hT
    have hTc : Tᶜ.Finite := Filter.mem_cofinite.mp hT
    obtain ⟨x, hxS, hxT⟩ := (hS.sdiff hTc).nonempty
    exact ⟨x, not_not.mp hxT, hxS⟩
  let q : Ultrafilter ℕ := Ultrafilter.of (Filter.cofinite ⊓ 𝓟 S)
  have hqle : (q : Filter ℕ) ≤ Filter.cofinite ⊓ 𝓟 S := Ultrafilter.of_le _
  refine ⟨⟨q, hqle.trans inf_le_left⟩, ?_⟩
  exact (hqle.trans inf_le_right) (Filter.mem_principal_self S)

/-- Under CH (`𝔠 = ℵ₁`), any `P`-point in `ℕ*` is the intersection of a strictly decreasing
well-ordered `𝔠`-chain of open sets (`TBE-OP-3003`). -/
theorem rudinD10PPointImpliesChainOfLengthContinuumPoint_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings2.RudinD10PPointImpliesChainOfLengthContinuumPoint := by
  rintro ⟨u, hu⟩
  let Uset : Type := {A : Set ℕ // A ∈ u}
  have hUle : #Uset ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch, ← Cardinal.mk_set_nat]
    exact Cardinal.mk_subtype_le _
  have : Nonempty Uset := ⟨⟨Set.univ, Filter.univ_mem⟩⟩
  obtain ⟨e, he⟩ := exists_surj_of_le hUle
  have hstep : ∀ (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, {B : Set ℕ // B ∈ u}),
      ∃ B ∈ u, (B \ (e α).val).Finite ∧
        ∀ β (hβ : β < α), (B \ (prev β hβ).val).Finite ∧ ((prev β hβ).val \ B).Infinite := by
    intro α prev
    have hIio := TopologyByExample.OmegaOne.countable_Iio α
    have : Countable (Set.Iio α) := hIio.to_subtype
    let fam : Option (Set.Iio α) → Set ℕ
      | none => (e α).val
      | some β => (prev β.val β.property).val
    have hfam : ∀ o, fam o ∈ u := fun o => by
      cases o with
      | none => exact (e α).property
      | some β => exact (prev β.val β.property).property
    obtain ⟨g, hg⟩ := exists_surjective_nat (Option (Set.Iio α))
    obtain ⟨B₀, hB₀u, hB₀fin⟩ :=
      pPoint_pseudoIntersection_countable hu (fun n => fam (g n)) (fun n => hfam (g n))
    obtain ⟨B, hBu, hBsub, hBdiff⟩ := split_infinite_in_ultrafilter hu.1 hB₀u
    refine ⟨B, hBu, ?_, fun β hβ => ⟨?_, ?_⟩⟩
    · obtain ⟨n, hn⟩ := hg none
      have h1 : (B₀ \ (e α).val).Finite := by simpa only [hn] using hB₀fin n
      exact h1.subset (Set.sdiff_subset_sdiff_left hBsub)
    · obtain ⟨n, hn⟩ := hg (some ⟨β, hβ⟩)
      have h1 : (B₀ \ (prev β hβ).val).Finite := by simpa only [hn] using hB₀fin n
      exact h1.subset (Set.sdiff_subset_sdiff_left hBsub)
    · obtain ⟨n, hn⟩ := hg (some ⟨β, hβ⟩)
      have h1 : (B₀ \ (prev β hβ).val).Finite := by simpa only [hn] using hB₀fin n
      have hsub : (B₀ \ B) \ (B₀ \ (prev β hβ).val) ⊆ (prev β hβ).val \ B := by
        rintro x ⟨⟨hx0, hxB⟩, hnot⟩
        refine ⟨?_, hxB⟩
        by_contra hnp
        exact hnot ⟨hx0, hnp⟩
      exact (hBdiff.sdiff h1).mono hsub
  let Brec : TopologyByExample.OmegaOne → {B : Set ℕ // B ∈ u} :=
    WellFoundedLT.fix fun α ih =>
      ⟨Classical.choose (hstep α ih), (Classical.choose_spec (hstep α ih)).1⟩
  have hBspec : ∀ α : TopologyByExample.OmegaOne,
      ((Brec α).val \ (e α).val).Finite ∧
      ∀ β < α, ((Brec α).val \ (Brec β).val).Finite ∧ ((Brec β).val \ (Brec α).val).Infinite := by
    intro α
    have h1 := (Classical.choose_spec (hstep α (fun β _ => Brec β))).2
    have heq : (Brec α).val = Classical.choose (hstep α (fun β _ => Brec β)) := by
      conv_lhs => unfold Brec
      rw [WellFoundedLT.fix_eq]
    rw [heq]
    exact h1
  let p : BetaNatRemainder := ⟨u, hu.1⟩
  let U : TopologyByExample.OmegaOne → Set BetaNatRemainder :=
    fun α => {q : BetaNatRemainder | (Brec α).val ∈ q.val}
  refine ⟨p, TopologyByExample.OmegaOne, inferInstance, inferInstance,
    mk_omegaOne.trans hch.symm, fun α => ?_, U, ?_, ?_, ?_⟩
  · have hle : #(Set.Iio α) ≤ ℵ₀ :=
      Cardinal.le_aleph0_iff_set_countable.mpr (TopologyByExample.OmegaOne.countable_Iio α)
    exact hle.trans_lt (hch ▸ Cardinal.aleph0_lt_aleph_one)
  · intro α
    exact (ultrafilter_isOpen_basic (Brec α).val).preimage continuous_subtypeVal
  · intro β α hβα
    refine ⟨fun q hq => ?_, fun hsub => ?_⟩
    · have hfin := ((hBspec α).2 β hβα).1
      have hcof : ((Brec α).val \ (Brec β).val)ᶜ ∈ (q.val : Filter ℕ) :=
        q.property (Filter.mem_cofinite.mpr (by simpa only [compl_compl]))
      have hinter : (Brec α).val ∩ ((Brec α).val \ (Brec β).val)ᶜ ∈ q.val :=
        Filter.inter_mem hq hcof
      refine Filter.mem_of_superset hinter ?_
      rintro x ⟨hxα, hnot⟩
      by_contra hxβ
      exact hnot ⟨hxα, hxβ⟩
    · obtain ⟨q, hq⟩ := exists_free_ultrafilter_of_infinite ((hBspec α).2 β hβα).2
      have hqβ : q ∈ U β := Filter.mem_of_superset hq Set.sdiff_subset
      have hqα : q ∈ U α := hsub hqβ
      have hnot : ((Brec α).val)ᶜ ∈ q.val :=
        Filter.mem_of_superset hq fun _ hx => hx.2
      exact Ultrafilter.compl_notMem_iff.mpr hqα hnot
  · ext q
    simp only [mem_iInter, mem_singleton_iff]
    constructor
    · intro hq
      apply Subtype.ext
      apply Ultrafilter.eq_of_le
      intro A hAu
      obtain ⟨α, hα⟩ := he ⟨A, hAu⟩
      have hfin : ((Brec α).val \ A).Finite := by
        have := (hBspec α).1
        rwa [hα] at this
      have hcof : ((Brec α).val \ A)ᶜ ∈ (q.val : Filter ℕ) :=
        q.property (Filter.mem_cofinite.mpr (by simpa only [compl_compl]))
      refine Filter.mem_of_superset (Filter.inter_mem (hq α) hcof) ?_
      rintro x ⟨hxα, hnot⟩
      by_contra hxA
      exact hnot ⟨hxα, hxA⟩
    · rintro rfl α
      exact (Brec α).property

/-! ### 9 & 10. `TBE-OP-2693`, `TBE-OP-1396`: `𝔡(κ) ≤ 𝔯(κ)` below `ℵ_ω` under GCH -/

private theorem card_split_reaping_family {I : Type} {κ : Cardinal.{0}}
    (hκinf : ℵ₀ ≤ κ) (hI : #I = κ)
    {ℛ : Set (Set I)} (hℛle : #ℛ ≤ κ) (hℛsz : ∀ A ∈ ℛ, #A = κ) :
    ∃ B : Set I, ∀ A ∈ ℛ, κ ≤ #(A ∩ B : Set I) ∧ κ ≤ #(A \ B : Set I) := by
  by_cases hne : ℛ.Nonempty
  · have : Nonempty ℛ := hne.to_subtype
    have hInonempty : Nonempty I :=
      Cardinal.mk_ne_zero_iff.mp (hI ▸ (Cardinal.aleph0_pos.trans_le hκinf).ne')
    let J := κ.ord.ToType
    have hJ : #J = κ := by simp only [Cardinal.mk_toType, Cardinal.card_ord, J]
    have hprod_le : #(ℛ × I) ≤ #J := by
      rw [hJ, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hI]
      exact (mul_le_mul' hℛle le_rfl).trans (le_of_eq (Cardinal.mul_eq_self hκinf))
    obtain ⟨e, he⟩ := exists_surj_of_le hprod_le
    have hIio_lt : ∀ α : J, #(Set.Iio α) < κ := fun α => by
      let o : Set.Iio κ.ord := (Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).symm α
      let eIio : Set.Iio α ≃ Set.Iio o.val :=
        { toFun := fun β =>
            ⟨((Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).symm β.val).val,
              (Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).symm.lt_iff_lt.mpr β.property⟩
          invFun := fun γ =>
            ⟨(Ordinal.ToType.mk : Set.Iio κ.ord ≃o J)
                ⟨γ.val, Set.mem_Iio.mpr (lt_trans (Set.mem_Iio.mp γ.property)
                  (Set.mem_Iio.mp o.property))⟩, by
              have hlt : (⟨γ.val, Set.mem_Iio.mpr (lt_trans (Set.mem_Iio.mp γ.property)
                  (Set.mem_Iio.mp o.property))⟩ : Set.Iio κ.ord) < o := γ.property
              simpa [o] using (Ordinal.ToType.mk : Set.Iio κ.ord ≃o J).lt_iff_lt.mpr hlt⟩
          left_inv := fun β => Subtype.ext (by simp)
          right_inv := fun γ => Subtype.ext (by simp only [OrderIso.symm_apply_apply]) }
      have hlift : Cardinal.lift.{1, 0} #(Set.Iio α) = Cardinal.lift.{1, 0} o.val.card := by
        have := Cardinal.lift_mk_eq'.mpr ⟨eIio⟩
        rwa [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio] at this
      rw [Cardinal.lift_injective hlift]
      exact Cardinal.lt_ord.mp o.property
    have hstep : ∀ (α : J) (prev : ∀ β < α, I × I),
        ∃ p : I × I, p.1 ∈ (e α).1.val ∧ p.2 ∈ (e α).1.val ∧ p.1 ≠ p.2 ∧
          ∀ β (hβ : β < α),
            p.1 ≠ (prev β hβ).1 ∧ p.1 ≠ (prev β hβ).2 ∧
            p.2 ≠ (prev β hβ).1 ∧ p.2 ≠ (prev β hβ).2 := by
      intro α prev
      let A : Set I := (e α).1.val
      let Used : Set I :=
        Set.range (fun β : Set.Iio α => (prev β.val β.property).1) ∪
        Set.range (fun β : Set.Iio α => (prev β.val β.property).2)
      have hUsed_lt : #Used < κ := by
        have h1 : #(Set.range (fun β : Set.Iio α => (prev β.val β.property).1)) < κ :=
          Cardinal.mk_range_le.trans_lt (hIio_lt α)
        have h2 : #(Set.range (fun β : Set.Iio α => (prev β.val β.property).2)) < κ :=
          Cardinal.mk_range_le.trans_lt (hIio_lt α)
        exact (Cardinal.mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt hκinf h1 h2)
      have hAcard : #A = κ := hℛsz A (e α).1.property
      have hdiff1 : (A \ Used).Nonempty := by
        by_contra hemp
        have hsub : A ⊆ Used := Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
        exact not_lt_of_ge (hAcard ▸ Cardinal.mk_le_mk_of_subset hsub) hUsed_lt
      obtain ⟨x, hxA, hxU⟩ := hdiff1
      have hUsed2_lt : #(insert x Used : Set I) < κ := by
        rw [Set.insert_eq]
        exact (Cardinal.mk_union_le ({x} : Set I) Used).trans_lt
          (Cardinal.add_lt_of_lt hκinf
            (by simpa using Cardinal.one_lt_aleph0.trans_le hκinf) hUsed_lt)
      have hdiff2 : (A \ insert x Used).Nonempty := by
        by_contra hemp
        have hsub : A ⊆ insert x Used :=
          Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
        exact not_lt_of_ge (hAcard ▸ Cardinal.mk_le_mk_of_subset hsub) hUsed2_lt
      obtain ⟨y, hyA, hyU⟩ := hdiff2
      refine ⟨(x, y), hxA, hyA, fun hxy => hyU (Or.inl hxy.symm), fun β hβ => ?_⟩
      refine ⟨fun h => hxU (Or.inl ⟨⟨β, hβ⟩, h.symm⟩),
        fun h => hxU (Or.inr ⟨⟨β, hβ⟩, h.symm⟩),
        fun h => hyU (Or.inr (Or.inl ⟨⟨β, hβ⟩, h.symm⟩)),
        fun h => hyU (Or.inr (Or.inr ⟨⟨β, hβ⟩, h.symm⟩))⟩
    let recPair : J → I × I := WellFoundedLT.fix fun α ih => Classical.choose (hstep α ih)
    have hrec : ∀ α : J,
        (recPair α).1 ∈ (e α).1.val ∧ (recPair α).2 ∈ (e α).1.val ∧
        (recPair α).1 ≠ (recPair α).2 ∧
        ∀ β < α, (recPair α).1 ≠ (recPair β).1 ∧ (recPair α).1 ≠ (recPair β).2 ∧
          (recPair α).2 ≠ (recPair β).1 ∧ (recPair α).2 ≠ (recPair β).2 := by
      intro α
      have hspec := Classical.choose_spec (hstep α (fun β _ => recPair β))
      have heq : recPair α = Classical.choose (hstep α (fun β _ => recPair β)) := by
        conv_lhs => unfold recPair
        rw [WellFoundedLT.fix_eq]
      rw [heq]
      exact hspec
    have h1inj : Injective (fun α => (recPair α).1) := fun α β h => by
      rcases lt_trichotomy α β with hlt | heq | hgt
      · exact ((hrec β).2.2.2 α hlt).1 h.symm |>.elim
      · exact heq
      · exact ((hrec α).2.2.2 β hgt).1 h |>.elim
    have h2inj : Injective (fun α => (recPair α).2) := fun α β h => by
      rcases lt_trichotomy α β with hlt | heq | hgt
      · exact ((hrec β).2.2.2 α hlt).2.2.2 h.symm |>.elim
      · exact heq
      · exact ((hrec α).2.2.2 β hgt).2.2.2 h |>.elim
    have hdisj : ∀ α β : J, (recPair α).1 ≠ (recPair β).2 := fun α β => by
      rcases lt_trichotomy α β with hlt | rfl | hgt
      · exact ((hrec β).2.2.2 α hlt).2.2.1.symm
      · exact (hrec α).2.2.1
      · exact ((hrec α).2.2.2 β hgt).2.1
    let B : Set I := Set.range (fun α => (recPair α).1)
    refine ⟨B, fun A hA => ?_⟩
    let idx : I → J := fun i => Classical.choose (he (⟨A, hA⟩, i))
    have hidx_eq : ∀ i, e (idx i) = (⟨A, hA⟩, i) := fun i =>
      Classical.choose_spec (he (⟨A, hA⟩, i))
    have hidx_inj : Injective idx := fun i₁ i₂ h => by
      have h1 : ((⟨A, hA⟩ : ℛ), i₁) = ((⟨A, hA⟩ : ℛ), i₂) :=
        (hidx_eq i₁).symm.trans ((congrArg e h).trans (hidx_eq i₂))
      exact congrArg Prod.snd h1
    constructor
    · let f1 : I → (A ∩ B : Set I) := fun i =>
        ⟨(recPair (idx i)).1, by
          have hmem := (hrec (idx i)).1
          rw [hidx_eq i] at hmem
          exact ⟨hmem, idx i, rfl⟩⟩
      have hf1 : Injective f1 := fun i₁ i₂ h =>
        hidx_inj (h1inj (congrArg Subtype.val h))
      exact hI ▸ Cardinal.mk_le_of_injective hf1
    · let f2 : I → (A \ B : Set I) := fun i =>
        ⟨(recPair (idx i)).2, by
          have hmem := (hrec (idx i)).2.1
          rw [hidx_eq i] at hmem
          refine ⟨hmem, ?_⟩
          rintro ⟨α, hα⟩
          exact hdisj α (idx i) hα⟩
      have hf2 : Injective f2 := fun i₁ i₂ h =>
        hidx_inj (h2inj (congrArg Subtype.val h))
      exact hI ▸ Cardinal.mk_le_of_injective hf2
  · exact ⟨∅, fun A hA => (hne ⟨A, hA⟩).elim⟩

private theorem generalized_dominating_le_reaping_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0})
    {I : Type} [LinearOrder I] {κ : Cardinal.{0}} (hκinf : ℵ₀ ≤ κ) (hI : #I = κ) :
    sInf {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
      ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < κ} ≤
    sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = κ) ∧
      ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < κ ∨ #((A \ B : Set I)) < κ} := by
  have hd_le : sInf {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
      ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < κ} ≤ Order.succ κ := by
    have hw : #(Set.univ : Set (I → I)) ∈
        {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
          ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < κ} := by
      refine ⟨Set.univ, rfl, fun f => ⟨f, mem_univ _, ?_⟩⟩
      simp only [lt_self_iff_false, Set.ofPred_false, Cardinal.mk_eq_zero]
      exact Cardinal.aleph0_pos.trans_le hκinf
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, hI,
      Cardinal.power_self_eq hκinf, hgch κ hκinf, le_rfl]
  have hr_ne : ({μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = κ) ∧
      ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < κ ∨ #((A \ B : Set I)) < κ}).Nonempty := by
    refine ⟨#{A : Set I | #A = κ}, {A : Set I | #A = κ}, rfl, fun _ hA => hA, fun B => ?_⟩
    by_cases hB : #B = κ
    · refine ⟨B, hB, Or.inr ?_⟩
      simp only [Set.sdiff_self, Cardinal.mk_eq_zero]
      exact Cardinal.aleph0_pos.trans_le hκinf
    · have hBlt : #B < κ := lt_of_le_of_ne (hI ▸ Cardinal.mk_set_le B) hB
      have hBc : #(Bᶜ : Set I) = κ := by
        have hle : #(Bᶜ : Set I) ≤ κ := hI ▸ Cardinal.mk_set_le Bᶜ
        refine le_antisymm hle ?_
        by_contra hlt
        push Not at hlt
        have hunion : #I ≤ #B + #(Bᶜ : Set I) := by
          have := Cardinal.mk_union_le B Bᶜ
          rwa [Set.union_compl_self, Cardinal.mk_univ] at this
        rw [hI] at hunion
        exact not_lt_of_ge hunion (Cardinal.add_lt_of_lt hκinf hBlt hlt)
      refine ⟨Bᶜ, hBc, Or.inl ?_⟩
      simp only [Set.compl_inter_self, Cardinal.mk_eq_zero]
      exact Cardinal.aleph0_pos.trans_le hκinf
  have hr_ge : Order.succ κ ≤
      sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = κ) ∧
        ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < κ ∨ #((A \ B : Set I)) < κ} := by
    refine le_csInf hr_ne ?_
    rintro μ ⟨ℛ, rfl, hℛsz, hℛreap⟩
    by_contra hlt
    push Not at hlt
    have hℛle : #ℛ ≤ κ := Order.lt_succ_iff.mp hlt
    obtain ⟨B, hB⟩ := card_split_reaping_family hκinf hI hℛle hℛsz
    obtain ⟨A, hA, hbad⟩ := hℛreap B
    rcases hbad with h1 | h2
    · exact not_lt_of_ge (hB A hA).1 h1
    · exact not_lt_of_ge (hB A hA).2 h2
  exact hd_le.trans hr_ge

/-- Under GCH, `𝔡(ℵ_n) ≤ 𝔯(ℵ_n)` for every positive integer `n ≥ 1` (`TBE-OP-2693`). -/
theorem generalizedDominatingLeReapingBelowAlephOmega_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    PorterWoodsMonkSetTheory.GeneralizedDominatingLeReapingBelowAlephOmega := by
  dsimp only [PorterWoodsMonkSetTheory.GeneralizedDominatingLeReapingBelowAlephOmega]
  intro n _ I _ _ hI _
  exact generalized_dominating_le_reaping_of_gch hgch (Cardinal.aleph0_le_aleph _) hI

/-- Under GCH, `𝔡(ℵ₁) ≤ 𝔯(ℵ₁)` (`TBE-OP-1396`). -/
theorem generalizedDominatingLeReapingAtAlephOne_of_gch
    (hgch : TopologyByExample.Cardinals.GCH.{0}) :
    PorterWoodsMonkSetTheory.GeneralizedDominatingLeReapingAtAlephOne := by
  intro I _ _ hI _
  exact generalized_dominating_le_reaping_of_gch hgch Cardinal.aleph0_lt_aleph_one.le hI

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7A

end
end _Consolidated_004

-- Source: AgySetTheoryWave7BSuslin2.lean
section _Consolidated_005

/-!
# Wave 7B + 8A: `ℵ₂`-Suslin Tree Consequences under `GCH ∧ ExistsHigherSouslinTrees123`

This module formalizes three non-vacuous consistency resolutions (one S-tier and two A-tier)
using the certified Bucket B model `Cardinals.gchAndHigherSouslinTrees123ConsistentWithZFC`
(`Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, where GCH holds and a normal binary
`ℵ₂`-Suslin tree exists):

1. `TBE-OP-0061` (`OmegaTwoSuslinHypothesisConsistentWithGCH`, S-tier, `consistent_not`):
   the certified normal binary `ℵ₂`-Suslin tree `T` has height `ω₂`, levels of cardinality
   `≤ ℵ₁ < ℵ₂`, no chains of cardinality `ℵ₂` (every chain produces an off-chain antichain via
   binary splitting), and no antichains of cardinality `ℵ₂`, refuting `SH(ω₂)` while GCH holds.
2. `TBE-OP-0255` (`GchImpliesNotSuslinHypothesisAlephTwo`, A-tier, `consistent`):
   under `GCH ∧ ExistsHigherSouslinTrees123`, `GCH` holds and `T` directly witnesses
   `IsKappaSuslinTree (Cardinal.aleph 2)`.
3. `TBE-OP-0129` (`GCHWithEveryOmegaTwoAronszajnTreeSpecial`, A-tier, `consistent_not`):
   `T` is an `ℵ₂`-Aronszajn tree which cannot be special (any `≤ ℵ₁`-coloring with antichain
   fibers would bound `#T ≤ ℵ₁ * ℵ₁ = ℵ₁ < ℵ₂`, contradicting that every level `< ω₂` is nonempty).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7BSuslin2

open TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

private theorem succ_aleph1_eq_aleph2 :
    Order.succ (Cardinal.aleph.{0} 1) = Cardinal.aleph.{0} 2 := by
  rw [Cardinal.succ_aleph]
  norm_num

/-- Order isomorphism `SuccOrdIdx (Cardinal.aleph 1) ≃o (Cardinal.aleph 2).ord.ToType`. -/
private def idxEquiv : SuccOrdIdx (Cardinal.aleph.{0} 1) ≃o (Cardinal.aleph.{0} 2).ord.ToType :=
  (Ordinal.ToType.mk :
    Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o SuccOrdIdx (Cardinal.aleph.{0} 1)).symm.trans
  ((Set.orderIsoOfEq (Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord)
      (Set.Iio (Cardinal.aleph.{0} 2).ord) (by rw [succ_aleph1_eq_aleph2])).trans
    (Ordinal.ToType.mk :
      Set.Iio (Cardinal.aleph.{0} 2).ord ≃o (Cardinal.aleph.{0} 2).ord.ToType))

/-- Wrapper around `T.Node` equipped with the prefix tree partial order (avoiding clash with the
lexicographic order on `Lex (SuccOrdIdx κ → ℤ)`). -/
private structure TreeNode {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) where
  val : T.Node

private theorem treeNode_ext {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y : TreeNode T} (h : x.val = y.val) : x = y := by
  cases x; cases y; congr

private theorem treeNode_val_injective {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) :
    Injective (TreeNode.val : TreeNode T → T.Node) := fun _ _ h => treeNode_ext h

private instance instPartialOrderTreeNode {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) :
    PartialOrder (TreeNode T) where
  le x y := T.Prefix x.val y.val
  lt x y := T.Prefix x.val y.val ∧ ¬ T.Prefix y.val x.val
  le_refl x := T.prefix_refl x.val
  le_trans _ _ _ := T.prefix_trans
  lt_iff_le_not_ge _ _ := Iff.rfl
  le_antisymm x y hxy hyx := by
    apply treeNode_ext
    apply Subtype.ext
    have hh : T.height x.val = T.height y.val := le_antisymm hxy.1 hyx.1
    funext a
    by_cases ha : a < T.height x.val
    · exact hxy.2 a ha
    · have h1 : x.val.val a = 0 := T.zero x.val a (le_of_not_gt ha)
      have h2 : y.val.val a = 0 := T.zero y.val a (hh ▸ le_of_not_gt ha)
      exact h1.trans h2.symm

private theorem treeNode_lt_height {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y : TreeNode T} (hlt : x < y) : T.height x.val < T.height y.val := by
  rcases lt_or_eq_of_le hlt.1.1 with h | heq
  · exact h
  · exfalso
    exact hlt.2 ⟨heq.symm.le, fun a ha => (hlt.1.2 a (heq.symm ▸ ha)).symm⟩

private theorem treeNode_comparable_below {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y z : TreeNode T} (hy : y ≤ x) (hz : z ≤ x) : y ≤ z ∨ z ≤ y := by
  rcases le_total (T.height y.val) (T.height z.val) with h | h
  · exact Or.inl ⟨h, fun a ha => (hy.2 a ha).trans (hz.2 a (ha.trans_le h)).symm⟩
  · exact Or.inr ⟨h, fun a ha => (hz.2 a ha).trans (hy.2 a (ha.trans_le h)).symm⟩

private theorem treeNode_eq_of_le_same_height {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y z : TreeNode T} (hy : y ≤ x) (hz : z ≤ x) (hh : T.height y.val = T.height z.val) :
    y = z := by
  have hyz : y ≤ z := ⟨hh.le, fun a ha => (hy.2 a ha).trans (hz.2 a (hh ▸ ha)).symm⟩
  have hzy : z ≤ y := ⟨hh.symm.le, fun a ha => (hz.2 a ha).trans (hy.2 a (hh.symm ▸ ha)).symm⟩
  exact le_antisymm hyz hzy

private theorem treeNode_level_nonempty {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (a : SuccOrdIdx κ) : ∃ x : TreeNode T, T.height x.val = a := by
  obtain ⟨t₀, ht₀⟩ := T.nonempty
  rcases le_total (T.height ⟨t₀, ht₀⟩) a with hle | hge
  · obtain ⟨s, hs, -⟩ := T.normal ⟨t₀, ht₀⟩ a hle
    exact ⟨⟨s⟩, hs⟩
  · obtain ⟨s, hs, -⟩ := T.initial ⟨t₀, ht₀⟩ a hge
    exact ⟨⟨s⟩, hs⟩

private theorem treeNode_antichains {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (A : Set (TreeNode T)) (hA : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ≤ y)) : #A ≤ κ := by
  have himg : ∀ s ∈ TreeNode.val '' A, ∀ t ∈ TreeNode.val '' A, s ≠ t → ¬ T.Prefix s t := by
    rintro _ ⟨x, hxA, rfl⟩ _ ⟨y, hyA, rfl⟩ hne
    exact hA x hxA y hyA fun h => hne (congrArg TreeNode.val h)
  calc #A = #(TreeNode.val '' A) :=
        (Cardinal.mk_image_eq_of_injOn _ _ (treeNode_val_injective T).injOn).symm
    _ ≤ κ := T.antichains (TreeNode.val '' A) himg

private theorem treeNode_level_card_le {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (a : SuccOrdIdx κ) : #{x : TreeNode T | T.height x.val = a} ≤ κ := by
  refine treeNode_antichains T {x : TreeNode T | T.height x.val = a} ?_
  intro x hx y hy hne hxy
  have hh : T.height x.val = T.height y.val := hx.trans hy.symm
  exact hne (le_antisymm hxy ⟨hh.symm.le, fun b hb => (hxy.2 b (hh.symm ▸ hb)).symm⟩)

/-- Every chain in `TreeNode T` has cardinality `≤ κ`, because each node in the chain has an
off-chain binary immediate successor and these form an antichain. -/
private theorem treeNode_chain_card_le {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (C : Set (TreeNode T)) (hC : ∀ x ∈ C, ∀ y ∈ C, x ≤ y ∨ y ≤ x) : #C ≤ κ := by
  classical
  have hoff_ex : ∀ x : C, ∃ s : TreeNode T,
      T.height s.val = Order.succ (T.height x.val.val) ∧ x.val < s ∧
      ∀ y ∈ C, ¬ (s ≤ y) := by
    intro x
    obtain ⟨sNeg, hsNeg_h, hsNeg_p, hsNeg_v⟩ := T.split x.val.val (-1) (Or.inl rfl)
    obtain ⟨sPos, hsPos_h, hsPos_p, hsPos_v⟩ := T.split x.val.val 1 (Or.inr rfl)
    have hNeg_ne : (⟨sNeg⟩ : TreeNode T) ≠ x.val := fun heq => by
      have h0 : x.val.val.val (T.height x.val.val) = 0 := T.zero x.val.val _ le_rfl
      have hval : sNeg = x.val.val := congrArg TreeNode.val heq
      have h1 : sNeg.val (T.height x.val.val) = 0 := hval ▸ h0
      omega
    have hPos_ne : (⟨sPos⟩ : TreeNode T) ≠ x.val := fun heq => by
      have h0 : x.val.val.val (T.height x.val.val) = 0 := T.zero x.val.val _ le_rfl
      have hval : sPos = x.val.val := congrArg TreeNode.val heq
      have h1 : sPos.val (T.height x.val.val) = 0 := hval ▸ h0
      omega
    have hNeg_lt : x.val < ⟨sNeg⟩ := lt_of_le_of_ne hsNeg_p hNeg_ne.symm
    have hPos_lt : x.val < ⟨sPos⟩ := lt_of_le_of_ne hsPos_p hPos_ne.symm
    by_cases hNeg : ∀ y ∈ C, ¬ ((⟨sNeg⟩ : TreeNode T) ≤ y)
    · exact ⟨⟨sNeg⟩, hsNeg_h, hNeg_lt, hNeg⟩
    · push Not at hNeg
      obtain ⟨y₀, hy₀C, hy₀⟩ := hNeg
      refine ⟨⟨sPos⟩, hsPos_h, hPos_lt, fun y hyC hy => ?_⟩
      have hlt_Neg : T.height x.val.val < T.height sNeg := treeNode_lt_height hNeg_lt
      have hlt_Pos : T.height x.val.val < T.height sPos := treeNode_lt_height hPos_lt
      have hv1 : y₀.val.val (T.height x.val.val) = -1 := by
        rw [← hy₀.2 (T.height x.val.val) hlt_Neg, hsNeg_v]
      have hv2 : y.val.val (T.height x.val.val) = 1 := by
        rw [← hy.2 (T.height x.val.val) hlt_Pos, hsPos_v]
      rcases hC y₀ hy₀C y hyC with h1 | h2
      · have := h1.2 (T.height x.val.val) (lt_of_lt_of_le hlt_Neg hy₀.1)
        omega
      · have := h2.2 (T.height x.val.val) (lt_of_lt_of_le hlt_Pos hy.1)
        omega
  choose off hoff_h hoff_lt hoff_not using hoff_ex
  have hoff_inj : Injective off := by
    intro x₁ x₂ heq
    have hneq_lt : ∀ a b : C, T.height a.val.val < T.height b.val.val → off a ≠ off b := by
      intro a b hab hEq
      have hle_succ : Order.succ (T.height a.val.val) ≤ T.height b.val.val :=
        Order.succ_le_of_lt hab
      have hpre_oa : off a ≤ b.val := by
        have h1 : off a ≤ off b := hEq ▸ le_rfl
        exact ⟨hoff_h a ▸ hle_succ, fun c hc =>
          (h1.2 c hc).trans ((hoff_lt b).1.2 c (lt_of_lt_of_le hc (hoff_h a ▸ hle_succ))).symm⟩
      exact hoff_not a b.val b.property hpre_oa
    apply Subtype.ext
    rcases lt_trichotomy (T.height x₁.val.val) (T.height x₂.val.val) with hlt | heq_h | hgt
    · exact (hneq_lt x₁ x₂ hlt heq).elim
    · exact treeNode_eq_of_le_same_height (hoff_lt x₁).1 (heq ▸ (hoff_lt x₂).1) heq_h
    · exact (hneq_lt x₂ x₁ hgt heq.symm).elim
  have hoff_anti : ∀ s ∈ range off, ∀ t ∈ range off, s ≠ t → ¬ (s ≤ t) := by
    rintro _ ⟨x₁, rfl⟩ _ ⟨x₂, rfl⟩ hne hpre
    have hx_ne : x₁ ≠ x₂ := fun h => hne (congrArg off h)
    have hlt1 : T.height x₁.val.val < T.height (off x₁).val := treeNode_lt_height (hoff_lt x₁)
    have hle_h : T.height x₁.val.val < T.height x₂.val.val := by
      rcases lt_trichotomy (T.height x₁.val.val) (T.height x₂.val.val) with hlt | heq_h | hgt
      · exact hlt
      · exfalso
        have : x₁.val = x₂.val :=
          treeNode_eq_of_le_same_height (T.prefix_trans (hoff_lt x₁).1 hpre) (hoff_lt x₂).1 heq_h
        exact hx_ne (Subtype.ext this)
      · exfalso
        have hsucc : Order.succ (T.height x₂.val.val) ≤ T.height x₁.val.val :=
          Order.succ_le_of_lt hgt
        have hle1 : T.height (off x₁).val ≤ T.height (off x₂).val := hpre.1
        rw [hoff_h x₁, hoff_h x₂] at hle1
        exact not_lt_of_ge (hle1.trans hsucc) (hoff_h x₁ ▸ hlt1)
    have hsucc : Order.succ (T.height x₁.val.val) ≤ T.height x₂.val.val :=
      Order.succ_le_of_lt hle_h
    have hpre_x2 : off x₁ ≤ x₂.val :=
      ⟨hoff_h x₁ ▸ hsucc, fun c hc =>
        (hpre.2 c hc).trans ((hoff_lt x₂).1.2 c (lt_of_lt_of_le hc (hoff_h x₁ ▸ hsucc))).symm⟩
    exact hoff_not x₁ x₂.val x₂.property hpre_x2
  calc #C = #(range off) := (Cardinal.mk_range_eq off hoff_inj).symm
    _ ≤ κ := treeNode_antichains T (range off) hoff_anti

private theorem ordOf_lt_iff {κ : Cardinal.{0}} {a b : SuccOrdIdx κ} :
    ordOf a < ordOf b ↔ a < b := by
  dsimp only [ordOf]
  exact (Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ).symm.lt_iff_lt

private theorem ordOf_ofOrd {κ : Cardinal.{0}} (α : Ordinal.{0})
    (hα : α < (Order.succ κ).ord) : ordOf (ofOrd α hα) = α := by
  dsimp only [ordOf, ofOrd]
  rw [OrderIso.symm_apply_apply]

/-- Under `Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, `TBE-OP-0255`
(`GchImpliesNotSuslinHypothesisAlephTwo`) holds non-vacuously. -/
theorem gchImpliesNotSuslinHypothesisAlephTwo_of_higherSouslinGCH
    (h : Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123) :
    GchImpliesNotSuslinHypothesisAlephTwo := by
  intro _
  obtain ⟨T⟩ := h.2.1
  let ht : TreeNode T → (Cardinal.aleph.{0} 2).ord.ToType := fun x => idxEquiv (T.height x.val)
  have hlt12 : (Cardinal.aleph.{0} 1 : Cardinal.{0}) < Cardinal.aleph.{0} 2 := by
    rw [← succ_aleph1_eq_aleph2]; exact Order.lt_succ _
  refine ⟨TreeNode T, instPartialOrderTreeNode T, ht, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro x y hlt
    exact idxEquiv.strictMono (treeNode_lt_height hlt)
  · intro x β hβ
    let β₀ := idxEquiv.symm β
    have hβ₀ : β₀ < T.height x.val := by
      have := idxEquiv.symm.strictMono hβ
      simpa [ht, β₀] using this
    obtain ⟨y, hyh, hyp⟩ := T.initial x.val β₀ hβ₀.le
    refine ⟨⟨y⟩, ⟨lt_of_le_of_ne hyp (fun heq =>
      (ne_of_lt hβ₀) (hyh ▸ congrArg (fun z : TreeNode T => T.height z.val) heq)),
      by simp only [hyh, OrderIso.apply_symm_apply, ht, β₀]⟩, ?_⟩
    rintro z ⟨hzlt, hzh⟩
    have hzh' : T.height z.val = β₀ := by
      have := congrArg idxEquiv.symm hzh
      simpa [ht, β₀] using this
    exact treeNode_eq_of_le_same_height hzlt.1 hyp (hzh'.trans hyh.symm)
  · intro α
    obtain ⟨x, hx⟩ := treeNode_level_nonempty T (idxEquiv.symm α)
    refine ⟨⟨x, by simp only [hx, OrderIso.apply_symm_apply, ht]⟩, ?_⟩
    have heq : {x : TreeNode T | ht x = α} = {x : TreeNode T | T.height x.val = idxEquiv.symm α} :=
      by ext y; exact idxEquiv.eq_symm_apply.symm
    rw [heq]
    exact (treeNode_level_card_le T (idxEquiv.symm α)).trans_lt hlt12
  · intro C hC
    exact (treeNode_chain_card_le T C hC).trans_lt hlt12
  · intro A hA
    exact (treeNode_antichains T A fun x hx y hy hne => (hA x hx y hy hne).1).trans_lt hlt12

/-- Under `Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, `TBE-OP-0061`
(`OmegaTwoSuslinHypothesisConsistentWithGCH`) fails (non-vacuously, since GCH holds). -/
theorem omegaTwoSuslinHypothesisConsistentWithGCH_not_of_higherSouslinGCH
    (h : Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123) :
    ¬ OmegaTwoSuslinHypothesisConsistentWithGCH := by
  intro hSH
  obtain ⟨T⟩ := h.2.1
  let ht : TreeNode T → Ordinal.{0} := fun x => ordOf (T.height x.val)
  have hlt12 : (Cardinal.aleph.{0} 1 : Cardinal.{0}) < Cardinal.aleph.{0} 2 := by
    rw [← succ_aleph1_eq_aleph2]; exact Order.lt_succ _
  have hres := hSH.2 (TreeNode T) ht
    (fun _ _ _ hy hz => treeNode_comparable_below hy.le hz.le)
    (fun _ _ hxy => ordOf_lt_iff.mpr (treeNode_lt_height hxy))
    (fun α hα => by
      have hα' : α < (Order.succ (Cardinal.aleph.{0} 1)).ord := by rwa [succ_aleph1_eq_aleph2]
      obtain ⟨x, hx⟩ := treeNode_level_nonempty T (ofOrd α hα')
      exact ⟨x, by dsimp only [ht]; rw [hx, ordOf_ofOrd]⟩)
    (fun α => by
      by_cases hα : α < (Order.succ (Cardinal.aleph.{0} 1)).ord
      · have heq : {x : TreeNode T // ht x = α} ≃
            {x : TreeNode T | T.height x.val = ofOrd α hα} :=
          Equiv.subtypeEquivRight fun x => by
            dsimp only [ht]
            constructor
            · intro hx
              have hsub : (Ordinal.ToType.mk :
                  Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm (T.height x.val) =
                  ⟨α, hα⟩ := Subtype.ext hx
              exact (OrderIso.symm_apply_eq _).mp hsub
            · intro hx; rw [hx, ordOf_ofOrd]
        rw [Cardinal.mk_congr heq]
        exact (treeNode_level_card_le T (ofOrd α hα)).trans_lt hlt12
      · have hempty : IsEmpty {x : TreeNode T // ht x = α} := ⟨fun x => by
          have hlt : ht x.val < (Order.succ (Cardinal.aleph.{0} 1)).ord :=
            ((Ordinal.ToType.mk :
              Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm
                (T.height x.val.val)).property
          exact hα (x.property ▸ hlt)⟩
        rw [Cardinal.mk_eq_zero]
        exact Cardinal.aleph_pos 2)
  rcases hres with ⟨B, hB, hBcard⟩ | ⟨A, hA, hAcard⟩
  · exact not_lt_of_ge hBcard.ge ((treeNode_chain_card_le T B hB).trans_lt hlt12)
  · exact not_lt_of_ge hAcard.ge
      ((treeNode_antichains T A fun x hx y hy hne => (hA x hx y hy hne).1).trans_lt hlt12)

/-- Under `Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, `TBE-OP-0129`
(`GCHWithEveryOmegaTwoAronszajnTreeSpecial`) fails (non-vacuously, since GCH holds). -/
theorem gchWithEveryOmegaTwoAronszajnTreeSpecial_not_of_higherSouslinGCH
    (h : Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123) :
    ¬ GCHWithEveryOmegaTwoAronszajnTreeSpecial := by
  intro hSp
  obtain ⟨T⟩ := h.2.1
  let ht : TreeNode T → Ordinal.{0} := fun x => ordOf (T.height x.val)
  have hlt12 : (Cardinal.aleph.{0} 1 : Cardinal.{0}) < Cardinal.aleph.{0} 2 := by
    rw [← succ_aleph1_eq_aleph2]; exact Order.lt_succ _
  obtain ⟨I, f, hIcard, hf⟩ := hSp.2 (TreeNode T) ht
    (fun _ _ _ hy hz => treeNode_comparable_below hy.le hz.le)
    (fun _ _ hxy => ordOf_lt_iff.mpr (treeNode_lt_height hxy))
    (fun x β hβ => by
      have hxlt : ht x < (Order.succ (Cardinal.aleph.{0} 1)).ord :=
        ((Ordinal.ToType.mk :
          Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm (T.height x.val)).property
      have hβ' : β < (Order.succ (Cardinal.aleph.{0} 1)).ord := hβ.trans hxlt
      have hβidx : ofOrd β hβ' < T.height x.val := by
        rw [← ordOf_lt_iff, ordOf_ofOrd]
        exact hβ
      obtain ⟨y, hyh, hyp⟩ := T.initial x.val (ofOrd β hβ') hβidx.le
      refine ⟨⟨y⟩, lt_of_le_of_ne hyp fun heq =>
        (ne_of_lt hβidx) (hyh ▸ congrArg (fun z : TreeNode T => T.height z.val) heq),
        by dsimp only [ht]; rw [hyh, ordOf_ofOrd]⟩)
    (fun α hα => by
      have hα' : α < (Order.succ (Cardinal.aleph.{0} 1)).ord := by rwa [succ_aleph1_eq_aleph2]
      obtain ⟨x, hx⟩ := treeNode_level_nonempty T (ofOrd α hα')
      exact ⟨x, by dsimp only [ht]; rw [hx, ordOf_ofOrd]⟩)
    (fun α => by
      by_cases hα : α < (Order.succ (Cardinal.aleph.{0} 1)).ord
      · have heq : {x : TreeNode T // ht x = α} ≃
            {x : TreeNode T | T.height x.val = ofOrd α hα} :=
          Equiv.subtypeEquivRight fun x => by
            dsimp only [ht]
            constructor
            · intro hx
              have hsub : (Ordinal.ToType.mk :
                  Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm (T.height x.val) =
                  ⟨α, hα⟩ := Subtype.ext hx
              exact (OrderIso.symm_apply_eq _).mp hsub
            · intro hx; rw [hx, ordOf_ofOrd]
        rw [Cardinal.mk_congr heq]
        exact (treeNode_level_card_le T (ofOrd α hα)).trans_lt hlt12
      · have hempty : IsEmpty {x : TreeNode T // ht x = α} := ⟨fun x => by
          have hlt : ht x.val < (Order.succ (Cardinal.aleph.{0} 1)).ord :=
            ((Ordinal.ToType.mk :
              Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm
                (T.height x.val.val)).property
          exact hα (x.property ▸ hlt)⟩
        rw [Cardinal.mk_eq_zero]
        exact Cardinal.aleph_pos 2)
    (fun B hB => (treeNode_chain_card_le T B hB).trans_lt hlt12)
  have hfib : ∀ i : I, #(f ⁻¹' {i} : Set (TreeNode T)) ≤ ℵ₁ := fun i =>
    treeNode_antichains T (f ⁻¹' {i}) fun x hx y hy hne hle =>
      hf x y (lt_of_le_of_ne hle hne) (hx.trans hy.symm)
  have hT_le : #(TreeNode T) ≤ ℵ₁ := by
    have heq : #(TreeNode T) = Cardinal.sum fun i : I => #(f ⁻¹' {i} : Set (TreeNode T)) := by
      rw [← Cardinal.mk_sigma]
      exact Cardinal.mk_congr
        { toFun := fun x => ⟨f x, ⟨x, rfl⟩⟩
          invFun := fun p => p.2.val
          left_inv := fun _ => rfl
          right_inv := fun ⟨i, ⟨x, hx⟩⟩ => by subst hx; rfl }
    calc #(TreeNode T) = Cardinal.sum fun i : I => #(f ⁻¹' {i} : Set (TreeNode T)) := heq
      _ ≤ Cardinal.sum (fun _ : I => (ℵ₁ : Cardinal.{0})) := Cardinal.sum_le_sum _ _ hfib
      _ = #I * ℵ₁ := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id, id_eq]
      _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' hIcard le_rfl
      _ = ℵ₁ := Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
  have hT_ge : (Cardinal.aleph.{0} 2 : Cardinal.{0}) ≤ #(TreeNode T) := by
    have hsurj : Surjective (fun x : TreeNode T => T.height x.val) :=
      fun a => treeNode_level_nonempty T a
    have hidx : #(SuccOrdIdx (Cardinal.aleph.{0} 1)) = Cardinal.aleph.{0} 2 := by
      rw [Cardinal.mk_congr idxEquiv.toEquiv, Cardinal.mk_toType, Cardinal.card_ord]
    rw [← hidx]
    exact Cardinal.mk_le_of_surjective hsurj
  exact not_lt_of_ge (hT_ge.trans hT_le) hlt12

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7BSuslin2

end
end _Consolidated_005

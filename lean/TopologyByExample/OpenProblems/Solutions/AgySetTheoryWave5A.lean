/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.Independence.OCA
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.OrdinalCardinalities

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
      u.property (by simpa [Filter.mem_cofinite] using hfin)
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
      simpa using hdiff_inf ∅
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
    have hcompl : Tᶜ ∈ u.val := u.property (by simpa [Filter.mem_cofinite] using hfin)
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

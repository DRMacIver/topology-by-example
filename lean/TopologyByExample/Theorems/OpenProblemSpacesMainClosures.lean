/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.RudinPart04
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for open-problem frontier and literature spaces

This module proves main-property values for the base spaces exposed in
`TopologyByExample.Spaces.OpenProblemFrontierSpaces` and
`TopologyByExample.Spaces.OpenProblemLiteratureSpaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped Ordinal OnePoint
open TopologyByExample.OpenProblemFrontierSpaces
open TopologyByExample.OpenProblemLiteratureSpaces
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.OpenProblemSpacesMainClosures

/-! ### Shared helper lemmas -/

private theorem mk_omegaOne_eq_aleph1 : #OmegaOne = Cardinal.aleph 1 :=
  TopologyByExample.OrdinalCardinalities.omegaOne

private theorem mk_omegaOne_le_continuum : #OmegaOne ≤ 𝔠 := by
  rw [mk_omegaOne_eq_aleph1]
  exact Cardinal.aleph_one_le_continuum

private theorem mk_omegaOne_le_two_pow_continuum : #OmegaOne ≤ 2 ^ 𝔠 :=
  mk_omegaOne_le_continuum.trans (Cardinal.cantor 𝔠).le

private theorem mk_nat_to_omegaOne_eq_continuum : #(ℕ → OmegaOne) = 𝔠 := by
  apply le_antisymm
  · calc #(ℕ → OmegaOne) = (#OmegaOne) ^ (#ℕ) := by
          simpa only [Cardinal.lift_id] using Cardinal.mk_arrow ℕ OmegaOne
      _ ≤ 𝔠 ^ ℵ₀ := by
        rw [Cardinal.mk_nat]
        exact Cardinal.power_le_power_right mk_omegaOne_le_continuum
      _ = 𝔠 := by
        rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  · let f : (ℕ → Bool) → (ℕ → OmegaOne) := fun s n ↦ if s n then Order.succ ⊥ else ⊥
    have hf : Function.Injective f := by
      intro s t hst
      funext n
      have hn := congr_fun hst n
      dsimp only [f] at hn
      cases hs : s n <;> cases ht : t n
      · rfl
      · simp only [hs, ht, Bool.false_eq_true, ↓reduceIte] at hn
        exact absurd hn.symm (ne_of_gt (Order.lt_succ (⊥ : OmegaOne)))
      · simp only [hs, ht, Bool.false_eq_true, ↓reduceIte] at hn
        exact absurd hn (ne_of_gt (Order.lt_succ (⊥ : OmegaOne)))
      · rfl
    have hbool : #(ℕ → Bool) = 𝔠 := by
      simpa only [Cardinal.lift_id] using
        (by rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id,
          Cardinal.lift_id, Cardinal.two_power_aleph0] : #(ℕ → Bool) = 𝔠)
    exact hbool ▸ Cardinal.mk_le_of_injective hf

private theorem not_ccc_of_uncountable_open_singletons {X : Type*} [TopologicalSpace X]
    {ι : Type*} [Uncountable ι] (f : ι → X) (hf : Function.Injective f)
    (hopen : ∀ i, IsOpen ({f i} : Set X)) :
    ¬ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) := by
  intro hccc
  let S : Set (Set X) := range fun i ↦ ({f i} : Set X)
  have hS : S.Countable := hccc S
    (by rintro _ ⟨i, rfl⟩; exact ⟨hopen i, singleton_nonempty _⟩)
    (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact disjoint_singleton.mpr fun hij ↦ hne (congrArg (fun x ↦ ({x} : Set X)) hij))
  have hsing : Function.Injective fun i : ι ↦ ({f i} : Set X) :=
    fun i j hij ↦ hf (singleton_injective hij)
  have hcnt : Countable ι := by
    have : Countable S := hS.to_subtype
    exact Function.Injective.countable (f := fun i ↦ (⟨{f i}, i, rfl⟩ : S))
      fun i j hij ↦ hsing (congrArg Subtype.val hij)
  exact not_countable (α := ι) hcnt

private theorem isMeagre_iUnion_nat {X : Type*} [TopologicalSpace X] {f : ℕ → Set X}
    (hf : ∀ n, IsMeagre (f n)) : IsMeagre (⋃ n, f n) := by
  rw [IsMeagre, compl_iUnion]
  exact countable_iInter_mem.2 hf

private theorem isMeagre_biUnion_countable {X : Type*} [TopologicalSpace X] {A : Set X}
    (hA : A.Countable) {f : X → Set X} (hf : ∀ x ∈ A, IsMeagre (f x)) :
    IsMeagre (⋃ x ∈ A, f x) := by
  rcases A.eq_empty_or_nonempty with rfl | hne
  · simp only [IsMeagre, mem_empty_iff_false, iUnion_of_empty, iUnion_empty, compl_empty, univ_mem]
  · obtain ⟨g, rfl⟩ := hA.exists_eq_range hne
    have : (⋃ x ∈ range g, f x) = ⋃ n, f (g n) := by ext y; simp only [mem_range, iUnion_exists,
        iUnion_iUnion_eq', mem_iUnion]
    rw [this]
    exact isMeagre_iUnion_nat fun n ↦ hf (g n) ⟨n, rfl⟩

/-! ### 1. `van-mill-pol-baire-space` (`VanMillPolBaireSpace`) -/

/-- `VanMillPolBaireSpace` has cardinality `𝔠`. -/
theorem vanMillPolBaireSpace_cardinality_c : #VanMillPolBaireSpace = 𝔠 := by
  classical
  let e : VanMillPolBaireSpace ≃ (ℕ → StationaryBaire.DOmega) :=
    { toFun := fun x ↦ x.elim Subtype.val Subtype.val
      invFun := fun f ↦
        if h : StationaryBaire.seqSup f ∈ vanMillPolStationary then
          Sum.inl ⟨f, h⟩
        else
          Sum.inr ⟨f, h⟩
      left_inv := fun x ↦ by
        cases x with
        | inl y => simp only [Sum.elim_inl, y.property, ↓reduceDIte, Subtype.coe_eta]
        | inr y =>
          have hy : StationaryBaire.seqSup y.val ∉ vanMillPolStationary := y.property
          simp only [Sum.elim_inr, hy, ↓reduceDIte, Subtype.coe_eta]
      right_inv := fun f ↦ by
        by_cases h : StationaryBaire.seqSup f ∈ vanMillPolStationary <;> simp [h] }
  rw [Cardinal.mk_congr e]
  exact mk_nat_to_omegaOne_eq_continuum

/-! ### 2. `fitzpatrick-zhou-cdh-non-polish-metric` (`FitzpatrickZhouCdhNonPolishMetric`) -/

/-- `FitzpatrickZhouCdhNonPolishMetric` is meagre in itself (not of second category). -/
theorem fitzpatrickZhou_not_secondCategory :
    ¬ ¬ IsMeagre (Set.univ : Set FitzpatrickZhouCdhNonPolishMetric) := by
  rw [not_not]
  have _ : Uncountable FitzpatrickZhouCdhNonPolishMetric := TbeOp1778.uncountable_carrier
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense FitzpatrickZhouCdhNonPolishMetric
  have hDGδ : IsGδ D := TbeOp1778.isGdelta_countable hDc
  have hDc_meagre : IsMeagre Dᶜ := by
    rw [isGδ_iff_eq_iInter_nat] at hDGδ
    obtain ⟨U, hUo, rfl⟩ := hDGδ
    rw [compl_iInter]
    refine isMeagre_iUnion_nat fun n ↦ IsNowhereDense.isMeagre ?_
    rw [IsNowhereDense, (hUo n).isClosed_compl.closure_eq]
    have hsub : (U n)ᶜ ⊆ (⋂ k, U k)ᶜ := compl_subset_compl.2 (iInter_subset U n)
    have hint : interior (⋂ k, U k)ᶜ = ∅ := by
      rw [interior_compl, hDd.closure_eq, compl_univ]
    exact eq_empty_of_subset (interior_mono hsub) hint
  have hD_meagre : IsMeagre D := by
    obtain ⟨H, _, _, _, hHd⟩ := TbeOp1778.exists_saturated hDc
    have hno_iso : ∀ x : FitzpatrickZhouCdhNonPolishMetric, ¬ IsOpen ({x} : Set _) := by
      intro x hx
      have hne : ({x} : Set _).Nonempty := singleton_nonempty x
      obtain ⟨y, hy1, hy2⟩ := hDd.inter_open_nonempty {x} hx hne
      obtain ⟨z, hz1, hz2⟩ := hHd.inter_open_nonempty {x} hx hne
      rw [mem_singleton_iff] at hy1 hz1
      exact hz2.2 (hz1 ▸ hy1.symm ▸ hy2)
    have hsing : ∀ x : FitzpatrickZhouCdhNonPolishMetric, IsNowhereDense ({x} : Set _) := by
      intro x
      rw [IsNowhereDense, isClosed_singleton.closure_eq]
      by_contra h
      obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.1 h
      have hyeq : y = x := interior_subset hy
      have hopen : IsOpen ({x} : Set _) := by
        have hsub : interior ({x} : Set _) = {x} :=
          subset_antisymm interior_subset (singleton_subset_iff.2 (hyeq ▸ hy))
        rw [← hsub]
        exact isOpen_interior
      exact hno_iso x hopen
    have hD_eq : D = ⋃ x ∈ D, ({x} : Set _) := (biUnion_of_singleton D).symm
    rw [hD_eq]
    exact isMeagre_biUnion_countable hDc fun x _ ↦ (hsing x).isMeagre
  have huniv : (Set.univ : Set FitzpatrickZhouCdhNonPolishMetric) = D ∪ Dᶜ :=
    (union_compl_self D).symm
  rw [huniv]
  exact hD_meagre.union hDc_meagre

/-! ### 3. `kulesza-space` (`KuleszaSpace`) -/

/-- `KuleszaSpace` has cardinality `𝔠`. -/
theorem kuleszaSpace_cardinality_c : #KuleszaSpace = 𝔠 := by
  apply le_antisymm
  · calc #KuleszaSpace ≤ #(ℕ → OmegaOne) := Cardinal.mk_subtype_le _
      _ = 𝔠 := mk_nat_to_omegaOne_eq_continuum
  · let f : (ℕ → Bool) → KuleszaSpace := fun s ↦
      ⟨fun i ↦ if s i then Order.succ ⊥ else ⊥,
        ⟨by
          dsimp only
          split_ifs
          · exact Order.not_isSuccLimit_succ _
          · exact Order.not_isSuccLimit_bot,
         fun k hk ↦ by
          dsimp only at hk
          split_ifs at hk
          · exact (Order.not_isSuccLimit_succ _ hk).elim
          · exact (Order.not_isSuccLimit_bot hk).elim⟩⟩
    have hf : Function.Injective f := by
      intro s t hst
      funext i
      have hi := congr_fun (congrArg Subtype.val hst) i
      dsimp only [f] at hi
      cases hs : s i <;> cases ht : t i
      · rfl
      · simp only [hs, ht, Bool.false_eq_true, ↓reduceIte] at hi
        exact absurd hi.symm (ne_of_gt (Order.lt_succ (⊥ : OmegaOne)))
      · simp only [hs, ht, Bool.false_eq_true, ↓reduceIte] at hi
        exact absurd hi (ne_of_gt (Order.lt_succ (⊥ : OmegaOne)))
      · rfl
    have hbool : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hbool ▸ Cardinal.mk_le_of_injective hf

/-- `KuleszaSpace` is not scattered: the copy of `{0, 1}^ℕ` inside it is nonempty and
dense-in-itself. -/
theorem kuleszaSpace_not_scattered : ¬ ScatteredSpace KuleszaSpace := by
  intro hsc
  let f : (ℕ → Bool) → KuleszaSpace := fun s ↦
    ⟨fun i ↦ if s i then Order.succ ⊥ else ⊥,
      ⟨by
        dsimp only
        split_ifs
        · exact Order.not_isSuccLimit_succ _
        · exact Order.not_isSuccLimit_bot,
       fun k hk ↦ by
        dsimp only at hk
        split_ifs at hk
        · exact (Order.not_isSuccLimit_succ _ hk).elim
        · exact (Order.not_isSuccLimit_bot hk).elim⟩⟩
  let S : Set KuleszaSpace := range f
  have hS_ne : S.Nonempty := ⟨f (fun _ ↦ false), fun _ ↦ false, rfl⟩
  have hS_prep : Preperfect S := by
    rintro _ ⟨s, rfl⟩
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨V, hVU, hVo, hfV⟩ := mem_nhds_iff.mp hU
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
    obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.mp hWo (f s).val hfV
    let m : ℕ := I.sup id + 1
    have hm_not : m ∉ I :=
      fun hm ↦ Nat.not_lt_of_ge (Finset.le_sup (f := id) hm) (Nat.lt_succ_self _)
    let t : ℕ → Bool := fun i ↦ if i = m then !s m else s i
    have hft_mem : f t ∈ Subtype.val ⁻¹' W := huW fun i hi ↦ by
      have hne : i ≠ m := fun h ↦ hm_not (h ▸ hi)
      simpa only [hne, ↓reduceIte, t, f] using (hu i hi).2
    have hft_ne : f t ≠ f s := by
      intro h
      have hm := congr_fun (congrArg Subtype.val h) m
      dsimp only [Bool.ite_eq_true_distrib, Bool.not_eq_eq_eq_not, Bool.not_true, ↓reduceIte, f,
          t] at hm
      cases hs : s m <;> simp only [hs, ↓reduceIte, Bool.not_false, Bool.not_true,
        Bool.false_eq_true] at hm
      · exact (ne_of_gt (Order.lt_succ (⊥ : OmegaOne))) hm
      · exact (ne_of_gt (Order.lt_succ (⊥ : OmegaOne))) hm.symm
    exact ⟨f t, ⟨hVU hft_mem, ⟨t, rfl⟩⟩, hft_ne⟩
  exact hS_ne.ne_empty (hsc.eq_empty_of_preperfect S hS_prep)

/-! ### 4. `countable-cofinality-ordinals-omega1-omega` (`CountableCofinalityOrdinalsSpace`) -/

/-- `CountableCofinalityOrdinalsSpace` has cardinality at most `2^𝔠`. -/
theorem countableCofinalityOrdinals_cardLeTwoPowC :
    #CountableCofinalityOrdinalsSpace ≤ 2 ^ 𝔠 := by
  classical
  have hω1_ne : (ω₁ : Ordinal.{0}) ≠ 0 :=
    fun h ↦ by
      have h' := congrArg Ordinal.card h
      simp only [Ordinal.card_omega, Ordinal.card_zero] at h'
      exact Cardinal.aleph0_ne_zero (le_antisymm ((Cardinal.aleph0_le_aleph 1).trans h'.le) bot_le)
  let g : CountableCofinalityOrdinals.Big → Option (ℕ × OmegaOne) := fun x ↦
    if h : x.val < (ω₁ * ω : Ordinal.{0}) then
      have hdiv : x.val / ω₁ < ω := by
        by_contra hge
        have h1 : (ω₁ * ω : Ordinal.{0}) ≤ ω₁ * (x.val / ω₁) :=
          mul_le_mul_right (not_lt.1 hge) ω₁
        exact not_le_of_gt h (h1.trans (Ordinal.mul_div_le x.val ω₁))
      have hmod : x.val % ω₁ < ω₁ := Ordinal.mod_lt _ hω1_ne
      some ((Ordinal.lt_omega0.1 hdiv).choose, OmegaOne.mk ⟨x.val % ω₁, hmod⟩)
    else
      none
  have hg : Function.Injective g := by
    intro x y hxy
    apply Subtype.ext
    by_cases hx : x.val < (ω₁ * ω : Ordinal.{0}) <;> by_cases hy : y.val < (ω₁ * ω : Ordinal.{0})
    · simp only [g, hx, hy, ↓reduceDIte, Option.some.injEq, Prod.mk.injEq] at hxy
      have hdivx : x.val / ω₁ < ω := by
        by_contra hge
        exact not_le_of_gt hx
          ((mul_le_mul_right (not_lt.1 hge) ω₁).trans (Ordinal.mul_div_le x.val ω₁))
      have hdivy : y.val / ω₁ < ω := by
        by_contra hge
        exact not_le_of_gt hy
          ((mul_le_mul_right (not_lt.1 hge) ω₁).trans (Ordinal.mul_div_le y.val ω₁))
      have hd : x.val / ω₁ = y.val / ω₁ := by
        have hx' := (Ordinal.lt_omega0.1 hdivx).choose_spec
        have hy' := (Ordinal.lt_omega0.1 hdivy).choose_spec
        rw [hx', hy', hxy.1]
      have hm : x.val % ω₁ = y.val % ω₁ :=
        congrArg Subtype.val (OmegaOne.mk.injective hxy.2)
      rw [← Ordinal.div_add_mod x.val ω₁, ← Ordinal.div_add_mod y.val ω₁, hd, hm]
    · simp only [g, hx, hy, ↓reduceDIte, reduceCtorEq] at hxy
    · simp only [g, hx, hy, ↓reduceDIte, reduceCtorEq] at hxy
    · exact (le_antisymm x.property.1 (not_lt.1 hx)).trans
        (le_antisymm y.property.1 (not_lt.1 hy)).symm
  have hinj : Function.Injective (g ∘ CountableCofinalityOrdinals.homeomorph) :=
    hg.comp CountableCofinalityOrdinals.homeomorph.injective
  have hle : #CountableCofinalityOrdinalsSpace ≤ #(Option (ℕ × OmegaOne)) :=
    Cardinal.mk_le_of_injective hinj
  have hopt : #(Option (ℕ × OmegaOne)) ≤ 𝔠 := by
    rw [Cardinal.mk_option, Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
    have hmul : ℵ₀ * #OmegaOne ≤ 𝔠 :=
      Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le
        mk_omegaOne_le_continuum
    exact Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hmul
      (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_continuum.le)
  exact (hle.trans hopt).trans (Cardinal.cantor 𝔠).le

/-- `CountableCofinalityOrdinalsSpace` fails the countable chain condition. -/
theorem countableCofinalityOrdinals_not_ccc :
    ¬ (∀ S : Set (Set CountableCofinalityOrdinalsSpace),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h1le : (1 : Ordinal.{0}) ≤ ω := le_of_lt (by simp only [Ordinal.one_lt_omega0])
  have hlt_top : ∀ α : OmegaOne, Order.succ α.toOrd ≤ (ω₁ * ω : Ordinal.{0}) := by
    intro α
    have h1 : Order.succ α.toOrd < ω₁ := by
      rw [Order.succ_eq_add_one, ← OmegaOne.toOrd_succ]
      exact (Order.succ α).toOrd_lt_omega_one
    exact h1.le.trans (le_mul_of_one_le_right (bot_le) h1le)
  let f : OmegaOne → CountableCofinalityOrdinalsSpace := fun α ↦
    CountableCofinalityOrdinals.homeomorph.symm
      ⟨Order.succ α.toOrd, hlt_top α, by
        rw [Order.succ_eq_add_one, Ordinal.cof_add_one]
        exact Cardinal.one_lt_aleph0.le⟩
  refine not_ccc_of_uncountable_open_singletons f ?_ ?_
  · intro α β h
    have h1 : Order.succ α.toOrd = Order.succ β.toOrd :=
      congrArg Subtype.val (CountableCofinalityOrdinals.homeomorph.symm.injective h)
    exact OmegaOne.toOrd_injective (Order.succ_injective h1)
  · intro α
    let y : CountableCofinalityOrdinals.Big := CountableCofinalityOrdinals.homeomorph (f α)
    have hyval : y.val = Order.succ α.toOrd := by simp only [Homeomorph.apply_symm_apply,
        Order.succ_eq_add_one, y, f]
    have hopen_big : IsOpen ({y} : Set CountableCofinalityOrdinals.Big) := by
      have heq : ({y} : Set CountableCofinalityOrdinals.Big) =
          Subtype.val ⁻¹' Set.Ioo α.toOrd (Order.succ (Order.succ α.toOrd)) := by
        ext z
        simp only [mem_singleton_iff, mem_preimage, mem_Ioo, Order.lt_succ_iff, Subtype.ext_iff,
          hyval]
        exact ⟨fun h ↦ by rw [h]; exact ⟨Order.lt_succ _, le_rfl⟩,
          fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
      rw [heq]
      exact isOpen_Ioo.preimage continuous_subtypeVal
    have hpre : ({f α} : Set CountableCofinalityOrdinalsSpace) =
        CountableCofinalityOrdinals.homeomorph ⁻¹' {y} := by
      ext z; simp only [mem_singleton_iff, mem_preimage, EmbeddingLike.apply_eq_iff_eq, y]
    rw [hpre]
    exact hopen_big.preimage CountableCofinalityOrdinals.homeomorph.continuous

/-- `CountableCofinalityOrdinalsSpace` is not perfectly normal: it embeds `ω₁` as a subspace,
and `ω₁` is not perfectly normal. -/
theorem countableCofinalityOrdinals_not_perfectlyNormal :
    ¬ PerfectlyNormalSpace CountableCofinalityOrdinalsSpace := by
  intro hpn
  have h1le : (1 : Ordinal.{0}) ≤ ω := le_of_lt (by simp only [Ordinal.one_lt_omega0])
  let embBig : OmegaOne → CountableCofinalityOrdinals.Big := fun α ↦
    ⟨α.toOrd,
      α.toOrd_lt_omega_one.le.trans (le_mul_of_one_le_right bot_le h1le),
      by
        have hcard : α.toOrd.card ≤ ℵ₀ := by
          rw [← Cardinal.lt_aleph_one_iff]
          exact Cardinal.lt_ord.1 (by simpa only [ord_aleph] using α.toOrd_lt_omega_one)
        exact (Ordinal.cof_le_card α.toOrd).trans hcard⟩
  have hembBig : IsEmbedding embBig := by
    have hind : IsInducing (Subtype.val ∘ embBig) := by
      have heq : (Subtype.val ∘ embBig) = (Subtype.val : Set.Iio (ω₁ : Ordinal.{0}) → Ordinal.{0}) ∘
          OmegaOne.mk.symm := funext fun _ ↦ rfl
      rw [heq]
      exact IsInducing.subtypeVal.comp OmegaOne.mk.symm.toHomeomorph.isInducing
    have hind' : IsInducing embBig := (IsInducing.subtypeVal.of_comp_iff).1 hind
    exact ⟨hind', fun a b h ↦ OmegaOne.toOrd_injective
      (congrArg (fun x : CountableCofinalityOrdinals.Big ↦ x.val) h)⟩
  let emb : OmegaOne → CountableCofinalityOrdinalsSpace :=
    CountableCofinalityOrdinals.homeomorph.symm ∘ embBig
  have hemb : IsEmbedding emb :=
    CountableCofinalityOrdinals.homeomorph.symm.isEmbedding.comp hembBig
  exact OmegaOne.not_perfectlyNormalSpace hemb.isInducing.perfectlyNormalSpace

/-! ### 5. `seq-compact-tychonoff-corkscrew` (`SeqCompactTychonoffCorkscrew`) -/

/-- `SeqCompactTychonoffCorkscrew` has cardinality at most `2^𝔠`. -/
theorem seqCompactTychonoffCorkscrew_cardLeTwoPowC :
    #SeqCompactTychonoffCorkscrew ≤ 2 ^ 𝔠 := by
  have h1 : #(OnePoint OmegaOne) ≤ 𝔠 := by
    have : #(OnePoint OmegaOne) = #OmegaOne + 1 := by
      change #(Option OmegaOne) = _
      rw [Cardinal.mk_option, add_comm]
    rw [this]
    exact Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le mk_omegaOne_le_continuum
      (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_continuum.le)
  have hplank : #RegularNotCompletelyRegular.SquareCorkscrew.Plank ≤ 𝔠 := by
    calc #RegularNotCompletelyRegular.SquareCorkscrew.Plank
        ≤ #(OnePoint OmegaOne × OnePoint OmegaOne) := Cardinal.mk_subtype_le _
      _ = #(OnePoint OmegaOne) * #(OnePoint OmegaOne) := by
        simpa only [Cardinal.lift_id] using Cardinal.mk_prod (OnePoint OmegaOne) (OnePoint OmegaOne)
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' h1 h1
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  let e : SeqCompactTychonoffCorkscrew ≃
      (ℤ × RegularNotCompletelyRegular.SquareCorkscrew.Plank) ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .point n y => Sum.inl (n, y)
        | .pos => Sum.inr true
        | .neg => Sum.inr false
      invFun := fun x ↦ match x with
        | Sum.inl (n, y) => .point n y
        | Sum.inr true => .pos
        | Sum.inr false => .neg
      left_inv := fun x ↦ by cases x <;> rfl
      right_inv := fun x ↦ by
        rcases x with ⟨n, y⟩ | b
        · rfl
        · cases b <;> rfl }
  have hle : #SeqCompactTychonoffCorkscrew ≤ 𝔠 := by
    rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_int, Cardinal.mk_bool]
    have hmul : ℵ₀ * #RegularNotCompletelyRegular.SquareCorkscrew.Plank ≤ 𝔠 :=
      Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le hplank
    have h2 : (2 : Cardinal) ≤ 𝔠 :=
      (Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_lt_continuum.le
    simpa [Cardinal.lift_id] using
      Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hmul h2
  exact hle.trans (Cardinal.cantor 𝔠).le

/-- `SeqCompactTychonoffCorkscrew` fails the countable chain condition. -/
theorem seqCompactTychonoffCorkscrew_not_ccc :
    ¬ (∀ S : Set (Set SeqCompactTychonoffCorkscrew),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  let f : OmegaOne → SeqCompactTychonoffCorkscrew := fun α ↦
    RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0
      (RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt (Order.succ α) (Order.succ ⊥))
  refine not_ccc_of_uncountable_open_singletons f ?_ ?_
  · intro α β h
    have hpt1 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt
        (Order.succ α) (Order.succ ⊥) ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.H := OnePoint.coe_ne_infty _
    have hpt2 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt
        (Order.succ α) (Order.succ ⊥) ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.K := OnePoint.coe_ne_infty _
    have hpt3 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt
        (Order.succ β) (Order.succ ⊥) ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.H := OnePoint.coe_ne_infty _
    have hpt4 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt
        (Order.succ β) (Order.succ ⊥) ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.K := OnePoint.coe_ne_infty _
    have h' : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt (Order.succ α) (Order.succ ⊥) =
        RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt (Order.succ β) (Order.succ ⊥) := by
      simp only [f, TopologyByExample.DoubleJones.Data.chart,
        TopologyByExample.DoubleJones.Data.slot, hpt1, hpt2, hpt3, hpt4, ↓reduceIte,
        TopologyByExample.DoubleJones.Space.point.injEq] at h
      exact h.2
    have h1 : ((Order.succ α : OmegaOne) : OnePoint OmegaOne) =
        ((Order.succ β : OmegaOne) : OnePoint OmegaOne) :=
      congrArg (fun p : RegularNotCompletelyRegular.SquareCorkscrew.Plank ↦ p.val.1) h'
    exact Order.succ_injective (OnePoint.coe_injective h1)
  · intro α
    rw [RegularNotCompletelyRegular.SquareCorkscrew.gluing.isOpen_iff]
    refine ⟨fun n ↦ ?_,
      fun h ↦ by simp only [mem_singleton_iff, f, TopologyByExample.DoubleJones.Data.chart,
        reduceCtorEq] at h,
      fun h ↦ by simp only [mem_singleton_iff, f, TopologyByExample.DoubleJones.Data.chart,
        reduceCtorEq] at h⟩
    have hsing : ({Order.succ α} : Set OmegaOne) = Set.Ioo α (Order.succ (Order.succ α)) := by
      ext γ
      simp only [mem_singleton_iff, mem_Ioo, Order.lt_succ_iff]
      exact ⟨fun h ↦ by subst h; exact ⟨Order.lt_succ α, le_rfl⟩,
        fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
    have hsing0 : ({Order.succ (⊥ : OmegaOne)} : Set OmegaOne) =
        Set.Ioo ⊥ (Order.succ (Order.succ ⊥)) := by
      ext γ
      simp only [mem_singleton_iff, mem_Ioo, Order.lt_succ_iff]
      exact ⟨fun h ↦ by subst h; exact ⟨Order.lt_succ ⊥, le_rfl⟩,
        fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
    let ptα : RegularNotCompletelyRegular.SquareCorkscrew.Plank :=
      RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt (Order.succ α) (Order.succ ⊥)
    have hpt_open : IsOpen ({ptα} : Set RegularNotCompletelyRegular.SquareCorkscrew.Plank) := by
      let S1 : Set (OnePoint OmegaOne) :=
        ((↑) : OmegaOne → OnePoint OmegaOne) '' ({Order.succ α} : Set OmegaOne)
      let S2 : Set (OnePoint OmegaOne) :=
        ((↑) : OmegaOne → OnePoint OmegaOne) '' ({Order.succ (⊥ : OmegaOne)} : Set OmegaOne)
      have heq : ({ptα} : Set RegularNotCompletelyRegular.SquareCorkscrew.Plank) =
          Subtype.val ⁻¹' (S1 ×ˢ S2) := by
        ext p
        simp only [mem_singleton_iff, mem_preimage, mem_prod, S1, S2, mem_image,
          ptα, RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt, Subtype.ext_iff, Prod.ext_iff]
        constructor
        · rintro ⟨h1, h2⟩
          exact ⟨⟨Order.succ α, rfl, h1.symm⟩, ⟨Order.succ ⊥, rfl, h2.symm⟩⟩
        · rintro ⟨⟨_, rfl, h1⟩, ⟨_, rfl, h2⟩⟩
          exact ⟨h1.symm, h2.symm⟩
      rw [heq]
      refine (IsOpen.prod ?_ ?_).preimage continuous_subtypeVal
      · change IsOpen (((↑) : OmegaOne → OnePoint OmegaOne) '' ({Order.succ α} : Set OmegaOne))
        rw [hsing]; exact OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioo
      · change IsOpen (((↑) : OmegaOne → OnePoint OmegaOne) ''
          ({Order.succ (⊥ : OmegaOne)} : Set OmegaOne))
        rw [hsing0]; exact OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioo
    have hpt1 : ptα ∉ RegularNotCompletelyRegular.SquareCorkscrew.gluing.H :=
      OnePoint.coe_ne_infty _
    have hpt2 : ptα ∉ RegularNotCompletelyRegular.SquareCorkscrew.gluing.K :=
      OnePoint.coe_ne_infty _
    by_cases hn : n = 0
    · subst hn
      have hpre : RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0 ⁻¹' {f α} = {ptα} := by
        ext p
        simp only [mem_preimage, mem_singleton_iff, f, TopologyByExample.DoubleJones.Data.chart,
          TopologyByExample.DoubleJones.Data.slot, TopologyByExample.DoubleJones.Space.point.injEq]
        constructor
        · rintro ⟨_, hp⟩; exact hp
        · rintro rfl; exact ⟨rfl, rfl⟩
      rw [hpre]; exact hpt_open
    · have hpre : RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart n ⁻¹' {f α} = ∅ := by
        ext p
        simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false, f,
          TopologyByExample.DoubleJones.Data.chart, TopologyByExample.DoubleJones.Data.slot,
          TopologyByExample.DoubleJones.Space.point.injEq]
        rintro ⟨hn', hp⟩
        have hpeq : p = ptα := hp
        subst hpeq
        classical
        change (if ptα ∈ RegularNotCompletelyRegular.SquareCorkscrew.gluing.H then _ else
          if ptα ∈ RegularNotCompletelyRegular.SquareCorkscrew.gluing.K then _ else n) =
          (if ptα ∈ RegularNotCompletelyRegular.SquareCorkscrew.gluing.H then _ else
          if ptα ∈ RegularNotCompletelyRegular.SquareCorkscrew.gluing.K then _ else 0) at hn'
        simp only [hpt1, hpt2, ↓reduceIte] at hn'
        exact hn hn'
      rw [hpre]; exact isOpen_empty

/-- `SeqCompactTychonoffCorkscrew` does not have countable tightness. -/
theorem seqCompactTychonoffCorkscrew_not_countablyTight :
    ¬ CountablyTightSpace SeqCompactTychonoffCorkscrew := by
  intro hct
  let p : SeqCompactTychonoffCorkscrew :=
    RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0
      (RegularNotCompletelyRegular.SquareCorkscrew.Plank.top ⊥)
  let A : Set SeqCompactTychonoffCorkscrew := range fun δ : OmegaOne ↦
    RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0
      (RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt ⊥ δ)
  have hp_cl : p ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpU
    have hcol_cont : Continuous (RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0 ∘
        RegularNotCompletelyRegular.SquareCorkscrew.Plank.col ⊥) :=
      (RegularNotCompletelyRegular.SquareCorkscrew.gluing.continuous_chart 0).comp
        (RegularNotCompletelyRegular.SquareCorkscrew.Plank.continuous_col ⊥)
    have hmem : (RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0 ∘
        RegularNotCompletelyRegular.SquareCorkscrew.Plank.col ⊥) ⁻¹' U ∈
        𝓝 (∞ : OnePoint OmegaOne) :=
      hcol_cont.continuousAt (x := ∞) (hUo.mem_nhds hpU)
    obtain ⟨β, hβ⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty hmem
    exact ⟨RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0
      (RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt ⊥ (Order.succ β)),
      hβ (Order.succ β) (Order.lt_succ β), Order.succ β, rfl⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := hct.out A p hp_cl
  let coords : Set OmegaOne := {δ | RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart 0
    (RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt ⊥ δ) ∈ C}
  have hcoords_cnt : coords.Countable := by
    refine hCc.preimage fun δ₁ δ₂ h ↦ ?_
    have hpt1 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt ⊥ δ₁ ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.H := OnePoint.coe_ne_infty _
    have hpt2 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt ⊥ δ₁ ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.K := OnePoint.coe_ne_infty _
    have hpt3 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt ⊥ δ₂ ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.H := OnePoint.coe_ne_infty _
    have hpt4 : RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt ⊥ δ₂ ∉
        RegularNotCompletelyRegular.SquareCorkscrew.gluing.K := OnePoint.coe_ne_infty _
    simp only [TopologyByExample.DoubleJones.Data.chart, TopologyByExample.DoubleJones.Data.slot,
      hpt1, hpt2, hpt3, hpt4, ↓reduceIte,
      TopologyByExample.DoubleJones.Space.point.injEq] at h
    exact OnePoint.coe_injective
      (congrArg (fun q : RegularNotCompletelyRegular.SquareCorkscrew.Plank ↦ q.val.2) h.2)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hcoords_cnt
  -- The open neighbourhood of `p` restricting the second coordinate to `∉ (↑) '' Iic β` misses `C`.
  let W : Set RegularNotCompletelyRegular.SquareCorkscrew.Plank :=
    {q | q.val.2 ∉ ((↑) '' Set.Iic β : Set (OnePoint OmegaOne))}
  have hW_open : IsOpen W := by
    have hIic_eq : Set.Iic β = Set.Icc (⊥ : OmegaOne) β := by ext γ; simp only [mem_Iic, Icc_bot]
    have hcomp : IsCompact ((↑) '' Set.Iic β : Set (OnePoint OmegaOne)) := by
      rw [hIic_eq]
      exact (isCompact_Icc (a := (⊥ : OmegaOne)) (b := β)).image OnePoint.continuous_coe
    exact hcomp.isClosed.isOpen_compl.preimage (continuous_snd.comp continuous_subtypeVal)
  let U : Set SeqCompactTychonoffCorkscrew :=
    {x | match x with
      | .point _ q => q ∈ W
      | .pos => False
      | .neg => False}
  have hU_open : IsOpen U := by
    rw [RegularNotCompletelyRegular.SquareCorkscrew.gluing.isOpen_iff]
    refine ⟨fun n ↦ ?_, fun h ↦ False.elim h, fun h ↦ False.elim h⟩
    have hpre : RegularNotCompletelyRegular.SquareCorkscrew.gluing.chart n ⁻¹' U = W := by
      ext q; rfl
    rw [hpre]; exact hW_open
  have hpU : p ∈ U := by
    change (∞ : OnePoint OmegaOne) ∉ ((↑) '' Set.Iic β : Set (OnePoint OmegaOne))
    rintro ⟨γ, _, h⟩
    exact OnePoint.coe_ne_infty γ h
  obtain ⟨q, hqU, hqC⟩ := mem_closure_iff.1 hpC U hU_open hpU
  obtain ⟨δ, rfl⟩ := hCA hqC
  exact hqU ⟨δ, hβ hqC, rfl⟩

/-! ### 6. `lex-omega1-times-int-top` (`LexOmegaOneIntTop`) -/

/-- `LexOmegaOneIntTop` has cardinality at most `2^𝔠`. -/
theorem lexOmegaOneIntTop_cardLeTwoPowC : #LexOmegaOneIntTop ≤ 2 ^ 𝔠 := by
  have h1 : #LexOmegaOneIntTop = #OmegaOne * ℵ₀ + 1 := by
    change #(Option (Lex (OmegaOne × ℤ))) = _
    rw [Cardinal.mk_option]
    congr 1
    simpa only [Cardinal.lift_id] using
      (by rw [Cardinal.mk_congr (ofLex : Lex (OmegaOne × ℤ) ≃ OmegaOne × ℤ),
        Cardinal.mk_prod, Cardinal.mk_int, Cardinal.lift_id, Cardinal.lift_id] :
        #(Lex (OmegaOne × ℤ)) = #OmegaOne * ℵ₀)
  rw [h1]
  have hmul : #OmegaOne * ℵ₀ ≤ 𝔠 :=
    Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le mk_omegaOne_le_continuum
      Cardinal.aleph0_lt_continuum.le
  have hle : #OmegaOne * ℵ₀ + 1 ≤ 𝔠 :=
    Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hmul
      (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_continuum.le)
  exact hle.trans (Cardinal.cantor 𝔠).le

/-- `LexOmegaOneIntTop` is anticompact: every compact subset is finite. -/
theorem lexOmegaOneIntTop_anticompact : AnticompactSpace LexOmegaOneIntTop where
  finite_of_isCompact K hK := by
    by_contra hinf
    have hinf_sub : (K \ {⊤}).Infinite := Set.Infinite.sdiff hinf (finite_singleton ⊤)
    let e := hinf_sub.natEmbedding
    let coords : ℕ → OmegaOne := fun n ↦
      (ofLex (TbeOp4855.exists_emb_of_ne_top (e n).property.2).choose).1
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range coords)
    let γ : OmegaOne := Order.succ β
    let tailU : Set LexOmegaOneIntTop := Set.Ioi (TbeOp4855.emb (toLex (γ, (0 : ℤ))))
    have htail_open : IsOpen tailU := isOpen_Ioi
    have htop_tail : (⊤ : LexOmegaOneIntTop) ∈ tailU := TbeOp4855.emb_lt_top _
    have he_not_tail : ∀ n, (e n).val ∉ tailU := by
      intro n hmem
      have hspec := (TbeOp4855.exists_emb_of_ne_top (e n).property.2).choose_spec
      rw [← hspec] at hmem
      have hlt : toLex (γ, (0 : ℤ)) < (TbeOp4855.exists_emb_of_ne_top (e n).property.2).choose :=
        TbeOp4855.emb_lt_emb.1 hmem
      have hle : γ ≤ coords n := (Prod.Lex.le_iff.1 hlt.le).elim le_of_lt (fun h ↦ h.1.le)
      have hcn : coords n ≤ β := hβ ⟨n, rfl⟩
      exact not_lt_of_ge (hle.trans hcn) (Order.lt_succ β)
    let U : Option (K \ tailU : Set LexOmegaOneIntTop) → Set LexOmegaOneIntTop
      | none => tailU
      | some x => {x.val}
    have hUopen : ∀ i, IsOpen (U i) := by
      rintro (rfl | ⟨x, _, hxnt⟩)
      · exact htail_open
      · exact TbeOp4855.isOpen_singleton_of_ne_top fun h ↦ hxnt (by
          change x = ⊤ at h; exact h ▸ htop_tail)
    have hUcov : K ⊆ ⋃ i, U i := by
      intro x hxK
      by_cases hxt : x ∈ tailU
      · exact mem_iUnion.2 ⟨none, hxt⟩
      · exact mem_iUnion.2 ⟨some ⟨x, hxK, hxt⟩, rfl⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUopen hUcov
    have hmem_t : ∀ n, Option.some (⟨(e n).val, (e n).property.1, he_not_tail n⟩ :
        (K \ tailU : Set LexOmegaOneIntTop)) ∈ t := by
      intro n
      obtain ⟨i, hit, hni⟩ := mem_iUnion₂.1 (ht (e n).property.1)
      cases i with
      | none => exact (he_not_tail n hni).elim
      | some y =>
        have hy : (e n).val = y.val := mem_singleton_iff.1 hni
        convert hit
        exact Subtype.ext hy
    have hfin : (range fun n ↦ (e n).val).Finite := by
      refine (t.finite_toSet.image (Option.elim' (⊤ : LexOmegaOneIntTop) Subtype.val)).subset ?_
      rintro _ ⟨n, rfl⟩
      exact ⟨some ⟨(e n).val, (e n).property.1, he_not_tail n⟩, hmem_t n, rfl⟩
    exact (Set.infinite_range_of_injective (Subtype.val_injective.comp e.injective)) hfin

/-- `LexOmegaOneIntTop` is Lindelöf: any open neighbourhood of `⊤` has countable complement. -/
theorem lexOmegaOneIntTop_lindelof : LindelofSpace LexOmegaOneIntTop := by
  refine isLindelof_univ_iff.1 (isLindelof_iff_countable_subcover.2 fun {ι} U hU hcov ↦ ?_)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ (⊤ : LexOmegaOneIntTop)))
  obtain ⟨a, ha, hIoi⟩ := nhds_top_basis.mem_iff.1 ((hU i₀).mem_nhds hi₀)
  obtain ⟨x₀, rfl⟩ := TbeOp4855.exists_emb_of_ne_top (ne_of_lt ha)
  let α₀ : OmegaOne := (ofLex x₀).1
  have hcompl_sub : (U i₀)ᶜ ⊆ range (fun p : Set.Iic α₀ × ℤ ↦
      TbeOp4855.emb (toLex (p.1.val, p.2))) := by
    intro y hy
    have hyne : y ≠ ⊤ := fun h ↦ hy (h ▸ hi₀)
    obtain ⟨x, rfl⟩ := TbeOp4855.exists_emb_of_ne_top hyne
    have hle : x ≤ x₀ := by
      by_contra hgt
      exact hy (hIoi (TbeOp4855.emb_lt_emb.2 (lt_of_not_ge hgt)))
    have hα : (ofLex x).1 ≤ α₀ := (Prod.Lex.le_iff.1 hle).elim le_of_lt (fun h ↦ h.1.le)
    exact ⟨(⟨(ofLex x).1, hα⟩, (ofLex x).2), rfl⟩
  have : Countable (Set.Iic α₀) := (OmegaOne.countable_Iic α₀).to_subtype
  have hcompl_cnt : (U i₀)ᶜ.Countable := (countable_range _).mono hcompl_sub
  let pick : ((U i₀)ᶜ : Set LexOmegaOneIntTop) → ι :=
    fun y ↦ (mem_iUnion.1 (hcov (mem_univ y.val))).choose
  have hpick : ∀ y : ((U i₀)ᶜ : Set LexOmegaOneIntTop), y.val ∈ U (pick y) :=
    fun y ↦ (mem_iUnion.1 (hcov (mem_univ y.val))).choose_spec
  have : Countable ((U i₀)ᶜ : Set LexOmegaOneIntTop) := hcompl_cnt.to_subtype
  refine ⟨insert i₀ (range pick), (countable_range pick).insert i₀, fun y _ ↦ ?_⟩
  by_cases hy : y ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, mem_insert _ _, hy⟩
  · exact mem_iUnion₂.2 ⟨pick ⟨y, hy⟩, mem_insert_of_mem _ ⟨⟨y, hy⟩, rfl⟩, hpick ⟨y, hy⟩⟩

/-- `LexOmegaOneIntTop` is not perfectly normal: `{⊤}` is closed but not `Gδ`. -/
theorem lexOmegaOneIntTop_not_perfectlyNormal : ¬ PerfectlyNormalSpace LexOmegaOneIntTop := by
  intro hpn
  have hgd : IsGδ ({(⊤ : LexOmegaOneIntTop)} : Set LexOmegaOneIntTop) :=
    (isClosed_singleton : IsClosed ({(⊤ : LexOmegaOneIntTop)} : Set LexOmegaOneIntTop)).isGδ
  rw [isGδ_iff_eq_iInter_nat] at hgd
  obtain ⟨U, hUo, hUeq⟩ := hgd
  have htop : ∀ n, (⊤ : LexOmegaOneIntTop) ∈ U n := fun n ↦ by
    have : (⊤ : LexOmegaOneIntTop) ∈ ⋂ k, U k := hUeq ▸ rfl
    exact mem_iInter.1 this n
  have hex : ∀ n, ∃ α : OmegaOne, Set.Ioi (TbeOp4855.emb (toLex (α, (0 : ℤ)))) ⊆ U n := by
    intro n
    obtain ⟨a, ha, hsub⟩ := nhds_top_basis.mem_iff.1 ((hUo n).mem_nhds (htop n))
    obtain ⟨x, rfl⟩ := TbeOp4855.exists_emb_of_ne_top (ne_of_lt ha)
    refine ⟨Order.succ (ofLex x).1, fun y hy ↦ hsub ?_⟩
    exact lt_trans (TbeOp4855.emb_lt_emb.2 (Prod.Lex.lt_iff.2 (Or.inl (Order.lt_succ _)))) hy
  let α : ℕ → OmegaOne := fun n ↦ (hex n).choose
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  let pt : LexOmegaOneIntTop := TbeOp4855.emb (toLex (Order.succ β, (0 : ℤ)))
  have hpt_mem : pt ∈ ⋂ n, U n := mem_iInter.2 fun n ↦
    (hex n).choose_spec (TbeOp4855.emb_lt_emb.2 (Prod.Lex.lt_iff.2
      (Or.inl (lt_of_le_of_lt (hβ ⟨n, rfl⟩) (Order.lt_succ β)))))
  rw [← hUeq, mem_singleton_iff] at hpt_mem
  exact (ne_of_lt (TbeOp4855.emb_lt_top _)) hpt_mem

/-- `LexOmegaOneIntTop` is not extremally disconnected: the open set `{(α, 0)}` has non-open
closure `{(α, 0)} ∪ {⊤}`. -/
theorem lexOmegaOneIntTop_not_extremallyDisconnected :
    ¬ ExtremallyDisconnected LexOmegaOneIntTop := by
  intro hed
  let U : Set LexOmegaOneIntTop := range fun α : OmegaOne ↦ TbeOp4855.emb (toLex (α, (0 : ℤ)))
  have hUo : IsOpen U := by
    rw [← biUnion_of_singleton U]
    refine isOpen_biUnion fun y hy ↦ ?_
    obtain ⟨α, rfl⟩ := hy
    exact TbeOp4855.isOpen_singleton_of_ne_top (ne_of_lt (TbeOp4855.emb_lt_top _))
  have htop_cl : (⊤ : LexOmegaOneIntTop) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hVo htopV
    obtain ⟨a, ha, hsub⟩ := nhds_top_basis.mem_iff.1 (hVo.mem_nhds htopV)
    obtain ⟨x, rfl⟩ := TbeOp4855.exists_emb_of_ne_top (ne_of_lt ha)
    let γ := Order.succ (ofLex x).1
    refine ⟨TbeOp4855.emb (toLex (γ, (0 : ℤ))), hsub ?_, γ, rfl⟩
    exact TbeOp4855.emb_lt_emb.2 (Prod.Lex.lt_iff.2 (Or.inl (Order.lt_succ _)))
  have hcl_open : IsOpen (closure U) := hed.open_closure U hUo
  obtain ⟨a, ha, hsub⟩ := nhds_top_basis.mem_iff.1 (hcl_open.mem_nhds htop_cl)
  obtain ⟨x, rfl⟩ := TbeOp4855.exists_emb_of_ne_top (ne_of_lt ha)
  let γ := Order.succ (ofLex x).1
  let bad : LexOmegaOneIntTop := TbeOp4855.emb (toLex (γ, (1 : ℤ)))
  have hbad_cl : bad ∈ closure U :=
    hsub (TbeOp4855.emb_lt_emb.2 (Prod.Lex.lt_iff.2 (Or.inl (Order.lt_succ _))))
  have hbad_open : IsOpen ({bad} : Set LexOmegaOneIntTop) :=
    TbeOp4855.isOpen_singleton_of_ne_top (ne_of_lt (TbeOp4855.emb_lt_top _))
  obtain ⟨y, hy1, α, hy2⟩ := mem_closure_iff.1 hbad_cl {bad} hbad_open rfl
  rw [mem_singleton_iff] at hy1
  rw [hy1] at hy2
  have h01 : (0 : ℤ) = 1 := congrArg (fun p : Lex (OmegaOne × ℤ) ↦ (ofLex p).2)
    (WithTop.coe_injective hy2)
  exact zero_ne_one h01

/-! ### 7. `sigma-product-cantor-cube-powerset-reals` (`SigmaProductCantorCubePowersetReals`) -/

/-- `SigmaProductCantorCubePowersetReals` has cardinality at most `2^𝔠`. -/
theorem sigmaProductCantorCube_cardLeTwoPowC :
    #SigmaProductCantorCubePowersetReals ≤ 2 ^ 𝔠 := by
  let f : SigmaProductCantorCubePowersetReals → Finset (Set ℝ) :=
    SigmaProductCantorCube.supp
  have hf : Function.Injective f := by
    intro x y hxy
    apply Subtype.ext
    funext s
    have hmem : x.val s = true ↔ y.val s = true :=
      iff_of_eq (by simpa only [f, SigmaProductCantorCube.mem_supp] using congrArg (s ∈ ·) hxy)
    cases hx : x.val s <;> cases hy : y.val s
    · rfl
    · exact absurd (hmem.2 hy) (by simp only [hx, Bool.false_eq_true, not_false_eq_true])
    · exact absurd (hmem.1 hx) (by simp only [hy, Bool.false_eq_true, not_false_eq_true])
    · rfl
  calc #SigmaProductCantorCubePowersetReals ≤ #(Finset (Set ℝ)) := Cardinal.mk_le_of_injective hf
    _ = #(Set ℝ) := Cardinal.mk_finset_of_infinite _
    _ = 2 ^ #ℝ := Cardinal.mk_set
    _ = 2 ^ 𝔠 := by rw [Cardinal.mk_real]

/-- `SigmaProductCantorCubePowersetReals` is `σ`-compact: it is the union of the compact sets of
points with support of size at most `n`. -/
theorem sigmaProductCantorCube_sigmaCompact :
    SigmaCompactSpace SigmaProductCantorCubePowersetReals := by
  let K : ℕ → Set SigmaProductCantorCubePowersetReals :=
    fun n ↦ {x | x.property.toFinset.card ≤ n}
  refine ⟨K, fun n ↦ ?_, ?_⟩
  · have hcl : IsClosed (Subtype.val '' K n : Set (Set ℝ → Bool)) := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro y hy
      have hgt : ∃ s : Finset (Set ℝ), s.card = n + 1 ∧ ∀ a ∈ s, y a = true := by
        by_contra h
        push Not at h
        have hfin : {a | y a = true}.Finite := by
          by_contra hinf
          obtain ⟨s, hs_sub, hs_card⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
          obtain ⟨a, ha, hya⟩ := h s hs_card
          exact hya (hs_sub ha)
        have hle : hfin.toFinset.card ≤ n := by
          by_contra hgt'
          have hge : n + 1 ≤ hfin.toFinset.card := Nat.lt_of_not_ge hgt'
          obtain ⟨s, hs_sub, hs_card⟩ := Finset.exists_subset_card_eq hge
          obtain ⟨a, ha, hya⟩ := h s hs_card
          exact hya (hfin.mem_toFinset.1 (hs_sub ha))
        exact hy ⟨⟨y, hfin⟩, hle, rfl⟩
      obtain ⟨s, hs_card, hs_true⟩ := hgt
      refine ⟨{z : Set ℝ → Bool | ∀ a ∈ s, z a = true}, ?_, ?_, hs_true⟩
      · intro z hz ⟨x, hxK, hxz⟩
        have hsub : s ⊆ x.property.toFinset := fun a ha ↦
          x.property.mem_toFinset.2 (hxz ▸ hz a ha)
        have hle : n + 1 ≤ n := hs_card ▸ (Finset.card_le_card hsub).trans hxK
        omega
      · have heq : {z : Set ℝ → Bool | ∀ a ∈ s, z a = true} =
            ⋂ a ∈ s, (fun z : Set ℝ → Bool ↦ z a) ⁻¹' {true} := by
          ext z; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
        rw [heq]
        exact isOpen_biInter_finset fun a _ ↦ (isOpen_discrete _).preimage (continuous_apply a)
    exact (IsInducing.subtypeVal.isCompact_iff).2 hcl.isCompact
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true, K, mem_ofPred_eq]
    exact ⟨x.property.toFinset.card, le_rfl⟩

/-- `SigmaProductCantorCubePowersetReals` is meagre in itself (not of second category). -/
theorem sigmaProductCantorCube_not_secondCategory :
    ¬ ¬ IsMeagre (Set.univ : Set SigmaProductCantorCubePowersetReals) := by
  rw [not_not]
  let K : ℕ → Set SigmaProductCantorCubePowersetReals :=
    fun n ↦ {x | x.property.toFinset.card ≤ n}
  have huniv : (Set.univ : Set SigmaProductCantorCubePowersetReals) = ⋃ n, K n := by
    ext x; simp only [mem_univ, mem_iUnion, true_iff, K, mem_ofPred_eq]
    exact ⟨x.property.toFinset.card, le_rfl⟩
  rw [huniv]
  refine isMeagre_iUnion_nat fun n ↦ ?_
  have hcl : IsClosed (K n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    have hge : n + 1 ≤ x.property.toFinset.card := Nat.lt_of_not_ge hx
    obtain ⟨s, hs_sub, hs_card⟩ := Finset.exists_subset_card_eq hge
    refine ⟨{z : SigmaProductCantorCubePowersetReals | ∀ a ∈ s, z.val a = true}, ?_, ?_,
      fun a ha ↦ x.property.mem_toFinset.1 (hs_sub ha)⟩
    · intro z hz hzk
      have hsub : s ⊆ z.property.toFinset := fun a ha ↦ z.property.mem_toFinset.2 (hz a ha)
      have hle : n + 1 ≤ n := hs_card ▸ (Finset.card_le_card hsub).trans hzk
      omega
    · have heq : {z : SigmaProductCantorCubePowersetReals | ∀ a ∈ s, z.val a = true} =
          ⋂ a ∈ s, (fun z : SigmaProductCantorCubePowersetReals ↦ z.val a) ⁻¹' {true} := by
        ext z; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
      rw [heq]
      exact isOpen_biInter_finset fun a _ ↦
        (isOpen_discrete ({true} : Set Bool)).preimage
          ((continuous_apply a).comp continuous_subtypeVal)
  refine IsNowhereDense.isMeagre ?_
  rw [IsNowhereDense, hcl.closure_eq]
  by_contra hne
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.1 hne
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_interior (s := K n))
  have hxW : x.val ∈ W := by
    have : x ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hx
    exact this
  obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.1 hWo x.val hxW
  have hinf : ((I : Set (Set ℝ))ᶜ).Infinite := by
    rw [compl_eq_univ_sdiff]
    exact Set.infinite_univ.sdiff I.finite_toSet
  obtain ⟨J, hJsub, hJcard⟩ := hinf.exists_subset_card_eq (n + 1)
  classical
  let y : Set ℝ → Bool := fun a ↦ if a ∈ J then true else if a ∈ I then x.val a else false
  have hy_fin : {a | y a = true}.Finite := by
    refine (J.finite_toSet.union I.finite_toSet).subset fun a ha ↦ ?_
    simp only [mem_ofPred_eq, y] at ha
    by_cases haJ : a ∈ J
    · exact Or.inl haJ
    · by_cases haI : a ∈ I
      · exact Or.inr haI
      · simp only [haJ, ↓reduceIte, haI, Bool.false_eq_true] at ha
  let z : SigmaProductCantorCubePowersetReals := ⟨y, hy_fin⟩
  have hzW : z.val ∈ W := huW fun a haI ↦ by
    have haJ : a ∉ J := fun haJ ↦ (hJsub haJ) haI
    have haI' : a ∈ I := haI
    simpa only [Bool.ite_false_right, Bool.ite_true_left, haJ, decide_false, haI', decide_true,
        Bool.true_and, Bool.false_or, y, z] using (hu a haI).2
  have hzK : z ∈ K n := interior_subset (by rw [← hWeq]; exact hzW)
  have hJ_supp : J ⊆ z.property.toFinset := fun a haJ ↦
    z.property.mem_toFinset.2 (by simp [z, y, haJ])
  have hle : n + 1 ≤ n := hJcard ▸ (Finset.card_le_card hJ_supp).trans hzK
  omega

/-- `SigmaProductCantorCubePowersetReals` is not weakly locally compact. -/
theorem sigmaProductCantorCube_not_wlc :
    ¬ WeaklyLocallyCompactSpace SigmaProductCantorCubePowersetReals := by
  intro hwlc
  let z0 : SigmaProductCantorCubePowersetReals := ⟨fun _ ↦ false, by
    change ({a : Set ℝ | false = true}).Finite; simp⟩
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds z0
  obtain ⟨V, hVK, hVo, hz0V⟩ := mem_nhds_iff.1 hKmem
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hVo
  obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.1 hWo z0.val hz0V
  have hinf : ((I : Set (Set ℝ))ᶜ).Infinite := by
    rw [compl_eq_univ_sdiff]
    exact Set.infinite_univ.sdiff I.finite_toSet
  let e := hinf.natEmbedding
  have hKcl : IsClosed (Subtype.val '' K : Set (Set ℝ → Bool)) :=
    (hKc.image continuous_subtypeVal).isClosed
  classical
  let w : Set ℝ → Bool := fun a ↦ decide (a ∈ range fun n ↦ (e n).val)
  have hw_cl : w ∈ closure (Subtype.val '' K : Set (Set ℝ → Bool)) := by
    rw [mem_closure_iff]
    intro O hOo hwO
    obtain ⟨F, v, hv, hvO⟩ := isOpen_pi_iff.1 hOo w hwO
    let y : Set ℝ → Bool := fun a ↦ if a ∈ F then w a else false
    have hy_fin : {a | y a = true}.Finite :=
      F.finite_toSet.subset fun a ha ↦ by
        simp only [mem_ofPred_eq, y] at ha
        by_contra haF
        have haF' : a ∉ F := haF
        simp only [haF', ↓reduceIte, Bool.false_eq_true] at ha
    let z : SigmaProductCantorCubePowersetReals := ⟨y, hy_fin⟩
    have hzW : z.val ∈ W := huW fun a haI ↦ by
      have ha_not : a ∉ range fun n ↦ (e n).val := by
        rintro ⟨n, hn⟩
        have hmemI : (e n).val ∈ (I : Set (Set ℝ)) := by simpa only [hn, SetLike.mem_coe] using haI
        exact (e n).property hmemI
      have hya : y a = false := by
        dsimp only [y]
        split_ifs with haF
        · exact decide_eq_false ha_not
        · rfl
      have hz0a : z0.val a = false := rfl
      rw [← hz0a] at hya
      simpa only [hya, z] using (hu a haI).2
    have hzO : z.val ∈ O := hvO fun a haF ↦ by
      have haF' : a ∈ F := haF
      have hya : y a = w a := by simp only [Bool.ite_false_right, haF', decide_true, Bool.true_and,
          y]
      simpa only [hya, z] using (hv a haF).2
    exact ⟨z.val, hzO, z, hVK hzW, rfl⟩
  rw [hKcl.closure_eq] at hw_cl
  obtain ⟨x, _, hxw⟩ := hw_cl
  have hinf_supp : {a | w a = true}.Infinite := by
    have : {a | w a = true} = range fun n ↦ (e n).val := by ext a; simp only [mem_range,
        decide_eq_true_eq, mem_ofPred_eq, w]
    rw [this]
    exact Set.infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hfin_w : {a | w a = true}.Finite := hxw ▸ x.property
  exact hinf_supp hfin_w

private theorem sigmaProductCantorCube_eq_zero_of_mem_closure_single_diff
    {ι : Type*} {g : ι → Set ℝ} {x : SigmaProductCantorCubePowersetReals}
    (hxcl : x ∈ closure (range fun i ↦ SigmaProductCantorCube.single (g i)))
    (hxnot : x ∉ range fun i ↦ SigmaProductCantorCube.single (g i)) :
    ∀ s, x.val s = false := by
  classical
  intro s
  by_contra hs
  have hst : x.val s = true := Bool.eq_true_of_not_eq_false hs
  let Us : Set SigmaProductCantorCubePowersetReals :=
    (fun z : SigmaProductCantorCubePowersetReals ↦ z.val s) ⁻¹' {true}
  have hUso : IsOpen Us :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply s).comp continuous_subtypeVal)
  obtain ⟨_, hyUs, i, rfl⟩ := mem_closure_iff.1 hxcl Us hUso hst
  have hs_eq : s = g i := by simpa [Us, SigmaProductCantorCube.single_apply] using hyUs
  have hx_eq : x = SigmaProductCantorCube.single (g i) := by
    apply Subtype.ext; funext t
    by_cases ht : t = g i
    · simp only [ht, ← hs_eq, hst, SigmaProductCantorCube.single_apply, decide_true]
    · simp only [SigmaProductCantorCube.single_apply, decide_eq_false ht]
      by_contra htf
      have htt : x.val t = true := Bool.eq_true_of_not_eq_false htf
      let Ust : Set SigmaProductCantorCubePowersetReals :=
        ((fun z : SigmaProductCantorCubePowersetReals ↦ z.val s) ⁻¹' {true}) ∩
          ((fun z : SigmaProductCantorCubePowersetReals ↦ z.val t) ⁻¹' {true})
      have hUsto : IsOpen Ust :=
        ((isOpen_discrete ({true} : Set Bool)).preimage
          ((continuous_apply s).comp continuous_subtypeVal)).inter
          ((isOpen_discrete ({true} : Set Bool)).preimage
            ((continuous_apply t).comp continuous_subtypeVal))
      obtain ⟨_, ⟨h1, h2⟩, j, rfl⟩ := mem_closure_iff.1 hxcl Ust hUsto ⟨hst, htt⟩
      have hsj : s = g j := by simpa only [mem_preimage, SigmaProductCantorCube.single_apply,
          mem_singleton_iff, decide_eq_true_eq] using h1
      have htj : t = g j := by simpa only [mem_preimage, SigmaProductCantorCube.single_apply,
          mem_singleton_iff, decide_eq_true_eq] using h2
      exact ht (htj.trans (hsj.symm.trans hs_eq))
  exact hxnot ⟨i, hx_eq.symm⟩

/-- `SigmaProductCantorCubePowersetReals` is not completely normal: the subspace of points of
support at most two inside a disjoint `ω₁ ⊔ ℕ` slice minus `0` is homeomorphic to the deleted
product `(A(ω₁) × A(ℕ)) \ {(∞, ∞)}` and is not normal. -/
theorem sigmaProductCantorCube_not_completelyNormal :
    ¬ CompletelyNormalSpace SigmaProductCantorCubePowersetReals := by
  intro hcn
  classical
  have h1 : #OmegaOne ≤ #ℝ := by
    rw [Cardinal.mk_real]; exact mk_omegaOne_le_continuum
  obtain ⟨ι₁⟩ := (Cardinal.le_def OmegaOne ℝ).1 h1
  let a : OmegaOne → Set ℝ := fun α ↦ {0, Real.exp (ι₁ α)}
  let b : ℕ → Set ℝ := fun n ↦ {(n : ℝ) + 1}
  have ha_inj : Function.Injective a := fun α β h ↦ by
    rcases (h ▸ mem_insert_of_mem _ rfl : Real.exp (ι₁ α) ∈ a β) with h0 | heq
    · exact absurd h0 (ne_of_gt (Real.exp_pos _))
    · exact ι₁.injective (Real.exp_injective (mem_singleton_iff.1 heq))
  have hb_inj : Function.Injective b := fun m n h ↦
    Nat.cast_injective (add_right_cancel (mem_singleton_iff.1 (h ▸ rfl : (m : ℝ) + 1 ∈ b n)))
  have hab_disj : ∀ α n, a α ≠ b n := fun α n h ↦ by
    have h0 : (0 : ℝ) ∈ b n := h ▸ mem_insert _ _
    have h0' : (0 : ℝ) = (n : ℝ) + 1 := mem_singleton_iff.1 h0
    linarith [Nat.cast_nonneg (α := ℝ) n]
  let ptA (α : OmegaOne) : SigmaProductCantorCubePowersetReals :=
    SigmaProductCantorCube.single (a α)
  let ptB (n : ℕ) : SigmaProductCantorCubePowersetReals :=
    SigmaProductCantorCube.single (b n)
  let ptAB (α : OmegaOne) (n : ℕ) : SigmaProductCantorCubePowersetReals :=
    ⟨fun s ↦ decide (s = a α ∨ s = b n),
      ((finite_singleton (a α)).union (finite_singleton (b n))).subset fun s hs ↦ by
        rcases (by simpa using hs : s = a α ∨ s = b n) with h1 | h2
        · exact Or.inl h1
        · exact Or.inr h2⟩
  let A : Set SigmaProductCantorCubePowersetReals := range ptA
  let B : Set SigmaProductCantorCubePowersetReals := range ptB
  have hsep : Disjoint (closure A) B ∧ Disjoint A (closure B) := by
    constructor
    · refine disjoint_left.2 fun x hxA hxB ↦ ?_
      obtain ⟨n, rfl⟩ := hxB
      let U : Set SigmaProductCantorCubePowersetReals :=
        (fun z : SigmaProductCantorCubePowersetReals ↦ z.val (b n)) ⁻¹' {true}
      have hUo : IsOpen U :=
        (isOpen_discrete ({true} : Set Bool)).preimage
          ((continuous_apply (b n)).comp continuous_subtypeVal)
      have hmem : ptB n ∈ U := by simp only [mem_preimage, SigmaProductCantorCube.single_apply,
          decide_true, mem_singleton_iff, U, ptB]
      obtain ⟨y, hyU, α, rfl⟩ := mem_closure_iff.1 hxA U hUo hmem
      simp only [U, mem_preimage, mem_singleton_iff, ptA, SigmaProductCantorCube.single_apply,
        decide_eq_true_eq] at hyU
      exact hab_disj α n hyU.symm
    · refine disjoint_left.2 fun x hxA hxB ↦ ?_
      obtain ⟨α, rfl⟩ := hxA
      let U : Set SigmaProductCantorCubePowersetReals :=
        (fun z : SigmaProductCantorCubePowersetReals ↦ z.val (a α)) ⁻¹' {true}
      have hUo : IsOpen U :=
        (isOpen_discrete ({true} : Set Bool)).preimage
          ((continuous_apply (a α)).comp continuous_subtypeVal)
      have hmem : ptA α ∈ U := by simp only [mem_preimage, SigmaProductCantorCube.single_apply,
          decide_true, mem_singleton_iff, U, ptA]
      obtain ⟨y, hyU, n, rfl⟩ := mem_closure_iff.1 hxB U hUo hmem
      simp only [U, mem_preimage, mem_singleton_iff, ptB, SigmaProductCantorCube.single_apply,
        decide_eq_true_eq] at hyU
      exact hab_disj α n hyU
  let Y : Set SigmaProductCantorCubePowersetReals := (closure A ∩ closure B)ᶜ
  have : NormalSpace Y := (completelyNormalSpace_iff_forall_normalSpace.1 hcn) Y
  have hAY : A ⊆ Y := fun x hx ⟨_, hxB⟩ ↦ hsep.2.ne_of_mem hx hxB rfl
  have hBY : B ⊆ Y := fun x hx ⟨hxA, _⟩ ↦ hsep.1.ne_of_mem hxA hx rfl
  have hAclY : IsClosed (Subtype.val ⁻¹' A : Set Y) := by
    have : (Subtype.val ⁻¹' A : Set Y) = Subtype.val ⁻¹' closure A := by
      ext ⟨x, hxY⟩
      exact ⟨fun hxA ↦ subset_closure hxA, fun hxclA ↦ by
        by_contra hxnotA
        have hx_zero := sigmaProductCantorCube_eq_zero_of_mem_closure_single_diff hxclA hxnotA
        exfalso; exact hxY ⟨hxclA, by
          rw [mem_closure_iff]
          intro O hOo hxO
          obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 hOo
          have hxW : x.val ∈ W := by
            have : x ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hxO
            exact this
          obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.1 hWo x.val hxW
          have hfin_bad : {n : ℕ | b n ∈ I}.Finite := I.finite_toSet.preimage hb_inj.injOn
          obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hfin_bad).nonempty
          refine ⟨ptB n, ?_, n, rfl⟩
          rw [← hWeq]
          refine huW fun s hsI ↦ ?_
          have hsne : s ≠ b n := fun h ↦ hn.2 (by simpa [h] using hsI)
          have hval : (ptB n).val s = x.val s := by
            rw [show (ptB n).val s = false by
              simp only [SigmaProductCantorCube.single_apply, hsne, decide_false, ptB]]
            exact (hx_zero s).symm
          simpa only [hval] using (hu s hsI).2⟩⟩
    rw [this]
    exact isClosed_closure.preimage continuous_subtypeVal
  have hBclY : IsClosed (Subtype.val ⁻¹' B : Set Y) := by
    have : (Subtype.val ⁻¹' B : Set Y) = Subtype.val ⁻¹' closure B := by
      ext ⟨x, hxY⟩
      exact ⟨fun hxB ↦ subset_closure hxB, fun hxclB ↦ by
        by_contra hxnotB
        have hx_zero := sigmaProductCantorCube_eq_zero_of_mem_closure_single_diff hxclB hxnotB
        exfalso; exact hxY ⟨by
          rw [mem_closure_iff]
          intro O hOo hxO
          obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 hOo
          have hxW : x.val ∈ W := by
            have : x ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hxO
            exact this
          obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.1 hWo x.val hxW
          have hfin_bad : {α : OmegaOne | a α ∈ I}.Finite := I.finite_toSet.preimage ha_inj.injOn
          obtain ⟨α, hα⟩ := (Set.infinite_univ.sdiff hfin_bad).nonempty
          refine ⟨ptA α, ?_, α, rfl⟩
          rw [← hWeq]
          refine huW fun s hsI ↦ ?_
          have hsne : s ≠ a α := fun h ↦ hα.2 (by simpa [h] using hsI)
          have hval : (ptA α).val s = x.val s := by
            rw [show (ptA α).val s = false by
              simp only [SigmaProductCantorCube.single_apply, hsne, decide_false, ptA]]
            exact (hx_zero s).symm
          simpa only [hval] using (hu s hsI).2, hxclB⟩⟩
    rw [this]
    exact isClosed_closure.preimage continuous_subtypeVal
  have hdisjY : Disjoint (Subtype.val ⁻¹' A : Set Y) (Subtype.val ⁻¹' B : Set Y) :=
    disjoint_left.2 fun x hxA hxB ↦ hsep.1.ne_of_mem (subset_closure hxA) hxB rfl
  obtain ⟨U', V', hU'o, hV'o, hAU', hBV', hU'V'⟩ := NormalSpace.normal _ _ hAclY hBclY hdisjY
  obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.1 hU'o
  obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hV'o
  have hAU : A ⊆ U := fun x hxA ↦ by
    have : (⟨x, hAY hxA⟩ : Y) ∈ U' := hAU' hxA
    rw [← hUeq] at this; exact this
  have hBV : B ⊆ V := fun x hxB ↦ by
    have : (⟨x, hBY hxB⟩ : Y) ∈ V' := hBV' hxB
    rw [← hVeq] at this; exact this
  have hptAB_Y : ∀ α n, ptAB α n ∈ Y := by
    intro α n ⟨hA, _⟩
    let Uab : Set SigmaProductCantorCubePowersetReals :=
      ((fun z : SigmaProductCantorCubePowersetReals ↦ z.val (a α)) ⁻¹' {true}) ∩
        ((fun z : SigmaProductCantorCubePowersetReals ↦ z.val (b n)) ⁻¹' {true})
    have hUabo : IsOpen Uab :=
      ((isOpen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply (a α)).comp continuous_subtypeVal)).inter
        ((isOpen_discrete ({true} : Set Bool)).preimage
          ((continuous_apply (b n)).comp continuous_subtypeVal))
    obtain ⟨_, ⟨_, h2⟩, β, rfl⟩ := mem_closure_iff.1 hA Uab hUabo ⟨by simp [ptAB], by simp [ptAB]⟩
    have h2' : b n = a β := by simpa [ptA, SigmaProductCantorCube.single_apply] using h2
    exact hab_disj β n h2'.symm
  have hUV : ∀ α n, ¬ (ptAB α n ∈ U ∧ ptAB α n ∈ V) := by
    intro α n ⟨h1, h2⟩
    have h1' : (⟨ptAB α n, hptAB_Y α n⟩ : Y) ∈ U' := hUeq ▸ h1
    have h2' : (⟨ptAB α n, hptAB_Y α n⟩ : Y) ∈ V' := hVeq ▸ h2
    exact hU'V'.ne_of_mem h1' h2' rfl
  -- For each `α`, `ptA α ∈ U` implies `ptAB α n ∈ U` for all sufficiently large `n`.
  have hU_ev : ∀ α : OmegaOne, ∃ N : ℕ, ∀ n ≥ N, ptAB α n ∈ U := by
    intro α
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 hUo
    have hmemW : (ptA α).val ∈ W := by
      have : ptA α ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hAU ⟨α, rfl⟩
      exact this
    obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.1 hWo (ptA α).val hmemW
    let Ns : Finset ℕ := (I.filter fun s ↦ ∃ n, b n = s).image fun s ↦
      if h : ∃ n, b n = s then h.choose else 0
    refine ⟨Ns.sup id + 1, fun n hn ↦ ?_⟩
    rw [← hWeq]
    refine huW fun s hsI ↦ ?_
    have hsne : s ≠ b n := by
      intro hsb
      have hex_b : ∃ m, b m = s := ⟨n, hsb.symm⟩
      have hmem_filt : s ∈ I.filter fun s ↦ ∃ m, b m = s :=
        Finset.mem_filter.2 ⟨hsI, hex_b⟩
      have hchoose : hex_b.choose = n := hb_inj (hex_b.choose_spec.trans hsb)
      have hn_mem : n ∈ Ns := Finset.mem_image.2 ⟨s, hmem_filt, by
        simp only [dite_eq_left, hex_b]
        exact hchoose⟩
      have hle : n ≤ Ns.sup id := Finset.le_sup (f := id) hn_mem
      omega
    have heq : (ptAB α n).val s = (ptA α).val s := by
      simp only [hsne, or_false, SigmaProductCantorCube.single_apply, ptA, ptAB]
    simpa only [heq] using (hu s hsI).2
  choose N hN using hU_ev
  -- By pigeonhole, some `N₀ : ℕ` is attained for infinitely (uncountably) many `α : OmegaOne`.
  have hex_inf : ∃ N₀ : ℕ, {α : OmegaOne | N α = N₀}.Infinite := by
    by_contra h
    push Not at h
    have hcnt : (Set.univ : Set OmegaOne).Countable := by
      have heq : (Set.univ : Set OmegaOne) = ⋃ k : ℕ, {α | N α = k} := by ext α; simp only [
          mem_univ, mem_iUnion, mem_ofPred_eq, exists_eq']
      rw [heq]
      exact countable_iUnion fun k ↦ (h k).countable
    exact not_countable (α := OmegaOne) (countable_univ_iff.1 hcnt)
  obtain ⟨N₀, hN₀_inf⟩ := hex_inf
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 hVo
  have hmemW : (ptB N₀).val ∈ W := by
    have : ptB N₀ ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hBV ⟨N₀, rfl⟩
    exact this
  obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.1 hWo (ptB N₀).val hmemW
  have hfin_bad : {α : OmegaOne | a α ∈ I}.Finite := I.finite_toSet.preimage ha_inj.injOn
  obtain ⟨α, hαN₀, hαgood⟩ := (hN₀_inf.sdiff hfin_bad).nonempty
  have hmemU : ptAB α N₀ ∈ U := hN α N₀ (le_of_eq hαN₀)
  have hmemV : ptAB α N₀ ∈ V := by
    rw [← hWeq]
    refine huW fun s hsI ↦ ?_
    have hsne : s ≠ a α := fun hsa ↦ hαgood (show a α ∈ I from hsa ▸ hsI)
    have heq : (ptAB α N₀).val s = (ptB N₀).val s := by
      simp only [hsne, false_or, SigmaProductCantorCube.single_apply, ptB, ptAB]
    simpa only [heq] using (hu s hsI).2
  exact hUV α N₀ ⟨hmemU, hmemV⟩

/-! ### 8. `seq-compact-non-urysohn-hausdorff` (`SeqCompactNonUrysohnHausdorff`) -/

/-- `SeqCompactNonUrysohnHausdorff` has cardinality at most `2^𝔠`. -/
theorem seqCompactNonUrysohnHausdorff_cardLeTwoPowC :
    #SeqCompactNonUrysohnHausdorff ≤ 2 ^ 𝔠 := by
  let e : SeqCompactNonUrysohnHausdorff ≃ (OmegaOne × OnePoint ℕ) ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .old p => Sum.inl p
        | .pole i => Sum.inr i
      invFun := fun x ↦ match x with
        | Sum.inl p => .old p
        | Sum.inr i => .pole i
      left_inv := fun x ↦ by cases x <;> rfl
      right_inv := fun x ↦ by rcases x with p | i <;> rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_bool]
  have hopt : #(OnePoint ℕ) = ℵ₀ := by
    change #(Option ℕ) = ℵ₀
    rw [Cardinal.mk_option, Cardinal.mk_nat]
    exact Cardinal.add_eq_left le_rfl (Cardinal.one_lt_aleph0.le)
  rw [hopt]
  have hmul : #OmegaOne * ℵ₀ ≤ 𝔠 :=
    Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le mk_omegaOne_le_continuum
      Cardinal.aleph0_lt_continuum.le
  have h2 : (2 : Cardinal) ≤ 𝔠 :=
    (Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_lt_continuum.le
  have hle : #OmegaOne * ℵ₀ + 2 ≤ 𝔠 :=
    Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hmul h2
  simpa only [lift_eq_id, id_eq, aleph0_le_mk, mul_aleph0_eq,
      ge_iff_le] using hle.trans (Cardinal.cantor 𝔠).le

/-- `SeqCompactNonUrysohnHausdorff` fails the countable chain condition. -/
theorem seqCompactNonUrysohnHausdorff_not_ccc :
    ¬ (∀ S : Set (Set SeqCompactNonUrysohnHausdorff),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  refine not_ccc_of_uncountable_open_singletons
    (fun α : OmegaOne ↦ T2NotUrysohnSeqCompact.Pt.old (Order.succ α, ((0 : ℕ) : OnePoint ℕ))) ?_ ?_
  · intro α β h
    have h1 : Order.succ α = Order.succ β :=
      congrArg Prod.fst (T2NotUrysohnSeqCompact.old_injective h)
    exact Order.succ_injective h1
  · intro α
    have hsing : ({T2NotUrysohnSeqCompact.Pt.old (Order.succ α, ((0 : ℕ) : OnePoint ℕ))} :
        Set SeqCompactNonUrysohnHausdorff) =
        T2NotUrysohnSeqCompact.Pt.old '' ({Order.succ α} ×ˢ {((0 : ℕ) : OnePoint ℕ)}) := by
      ext x; simp only [mem_singleton_iff, singleton_prod_singleton, image_singleton]
    rw [hsing]
    refine T2NotUrysohnSeqCompact.isOpen_image_old ?_
    refine IsOpen.prod ?_ (by
      have : ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) = (↑) '' ({0} : Set ℕ) := by simp only [
          image_singleton]
      rw [this]
      exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _))
    have heq : ({Order.succ α} : Set OmegaOne) = Set.Ioo α (Order.succ (Order.succ α)) := by
      ext γ
      simp only [mem_singleton_iff, mem_Ioo, Order.lt_succ_iff]
      exact ⟨fun h ↦ by subst h; exact ⟨Order.lt_succ α, le_rfl⟩,
        fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
    rw [heq]
    exact isOpen_Ioo

/-- `SeqCompactNonUrysohnHausdorff` is scattered. -/
theorem seqCompactNonUrysohnHausdorff_scattered :
    ScatteredSpace SeqCompactNonUrysohnHausdorff where
  eq_empty_of_preperfect S hS := by
    by_contra hne
    obtain ⟨x₀, hx₀⟩ := Set.ne_empty_iff_nonempty.1 hne
    have hS_ne : S.Nonempty := ⟨x₀, hx₀⟩
    by_cases hold : ∃ p : T2NotUrysohnSeqCompact.Base, T2NotUrysohnSeqCompact.Pt.old p ∈ S
    · let A : Set OmegaOne := {α | ∃ y : OnePoint ℕ, T2NotUrysohnSeqCompact.Pt.old (α, y) ∈ S}
      have hAne : A.Nonempty := by obtain ⟨⟨α, y⟩, h⟩ := hold; exact ⟨α, y, h⟩
      let α₀ : OmegaOne := WellFounded.min wellFounded_lt A hAne
      have hα₀ : α₀ ∈ A := WellFounded.min_mem wellFounded_lt A hAne
      have hα₀_min : ∀ α ∈ A, α₀ ≤ α := fun α hα ↦
        not_lt.1 fun hlt ↦ wellFounded_lt.not_lt_min A hα hlt
      have hIic_open : IsOpen (Set.Iic α₀) := by
        have : Set.Iic α₀ = Set.Iio (Order.succ α₀) := by ext γ; simp only [mem_Iic, Order.Iio_succ]
        rw [this]; exact isOpen_Iio
      by_cases hnat : ∃ n : ℕ, T2NotUrysohnSeqCompact.Pt.old (α₀, (n : OnePoint ℕ)) ∈ S
      · obtain ⟨n, hn⟩ := hnat
        let p := T2NotUrysohnSeqCompact.Pt.old (α₀, (n : OnePoint ℕ))
        let U : Set SeqCompactNonUrysohnHausdorff :=
          T2NotUrysohnSeqCompact.Pt.old '' (Set.Iic α₀ ×ˢ {(n : OnePoint ℕ)})
        have hUo : IsOpen U := T2NotUrysohnSeqCompact.isOpen_image_old (hIic_open.prod (by
          have : ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) = (↑) '' ({n} : Set ℕ) := by simp only [
              image_singleton]
          rw [this]
          exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)))
        have hpU : p ∈ U := ⟨(α₀, (n : OnePoint ℕ)), ⟨(le_rfl : α₀ ≤ α₀), rfl⟩, rfl⟩
        obtain ⟨q, ⟨hqU, hqS⟩, hqp⟩ := accPt_iff_nhds.1 (hS p hn) U (hUo.mem_nhds hpU)
        obtain ⟨⟨α, y⟩, ⟨hαle, hy⟩, rfl⟩ := hqU
        have hαeq : α = α₀ := le_antisymm hαle (hα₀_min α ⟨y, hqS⟩)
        have hyeq : y = (n : OnePoint ℕ) := mem_singleton_iff.1 hy
        exact hqp (by simp only [hαeq, hyeq, p])
      · push Not at hnat
        obtain ⟨y, hy⟩ := hα₀
        have hy_inf : y = ∞ := by
          cases y with
          | infty => rfl
          | coe n => exact (hnat n hy).elim
        subst hy_inf
        let p := T2NotUrysohnSeqCompact.Pt.old (α₀, ∞)
        let U : Set SeqCompactNonUrysohnHausdorff :=
          T2NotUrysohnSeqCompact.Pt.old '' (Set.Iic α₀ ×ˢ Set.univ)
        have hUo : IsOpen U := T2NotUrysohnSeqCompact.isOpen_image_old (hIic_open.prod isOpen_univ)
        have hpU : p ∈ U := ⟨(α₀, ∞), ⟨(le_rfl : α₀ ≤ α₀), trivial⟩, rfl⟩
        obtain ⟨q, ⟨hqU, hqS⟩, hqp⟩ := accPt_iff_nhds.1 (hS p hy) U (hUo.mem_nhds hpU)
        obtain ⟨⟨α, y'⟩, ⟨hαle, _⟩, rfl⟩ := hqU
        have hαeq : α = α₀ := le_antisymm hαle (hα₀_min α ⟨y', hqS⟩)
        subst hαeq
        cases y' with
        | infty => exact hqp rfl
        | coe n => exact hnat n hqS
    · push Not at hold
      have hSfin : S.Finite := by
        refine (Set.toFinite ({T2NotUrysohnSeqCompact.Pt.pole true,
          T2NotUrysohnSeqCompact.Pt.pole false} : Set _)).subset fun x hx ↦ ?_
        cases x with
        | old p => exact (hold p hx).elim
        | pole b => cases b <;> simp
      have hcl_fin : (S \ {x₀}).Finite := hSfin.sdiff
      have hopen : IsOpen (S \ {x₀})ᶜ := hcl_fin.isClosed.isOpen_compl
      obtain ⟨q, ⟨hq1, hq2⟩, hq3⟩ := accPt_iff_nhds.1 (hS x₀ hx₀) _ (hopen.mem_nhds (by simp))
      exact hq1 ⟨hq2, hq3⟩

/-- `SeqCompactNonUrysohnHausdorff` does not have countable tightness. -/
theorem seqCompactNonUrysohnHausdorff_not_countablyTight :
    ¬ CountablyTightSpace SeqCompactNonUrysohnHausdorff := by
  intro hct
  let A : Set SeqCompactNonUrysohnHausdorff :=
    range fun α : OmegaOne ↦ T2NotUrysohnSeqCompact.Pt.old (α, ((0 : ℕ) : OnePoint ℕ))
  have hcl : T2NotUrysohnSeqCompact.Pt.pole false ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨β, hβ⟩ := (T2NotUrysohnSeqCompact.isOpen_iff.1 hUo).2 false hmem
    exact ⟨T2NotUrysohnSeqCompact.Pt.old (Order.succ β, ((0 : ℕ) : OnePoint ℕ)),
      hβ ⟨Order.lt_succ β, 0, by simp⟩, Order.succ β, rfl⟩
  obtain ⟨C, hCA, hCc, hmemC⟩ := hct.out A (T2NotUrysohnSeqCompact.Pt.pole false) hcl
  let coords : Set OmegaOne :=
    {α | T2NotUrysohnSeqCompact.Pt.old (α, ((0 : ℕ) : OnePoint ℕ)) ∈ C}
  have hcoords_cnt : coords.Countable := by
    have hinj : Function.Injective fun α : OmegaOne ↦
        T2NotUrysohnSeqCompact.Pt.old (α, ((0 : ℕ) : OnePoint ℕ)) :=
      fun _ _ h ↦ congrArg Prod.fst (T2NotUrysohnSeqCompact.old_injective h)
    exact hCc.preimage hinj
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hcoords_cnt
  let U := T2NotUrysohnSeqCompact.poleNhd false β
  have hUo : IsOpen U := T2NotUrysohnSeqCompact.isOpen_poleNhd false β
  have hmemU : T2NotUrysohnSeqCompact.Pt.pole false ∈ U := Or.inl rfl
  obtain ⟨q, hqU, hqC⟩ := mem_closure_iff.1 hmemC U hUo hmemU
  obtain ⟨α, rfl⟩ := hCA hqC
  rcases hqU with h | ⟨p, hp, hpeq⟩
  · cases h
  · have hα : α = p.1 := congrArg Prod.fst (T2NotUrysohnSeqCompact.old_injective hpeq.symm)
    have hlt : β < α := hα ▸ hp.1
    exact not_lt_of_ge (hβ hqC) hlt

/-- `SeqCompactNonUrysohnHausdorff` is semiregular: every `old` point has a base of clopen
neighbourhoods, and each `poleNhd i β` is regular open. -/
theorem seqCompactNonUrysohnHausdorff_semiregular :
    SemiregularSpace SeqCompactNonUrysohnHausdorff := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · rintro s hs
    rw [mem_ofPred_eq] at hs
    rw [← hs]
    exact isOpen_interior
  · intro x U hxU hUo
    cases x with
    | old p =>
      obtain ⟨α, y⟩ := p
      have hVopen : IsOpen (T2NotUrysohnSeqCompact.Pt.old ⁻¹' U) :=
        hUo.preimage T2NotUrysohnSeqCompact.continuous_old
      obtain ⟨V₁, V₂, hV₁, hV₂, hαV₁, hyV₂, hVsub⟩ := isOpen_prod_iff.1 hVopen α y hxU
      obtain ⟨W₁, hW₁o, hW₁c, hαW₁, hW₁sub, hW₁bdd⟩ :
          ∃ W₁ : Set OmegaOne, IsOpen W₁ ∧ IsClosed W₁ ∧ α ∈ W₁ ∧ W₁ ⊆ V₁ ∧
            ∃ γ : OmegaOne, ∀ δ ∈ W₁, δ ≤ γ := by
        by_cases hbot : α = ⊥
        · subst hbot
          refine ⟨{⊥}, ?_, isClosed_singleton, rfl, singleton_subset_iff.2 hαV₁, ⊥,
            fun δ hδ ↦ le_of_eq (mem_singleton_iff.1 hδ)⟩
          have : ({(⊥ : OmegaOne)} : Set OmegaOne) = Set.Iio (Order.succ ⊥) := by
            ext γ; simp only [mem_singleton_iff, Order.Iio_succ, Iic_bot]
          rw [this]; exact isOpen_Iio
        · obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hsub⟩ :=
            (nhds_basis_Ioo' (⟨⊥, bot_lt_iff_ne_bot.2 hbot⟩)
              ⟨Order.succ α, Order.lt_succ α⟩).mem_iff.1 (hV₁.mem_nhds hαV₁)
          refine ⟨Set.Icc (Order.succ a) α, ?_, isClosed_Icc, ⟨Order.succ_le_of_lt ha, le_rfl⟩,
            fun δ hδ ↦ hsub ⟨lt_of_lt_of_le (Order.lt_succ a) hδ.1, lt_of_le_of_lt hδ.2 hb⟩,
            α, fun _ h ↦ h.2⟩
          have : Set.Icc (Order.succ a) α = Set.Ioo a (Order.succ α) := by
            ext δ; simp only [Order.Icc_succ_left, mem_Ioc, Order.Ioo_succ_right]
          rw [this]; exact isOpen_Ioo
      obtain ⟨W₂, hW₂o, hW₂c, hyW₂, hW₂sub⟩ :
          ∃ W₂ : Set (OnePoint ℕ), IsOpen W₂ ∧ IsClosed W₂ ∧ y ∈ W₂ ∧ W₂ ⊆ V₂ := by
        cases y with
        | coe n =>
          refine ⟨{(n : OnePoint ℕ)}, ?_, isClosed_singleton, rfl, singleton_subset_iff.2 hyV₂⟩
          have : ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) = (↑) '' ({n} : Set ℕ) := by simp only [
              image_singleton]
          rw [this]; exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
        | infty =>
          have hfin : ((↑) ⁻¹' V₂ᶜ : Set ℕ).Finite :=
            ((OnePoint.isOpen_iff_of_mem hyV₂).1 hV₂).2.finite_of_discrete
          refine ⟨((↑) '' ((↑) ⁻¹' V₂ᶜ : Set ℕ))ᶜ, ?_, ?_, ?_, ?_⟩
          · exact (hfin.image _).isClosed.isOpen_compl
          · rw [isClosed_compl_iff]
            exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
          · rintro ⟨n, _, h⟩; exact OnePoint.coe_ne_infty n h
          · intro z hz
            cases z with
            | infty => exact hyV₂
            | coe n =>
              by_contra hn
              exact hz ⟨n, hn, rfl⟩
      let B : Set SeqCompactNonUrysohnHausdorff := T2NotUrysohnSeqCompact.Pt.old '' (W₁ ×ˢ W₂)
      have hBo : IsOpen B := T2NotUrysohnSeqCompact.isOpen_image_old (hW₁o.prod hW₂o)
      have hBc : IsClosed B := by
        rw [← isOpen_compl_iff, T2NotUrysohnSeqCompact.isOpen_iff]
        refine ⟨?_, fun i _ ↦ ?_⟩
        · have hpre : T2NotUrysohnSeqCompact.Pt.old ⁻¹' Bᶜ = (W₁ ×ˢ W₂)ᶜ := by
            ext q; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image, mem_prod,
                T2NotUrysohnSeqCompact.old_injective.eq_iff, exists_eq_right, not_and, B]
          rw [hpre]; exact (hW₁c.prod hW₂c).isOpen_compl
        · obtain ⟨γ, hγ⟩ := hW₁bdd
          refine ⟨γ, fun q hq ⟨r, hr, hreq⟩ ↦ ?_⟩
          have hqr : r = q := T2NotUrysohnSeqCompact.old_injective hreq
          subst hqr
          exact not_lt_of_ge (hγ r.1 hr.1) hq.1
      refine ⟨B, ?_, ⟨(α, y), ⟨hαW₁, hyW₂⟩, rfl⟩, ?_⟩
      · rw [mem_ofPred_eq, hBc.closure_eq, hBo.interior_eq]
      · rintro _ ⟨q, ⟨h1, h2⟩, rfl⟩
        exact hVsub ⟨hW₁sub h1, hW₂sub h2⟩
    | pole i =>
      obtain ⟨β, hβ⟩ := (T2NotUrysohnSeqCompact.isOpen_iff.1 hUo).2 i hxU
      refine ⟨T2NotUrysohnSeqCompact.poleNhd i β, ?_, Or.inl rfl, ?_⟩
      · rw [mem_ofPred_eq]
        apply subset_antisymm _
          (interior_maximal subset_closure (T2NotUrysohnSeqCompact.isOpen_poleNhd i β))
        intro z hz
        obtain ⟨W, hWsub, hWo, hzW⟩ := mem_interior.1 hz
        cases z with
        | pole j =>
          by_cases hij : j = i
          · subst hij; exact Or.inl rfl
          · have hdisj : Disjoint (T2NotUrysohnSeqCompact.poleNhd j β)
                (T2NotUrysohnSeqCompact.poleNhd i β) := by
              refine disjoint_left.2 fun w hw1 hw2 ↦ ?_
              rcases hw1 with rfl | ⟨p, hp1, rfl⟩
              · rcases hw2 with h | ⟨p, _, h⟩
                · exact hij (by cases h; rfl)
                · cases h
              · rcases hw2 with h | ⟨q, hq2, hpeq⟩
                · cases h
                · have hqp : q = p := T2NotUrysohnSeqCompact.old_injective hpeq
                  subst hqp
                  obtain ⟨n, hn1, hn2⟩ := hp1.2
                  obtain ⟨m, hm1, hm2⟩ := hq2.2
                  have hnm : n = m := OnePoint.coe_injective (hn2.trans hm2.symm)
                  subst hnm
                  exact hij (T2NotUrysohnSeqCompact.mod_two_toNat_injective hn1 hm1)
            have hcl := hWsub hzW
            obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.1 hcl _
              (T2NotUrysohnSeqCompact.isOpen_poleNhd j β) (Or.inl rfl)
            exact (hdisj.ne_of_mem hw1 hw2 rfl).elim
        | old p =>
          obtain ⟨α, y⟩ := p
          cases y with
          | coe n =>
            have hmem_cl : T2NotUrysohnSeqCompact.Pt.old (α, (n : OnePoint ℕ)) ∈
                closure (T2NotUrysohnSeqCompact.poleNhd i β) := hWsub hzW
            by_cases hα : β < α
            · by_cases hmod : n % 2 = i.toNat
              · exact Or.inr ⟨(α, (n : OnePoint ℕ)), ⟨hα, n, hmod, rfl⟩, rfl⟩
              · exfalso
                let O : Set SeqCompactNonUrysohnHausdorff :=
                  T2NotUrysohnSeqCompact.Pt.old '' (Set.univ ×ˢ {(n : OnePoint ℕ)})
                have hOo : IsOpen O := T2NotUrysohnSeqCompact.isOpen_image_old (isOpen_univ.prod (by
                  have : ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) = (↑) '' ({n} : Set ℕ) := by simp
                  rw [this]; exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)))
                obtain ⟨w, hwO, hwP⟩ := mem_closure_iff.1 hmem_cl O hOo
                  ⟨(α, (n : OnePoint ℕ)), ⟨trivial, rfl⟩, rfl⟩
                obtain ⟨⟨γ, y'⟩, ⟨_, hy'⟩, rfl⟩ := hwO
                rw [mem_singleton_iff] at hy'; subst hy'
                rcases hwP with h | ⟨q, hq, hqeq⟩
                · cases h
                · have hq' := T2NotUrysohnSeqCompact.old_injective hqeq
                  subst hq'
                  obtain ⟨m, hm1, hm2⟩ := hq.2
                  have hmn : m = n := OnePoint.coe_injective hm2
                  exact hmod (hmn ▸ hm1)
            · exfalso
              have hIic_open : IsOpen (Set.Iic β) := by
                have : Set.Iic β = Set.Iio (Order.succ β) := by ext γ; simp only [mem_Iic,
                    Order.Iio_succ]
                rw [this]; exact isOpen_Iio
              let O : Set SeqCompactNonUrysohnHausdorff :=
                T2NotUrysohnSeqCompact.Pt.old '' (Set.Iic β ×ˢ Set.univ)
              have hOo : IsOpen O :=
                T2NotUrysohnSeqCompact.isOpen_image_old (hIic_open.prod isOpen_univ)
              obtain ⟨w, hwO, hwP⟩ := mem_closure_iff.1 hmem_cl O hOo
                ⟨(α, (n : OnePoint ℕ)), ⟨not_lt.1 hα, trivial⟩, rfl⟩
              obtain ⟨⟨γ, y'⟩, ⟨hγle, _⟩, rfl⟩ := hwO
              rcases hwP with h | ⟨q, hq, hqeq⟩
              · cases h
              · have hq' := T2NotUrysohnSeqCompact.old_injective hqeq
                subst hq'
                exact not_lt_of_ge hγle (show β < γ from hq.1)
          | infty =>
            exfalso
            have hWpre : IsOpen (T2NotUrysohnSeqCompact.Pt.old ⁻¹' W) :=
              hWo.preimage T2NotUrysohnSeqCompact.continuous_old
            obtain ⟨V₁, V₂, _, hV₂, hαV₁, hinfV₂, hVsub⟩ := isOpen_prod_iff.1 hWpre α ∞ hzW
            have hfin : ((↑) ⁻¹' V₂ᶜ : Set ℕ).Finite :=
              ((OnePoint.isOpen_iff_of_mem hinfV₂).1 hV₂).2.finite_of_discrete
            let oddSet : Set ℕ := {n | n % 2 = (!i).toNat}
            have hodd_inf : oddSet.Infinite := by
              refine Set.infinite_of_injective_forall_mem
                (f := fun k : ℕ ↦ 2 * k + (!i).toNat) ?_ ?_
              · intro a b hab
                dsimp only at hab
                omega
              · intro k; dsimp [oddSet]; cases i <;> simp
            obtain ⟨n, hn_odd, hn_in⟩ := (hodd_inf.sdiff hfin).nonempty
            have hnV₂ : (n : OnePoint ℕ) ∈ V₂ := by
              by_contra hnot; exact hn_in hnot
            have hmem_cl : T2NotUrysohnSeqCompact.Pt.old (α, (n : OnePoint ℕ)) ∈
                closure (T2NotUrysohnSeqCompact.poleNhd i β) :=
              hWsub (hVsub ⟨hαV₁, hnV₂⟩)
            let O : Set SeqCompactNonUrysohnHausdorff :=
              T2NotUrysohnSeqCompact.Pt.old '' (Set.univ ×ˢ {(n : OnePoint ℕ)})
            have hOo : IsOpen O := T2NotUrysohnSeqCompact.isOpen_image_old (isOpen_univ.prod (by
              have : ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) = (↑) '' ({n} : Set ℕ) := by simp
              rw [this]; exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)))
            obtain ⟨w, hwO, hwP⟩ := mem_closure_iff.1 hmem_cl O hOo
              ⟨(α, (n : OnePoint ℕ)), ⟨trivial, rfl⟩, rfl⟩
            obtain ⟨⟨γ, y'⟩, ⟨_, hy'⟩, rfl⟩ := hwO
            rw [mem_singleton_iff] at hy'; subst hy'
            rcases hwP with h | ⟨q, hq, hqeq⟩
            · cases h
            · have hq' := T2NotUrysohnSeqCompact.old_injective hqeq
              subst hq'
              obtain ⟨m, hm1, hm2⟩ := hq.2
              have hmn : m = n := OnePoint.coe_injective hm2
              have heq := T2NotUrysohnSeqCompact.mod_two_toNat_injective hn_odd (hmn ▸ hm1)
              cases i <;> simp at heq
      · rintro y (rfl | ⟨p, hp, rfl⟩)
        · exact hxU
        · exact hβ hp

/-! ### 9. `compact-t1-homogeneous-non-bihomogeneous-int` -/

/-- `CompactT1HomogeneousNonBihomogeneousInt` is second countable: it has only countably many
closed sets, hence only countably many open sets. -/
theorem compactT1Homogeneous_secondCountable :
    SecondCountableTopology CompactT1HomogeneousNonBihomogeneousInt := by
  let mkCl : Option (Finset ℤ × Finset ℤ × Finset ℤ) → Set CompactT1HomogeneousNonBihomogeneousInt
    | none => Set.univ
    | some (F, A, B) =>
        (F : Set ℤ) ∪ (⋃ k ∈ A, TbeOp4927.sp (TbeOp4927.a k)) ∪
          (⋃ k ∈ B, TbeOp4927.sp (TbeOp4927.G k))
  have hcov : {C : Set CompactT1HomogeneousNonBihomogeneousInt | IsClosed C} ⊆ range mkCl := by
    intro C hC
    rcases TbeOp4927.isClosed_iff.1 hC with rfl | ⟨⟨F₀, A₀, B₀, hsub⟩, ha, hg⟩
    · exact ⟨none, rfl⟩
    · classical
      let A : Finset ℤ := A₀.filter fun k ↦ (C ∩ TbeOp4927.sp (TbeOp4927.a k)).Infinite
      let B : Finset ℤ := B₀.filter fun k ↦ (C ∩ TbeOp4927.sp (TbeOp4927.g k)).Infinite
      let rest : Set ℤ := C \ ((⋃ k ∈ A, TbeOp4927.a k) ∪ (⋃ k ∈ B, TbeOp4927.G k))
      have hrest_fin : rest.Finite := by
        let sA : Set ℤ := ⋃ k ∈ (A₀ \ A : Finset ℤ), (C ∩ TbeOp4927.a k)
        let sB : Set ℤ := ⋃ k ∈ (B₀ \ B : Finset ℤ), (C ∩ TbeOp4927.g k)
        have hsA : sA.Finite := (A₀ \ A).finite_toSet.biUnion fun k hk ↦ by
          have hk' := Finset.mem_sdiff.1 hk
          have hnot : ¬ (C ∩ TbeOp4927.sp (TbeOp4927.a k)).Infinite := fun hinf ↦
            hk'.2 (Finset.mem_filter.2 ⟨hk'.1, hinf⟩)
          exact Set.not_infinite.1 hnot
        have hsB : sB.Finite := (B₀ \ B).finite_toSet.biUnion fun k hk ↦ by
          have hk' := Finset.mem_sdiff.1 hk
          have hnot : ¬ (C ∩ TbeOp4927.sp (TbeOp4927.g k)).Infinite := fun hinf ↦
            hk'.2 (Finset.mem_filter.2 ⟨hk'.1, hinf⟩)
          exact Set.not_infinite.1 hnot
        refine (F₀.finite_toSet.union (hsA.union hsB)).subset fun x ⟨hxC, hxnot⟩ ↦ ?_
        have hx := hsub hxC
        simp only [TbeOp4927.cover, mem_union, Finset.mem_coe, mem_iUnion, exists_prop] at hx
        rcases hx with (hF | ⟨k, hk, hxa⟩) | ⟨k, hk, hxg⟩
        · exact Or.inl hF
        · by_cases hkA : k ∈ A
          · exact (hxnot (Or.inl (mem_biUnion hkA hxa))).elim
          · exact Or.inr (Or.inl (mem_biUnion (Finset.mem_sdiff.2 ⟨hk, hkA⟩) ⟨hxC, hxa⟩))
        · by_cases hkB : k ∈ B
          · exact (hxnot (Or.inr (mem_biUnion hkB (TbeOp4927.g_subset_G k hxg)))).elim
          · exact Or.inr (Or.inr (mem_biUnion (Finset.mem_sdiff.2 ⟨hk, hkB⟩) ⟨hxC, hxg⟩))
      refine ⟨some (hrest_fin.toFinset, A, B), ?_⟩
      ext x
      simp only [mkCl, mem_union]
      constructor
      · rintro ((hxR | hxa) | hxG)
        · exact (hrest_fin.mem_toFinset.1 hxR).1
        · obtain ⟨k, hkA, hxa'⟩ := mem_iUnion₂.1 hxa
          exact ha k (Finset.mem_filter.1 hkA).2 hxa'
        · obtain ⟨k, hkB, hxG'⟩ := mem_iUnion₂.1 hxG
          exact hg k (Finset.mem_filter.1 hkB).2 hxG'
      · intro hxC
        by_cases hAB : (∃ k ∈ A, TbeOp4927.val x ∈ TbeOp4927.a k) ∨
            (∃ k ∈ B, TbeOp4927.val x ∈ TbeOp4927.G k)
        · rcases hAB with ⟨k, hkA, hxa⟩ | ⟨k, hkB, hxG⟩
          · exact Or.inl (Or.inr (mem_iUnion₂.2 ⟨k, hkA, hxa⟩))
          · exact Or.inr (mem_iUnion₂.2 ⟨k, hkB, hxG⟩)
        · refine Or.inl (Or.inl (hrest_fin.mem_toFinset.2 ⟨hxC, ?_⟩))
          intro hmem
          rcases hmem with hA | hB
          · obtain ⟨k, hk, hx⟩ := mem_iUnion₂.1 hA
            exact hAB (Or.inl ⟨k, hk, hx⟩)
          · obtain ⟨k, hk, hx⟩ := mem_iUnion₂.1 hB
            exact hAB (Or.inr ⟨k, hk, hx⟩)
  have hcl_cnt : {C : Set CompactT1HomogeneousNonBihomogeneousInt | IsClosed C}.Countable :=
    (countable_range mkCl).mono hcov
  have hopen_cnt : {U : Set CompactT1HomogeneousNonBihomogeneousInt | IsOpen U}.Countable := by
    have heq : {U : Set CompactT1HomogeneousNonBihomogeneousInt | IsOpen U} =
        compl '' {C | IsClosed C} := by
      ext U
      exact ⟨fun hU ↦ ⟨Uᶜ, isClosed_compl_iff.2 (by simpa using hU), compl_compl U⟩,
        fun ⟨C, hC, hCU⟩ ↦ hCU ▸ hC.isOpen_compl⟩
    rw [heq]
    exact hcl_cnt.image compl
  exact ⟨⟨{U | IsOpen U}, hopen_cnt, isTopologicalBasis_opens.eq_generateFrom⟩⟩

/-- `CompactT1HomogeneousNonBihomogeneousInt` does not have unique sequential limits: the sequence
`n ↦ -(n : ℤ)` converges to every point. -/
theorem compactT1Homogeneous_not_uniqueSeqLimits :
    ¬ UniqueSequentialLimitsSpace CompactT1HomogeneousNonBihomogeneousInt := by
  intro hus
  let u : ℕ → CompactT1HomogeneousNonBihomogeneousInt := fun n ↦ (-(n : ℤ) : ℤ)
  have htend : ∀ x : CompactT1HomogeneousNonBihomogeneousInt, Tendsto u atTop (𝓝 x) := by
    intro x
    rw [tendsto_nhds]
    intro U hUo hxU
    have hCcl : IsClosed Uᶜ := hUo.isClosed_compl
    rcases TbeOp4927.isClosed_iff.1 hCcl with hUeq | ⟨⟨F, A, B, hsub⟩, -, -⟩
    · exfalso; exact (hUeq.symm ▸ mem_univ x : x ∈ Uᶜ) hxU
    · obtain ⟨m, hm⟩ := ((F ∪ (A ∪ B)).finite_toSet).bddBelow
      refine eventually_atTop.2 ⟨Int.toNat (max 0 (1 - m)), fun n hn ↦ ?_⟩
      by_contra hnot
      have hmem : (-(n : ℤ) : ℤ) ∈ TbeOp4927.cover F A B := hsub hnot
      have hlt : -(n : ℤ) < m := by omega
      simp only [TbeOp4927.cover, mem_union, Finset.mem_coe, mem_iUnion, exists_prop] at hmem
      rcases hmem with (hF | ⟨k, hk, ha⟩) | ⟨k, hk, hg⟩
      · exact not_lt_of_ge (hm (Finset.mem_union_left _ hF)) hlt
      · have hpos := TbeOp4927.one_le_of_mem_P ha
        have hkm : m ≤ k := hm (Finset.mem_union_right _ (Finset.mem_union_left _ hk))
        omega
      · have hpos := TbeOp4927.pos_of_mem_D (TbeOp4927.Q_subset_D hg)
        have hkm : m ≤ k := hm (Finset.mem_union_right _ (Finset.mem_union_right _ hk))
        omega
  have h01 : ((0 : ℤ) : CompactT1HomogeneousNonBihomogeneousInt) = (1 : ℤ) :=
    hus.eq_of_tendsto (htend (0 : ℤ)) (htend (1 : ℤ))
  exact zero_ne_one h01

/-- Every subset of `CompactT1HomogeneousNonBihomogeneousInt` is compact. -/
private theorem compactT1Homogeneous_isCompact_every_set
    (S : Set CompactT1HomogeneousNonBihomogeneousInt) : IsCompact S := by
  refine isCompact_iff_finite_subcover.2 fun {ι} U hU hcov ↦ ?_
  classical
  -- Helper: any subset of `a k` or `g k` is compact (cofinite subspace topology).
  have hcomp_a : ∀ (k : ℤ) (T : Set CompactT1HomogeneousNonBihomogeneousInt),
      T ⊆ TbeOp4927.sp (TbeOp4927.a k) → T ⊆ ⋃ i, U i → ∃ t : Finset ι, T ⊆ ⋃ i ∈ t, U i := by
    intro k T hTa hTcov
    rcases T.eq_empty_or_nonempty with rfl | ⟨x, hxT⟩
    · exact ⟨∅, by simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hTcov hxT)
    have hfin : (T \ U i₀).Finite := by
      have hnot_inf : ¬ ((U i₀)ᶜ ∩ TbeOp4927.sp (TbeOp4927.a k)).Infinite := fun hinf ↦ by
        have hsub_a : TbeOp4927.sp (TbeOp4927.a k) ⊆ (U i₀)ᶜ :=
          TbeOp4927.a_subset_of_infinite (hU i₀).isClosed_compl hinf
        exact hsub_a (hTa hxT) hi₀
      exact (Set.not_infinite.1 hnot_inf).subset fun y ⟨hyT, hyU⟩ ↦ ⟨hyU, hTa hyT⟩
    let pick : (T \ U i₀ : Set _) → ι := fun y ↦ (mem_iUnion.1 (hTcov y.property.1)).choose
    have hpick : ∀ y : (T \ U i₀ : Set _), y.val ∈ U (pick y) :=
      fun y ↦ (mem_iUnion.1 (hTcov y.property.1)).choose_spec
    have : Fintype (T \ U i₀ : Set _) := hfin.fintype
    refine ⟨insert i₀ (Finset.univ.image pick), fun y hyT ↦ ?_⟩
    by_cases hyU : y ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
    · exact mem_iUnion₂.2 ⟨pick ⟨y, hyT, hyU⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
        hpick ⟨y, hyT, hyU⟩⟩
  have hcomp_g : ∀ (k : ℤ) (T : Set CompactT1HomogeneousNonBihomogeneousInt),
      T ⊆ TbeOp4927.sp (TbeOp4927.g k) → T ⊆ ⋃ i, U i → ∃ t : Finset ι, T ⊆ ⋃ i ∈ t, U i := by
    intro k T hTg hTcov
    rcases T.eq_empty_or_nonempty with rfl | ⟨x, hxT⟩
    · exact ⟨∅, by simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hTcov hxT)
    have hfin : (T \ U i₀).Finite := by
      have hnot_inf : ¬ ((U i₀)ᶜ ∩ TbeOp4927.sp (TbeOp4927.g k)).Infinite := fun hinf ↦ by
        rcases TbeOp4927.isClosed_iff.1 (hU i₀).isClosed_compl with hu | hg
        · exact (hu.symm ▸ mem_univ x : x ∈ (U i₀)ᶜ) hi₀
        · exact hg.2.2 k hinf (TbeOp4927.g_subset_G k (hTg hxT)) hi₀
      exact (Set.not_infinite.1 hnot_inf).subset fun y ⟨hyT, hyU⟩ ↦ ⟨hyU, hTg hyT⟩
    let pick : (T \ U i₀ : Set _) → ι := fun y ↦ (mem_iUnion.1 (hTcov y.property.1)).choose
    have hpick : ∀ y : (T \ U i₀ : Set _), y.val ∈ U (pick y) :=
      fun y ↦ (mem_iUnion.1 (hTcov y.property.1)).choose_spec
    have : Fintype (T \ U i₀ : Set _) := hfin.fintype
    refine ⟨insert i₀ (Finset.univ.image pick), fun y hyT ↦ ?_⟩
    by_cases hyU : y ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
    · exact mem_iUnion₂.2 ⟨pick ⟨y, hyT, hyU⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
        hpick ⟨y, hyT, hyU⟩⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, by simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hx₀)
  rcases TbeOp4927.isClosed_iff.1 (hU i₀).isClosed_compl with hu | ⟨⟨F, A, B, hsub⟩, -, -⟩
  · exfalso; exact (hu.symm ▸ mem_univ x₀ : x₀ ∈ (U i₀)ᶜ) hi₀
  · -- `S \ U i₀` is covered by `F`, finitely many `a k`, and finitely many `g k`.
    have hF_cov : ∃ tF : Finset ι, (S ∩ (F : Set ℤ)) ⊆ ⋃ i ∈ tF, U i := by
      have : Fintype (S ∩ (F : Set ℤ) : Set _) := (F.finite_toSet.inter_of_right S).fintype
      let pick : (S ∩ (F : Set ℤ) : Set _) → ι := fun y ↦ (mem_iUnion.1 (hcov y.property.1)).choose
      exact ⟨Finset.univ.image pick, fun y hy ↦ mem_iUnion₂.2
        ⟨pick ⟨y, hy⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _),
         (mem_iUnion.1 (hcov hy.1)).choose_spec⟩⟩
    obtain ⟨tF, htF⟩ := hF_cov
    choose tA htA using fun k : ℤ ↦ hcomp_a k (S ∩ TbeOp4927.sp (TbeOp4927.a k))
      inter_subset_right (inter_subset_left.trans hcov)
    choose tB htB using fun k : ℤ ↦ hcomp_g k (S ∩ TbeOp4927.sp (TbeOp4927.g k))
      inter_subset_right (inter_subset_left.trans hcov)
    refine ⟨insert i₀ (tF ∪ A.biUnion tA ∪ B.biUnion tB), fun y hyS ↦ ?_⟩
    by_cases hyU : y ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
    · have hycov : TbeOp4927.val y ∈ TbeOp4927.cover F A B := hsub hyU
      rcases hycov with (hF | hya) | hyg
      · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (htF ⟨hyS, hF⟩)
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem
          (Finset.mem_union_left _ (Finset.mem_union_left _ hi)), hyi⟩
      · obtain ⟨k, hkA, hya'⟩ := mem_iUnion₂.1 hya
        obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (htA k ⟨hyS, hya'⟩)
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem
          (Finset.mem_union_left _
            (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨k, hkA, hi⟩))), hyi⟩
      · obtain ⟨k, hkB, hyg'⟩ := mem_iUnion₂.1 hyg
        obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (htB k ⟨hyS, hyg'⟩)
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem
          (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨k, hkB, hi⟩)), hyi⟩

/-- `CompactT1HomogeneousNonBihomogeneousInt` is locally compact (every subset is compact). -/
theorem compactT1Homogeneous_locallyCompact :
    LocallyCompactSpace CompactT1HomogeneousNonBihomogeneousInt :=
  ⟨fun _ _ h ↦ ⟨_, h, subset_rfl, compactT1Homogeneous_isCompact_every_set _⟩⟩

/-- `CompactT1HomogeneousNonBihomogeneousInt` is coherent (every subset is compact). -/
theorem compactT1Homogeneous_coherent :
    CoherentSpace CompactT1HomogeneousNonBihomogeneousInt :=
  ⟨fun _ _ _ _ _ _ ↦ compactT1Homogeneous_isCompact_every_set _⟩

/-- `CompactT1HomogeneousNonBihomogeneousInt` is not biconnected: `{x | x < 0}` and `{x | 0 ≤ x}`
partition it into two disjoint nondegenerate connected sets. -/
theorem compactT1Homogeneous_not_biconnected :
    ¬ BiconnectedSpace CompactT1HomogeneousNonBihomogeneousInt := by
  intro hbi
  let s : Set CompactT1HomogeneousNonBihomogeneousInt := TbeOp4927.sp {x : ℤ | x < 0}
  let t : Set CompactT1HomogeneousNonBihomogeneousInt := TbeOp4927.sp {x : ℤ | 0 ≤ x}
  have hs_pre : IsPreconnected s := by
    refine isPreconnected_iff_subset_of_disjoint_closed.2 fun A B hAc hBc hsAB _ ↦ ?_
    have hfin_of_proper : ∀ C : Set CompactT1HomogeneousNonBihomogeneousInt,
        IsClosed C → C ≠ Set.univ → (s ∩ C).Finite := by
      intro C hCc hCne
      rcases TbeOp4927.isClosed_iff.1 hCc with rfl | ⟨⟨F, As, Bs, hsub⟩, -, -⟩
      · exact (hCne rfl).elim
      · obtain ⟨m, hm⟩ := ((F ∪ (As ∪ Bs)).finite_toSet).bddBelow
        refine (Set.finite_Ico m 0).subset fun (x : ℤ) ⟨hxs, hxC⟩ ↦ ⟨?_, hxs⟩
        have hx := hsub hxC
        simp only [TbeOp4927.cover, mem_union, Finset.mem_coe, mem_iUnion₂] at hx
        rcases hx with (hF | ⟨k, hk, ha⟩) | ⟨k, hk, hg⟩
        · exact hm (Finset.mem_union_left _ hF)
        · have hpos := TbeOp4927.one_le_of_mem_P ha
          have hkm : m ≤ k := hm (Finset.mem_union_right _ (Finset.mem_union_left _ hk))
          omega
        · have hpos := TbeOp4927.pos_of_mem_D (TbeOp4927.Q_subset_D hg)
          have hkm : m ≤ k := hm (Finset.mem_union_right _ (Finset.mem_union_right _ hk))
          omega
    by_cases hAu : A = Set.univ
    · exact Or.inl (by simp only [hAu, subset_univ])
    by_cases hBu : B = Set.univ
    · exact Or.inr (by simp only [hBu, subset_univ])
    exfalso
    have hs_inf : s.Infinite :=
      Set.infinite_of_injective_forall_mem
        (f := fun n : ℕ ↦ ((-((n : ℤ) + 1) : ℤ) : CompactT1HomogeneousNonBihomogeneousInt))
        (fun a b h ↦ by
          have h' : -((a : ℤ) + 1) = -((b : ℤ) + 1) := h
          omega)
        (fun n ↦ by change -((n : ℤ) + 1) < 0; omega)
    have hfin : s.Finite := ((hfin_of_proper A hAc hAu).union (hfin_of_proper B hBc hBu)).subset
      fun x hx ↦ by
        rcases hsAB hx with hA | hB
        · exact Or.inl ⟨hx, hA⟩
        · exact Or.inr ⟨hx, hB⟩
    exact hs_inf hfin
  have ht_pre : IsPreconnected t := by
    refine isPreconnected_iff_subset_of_disjoint_closed.2 fun A B hAc hBc htAB _ ↦ ?_
    by_cases hAu : A = Set.univ
    · exact Or.inl (by simp only [hAu, subset_univ])
    by_cases hBu : B = Set.univ
    · exact Or.inr (by simp only [hBu, subset_univ])
    exfalso
    have hAB_cl : IsClosed (A ∪ B) := hAc.union hBc
    have hAB_ne : A ∪ B ≠ Set.univ := by
      intro h
      rcases TbeOp4927.isClosed_iff.1 hAc with rfl | ⟨⟨F₁, A₁, B₁, hsub₁⟩, -, -⟩
      · exact hAu rfl
      rcases TbeOp4927.isClosed_iff.1 hBc with rfl | ⟨⟨F₂, A₂, B₂, hsub₂⟩, -, -⟩
      · exact hBu rfl
      obtain ⟨m, hm⟩ := (((F₁ ∪ F₂) ∪ ((A₁ ∪ A₂) ∪ (B₁ ∪ B₂))).finite_toSet).bddBelow
      have hmem : ((m - 1 : ℤ) : CompactT1HomogeneousNonBihomogeneousInt) ∈ A ∪ B :=
        h.symm ▸ trivial
      have hbad : ∀ (F As Bs : Finset ℤ), (∀ x ∈ F, m ≤ x) → (∀ k ∈ As, m ≤ k) →
          (∀ k ∈ Bs, m ≤ k) → (m - 1 : ℤ) ∉ TbeOp4927.cover F As Bs := by
        intro F As Bs hF hAs hBs hxc
        simp only [TbeOp4927.cover, mem_union, Finset.mem_coe, mem_iUnion₂] at hxc
        rcases hxc with (hxF | ⟨k, hk, ha⟩) | ⟨k, hk, hg⟩
        · have := hF _ hxF; omega
        · have := TbeOp4927.one_le_of_mem_P ha; have := hAs _ hk; omega
        · have := TbeOp4927.pos_of_mem_D (TbeOp4927.Q_subset_D hg); have := hBs _ hk; omega
      rcases hmem with hA | hB
      · exact hbad F₁ A₁ B₁
          (fun _ hx ↦ hm (Finset.mem_union_left _ (Finset.mem_union_left _ hx)))
          (fun _ hx ↦ hm (Finset.mem_union_right _
            (Finset.mem_union_left _ (Finset.mem_union_left _ hx))))
          (fun _ hx ↦ hm (Finset.mem_union_right _
            (Finset.mem_union_right _ (Finset.mem_union_left _ hx))))
          (hsub₁ hA)
      · exact hbad F₂ A₂ B₂
          (fun _ hx ↦ hm (Finset.mem_union_left _ (Finset.mem_union_right _ hx)))
          (fun _ hx ↦ hm (Finset.mem_union_right _
            (Finset.mem_union_left _ (Finset.mem_union_right _ hx))))
          (fun _ hx ↦ hm (Finset.mem_union_right _
            (Finset.mem_union_right _ (Finset.mem_union_right _ hx))))
          (hsub₂ hB)
    rcases TbeOp4927.isClosed_iff.1 hAB_cl with h | ⟨⟨F, As, Bs, hsub⟩, -, -⟩
    · exact hAB_ne h
    · obtain ⟨M, hM⟩ := As.finite_toSet.bddAbove
      let k : ℤ := max 0 (M + 1)
      have hk_not : k ∉ As := fun hk ↦ by have := hM hk; omega
      have hak_sub : TbeOp4927.a k ⊆ TbeOp4927.cover F As Bs := by
        intro x hx
        have hpos : (0 : ℤ) ≤ x := by have := TbeOp4927.one_le_of_mem_P hx; omega
        exact hsub (htAB hpos)
      have hfin : (TbeOp4927.a k).Finite := by
        refine (F.finite_toSet.union
          ((As.finite_toSet.biUnion fun j hj ↦
              TbeOp4927.finite_a_inter_a (fun (h : k = j) ↦ hk_not (h ▸ hj))).union
            (Bs.finite_toSet.biUnion fun j _ ↦ TbeOp4927.finite_a_inter_g k j))).subset
          fun x hx ↦ ?_
        have hxc := hak_sub hx
        simp only [TbeOp4927.cover, mem_union, Finset.mem_coe, mem_iUnion₂] at hxc
        rcases hxc with (hF | ⟨j, hj, hxj⟩) | ⟨j, hj, hxj⟩
        · exact Or.inl hF
        · exact Or.inr (Or.inl (mem_biUnion hj ⟨hx, hxj⟩))
        · exact Or.inr (Or.inr (mem_biUnion hj ⟨hx, hxj⟩))
      exact TbeOp4927.infinite_a k hfin
  have hdisj : Disjoint s t := disjoint_left.2 fun x hx1 hx2 ↦ by
    change TbeOp4927.val x < 0 at hx1
    change (0 : ℤ) ≤ TbeOp4927.val x at hx2
    omega
  have hunion : s ∪ t = Set.univ := by
    ext x
    change TbeOp4927.val x < 0 ∨ (0 : ℤ) ≤ TbeOp4927.val x ↔ True
    simp only [lt_or_ge]
  rcases hbi.partition_subsingleton s t hs_pre ht_pre hdisj hunion with hs1 | ht1
  · have heq := hs1 (show TbeOp4927.pt (-1) ∈ s by change (-1 : ℤ) < 0; omega)
      (show TbeOp4927.pt (-2) ∈ s by change (-2 : ℤ) < 0; omega)
    have heq' : (-1 : ℤ) = (-2 : ℤ) := congrArg TbeOp4927.val heq
    omega
  · have heq := ht1 (show TbeOp4927.pt 0 ∈ t by change (0 : ℤ) ≤ 0; omega)
      (show TbeOp4927.pt 1 ∈ t by change (0 : ℤ) ≤ 1; omega)
    have heq' : (0 : ℤ) = (1 : ℤ) := congrArg TbeOp4927.val heq
    omega

/-! ### 10. `uncountable-johnstone-dcpo` (`UncountableJohnstoneDcpo`) -/

/-- Helper: every nonempty Scott-open set of `UncountableJohnstone` contains `top γ` for all
sufficiently large `γ`. -/
private theorem uncountableJohnstone_exists_tail_top
    {U : Set TbeOp0427.UncountableJohnstone}
    (hUo : @IsOpen TbeOp0427.UncountableJohnstone TbeOp0427.UncountableJohnstone.scottTopology U)
    (hUne : U.Nonempty) :
    ∃ δ : OmegaOne, ∀ γ, δ ≤ γ → TbeOp0427.UncountableJohnstone.top γ ∈ U := by
  obtain ⟨x, hxU⟩ := hUne
  cases x with
  | fin α β =>
    exact ⟨β, fun γ hγ ↦ hUo.1 (TbeOp0427.UncountableJohnstone.fin α β) hxU
      (TbeOp0427.UncountableJohnstone.top γ) (Or.inr hγ)⟩
  | top α =>
    obtain ⟨β, hβU⟩ := TbeOp0427.UncountableJohnstone.exists_fin_mem_of_top_mem hUo hxU
    exact ⟨β, fun γ hγ ↦ hUo.1 (TbeOp0427.UncountableJohnstone.fin α β) hβU
      (TbeOp0427.UncountableJohnstone.top γ) (Or.inr hγ)⟩

/-- Helper: for any `δ : OmegaOne`, the set `{top α | δ < α} ∪ {fin α β | δ < α ∧ δ < β}` is
Scott-open in `UncountableJohnstone`. -/
private theorem uncountableJohnstone_isOpen_tail (δ : OmegaOne) :
    @IsOpen TbeOp0427.UncountableJohnstone TbeOp0427.UncountableJohnstone.scottTopology
      {x | match x with
        | .fin α β => δ < α ∧ δ < β
        | .top α => δ < α} := by
  refine ⟨fun x hx y hxy ↦ ?_, fun D hDne hDdir s hsLUB hs ↦ ?_⟩
  · cases x with
    | fin α β =>
      cases y with
      | fin α' β' => exact ⟨hxy.1 ▸ hx.1, lt_of_lt_of_le hx.2 hxy.2⟩
      | top γ =>
        rcases hxy with rfl | hle
        · exact hx.1
        · exact lt_of_lt_of_le hx.2 hle
    | top α =>
      cases y with
      | fin _ _ => exact False.elim hxy
      | top γ => exact hxy ▸ hx
  · by_cases htop : ∃ γ, TbeOp0427.UncountableJohnstone.top γ ∈ D
    · obtain ⟨γ, hγD⟩ := htop
      have hs_eq : s = TbeOp0427.UncountableJohnstone.top γ :=
        TbeOp0427.UncountableJohnstone.eq_top_of_top_le (hsLUB.1 hγD)
      exact ⟨TbeOp0427.UncountableJohnstone.top γ, hγD, hs_eq ▸ hs⟩
    · push Not at htop
      obtain ⟨x₀, hx₀D⟩ := hDne
      cases x₀ with
      | top γ => exact (htop γ hx₀D).elim
      | fin α₀ β₀ =>
        have hcol := TbeOp0427.UncountableJohnstone.directed_col hDdir htop hx₀D
        cases s with
        | fin α β =>
          have hα : α₀ = α := (hsLUB.1 hx₀D).1
          subst hα
          by_contra hnone
          push Not at hnone
          have hub : TbeOp0427.UncountableJohnstone.fin α₀ δ ∈ upperBounds D := by
            intro d hd
            obtain ⟨β', rfl⟩ := hcol d hd
            refine ⟨rfl, ?_⟩
            by_contra hgt
            exact Set.eq_empty_iff_forall_notMem.1 hnone
              (TbeOp0427.UncountableJohnstone.fin α₀ β') ⟨hd, hs.1, lt_of_not_ge hgt⟩
          exact not_lt_of_ge (hsLUB.2 hub).2 hs.2
        | top γ =>
          have hαγ : α₀ = γ := by
            by_contra hne
            have hub : TbeOp0427.UncountableJohnstone.top α₀ ∈ upperBounds D := by
              intro d hd
              obtain ⟨β', rfl⟩ := hcol d hd
              exact Or.inl rfl
            have htop := TbeOp0427.UncountableJohnstone.eq_top_of_top_le (hsLUB.2 hub)
            cases htop
            exact hne rfl
          subst hαγ
          by_contra hnone
          push Not at hnone
          have hub : TbeOp0427.UncountableJohnstone.fin α₀ δ ∈ upperBounds D := by
            intro d hd
            obtain ⟨β', rfl⟩ := hcol d hd
            refine ⟨rfl, ?_⟩
            by_contra hgt
            exact Set.eq_empty_iff_forall_notMem.1 hnone
              (TbeOp0427.UncountableJohnstone.fin α₀ β') ⟨hd, hs, lt_of_not_ge hgt⟩
          exact False.elim (hsLUB.2 hub)

/-- Helper: any subset of `{fin α ⊥ | α : OmegaOne}` is Scott-closed in `UncountableJohnstone`. -/
private theorem uncountableJohnstone_isClosed_fin_bot_set (S : Set OmegaOne) :
    @IsClosed TbeOp0427.UncountableJohnstone TbeOp0427.UncountableJohnstone.scottTopology
      {x | ∃ α ∈ S, x = TbeOp0427.UncountableJohnstone.fin α ⊥} := by
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  rw [← isOpen_compl_iff]
  change TopologyByExample.OpenProblems.SpmAndArxivSurveys.IsScottOpen _
  refine ⟨fun x hx y hxy hy ↦ hx ?_, fun D hDne hDdir s hsLUB hs ↦ ?_⟩
  · obtain ⟨α, hαS, rfl⟩ := hy
    cases x with
    | top _ => exact False.elim hxy
    | fin α' β' =>
      have hβ : β' = ⊥ := le_bot_iff.1 hxy.2
      exact ⟨α, hαS, by rw [hxy.1, hβ]⟩
  · by_contra hnone
    push Not at hnone
    obtain ⟨x₀, hx₀D⟩ := hDne
    have hx₀_mem : ∃ α ∈ S, x₀ = TbeOp0427.UncountableJohnstone.fin α ⊥ := by
      by_contra hnot; exact Set.eq_empty_iff_forall_notMem.1 hnone x₀ ⟨hx₀D, hnot⟩
    obtain ⟨α₀, hα₀S, rfl⟩ := hx₀_mem
    have hDsub : ∀ d ∈ D, d = TbeOp0427.UncountableJohnstone.fin α₀ ⊥ := by
      intro d hd
      obtain ⟨z, hzD, h0z, hdz⟩ := hDdir _ hx₀D d hd
      have hz_mem : ∃ α ∈ S, z = TbeOp0427.UncountableJohnstone.fin α ⊥ := by
        by_contra hnot; exact Set.eq_empty_iff_forall_notMem.1 hnone z ⟨hzD, hnot⟩
      obtain ⟨α', _, rfl⟩ := hz_mem
      have hαeq : α₀ = α' := h0z.1
      subst hαeq
      cases d with
      | top _ => exact False.elim hdz
      | fin α'' β'' =>
        have hβ : β'' = ⊥ := le_bot_iff.1 hdz.2
        rw [hdz.1, hβ]
    have hub : TbeOp0427.UncountableJohnstone.fin α₀ ⊥ ∈ upperBounds D := fun d hd ↦
      le_of_eq (hDsub d hd)
    have hle : s ≤ TbeOp0427.UncountableJohnstone.fin α₀ ⊥ := hsLUB.2 hub
    have hge : TbeOp0427.UncountableJohnstone.fin α₀ ⊥ ≤ s := hsLUB.1 hx₀D
    exact hs ⟨α₀, hα₀S, le_antisymm hle hge⟩

/-- `UncountableJohnstoneDcpo` has cardinality at most `2^𝔠`. -/
theorem uncountableJohnstone_cardLeTwoPowC : #UncountableJohnstoneDcpo ≤ 2 ^ 𝔠 := by
  let e : UncountableJohnstoneDcpo ≃ (OmegaOne × OmegaOne) ⊕ OmegaOne :=
    { toFun := fun x ↦ match x.val with
        | .fin α β => Sum.inl (α, β)
        | .top α => Sum.inr α
      invFun := fun x ↦ match x with
        | Sum.inl (α, β) => ⟨.fin α β⟩
        | Sum.inr α => ⟨.top α⟩
      left_inv := fun ⟨x⟩ ↦ by cases x <;> rfl
      right_inv := fun x ↦ by
        rcases x with ⟨α, β⟩ | α
        · rfl
        · rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  have hmul : #OmegaOne * #OmegaOne ≤ 𝔠 :=
    Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le mk_omegaOne_le_continuum
      mk_omegaOne_le_continuum
  have hadd : #OmegaOne * #OmegaOne + #OmegaOne ≤ 𝔠 :=
    Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hmul mk_omegaOne_le_continuum
  exact hadd.trans (Cardinal.cantor 𝔠).le

/-- `UncountableJohnstoneDcpo` is hyperconnected (every two nonempty open sets meet). -/
theorem uncountableJohnstone_hyperconnected : PreirreducibleSpace UncountableJohnstoneDcpo := by
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  have hUo' : @IsOpen TbeOp0427.UncountableJohnstone TbeOp0427.UncountableJohnstone.scottTopology
      (e '' U) := e.isOpenMap U hUo
  have hVo' : @IsOpen TbeOp0427.UncountableJohnstone TbeOp0427.UncountableJohnstone.scottTopology
      (e '' V) := e.isOpenMap V hVo
  obtain ⟨δ₁, hδ₁⟩ := uncountableJohnstone_exists_tail_top hUo'
    (by rcases hUne with ⟨x, _, hxU⟩; exact ⟨e x, x, hxU, rfl⟩)
  obtain ⟨δ₂, hδ₂⟩ := uncountableJohnstone_exists_tail_top hVo'
    (by rcases hVne with ⟨x, _, hxV⟩; exact ⟨e x, x, hxV, rfl⟩)
  let γ : OmegaOne := max δ₁ δ₂
  have h1 : TbeOp0427.UncountableJohnstone.top γ ∈ e '' U := hδ₁ γ (le_max_left _ _)
  have h2 : TbeOp0427.UncountableJohnstone.top γ ∈ e '' V := hδ₂ γ (le_max_right _ _)
  refine ⟨⟨.top γ⟩, trivial, ?_, ?_⟩
  · obtain ⟨x, hxU, hxe⟩ := h1
    have hxeq : x = ⟨.top γ⟩ := e.injective hxe
    exact hxeq ▸ hxU
  · obtain ⟨x, hxV, hxe⟩ := h2
    have hxeq : x = ⟨.top γ⟩ := e.injective hxe
    exact hxeq ▸ hxV

/-- `UncountableJohnstoneDcpo` is not ultraconnected: `{fin ⊥ ⊥}` and `{fin (succ ⊥) ⊥}` are
disjoint nonempty closed sets. -/
theorem uncountableJohnstone_not_ultraconnected :
    ¬ UltraconnectedSpace UncountableJohnstoneDcpo := by
  intro hul
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let a : UncountableJohnstoneDcpo := ⟨.fin ⊥ ⊥⟩
  let b : UncountableJohnstoneDcpo := ⟨.fin (Order.succ ⊥) ⊥⟩
  have hca : IsClosed ({a} : Set UncountableJohnstoneDcpo) := by
    have heq : ({a} : Set UncountableJohnstoneDcpo) =
        UncountableJohnstoneDcpo.homeomorphVal ⁻¹'
          {x | ∃ α ∈ ({⊥} : Set OmegaOne), x = TbeOp0427.UncountableJohnstone.fin α ⊥} := by
      ext ⟨x⟩; simp only [mem_singleton_iff, UncountableJohnstoneDcpo.mk.injEq,
          UncountableJohnstoneDcpo.homeomorphVal, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
          exists_eq_left, ofPred_eq_eq_singleton, mem_preimage, a]
    rw [heq]
    exact (uncountableJohnstone_isClosed_fin_bot_set {⊥}).preimage
      UncountableJohnstoneDcpo.homeomorphVal.continuous
  have hcb : IsClosed ({b} : Set UncountableJohnstoneDcpo) := by
    have heq : ({b} : Set UncountableJohnstoneDcpo) =
        UncountableJohnstoneDcpo.homeomorphVal ⁻¹'
          {x | ∃ α ∈ ({Order.succ ⊥} : Set OmegaOne),
            x = TbeOp0427.UncountableJohnstone.fin α ⊥} := by
      ext ⟨x⟩; simp only [mem_singleton_iff, UncountableJohnstoneDcpo.mk.injEq,
          UncountableJohnstoneDcpo.homeomorphVal, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
          exists_eq_left, ofPred_eq_eq_singleton, mem_preimage, b]
    rw [heq]
    exact (uncountableJohnstone_isClosed_fin_bot_set {Order.succ ⊥}).preimage
      UncountableJohnstoneDcpo.homeomorphVal.continuous
  obtain ⟨x, hxa, hxb⟩ := hul.closure_inter_closure_nonempty a b
  rw [hca.closure_eq] at hxa
  rw [hcb.closure_eq] at hxb
  have hxa' : x = a := mem_singleton_iff.1 hxa
  have hxb' : x = b := mem_singleton_iff.1 hxb
  have hab : a = b := hxa'.symm.trans hxb'
  have h01 : (⊥ : OmegaOne) = Order.succ ⊥ :=
    (TbeOp0427.UncountableJohnstone.fin.inj (congrArg UncountableJohnstoneDcpo.val hab)).1
  exact (ne_of_lt (Order.lt_succ (⊥ : OmegaOne))) h01

/-- `UncountableJohnstoneDcpo` is not normal: `{fin ⊥ ⊥}` and `{fin (succ ⊥) ⊥}` are disjoint
closed sets, yet any two nonempty open sets meet. -/
theorem uncountableJohnstone_not_normal : ¬ NormalSpace UncountableJohnstoneDcpo := by
  intro hn
  have hpre : PreirreducibleSpace UncountableJohnstoneDcpo := uncountableJohnstone_hyperconnected
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let a : UncountableJohnstoneDcpo := ⟨.fin ⊥ ⊥⟩
  let b : UncountableJohnstoneDcpo := ⟨.fin (Order.succ ⊥) ⊥⟩
  have hca : IsClosed ({a} : Set UncountableJohnstoneDcpo) := by
    have heq : ({a} : Set UncountableJohnstoneDcpo) =
        UncountableJohnstoneDcpo.homeomorphVal ⁻¹'
          {x | ∃ α ∈ ({⊥} : Set OmegaOne), x = TbeOp0427.UncountableJohnstone.fin α ⊥} := by
      ext ⟨x⟩; simp only [mem_singleton_iff, UncountableJohnstoneDcpo.mk.injEq,
          UncountableJohnstoneDcpo.homeomorphVal, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
          exists_eq_left, ofPred_eq_eq_singleton, mem_preimage, a]
    rw [heq]
    exact (uncountableJohnstone_isClosed_fin_bot_set {⊥}).preimage
      UncountableJohnstoneDcpo.homeomorphVal.continuous
  have hcb : IsClosed ({b} : Set UncountableJohnstoneDcpo) := by
    have heq : ({b} : Set UncountableJohnstoneDcpo) =
        UncountableJohnstoneDcpo.homeomorphVal ⁻¹'
          {x | ∃ α ∈ ({Order.succ ⊥} : Set OmegaOne),
            x = TbeOp0427.UncountableJohnstone.fin α ⊥} := by
      ext ⟨x⟩; simp only [mem_singleton_iff, UncountableJohnstoneDcpo.mk.injEq,
          UncountableJohnstoneDcpo.homeomorphVal, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
          exists_eq_left, ofPred_eq_eq_singleton, mem_preimage, b]
    rw [heq]
    exact (uncountableJohnstone_isClosed_fin_bot_set {Order.succ ⊥}).preimage
      UncountableJohnstoneDcpo.homeomorphVal.continuous
  have hdisj : Disjoint ({a} : Set UncountableJohnstoneDcpo) {b} := by
    rw [disjoint_singleton]
    intro h
    have h01 : (⊥ : OmegaOne) = Order.succ ⊥ :=
      (TbeOp0427.UncountableJohnstone.fin.inj (congrArg UncountableJohnstoneDcpo.val h)).1
    exact (ne_of_lt (Order.lt_succ (⊥ : OmegaOne))) h01
  obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := hn.normal {a} {b} hca hcb hdisj
  obtain ⟨x, _, hxU, hxV⟩ :=
    hpre.isPreirreducible_univ U V hUo hVo ⟨a, trivial, haU rfl⟩ ⟨b, trivial, hbV rfl⟩
  exact hUV.ne_of_mem hxU hxV rfl

/-- Helper: if `x.val ≤ y.val` in `UncountableJohnstone` and both lie in an open set `U`, then
there is a continuous path from `x` to `y` staying inside `U`. -/
private theorem uncountableJohnstone_joinedIn_of_le {U : Set UncountableJohnstoneDcpo}
    (hUo : IsOpen U) {x y : UncountableJohnstoneDcpo} (hxU : x ∈ U) (hxy : x.val ≤ y.val) :
    JoinedIn U x y := by
  classical
  let γ : unitInterval → UncountableJohnstoneDcpo := fun t ↦ if t = 0 then x else y
  have hγ_cont : Continuous γ := by
    rw [continuous_def]
    intro W hWo
    have hWup : ∀ a b : UncountableJohnstoneDcpo, a ∈ W → a.val ≤ b.val → b ∈ W := by
      intro a b haW hab
      let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
        TbeOp0427.UncountableJohnstone.scottTopology
      have hWo' : TopologyByExample.OpenProblems.SpmAndArxivSurveys.IsScottOpen
          (UncountableJohnstoneDcpo.homeomorphVal '' W) :=
        UncountableJohnstoneDcpo.homeomorphVal.isOpenMap W hWo
      obtain ⟨c, hcW, hcb⟩ := hWo'.1 a.val ⟨a, haW, rfl⟩ b.val hab
      exact (UncountableJohnstoneDcpo.homeomorphVal.injective hcb) ▸ hcW
    by_cases hxW : x ∈ W
    · have hyW : y ∈ W := hWup x y hxW hxy
      have : γ ⁻¹' W = Set.univ := by
        ext t; simp only [mem_preimage, mem_univ, iff_true, γ]; split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · by_cases hyW : y ∈ W
      · have : γ ⁻¹' W = ({(0 : unitInterval)} : Set unitInterval)ᶜ := by
          ext t; simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, γ]
          split_ifs with ht <;> simp [ht, hxW, hyW]
        rw [this]; exact isClosed_singleton.isOpen_compl
      · have : γ ⁻¹' W = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false, γ]
          split_ifs <;> assumption
        rw [this]; exact isOpen_empty
  refine ⟨⟨⟨γ, hγ_cont⟩, by simp [γ], by simp [γ]⟩, fun t ↦ ?_⟩
  dsimp only [Path.coe_mk_mk, ContinuousMap.coe_mk, γ]
  split_ifs
  · exact hxU
  · let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
      TbeOp0427.UncountableJohnstone.scottTopology
    have hUo' : TopologyByExample.OpenProblems.SpmAndArxivSurveys.IsScottOpen
        (UncountableJohnstoneDcpo.homeomorphVal '' U) :=
      UncountableJohnstoneDcpo.homeomorphVal.isOpenMap U hUo
    obtain ⟨c, hcU, hcy⟩ := hUo'.1 x.val ⟨x, hxU, rfl⟩ y.val hxy
    exact (UncountableJohnstoneDcpo.homeomorphVal.injective hcy) ▸ hcU

/-- Every open set of `UncountableJohnstoneDcpo` is path-preconnected. -/
private theorem uncountableJohnstone_isPathConnected_of_isOpen {U : Set UncountableJohnstoneDcpo}
    (hUo : IsOpen U) {x y : UncountableJohnstoneDcpo} (hxU : x ∈ U) (hyU : y ∈ U) :
    JoinedIn U x y := by
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  have hUo' : TopologyByExample.OpenProblems.SpmAndArxivSurveys.IsScottOpen
      (UncountableJohnstoneDcpo.homeomorphVal '' U) :=
    UncountableJohnstoneDcpo.homeomorphVal.isOpenMap U hUo
  have hto_top : ∀ z ∈ U, ∃ β : OmegaOne, ∀ γ, β ≤ γ →
      JoinedIn U z ⟨.top γ⟩ := by
    intro z hzU
    rcases z with ⟨zval⟩
    cases zval with
    | fin α β =>
      exact ⟨β, fun γ hγ ↦ uncountableJohnstone_joinedIn_of_le hUo hzU (Or.inr hγ)⟩
    | top α =>
      obtain ⟨β, hβU⟩ := TbeOp0427.UncountableJohnstone.exists_fin_mem_of_top_mem hUo'
        ⟨⟨.top α⟩, hzU, rfl⟩
      obtain ⟨w, hwU, hwe⟩ := hβU
      have hfinU : (⟨.fin α β⟩ : UncountableJohnstoneDcpo) ∈ U :=
        (UncountableJohnstoneDcpo.homeomorphVal.injective hwe) ▸ hwU
      refine ⟨β, fun γ hγ ↦ ?_⟩
      exact (uncountableJohnstone_joinedIn_of_le (y := ⟨.top α⟩) hUo hfinU (Or.inl rfl)).symm.trans
        (uncountableJohnstone_joinedIn_of_le (y := ⟨.top γ⟩) hUo hfinU (Or.inr hγ))
  obtain ⟨β₁, hβ₁⟩ := hto_top x hxU
  obtain ⟨β₂, hβ₂⟩ := hto_top y hyU
  let γ : OmegaOne := max β₁ β₂
  exact (hβ₁ γ (le_max_left _ _)).trans (hβ₂ γ (le_max_right _ _)).symm

/-- `UncountableJohnstoneDcpo` is path-connected. -/
theorem uncountableJohnstone_pathConnected : PathPreconnectedSpace UncountableJohnstoneDcpo where
  joined _ _ := (joinedIn_univ.1
    (uncountableJohnstone_isPathConnected_of_isOpen isOpen_univ trivial trivial))

/-- `UncountableJohnstoneDcpo` is locally path-connected: every open set is path-connected. -/
theorem uncountableJohnstone_locallyPathConnected :
    LocallyPathConnectedSpace UncountableJohnstoneDcpo where
  path_connected_basis x := by
    refine ⟨fun U ↦ ?_⟩
    constructor
    · intro hU
      obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
      refine ⟨V, ⟨hVo.mem_nhds hxV, ?_⟩, hVU⟩
      exact ⟨x, hxV, fun y hyV ↦ uncountableJohnstone_isPathConnected_of_isOpen hVo hxV hyV⟩
    · rintro ⟨V, ⟨hVn, _⟩, hVU⟩
      exact mem_of_superset hVn hVU

/-- Helper: there is no injective continuous map from `[0, 1]` into `UncountableJohnstoneDcpo`. -/
private theorem uncountableJohnstone_no_injective_continuous
    (f : unitInterval → UncountableJohnstoneDcpo) (hf_cont : Continuous f)
    (hf_inj : Function.Injective f) : False := by
  classical
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  let g : unitInterval → TbeOp0427.UncountableJohnstone := e ∘ f
  have hg_cont : Continuous g := e.continuous.comp hf_cont
  have hg_inj : Function.Injective g := e.injective.comp hf_inj
  have hK'c : IsCompact (range g) := isCompact_range hg_cont
  have hcols :
      {α : OmegaOne | ∃ β : OmegaOne, TbeOp0427.UncountableJohnstone.fin α β ∈ range g}.Finite :=
    TbeOp0427.UncountableJohnstone.finite_cols hK'c
  -- Step 1: For each column `α`, `{t | ∃ β, g t = fin α β}` is countable (by second countability
  -- of `[0, 1]` and pigeonhole on a countable basis).
  obtain ⟨ℬ, hℬ_cnt, _, hℬ_basis⟩ := TopologicalSpace.exists_countable_basis unitInterval
  have hcol_cnt : ∀ α : OmegaOne,
      {t : unitInterval | ∃ β, g t = TbeOp0427.UncountableJohnstone.fin α β}.Countable := by
    intro α
    by_contra hunc
    let S : Set OmegaOne := {β | ∃ t : unitInterval, g t = TbeOp0427.UncountableJohnstone.fin α β}
    have hS_unc : ¬ S.Countable := by
      intro hSc
      apply hunc
      have hsub : {t : unitInterval | ∃ β, g t = TbeOp0427.UncountableJohnstone.fin α β} =
          g ⁻¹' ((TbeOp0427.UncountableJohnstone.fin α) '' S) := by
        ext t
        constructor
        · rintro ⟨β, hβ⟩
          exact ⟨β, ⟨t, hβ⟩, hβ.symm⟩
        · rintro ⟨β, _, hβ⟩
          exact ⟨β, hβ.symm⟩
      rw [hsub]
      exact (hSc.image _).preimage hg_inj
    have hnext_ex : ∀ γ : S, (S ∩ Set.Ioi γ.val).Nonempty := by
      intro γ
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      apply hS_unc
      refine (OmegaOne.countable_Iio (Order.succ γ.val)).mono fun β hβS ↦ ?_
      have hle : β ≤ γ.val := by
        by_contra hgt
        exact Set.eq_empty_iff_forall_notMem.1 hempty β ⟨hβS, lt_of_not_ge hgt⟩
      exact Order.lt_succ_of_le hle
    let next : S → OmegaOne := fun γ ↦
      WellFounded.min wellFounded_lt (S ∩ Set.Ioi γ.val) (hnext_ex γ)
    have hnext_mem : ∀ γ : S, next γ ∈ S := fun γ ↦
      (WellFounded.min_mem wellFounded_lt (S ∩ Set.Ioi γ.val) (hnext_ex γ)).1
    have hnext_gt : ∀ γ : S, γ.val < next γ := fun γ ↦
      (WellFounded.min_mem wellFounded_lt (S ∩ Set.Ioi γ.val) (hnext_ex γ)).2
    have hnext_le : ∀ (γ : S) (β : OmegaOne), β ∈ S → γ.val < β → next γ ≤ β := fun γ β hβ hlt ↦
      not_lt.1 (WellFounded.not_lt_min wellFounded_lt (S ∩ Set.Ioi γ.val) ⟨hβ, hlt⟩)
    -- For each `γ ∈ S`, pick `t_γ` with `g t_γ = fin α (next γ)` and a basic open `B_γ ∈ ℬ`
    -- containing `t_γ` and contained in `g⁻¹((↓(fin α γ))ᶜ)`.
    have hB_ex : ∀ γ : S, ∃ B ∈ ℬ, ∃ t : unitInterval,
        g t = TbeOp0427.UncountableJohnstone.fin α (next γ) ∧
        t ∈ B ∧ B ⊆ g ⁻¹' {x | x ≤ TbeOp0427.UncountableJohnstone.fin α γ.val}ᶜ := by
      intro γ
      obtain ⟨t, ht⟩ := hnext_mem γ
      have hopen : IsOpen (g ⁻¹' {x | x ≤ TbeOp0427.UncountableJohnstone.fin α γ.val}ᶜ) :=
        ((TbeOp0427.UncountableJohnstone.isClosed_Iic _).isOpen_compl).preimage hg_cont
      have ht_mem : t ∈ g ⁻¹' {x | x ≤ TbeOp0427.UncountableJohnstone.fin α γ.val}ᶜ := by
        intro hle
        rw [ht] at hle
        exact not_lt_of_ge hle.2 (hnext_gt γ)
      obtain ⟨B, hBℬ, htB, hBsub⟩ := hℬ_basis.exists_subset_of_mem_open ht_mem hopen
      exact ⟨B, hBℬ, t, ht, htB, hBsub⟩
    choose B hBℬ t ht_eq htB hBsub using hB_ex
    -- Since `S` is uncountable and `ℬ` is countable, `γ ↦ ⟨B γ, hBℬ γ⟩` is not injective.
    have hnot_inj : ¬ Function.Injective (fun γ : S ↦ (⟨B γ, hBℬ γ⟩ : ℬ)) := by
      intro hinj
      have : Countable ℬ := hℬ_cnt.to_subtype
      exact hS_unc (Set.countable_coe_iff.1 (Function.Injective.countable hinj))
    unfold Function.Injective at hnot_inj
    push Not at hnot_inj
    obtain ⟨γ₁, γ₂, hBeq, hne⟩ := hnot_inj
    have hBeq' : B γ₁ = B γ₂ := congrArg Subtype.val hBeq
    wlog hlt : γ₁.val < γ₂.val generalizing γ₁ γ₂
    · exact this γ₂ γ₁ hBeq.symm hne.symm hBeq'.symm
        (lt_of_le_of_ne (not_lt.1 hlt) (fun h ↦ hne (Subtype.ext h.symm)))
    have hle : next γ₁ ≤ γ₂.val := hnext_le γ₁ γ₂.val γ₂.property hlt
    have hmem2 : t γ₁ ∈ B γ₂ := hBeq' ▸ htB γ₁
    have hnotle := hBsub γ₂ hmem2
    exact hnotle (by rw [ht_eq γ₁]; exact ⟨rfl, hle⟩)
  -- Step 2: The set `A` of all points mapping to `fin` elements is countable.
  let A : Set unitInterval := {t | ∃ α β, g t = TbeOp0427.UncountableJohnstone.fin α β}
  have hA_cnt : A.Countable := by
    have hsub : A ⊆ ⋃ α ∈ {α : OmegaOne |
        ∃ β : OmegaOne, TbeOp0427.UncountableJohnstone.fin α β ∈ range g},
        {t : unitInterval | ∃ β, g t = TbeOp0427.UncountableJohnstone.fin α β} := by
      rintro t ⟨α, β, ht⟩
      exact mem_iUnion₂.2 ⟨α, ⟨β, t, ht⟩, β, ht⟩
    exact (hcols.countable.biUnion fun α _ ↦ hcol_cnt α).mono hsub
  -- Step 3: `Aᶜ` is uncountable in the second-countable T1 space `[0, 1]`, so it has a
  -- non-isolated point `x ∈ Aᶜ`, hence an infinite convergent sequence in `Aᶜ` converging to `x`.
  have hAc_unc : ¬ Aᶜ.Countable := by
    intro hAcc
    have huniv : (Set.univ : Set unitInterval).Countable := by
      rw [← Set.union_compl_self A]; exact hA_cnt.union hAcc
    have hcc : #unitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 huniv)
    have hIcc : 𝔠 ≤ #unitInterval := by
      have : #(Set.Icc (0 : ℝ) 1) = 𝔠 := Cardinal.mk_Icc_real zero_lt_one
      exact this.ge
    exact not_lt_of_ge hcc (Cardinal.aleph0_lt_continuum.trans_le hIcc)
  have hex_acc : ∃ x ∈ Aᶜ, ∀ ε : ℝ, 0 < ε →
      ((Aᶜ ∩ {y : unitInterval | dist y.val x.val < ε}) \ {x}).Nonempty := by
    by_contra hall
    push Not at hall
    -- Every `x ∈ Aᶜ` has a basic open `B ∈ ℬ` with `B ∩ Aᶜ = {x}`, contradicting uncountability.
    have hiso : ∀ x : ↑Aᶜ, ∃ B ∈ ℬ, x.val ∈ B ∧ B ∩ Aᶜ = {x.val} := by
      intro x
      obtain ⟨ε, hε, hempty⟩ := hall x.val x.property
      have hopen : IsOpen {y : unitInterval | dist y.val x.val < ε} :=
        isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const
      obtain ⟨B, hBℬ, hxB, hBsub⟩ :=
        hℬ_basis.exists_subset_of_mem_open (show x.val ∈ {y : unitInterval | dist y.val x.val < ε}
          by simp only [mem_ofPred_eq, dist_self, hε]) hopen
      refine ⟨B, hBℬ, hxB, subset_antisymm (fun y ⟨hyB, hyAc⟩ ↦ ?_)
        (singleton_subset_iff.2 ⟨hxB, x.property⟩)⟩
      by_contra hne
      exact Set.eq_empty_iff_forall_notMem.1 hempty y ⟨⟨hyAc, hBsub hyB⟩, hne⟩
    choose B hBℬ hxB hBeq using hiso
    have hinj : Function.Injective (fun x : ↑Aᶜ ↦ (⟨B x, hBℬ x⟩ : ℬ)) := by
      intro x₁ x₂ h
      have h1 : B x₁ = B x₂ := congrArg Subtype.val h
      have hmem : x₁.val ∈ ({x₂.val} : Set unitInterval) := by
        rw [← hBeq x₂, ← h1]; exact ⟨hxB x₁, x₁.property⟩
      exact Subtype.ext (mem_singleton_iff.1 hmem)
    have : Countable ℬ := hℬ_cnt.to_subtype
    exact hAc_unc (Set.countable_coe_iff.1 (Function.Injective.countable hinj))
  obtain ⟨x, hxAc, hx_acc⟩ := hex_acc
  -- Construct a strictly decreasing distance sequence `seq : ℕ → unitInterval` in `Aᶜ` converging
  -- to `x`, so `K = insert x (range seq)` is compact, infinite, and contained in `Aᶜ`.
  have hstep : ∀ (δ : ℝ), 0 < δ → ∃ y ∈ Aᶜ, 0 < dist y.val x.val ∧ dist y.val x.val < δ := by
    intro δ hδ
    obtain ⟨y, ⟨hyAc, hydist⟩, hyne⟩ := hx_acc δ hδ
    refine ⟨y, hyAc, ?_, hydist⟩
    exact dist_pos.2 fun h ↦ hyne (Subtype.ext h)
  let step : ∀ (n : ℕ) (prev : {y : unitInterval // y ∈ Aᶜ ∧ 0 < dist y.val x.val}),
      {y : unitInterval // y ∈ Aᶜ ∧ 0 < dist y.val x.val ∧
        dist y.val x.val < min (1 / ((n : ℝ) + 2)) (dist prev.val.val x.val)} := fun n prev ↦
    let δ := min (1 / ((n : ℝ) + 2)) (dist prev.val.val x.val)
    have hδ : 0 < δ := lt_min (by positivity) prev.property.2
    let h := hstep δ hδ
    ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2⟩
  let buildSeq : ℕ → {y : unitInterval // y ∈ Aᶜ ∧ 0 < dist y.val x.val} := fun n ↦
    Nat.rec
      (let h := hstep 1 zero_lt_one; ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1⟩)
      (fun k prev ↦ let r := step k prev; ⟨r.val, r.property.1, r.property.2.1⟩)
      n
  let seq : ℕ → unitInterval := fun n ↦ (buildSeq n).val
  have hseq_Ac : ∀ n, seq n ∈ Aᶜ := fun n ↦ (buildSeq n).property.1
  have hseq_step : ∀ n, dist (seq (n + 1)).val x.val <
      min (1 / ((n : ℝ) + 2)) (dist (seq n).val x.val) :=
    fun n ↦ (step n (buildSeq n)).property.2.2
  have hseq_dec : StrictAnti fun n ↦ dist (seq n).val x.val :=
    strictAnti_nat_of_succ_lt fun n ↦ lt_of_lt_of_le (hseq_step n) (min_le_right _ _)
  have hseq_inj : Function.Injective seq := fun a b h ↦
    hseq_dec.injective (by simp only [h])
  have hseq_tendsto : Tendsto seq atTop (𝓝 x) := by
    rw [tendsto_subtype_rng, Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    refine ⟨N + 1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ m =>
      have hle : dist (seq (m + 1)).val x.val < 1 / ((m : ℝ) + 2) :=
        lt_of_lt_of_le (hseq_step m) (min_le_left _ _)
      have hNlt : (N : ℝ) < (m : ℝ) + 2 := by exact_mod_cast (show N < m + 2 by omega)
      have h1 : 1 / ((m : ℝ) + 2) < ε := by
        rw [div_lt_iff₀ (by positivity)]
        have : 1 < (N : ℝ) * ε := (div_lt_iff₀ hε).1 hN
        nlinarith
      exact hle.trans h1
  let K : Set unitInterval := insert x (range seq)
  have hKc : IsCompact K := hseq_tendsto.isCompact_insert_range
  have hK_nofin : ∀ α β, TbeOp0427.UncountableJohnstone.fin α β ∈ g '' K →
      TbeOp0427.UncountableJohnstone.fin α β ∈ (∅ : Set TbeOp0427.UncountableJohnstone) := by
    rintro α β ⟨s, hsK, hsg⟩
    have hsAc : s ∈ Aᶜ := by
      rcases hsK with hsx | ⟨n, rfl⟩
      · exact hsx ▸ hxAc
      · exact hseq_Ac n
    exact hsAc ⟨α, β, hsg⟩
  have hK_img_fin : (g '' K).Finite := by
    have h1 := TbeOp0427.UncountableJohnstone.finite_diff_of_no_fin
      (hKc.image hg_cont) isOpen_empty hK_nofin
    simpa only [sdiff_empty] using h1
  have hK_fin : K.Finite := Set.Finite.of_finite_image hK_img_fin hg_inj.injOn
  exact (Set.infinite_range_of_injective hseq_inj) (hK_fin.subset (subset_insert x _))

/-- `UncountableJohnstoneDcpo` is not injectively path connected: no injective continuous map from
`[0, 1]` exists. -/
theorem uncountableJohnstone_not_injectivelyPathConnected : ¬ InjectivelyPathConnectedSpace
    UncountableJohnstoneDcpo := by
  intro harc
  let a : UncountableJohnstoneDcpo := ⟨.top ⊥⟩
  let b : UncountableJohnstoneDcpo := ⟨.top (Order.succ ⊥)⟩
  have hab : a ≠ b := fun h ↦
    (ne_of_lt (Order.lt_succ (⊥ : OmegaOne)))
      (TbeOp0427.UncountableJohnstone.top.inj (congrArg UncountableJohnstoneDcpo.val h))
  obtain ⟨p, hp_inj⟩ := harc.exists_injective_path a b hab
  exact uncountableJohnstone_no_injective_continuous p p.continuous hp_inj

/-- `UncountableJohnstoneDcpo` is not locally injectively path connected: it has no injective path
at all. -/
theorem uncountableJohnstone_not_locallyInjectivelyPathConnected :
    ¬ LocallyInjectivelyPathConnectedSpace UncountableJohnstoneDcpo := by
  intro hloc
  obtain ⟨U, hUo, hmem, -, hUarc⟩ :=
    hloc.exists_open ⟨.top ⊥⟩ Set.univ isOpen_univ trivial
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  obtain ⟨δ, hδ⟩ := uncountableJohnstone_exists_tail_top (e.isOpenMap U hUo)
    ⟨.top ⊥, ⟨.top ⊥⟩, hmem, rfl⟩
  have h1 : (⟨.top δ⟩ : UncountableJohnstoneDcpo) ∈ U := by
    obtain ⟨x, hxU, hxe⟩ := hδ δ le_rfl
    exact (e.injective hxe) ▸ hxU
  have h2 : (⟨.top (Order.succ δ)⟩ : UncountableJohnstoneDcpo) ∈ U := by
    obtain ⟨x, hxU, hxe⟩ := hδ (Order.succ δ) (Order.lt_succ δ).le
    exact (e.injective hxe) ▸ hxU
  have hne : (⟨⟨.top δ⟩, h1⟩ : U) ≠ ⟨⟨.top (Order.succ δ)⟩, h2⟩ := fun h ↦
    (ne_of_lt (Order.lt_succ δ))
      (TbeOp0427.UncountableJohnstone.top.inj
        (congrArg (fun z : U ↦ z.val.val) h))
  obtain ⟨p, hp_inj⟩ := hUarc.exists_injective_path ⟨⟨.top δ⟩, h1⟩ ⟨⟨.top (Order.succ δ)⟩, h2⟩ hne
  exact uncountableJohnstone_no_injective_continuous (Subtype.val ∘ p)
    (continuous_subtypeVal.comp p.continuous) (Subtype.val_injective.comp hp_inj)

/-- `UncountableJohnstoneDcpo` is not separable: any countable set has bounded coordinates, hence
misses a nonempty Scott-open tail. -/
theorem uncountableJohnstone_not_separable : ¬ SeparableSpace UncountableJohnstoneDcpo := by
  intro hsep
  obtain ⟨D, hDc, hDd⟩ := hsep.exists_countable_dense
  let coords : Set OmegaOne :=
    {α | (∃ β, (⟨.fin α β⟩ : UncountableJohnstoneDcpo) ∈ D) ∨
      (∃ β, (⟨.fin β α⟩ : UncountableJohnstoneDcpo) ∈ D) ∨
      (⟨.top α⟩ : UncountableJohnstoneDcpo) ∈ D}
  have hcoords_cnt : coords.Countable := by
    let p1 : UncountableJohnstoneDcpo → OmegaOne := fun x ↦ match x.val with
      | .fin α _ => α | .top α => α
    let p2 : UncountableJohnstoneDcpo → OmegaOne := fun x ↦ match x.val with
      | .fin _ β => β | .top α => α
    refine ((hDc.image p1).union (hDc.image p2)).mono fun α hα ↦ ?_
    rcases hα with ⟨β, h⟩ | ⟨β, h⟩ | h
    · exact Or.inl ⟨⟨.fin α β⟩, h, rfl⟩
    · exact Or.inr ⟨⟨.fin β α⟩, h, rfl⟩
    · exact Or.inl ⟨⟨.top α⟩, h, rfl⟩
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable hcoords_cnt
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let U : Set UncountableJohnstoneDcpo := UncountableJohnstoneDcpo.homeomorphVal ⁻¹'
    {x | match x with | .fin α β => δ < α ∧ δ < β | .top α => δ < α}
  have hUo : IsOpen U :=
    (uncountableJohnstone_isOpen_tail δ).preimage UncountableJohnstoneDcpo.homeomorphVal.continuous
  have hUne : U.Nonempty := ⟨⟨.top (Order.succ δ)⟩, Order.lt_succ δ⟩
  obtain ⟨x, hxU, hxD⟩ := hDd.inter_open_nonempty U hUo hUne
  rcases x with ⟨xval⟩
  cases xval with
  | fin α β => exact not_lt_of_ge (hδ (Or.inl ⟨β, hxD⟩)) hxU.1
  | top α => exact not_lt_of_ge (hδ (Or.inr (Or.inr hxD))) hxU

/-- `UncountableJohnstoneDcpo` is not Lindelöf: the open sets `U α = {fin γ ⊥ | γ ≠ α}ᶜ` form an
open cover with no countable subcover. -/
theorem uncountableJohnstone_not_lindelof : ¬ LindelofSpace UncountableJohnstoneDcpo := by
  intro hlind
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let U : OmegaOne → Set UncountableJohnstoneDcpo := fun α ↦
    (UncountableJohnstoneDcpo.homeomorphVal ⁻¹'
      {x | ∃ γ ∈ ({α}ᶜ : Set OmegaOne), x = TbeOp0427.UncountableJohnstone.fin γ ⊥})ᶜ
  have hUo : ∀ α, IsOpen (U α) := fun α ↦
    ((uncountableJohnstone_isClosed_fin_bot_set {α}ᶜ).preimage
      UncountableJohnstoneDcpo.homeomorphVal.continuous).isOpen_compl
  have hcov : Set.univ ⊆ ⋃ α, U α := by
    intro ⟨x⟩ _
    cases x with
    | top γ =>
      refine mem_iUnion.2 ⟨⊥, ?_⟩
      rintro ⟨_, _, h⟩; cases h
    | fin α β =>
      refine mem_iUnion.2 ⟨α, ?_⟩
      rintro ⟨γ, hγne, h⟩
      cases h
      exact hγne rfl
  obtain ⟨t, htc, htcov⟩ :=
    (isLindelof_iff_countable_subcover.1 (isLindelof_univ_iff.2 hlind)) U hUo hcov
  have huniv : t = Set.univ := by
    ext α
    simp only [mem_univ, iff_true]
    obtain ⟨β, hβt, hmem⟩ :=
      mem_iUnion₂.1 (htcov (mem_univ (⟨.fin α ⊥⟩ : UncountableJohnstoneDcpo)))
    by_cases hαβ : α = β
    · exact hαβ ▸ hβt
    · exfalso; exact hmem ⟨α, hαβ, rfl⟩
  exact not_countable (α := OmegaOne) (countable_univ_iff.1 (huniv ▸ htc))

/-- `UncountableJohnstoneDcpo` is not limit-point compact: `{fin (n : ω₁) ⊥ | n : ℕ}` is an
infinite closed discrete subset. -/
theorem uncountableJohnstone_not_limitPointCompact :
    ¬ (∀ s : Set UncountableJohnstoneDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro hlpc
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let emb : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ prev ↦ Order.succ prev) n
  have hemb_mono : StrictMono emb := strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (emb n)
  let s : Set UncountableJohnstoneDcpo := range fun n ↦ ⟨.fin (emb n) ⊥⟩
  have hs_inf : s.Infinite := Set.infinite_range_of_injective fun a b h ↦
    hemb_mono.injective
      (TbeOp0427.UncountableJohnstone.fin.inj
        (congrArg UncountableJohnstoneDcpo.val h)).1
  obtain ⟨x, hxacc⟩ := hlpc s hs_inf
  -- Every subset of `s` is closed! So `s \ {x}` is closed, hence `(s \ {x})ᶜ` is an open
  -- neighbourhood of `x` meeting `s` in at most `{x}`, contradicting `AccPt x (𝓟 s)`.
  let S : Set OmegaOne := {α | (⟨.fin α ⊥⟩ : UncountableJohnstoneDcpo) ∈ s \ {x}}
  have hcl : IsClosed (s \ {x}) := by
    have heq : s \ {x} = UncountableJohnstoneDcpo.homeomorphVal ⁻¹'
        {y | ∃ α ∈ S, y = TbeOp0427.UncountableJohnstone.fin α ⊥} := by
      ext y
      constructor
      · rintro ⟨⟨n, rfl⟩, hne⟩
        exact ⟨emb n, ⟨⟨n, rfl⟩, hne⟩, rfl⟩
      · rintro ⟨α, hαS, hy⟩
        have hy' : y = ⟨.fin α ⊥⟩ := by cases y; exact congrArg UncountableJohnstoneDcpo.mk hy
        exact hy' ▸ hαS
    rw [heq]
    exact (uncountableJohnstone_isClosed_fin_bot_set S).preimage
      UncountableJohnstoneDcpo.homeomorphVal.continuous
  obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ :=
    accPt_iff_nhds.1 hxacc (s \ {x})ᶜ (hcl.isOpen_compl.mem_nhds (by simp))
  exact hy1 ⟨hy2, hy3⟩

/-- `UncountableJohnstoneDcpo` is not weakly locally compact: every nonempty open set meets
uncountably many columns in `ω₁ × ω₁`, whereas every compact set meets only finitely many. -/
theorem uncountableJohnstone_not_wlc : ¬ WeaklyLocallyCompactSpace UncountableJohnstoneDcpo := by
  intro hwlc
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds ⟨.top ⊥⟩
  obtain ⟨U, hUK, hUo, hmem⟩ := mem_nhds_iff.1 hKmem
  have hUo' : IsOpen (e '' U) := e.isOpenMap U hUo
  obtain ⟨δ, hδ⟩ := uncountableJohnstone_exists_tail_top hUo' ⟨.top ⊥, ⟨.top ⊥⟩, hmem, rfl⟩
  have hcols := TbeOp0427.UncountableJohnstone.finite_cols (hKc.image e.continuous)
  have hsub : Set.Ici δ ⊆ {α : OmegaOne | ∃ β : OmegaOne,
      TbeOp0427.UncountableJohnstone.fin α β ∈ e '' K} := by
    intro α hα
    obtain ⟨β, hβU⟩ := TbeOp0427.UncountableJohnstone.exists_fin_mem_of_top_mem hUo' (hδ α hα)
    exact ⟨β, image_mono hUK hβU⟩
  have hIci_fin : (Set.Ici δ).Finite := hcols.subset hsub
  have hcnt : (Set.univ : Set OmegaOne).Countable := by
    have : (Set.univ : Set OmegaOne) = Set.Iio δ ∪ Set.Ici δ := by ext α; simp only [mem_univ,
        Iio_union_Ici]
    rw [this]
    exact (OmegaOne.countable_Iio δ).union hIci_fin.countable
  exact not_countable (α := OmegaOne) (countable_univ_iff.1 hcnt)

/-- `UncountableJohnstoneDcpo` is not `σ`-compact: every compact set meets only finitely many
columns in `ω₁ × ω₁`, so any countable union of compact sets meets only countably many columns. -/
theorem uncountableJohnstone_not_sigmaCompact : ¬ SigmaCompactSpace UncountableJohnstoneDcpo := by
  intro hsc
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  obtain ⟨K, hKc, hKcov⟩ := hsc
  have hcols : ∀ n, {α : OmegaOne | ∃ β : OmegaOne,
      TbeOp0427.UncountableJohnstone.fin α β ∈ e '' K n}.Finite :=
    fun n ↦ TbeOp0427.UncountableJohnstone.finite_cols ((hKc n).image e.continuous)
  have huniv : (Set.univ : Set OmegaOne) ⊆ ⋃ n, {α : OmegaOne | ∃ β : OmegaOne,
      TbeOp0427.UncountableJohnstone.fin α β ∈ e '' K n} := by
    intro α _
    have hmem : (⟨.fin α ⊥⟩ : UncountableJohnstoneDcpo) ∈ ⋃ n, K n := hKcov ▸ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hmem
    exact mem_iUnion.2 ⟨n, ⊥, ⟨.fin α ⊥⟩, hn, rfl⟩
  have hcnt : (Set.univ : Set OmegaOne).Countable :=
    (countable_iUnion fun n ↦ (hcols n).countable).mono huniv
  exact not_countable (α := OmegaOne) (countable_univ_iff.1 hcnt)

/-- `UncountableJohnstoneDcpo` does not have countable tightness: `top ⊥` lies in the closure of
column `⊥`, yet any countable subset of column `⊥` is bounded below `top ⊥`. -/
theorem uncountableJohnstone_not_countablyTight :
    ¬ CountablyTightSpace UncountableJohnstoneDcpo := by
  intro hct
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  let A : Set UncountableJohnstoneDcpo := range fun β : OmegaOne ↦ ⟨.fin ⊥ β⟩
  have hcl : (⟨.top ⊥⟩ : UncountableJohnstoneDcpo) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨β, hβ⟩ := TbeOp0427.UncountableJohnstone.exists_fin_mem_of_top_mem
      (e.isOpenMap U hUo) ⟨⟨.top ⊥⟩, hmem, rfl⟩
    obtain ⟨x, hxU, hxe⟩ := hβ
    have hx : x = ⟨.fin ⊥ β⟩ := e.injective hxe
    exact ⟨⟨.fin ⊥ β⟩, hx ▸ hxU, β, rfl⟩
  obtain ⟨C, hCA, hCc, hmemC⟩ := hct.out A ⟨.top ⊥⟩ hcl
  let coords : Set OmegaOne := {β | (⟨.fin ⊥ β⟩ : UncountableJohnstoneDcpo) ∈ C}
  have hcoords_cnt : coords.Countable := hCc.preimage fun a b h ↦ by
    have := congrArg UncountableJohnstoneDcpo.val h; cases this; rfl
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable hcoords_cnt
  let F : Set UncountableJohnstoneDcpo :=
    e ⁻¹' {y | y ≤ TbeOp0427.UncountableJohnstone.fin ⊥ δ}
  have hFc : IsClosed F :=
    (TbeOp0427.UncountableJohnstone.isClosed_Iic _).preimage e.continuous
  have hCF : C ⊆ F := by
    intro x hxC
    obtain ⟨β, rfl⟩ := hCA hxC
    exact ⟨rfl, hδ hxC⟩
  have htopF : (⟨.top ⊥⟩ : UncountableJohnstoneDcpo) ∈ F := closure_minimal hCF hFc hmemC
  exact False.elim htopF

/-- `UncountableJohnstoneDcpo` is not countably metacompact: the countable open cover
`W n = {fin (emb m) ⊥ | m ≠ n}ᶜ` has no point-finite open refinement. -/
theorem uncountableJohnstone_not_countablyMetacompact :
    ¬ CountablyMetacompactSpace UncountableJohnstoneDcpo := by
  classical
  intro hcm
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  let emb : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ prev ↦ Order.succ prev) n
  have hemb_mono : StrictMono emb := strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (emb n)
  let W : ℕ → Set UncountableJohnstoneDcpo := fun n ↦
    (e ⁻¹' {x | ∃ α ∈ (range emb \ {emb n}), x = TbeOp0427.UncountableJohnstone.fin α ⊥})ᶜ
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    ((uncountableJohnstone_isClosed_fin_bot_set _).preimage e.continuous).isOpen_compl
  have hWcov : ⋃₀ (range W) = Set.univ := by
    ext ⟨x⟩
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_univ, iff_true]
    cases x with
    | top _ => exact ⟨0, by rintro ⟨_, _, h⟩; cases h⟩
    | fin α β =>
      rcases Classical.em (∃ n : ℕ, emb n = α) with ⟨n, rfl⟩ | h
      · refine ⟨n, ?_⟩
        rintro ⟨γ, ⟨_, hne⟩, hEq⟩
        cases hEq
        exact hne rfl
      · refine ⟨0, ?_⟩
        rintro ⟨γ, ⟨⟨m, hm⟩, _⟩, hEq⟩
        cases hEq
        exact h ⟨m, hm⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ :=
    hcm.pointFinite_refinement (range W) (countable_range W)
      (by rintro _ ⟨n, rfl⟩; exact hWo n) hWcov
  -- For each `n : ℕ`, pick `v n ∈ V` containing `fin (emb n) ⊥`; then `v n` must refine `W n`, so
  -- the `v n` are pairwise distinct!
  have hex : ∀ n : ℕ, ∃ v ∈ V, (⟨.fin (emb n) ⊥⟩ : UncountableJohnstoneDcpo) ∈ v := fun n ↦ by
    have : (⟨.fin (emb n) ⊥⟩ : UncountableJohnstoneDcpo) ∈ ⋃₀ V := hVcov ▸ trivial
    exact mem_sUnion.1 this
  choose v hvV hvn using hex
  have hv_inj : Function.Injective v := by
    intro m n hmn
    obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hVref (v m) (hvV m)
    have hm : (⟨.fin (emb m) ⊥⟩ : UncountableJohnstoneDcpo) ∈ W k := hsub (hvn m)
    have hn : (⟨.fin (emb n) ⊥⟩ : UncountableJohnstoneDcpo) ∈ W k := hsub (hmn ▸ hvn n)
    have hmk : m = k := by
      by_contra hne
      exact hm ⟨emb m, ⟨⟨m, rfl⟩, fun h ↦ hne (hemb_mono.injective h)⟩, rfl⟩
    have hnk : n = k := by
      by_contra hne
      exact hn ⟨emb n, ⟨⟨n, rfl⟩, fun h ↦ hne (hemb_mono.injective h)⟩, rfl⟩
    exact hmk.trans hnk.symm
  -- Each `v n` is nonempty open, so contains `top γ` for all `γ ≥ δ n`; taking `γ = sup δ n`
  -- contradicts point-finiteness of `V` at `top γ`.
  have htail : ∀ n, ∃ δ : OmegaOne, ∀ γ, δ ≤ γ → (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∈ v n := by
    intro n
    obtain ⟨δ, hδ⟩ := uncountableJohnstone_exists_tail_top (e.isOpenMap _ (hVo _ (hvV n)))
      ⟨e ⟨.fin (emb n) ⊥⟩, ⟨.fin (emb n) ⊥⟩, hvn n, rfl⟩
    refine ⟨δ, fun γ hγ ↦ ?_⟩
    obtain ⟨x, hxv, hxe⟩ := hδ γ hγ
    exact (e.injective hxe) ▸ hxv
  choose δ hδ using htail
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range δ)
  have hfin := hVpf ⟨.top γ⟩
  have hinf : {w : V |
      (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∈ (w : Set UncountableJohnstoneDcpo)}.Infinite := by
    refine Set.infinite_of_injective_forall_mem
      (f := fun n : ℕ ↦ (⟨v n, hvV n⟩ : V))
      (fun a b h ↦ hv_inj (congrArg Subtype.val h))
      (fun n ↦ hδ n γ (hγ ⟨n, rfl⟩))
  exact hinf hfin

/-- `UncountableJohnstoneDcpo` is not biconnected: `{fin ⊥ ⊥, top ⊥}` and its complement partition
it into two disjoint nondegenerate connected sets. -/
theorem uncountableJohnstone_not_biconnected : ¬ BiconnectedSpace UncountableJohnstoneDcpo := by
  intro hbi
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  let a : UncountableJohnstoneDcpo := ⟨.fin ⊥ ⊥⟩
  let b : UncountableJohnstoneDcpo := ⟨.top ⊥⟩
  let s : Set UncountableJohnstoneDcpo := {a, b}
  let t : Set UncountableJohnstoneDcpo := sᶜ
  have hs_pre : IsPreconnected s := by
    refine isPreconnected_iff_subset_of_disjoint_closed.2 fun A B hAc hBc hsAB hdisj ↦ ?_
    -- `a ∈ closure {b}`? Actually `a.val ≤ b.val`, so every open set containing `a` contains `b`,
    -- hence every closed set containing `b` contains `a`!
    have hcl_down : ∀ C : Set UncountableJohnstoneDcpo, IsClosed C → b ∈ C → a ∈ C := by
      intro C hCc hbC
      by_contra haC
      have hUo' : TopologyByExample.OpenProblems.SpmAndArxivSurveys.IsScottOpen (e '' Cᶜ) :=
        e.isOpenMap Cᶜ hCc.isOpen_compl
      obtain ⟨c, hcC, hcb⟩ := hUo'.1 a.val ⟨a, haC, rfl⟩ b.val (Or.inl rfl)
      exact ((e.injective hcb) ▸ hcC) hbC
    rcases hsAB (mem_insert_of_mem _ rfl) with hbA | hbB
    · exact Or.inl fun x hx ↦ by
        rcases hx with rfl | rfl
        · exact hcl_down A hAc hbA
        · exact hbA
    · exact Or.inr fun x hx ↦ by
        rcases hx with rfl | rfl
        · exact hcl_down B hBc hbB
        · exact hbB
  have ht_pre : IsPreconnected t := by
    refine isPreconnected_iff_subset_of_disjoint_closed.2 fun A B hAc hBc htAB hdisj ↦ ?_
    by_contra h
    push Not at h
    rw [Set.not_subset, Set.not_subset] at h
    obtain ⟨⟨x, hxt, hxA⟩, ⟨y, hyt, hyB⟩⟩ := h
    have hUo1 : IsOpen Aᶜ := hAc.isOpen_compl
    have hUo2 : IsOpen Bᶜ := hBc.isOpen_compl
    obtain ⟨δ₁, hδ₁⟩ := uncountableJohnstone_exists_tail_top (e.isOpenMap _ hUo1) ⟨e x, x, hxA, rfl⟩
    obtain ⟨δ₂, hδ₂⟩ := uncountableJohnstone_exists_tail_top (e.isOpenMap _ hUo2) ⟨e y, y, hyB, rfl⟩
    let γ : OmegaOne := Order.succ (max δ₁ δ₂)
    have hγ_ne_bot : γ ≠ ⊥ := (ne_of_gt (lt_of_le_of_lt bot_le (Order.lt_succ _)))
    have hγt : (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∈ t := by
      rintro (h1 | h2)
      · have := congrArg UncountableJohnstoneDcpo.val h1; cases this
      · exact hγ_ne_bot (TbeOp0427.UncountableJohnstone.top.inj
          (congrArg UncountableJohnstoneDcpo.val h2))
    have hγnA : (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∉ A := by
      obtain ⟨z, hz, hze⟩ := hδ₁ γ ((le_max_left _ _).trans (Order.lt_succ _).le)
      exact (e.injective hze) ▸ hz
    have hγnB : (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∉ B := by
      obtain ⟨z, hz, hze⟩ := hδ₂ γ ((le_max_right _ _).trans (Order.lt_succ _).le)
      exact (e.injective hze) ▸ hz
    rcases htAB hγt with hA | hB
    · exact hγnA hA
    · exact hγnB hB
  rcases hbi.partition_subsingleton s t hs_pre ht_pre disjoint_compl_right (union_compl_self s) with
    hs1 | ht1
  · have := congrArg UncountableJohnstoneDcpo.val (hs1 (mem_insert _ _) (mem_insert_of_mem _ rfl))
    cases this
  · let c1 : UncountableJohnstoneDcpo := ⟨.top (Order.succ ⊥)⟩
    let c2 : UncountableJohnstoneDcpo := ⟨.top (Order.succ (Order.succ ⊥))⟩
    have hc1 : c1 ∈ t := by
      rintro (h | h)
      · have := congrArg UncountableJohnstoneDcpo.val h; cases this
      · exact (ne_of_gt (Order.lt_succ (⊥ : OmegaOne)))
          (TbeOp0427.UncountableJohnstone.top.inj
            (congrArg UncountableJohnstoneDcpo.val h))
    have hc2 : c2 ∈ t := by
      rintro (h | h)
      · have := congrArg UncountableJohnstoneDcpo.val h; cases this
      · exact (ne_of_gt ((Order.lt_succ (⊥ : OmegaOne)).trans (Order.lt_succ _)))
          (TbeOp0427.UncountableJohnstone.top.inj
            (congrArg UncountableJohnstoneDcpo.val h))
    exact (ne_of_lt (Order.lt_succ (Order.succ (⊥ : OmegaOne))))
      (TbeOp0427.UncountableJohnstone.top.inj
        (congrArg UncountableJohnstoneDcpo.val (ht1 hc1 hc2)))

/-- `UncountableJohnstoneDcpo` has no countable dispersion set: removing any countable set leaves a
hyperconnected (hence connected) non-subsingleton subspace. -/
theorem uncountableJohnstone_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet UncountableJohnstoneDcpo := by
  intro hcd
  obtain ⟨D, hDc, hDtd⟩ := hcd.exists_set
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  let topD : Set OmegaOne := {γ | (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∈ D}
  have htopD_cnt : topD.Countable := hDc.preimage fun a b h ↦ by
    have := congrArg UncountableJohnstoneDcpo.val h; cases this; rfl
  obtain ⟨δ₀, hδ₀⟩ := OmegaOne.bddAbove_of_countable htopD_cnt
  -- `Dᶜ` is preconnected because any two nonempty open sets in `X` meet at `top γ` for `γ > δ₀`.
  have hpre : IsPreconnected Dᶜ := by
    refine isPreconnected_iff_subset_of_disjoint_closed.2 fun A B hAc hBc hAB _ ↦ ?_
    by_contra h
    push Not at h
    rw [Set.not_subset, Set.not_subset] at h
    obtain ⟨⟨x, _, hxA⟩, ⟨y, _, hyB⟩⟩ := h
    obtain ⟨δ₁, hδ₁⟩ := uncountableJohnstone_exists_tail_top (e.isOpenMap _ hAc.isOpen_compl)
      ⟨e x, x, hxA, rfl⟩
    obtain ⟨δ₂, hδ₂⟩ := uncountableJohnstone_exists_tail_top (e.isOpenMap _ hBc.isOpen_compl)
      ⟨e y, y, hyB, rfl⟩
    let γ : OmegaOne := Order.succ (max δ₀ (max δ₁ δ₂))
    have hγD : (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∈ Dᶜ := fun hmem ↦
      not_lt_of_ge (hδ₀ hmem) ((le_max_left _ _).trans_lt (Order.lt_succ _))
    have hγnA : (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∉ A := by
      obtain ⟨z, hz, hze⟩ := hδ₁ γ
        (((le_max_left _ _).trans (le_max_right _ _)).trans (Order.lt_succ _).le)
      exact (e.injective hze) ▸ hz
    have hγnB : (⟨.top γ⟩ : UncountableJohnstoneDcpo) ∉ B := by
      obtain ⟨z, hz, hze⟩ := hδ₂ γ
        (((le_max_right _ _).trans (le_max_right _ _)).trans (Order.lt_succ _).le)
      exact (e.injective hze) ▸ hz
    rcases hAB hγD with hA | hB
    · exact hγnA hA
    · exact hγnB hB
  have hsub := hDtd Dᶜ Subset.rfl hpre
  let c1 : UncountableJohnstoneDcpo := ⟨.top (Order.succ δ₀)⟩
  let c2 : UncountableJohnstoneDcpo := ⟨.top (Order.succ (Order.succ δ₀))⟩
  have hc1 : c1 ∈ Dᶜ := fun h ↦ not_lt_of_ge (hδ₀ h) (Order.lt_succ δ₀)
  have hc2 : c2 ∈ Dᶜ := fun h ↦
    not_lt_of_ge (hδ₀ h) ((Order.lt_succ δ₀).trans (Order.lt_succ _))
  exact (ne_of_lt (Order.lt_succ (Order.succ δ₀)))
    (TbeOp0427.UncountableJohnstone.top.inj (congrArg UncountableJohnstoneDcpo.val (hsub hc1 hc2)))

/-- `UncountableJohnstoneDcpo` is not semiregular: being hyperconnected, its only regular open sets
are `∅` and `univ`, yet it is not indiscrete. -/
theorem uncountableJohnstone_not_semiregular : ¬ SemiregularSpace UncountableJohnstoneDcpo := by
  intro hsr
  have hpre : PreirreducibleSpace UncountableJohnstoneDcpo := uncountableJohnstone_hyperconnected
  let _ : TopologicalSpace TbeOp0427.UncountableJohnstone :=
    TbeOp0427.UncountableJohnstone.scottTopology
  let e := UncountableJohnstoneDcpo.homeomorphVal
  let U : Set UncountableJohnstoneDcpo :=
    (e ⁻¹' {x | ∃ α ∈ ({⊥} : Set OmegaOne), x = TbeOp0427.UncountableJohnstone.fin α ⊥})ᶜ
  have hUo : IsOpen U :=
    ((uncountableJohnstone_isClosed_fin_bot_set {⊥}).preimage e.continuous).isOpen_compl
  have hmem : (⟨.top ⊥⟩ : UncountableJohnstoneDcpo) ∈ U := by rintro ⟨_, _, h⟩; cases h
  obtain ⟨B, hBreg, htopB, hBU⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open hmem hUo
  have hBo : IsOpen B := hsr.isTopologicalBasis.isOpen hBreg
  have hBdense : Dense B := dense_iff_inter_open.2 fun V hVo hVne ↦ by
    obtain ⟨z, _, hzV, hzB⟩ :=
      hpre.isPreirreducible_univ V B hVo hBo (by simpa using hVne) ⟨⟨.top ⊥⟩, trivial, htopB⟩
    exact ⟨z, hzV, hzB⟩
  have hBuniv : B = Set.univ := by
    have hreg : interior (closure B) = B := hBreg
    rw [hBdense.closure_eq, interior_univ] at hreg
    exact hreg.symm
  have hbad : (⟨.fin ⊥ ⊥⟩ : UncountableJohnstoneDcpo) ∈ U := hBU (hBuniv ▸ trivial)
  exact hbad ⟨⊥, rfl, rfl⟩

/-! ### 11. `deleted-rational-bernstein-niemytzki-corkscrew` -/

/-- `DeletedRatNiemytzkiCorkscrew` has a closed discrete subset of cardinality `𝔠` (the `x`-axis
in chart `0`). -/
theorem deletedRatNiemytzkiCorkscrew_closedDiscreteContinuum :
    ∃ s : Set DeletedRatNiemytzkiCorkscrew,
      IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let f : ℝ → DeletedRatNiemytzkiCorkscrew := fun x ↦
    TopologyByExample.DoubleJones.Data.DeletedSpace.chart
      S2MillerRefinements.ratNiemytzkiGluing 0 (S2MillerRefinements.RatNiemytzki.axisPt x)
  have hf_inj : Function.Injective f := by
    intro x y h
    have hval := congrArg Subtype.val h
    simp only [f, TopologyByExample.DoubleJones.Data.DeletedSpace.chart,
      TopologyByExample.DoubleJones.Data.chart,
      TopologyByExample.DoubleJones.Space.point.injEq] at hval
    exact S2MillerRefinements.RatNiemytzki.axisPt_injective hval.2
  -- Actually, any subset of `range f` is closed in `DeletedRatNiemytzkiCorkscrew`!
  have hcl_sub : ∀ A : Set ℝ, IsClosed (f '' A) := by
    intro A
    -- Show `Subtype.val '' (f '' A)` is closed in `RatNiemytzkiCorkscrew`? No, `.neg` is deleted!
    -- Show `f '' A = Subtype.val ⁻¹' (chart 0 '' (axisPt '' A))` and `chart 0 '' (axisPt '' A)`
    -- is closed in `RatNiemytzkiCorkscrew` (its preimage in every chart `n` is closed, and it
    -- misses `.pos` and `.neg`!).
    let F : Set S2MillerRefinements.RatNiemytzkiCorkscrew :=
      S2MillerRefinements.ratNiemytzkiGluing.chart 0 ''
        (S2MillerRefinements.RatNiemytzki.axisPt '' A)
    have hFcl : IsClosed F := by
      rw [← isOpen_compl_iff, S2MillerRefinements.ratNiemytzkiGluing.isOpen_iff]
      refine ⟨fun n ↦ ?_, fun _ ↦ ⟨-4, fun j hj p hp ↦ ?_⟩, fun _ ↦ ⟨4, fun j hj p hp ↦ ?_⟩⟩
      · rw [preimage_compl, isOpen_compl_iff]
        have hsub : S2MillerRefinements.ratNiemytzkiGluing.chart n ⁻¹' F ⊆
            S2MillerRefinements.RatNiemytzki.axisPt '' A := by
          rintro p ⟨q, ⟨x, hxA, rfl⟩, hEq⟩
          simp only [TopologyByExample.DoubleJones.Data.chart,
            TopologyByExample.DoubleJones.Space.point.injEq] at hEq
          exact hEq.2 ▸ ⟨x, hxA, rfl⟩
        let B : Set ℝ :=
          {x | S2MillerRefinements.RatNiemytzki.axisPt x ∈
            S2MillerRefinements.ratNiemytzkiGluing.chart n ⁻¹' F}
        have heq : S2MillerRefinements.ratNiemytzkiGluing.chart n ⁻¹' F =
            S2MillerRefinements.RatNiemytzki.axisPt '' B := by
          ext p
          constructor
          · intro hp
            obtain ⟨x, _, rfl⟩ := hsub hp
            exact ⟨x, hp, rfl⟩
          · rintro ⟨x, hxB, rfl⟩
            exact hxB
        rw [heq]
        exact S2MillerRefinements.RatNiemytzki.isClosed_axisPt_image B
      · obtain ⟨q, ⟨x, _, rfl⟩, hEq⟩ := hp
        simp only [TopologyByExample.DoubleJones.Data.chart,
          TopologyByExample.DoubleJones.Data.slot,
          TopologyByExample.DoubleJones.Space.point.injEq] at hEq
        rcases hEq with ⟨hslot, hqp⟩
        rw [hqp] at hslot
        split_ifs at hslot <;> omega
      · obtain ⟨q, ⟨x, _, rfl⟩, hEq⟩ := hp
        simp only [TopologyByExample.DoubleJones.Data.chart,
          TopologyByExample.DoubleJones.Data.slot,
          TopologyByExample.DoubleJones.Space.point.injEq] at hEq
        rcases hEq with ⟨hslot, hqp⟩
        rw [hqp] at hslot
        split_ifs at hslot <;> omega
    have hpre : f '' A = Subtype.val ⁻¹' F := by
      ext ⟨z, hz⟩
      simp only [mem_image, mem_preimage, F, f,
        TopologyByExample.DoubleJones.Data.DeletedSpace.chart]
      constructor
      · rintro ⟨x, hxA, hzx⟩
        exact ⟨S2MillerRefinements.RatNiemytzki.axisPt x, ⟨x, hxA, rfl⟩, congrArg Subtype.val hzx⟩
      · rintro ⟨_, ⟨x, hxA, rfl⟩, hzx⟩
        exact ⟨x, hxA, Subtype.ext hzx⟩
    rw [hpre]
    exact hFcl.preimage continuous_subtypeVal
  refine ⟨range f, by simpa only [image_univ] using hcl_sub Set.univ, ?_, ?_⟩
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨x, rfl⟩
    refine ⟨(f '' ({x}ᶜ : Set ℝ))ᶜ, (hcl_sub {x}ᶜ).isOpen_compl, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_compl_iff, mem_image, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨hnot, ⟨y, rfl⟩⟩
      by_contra hne
      exact hnot ⟨y, fun hyx ↦ hne (congrArg f hyx), rfl⟩
    · rintro rfl
      refine ⟨?_, ⟨x, rfl⟩⟩
      rintro ⟨y, hyx, hy⟩
      exact hyx (hf_inj hy)
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #(range f) := Cardinal.mk_le_of_injective (f := fun x ↦ (⟨f x, x, rfl⟩ : range f))
        fun a b h ↦ hf_inj (congrArg Subtype.val h)

/-- `DeletedRatNiemytzkiCorkscrew` has cardinality `𝔠`. -/
theorem deletedRatNiemytzkiCorkscrew_cardinality_c :
    #DeletedRatNiemytzkiCorkscrew = 𝔠 := by
  apply le_antisymm
  · have hrat : #S2MillerRefinements.RatNiemytzki ≤ 𝔠 := by
      have hinj : Function.Injective fun p : S2MillerRefinements.RatNiemytzki ↦ p.val.toPlane :=
        fun a b h ↦ Subtype.ext (Niemytzki.toPlane_injective h)
      calc #S2MillerRefinements.RatNiemytzki ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective hinj
        _ = 𝔠 * 𝔠 := by rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id]
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    let e : S2MillerRefinements.RatNiemytzkiCorkscrew ≃
        (ℤ × S2MillerRefinements.RatNiemytzki) ⊕ Bool :=
      { toFun := fun x ↦ match x with
          | .point n p => Sum.inl (n, p)
          | .pos => Sum.inr true
          | .neg => Sum.inr false
        invFun := fun x ↦ match x with
          | Sum.inl (n, p) => .point n p
          | Sum.inr true => .pos
          | Sum.inr false => .neg
        left_inv := fun x ↦ by cases x <;> rfl
        right_inv := fun x ↦ by
          rcases x with ⟨n, p⟩ | b
          · rfl
          · cases b <;> rfl }
    have hfull : #S2MillerRefinements.RatNiemytzkiCorkscrew ≤ 𝔠 := by
      rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_int,
        Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id]
      have hmul : ℵ₀ * #S2MillerRefinements.RatNiemytzki ≤ 𝔠 :=
        Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le hrat
      have h2 : (2 : Cardinal) ≤ 𝔠 :=
        (Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_lt_continuum.le
      exact Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hmul h2
    exact (Cardinal.mk_subtype_le _).trans hfull
  · obtain ⟨s, _, _, hs⟩ := deletedRatNiemytzkiCorkscrew_closedDiscreteContinuum
    exact hs.trans (Cardinal.mk_set_le s)

/-- `DeletedRatNiemytzkiCorkscrew` is not pseudocompact: the height scaled by `max 0 (-k)` on
negative charts is an unbounded continuous real-valued function. -/
theorem deletedRatNiemytzkiCorkscrew_not_pseudocompact :
    ¬ PseudocompactSpace DeletedRatNiemytzkiCorkscrew := by
  intro hpc
  let f : DeletedRatNiemytzkiCorkscrew → ℝ := fun z ↦ match z.val with
    | .pos => 0
    | .neg => 0
    | .point k p => (max (0 : ℤ) (-k) : ℝ) * min p.val.toPlane.2 1
  have hf_chart : ∀ (n : ℤ) (p : S2MillerRefinements.RatNiemytzki),
      f (TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing n p) =
      (max (0 : ℤ) (-n) : ℝ) * min p.val.toPlane.2 1 := by
    intro n p
    change (max (0 : ℤ) (-(S2MillerRefinements.ratNiemytzkiGluing.slot n p)) : ℝ) *
        min p.val.toPlane.2 1 = _
    by_cases hpH : p ∈ S2MillerRefinements.ratNiemytzkiGluing.H
    · obtain ⟨x, -, rfl⟩ := hpH; simp only [Int.cast_zero,
        S2MillerRefinements.RatNiemytzki.toPlane_axisPt, zero_le_one, inf_of_le_left, mul_zero]
    · by_cases hpK : p ∈ S2MillerRefinements.ratNiemytzkiGluing.K
      · obtain ⟨x, -, rfl⟩ := hpK; simp only [Int.cast_zero,
          S2MillerRefinements.RatNiemytzki.toPlane_axisPt, zero_le_one, inf_of_le_left, mul_zero]
      · simp only [Int.cast_zero, DoubleJones.Data.slot, hpH, ↓reduceIte, hpK]
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    -- `f⁻¹' U` is the trace of an open set `V ⊆ RatNiemytzkiCorkscrew` (which excludes `.neg`).
    let V : Set S2MillerRefinements.RatNiemytzkiCorkscrew :=
      {w | match w with
        | .neg => False
        | .pos => (0 : ℝ) ∈ U
        | .point k p => (max (0 : ℤ) (-k) : ℝ) * min p.val.toPlane.2 1 ∈ U}
    have hVo : IsOpen V := by
      rw [S2MillerRefinements.ratNiemytzkiGluing.isOpen_iff]
      refine ⟨fun n ↦ ?_, fun h ↦ False.elim h, fun h0 ↦ ⟨1, fun j hj p ↦ ?_⟩⟩
      · have hpre : S2MillerRefinements.ratNiemytzkiGluing.chart n ⁻¹' V =
            (fun p : S2MillerRefinements.RatNiemytzki ↦
              (max (0 : ℤ) (-n) : ℝ) * min p.val.toPlane.2 1) ⁻¹' U := by
          ext p
          change (max (0 : ℤ) (-(S2MillerRefinements.ratNiemytzkiGluing.slot n p)) : ℝ) *
              min p.val.toPlane.2 1 ∈ U ↔ _
          by_cases hpH : p ∈ S2MillerRefinements.ratNiemytzkiGluing.H
          · obtain ⟨x, -, rfl⟩ := hpH; simp only [Int.cast_zero,
              S2MillerRefinements.RatNiemytzki.toPlane_axisPt, zero_le_one, inf_of_le_left,
              mul_zero, mem_preimage]
          · by_cases hpK : p ∈ S2MillerRefinements.ratNiemytzkiGluing.K
            · obtain ⟨x, -, rfl⟩ := hpK; simp only [Int.cast_zero,
                S2MillerRefinements.RatNiemytzki.toPlane_axisPt, zero_le_one, inf_of_le_left,
                mul_zero, mem_preimage]
            · simp only [Int.cast_zero, DoubleJones.Data.slot, hpH, ↓reduceIte, hpK, mem_preimage]
        rw [hpre]
        have hc : Continuous (fun p : S2MillerRefinements.RatNiemytzki ↦
            (max (0 : ℤ) (-n) : ℝ) * min p.val.toPlane.2 1) :=
          continuous_const.mul
            ((((continuous_snd.comp Niemytzki.continuous_toPlane).comp
              continuous_subtypeVal).min continuous_const))
        exact hUo.preimage hc
      · change (max (0 : ℤ) (-(S2MillerRefinements.ratNiemytzkiGluing.slot j p)) : ℝ) *
            min p.val.toPlane.2 1 ∈ U
        have hnn : (0 : ℤ) ≤ S2MillerRefinements.ratNiemytzkiGluing.slot j p := by
          dsimp only [TopologyByExample.DoubleJones.Data.slot]
          split_ifs <;> omega
        have hmax : max (0 : ℝ) (-(S2MillerRefinements.ratNiemytzkiGluing.slot j p : ℝ)) = 0 :=
          max_eq_left (by
            exact_mod_cast (by omega : -(S2MillerRefinements.ratNiemytzkiGluing.slot j p) ≤ 0))
        have h0' : (0 : ℝ) ∈ U := h0
        simpa only [Int.cast_zero, hmax, zero_mul] using h0'
    have heq : f ⁻¹' U = Subtype.val ⁻¹' V := by
      ext ⟨w, hw⟩
      cases w with
      | neg => exact (hw rfl).elim
      | pos => rfl
      | point k p => rfl
    rw [heq]
    exact hVo.preimage continuous_subtypeVal
  obtain ⟨⟨M, hM⟩, _⟩ := hpc.bddAbove_and_bddBelow_range ⟨f, hf_cont⟩
  let n : ℕ := Nat.floor (max 0 M) + 1
  let p0 : S2MillerRefinements.RatNiemytzki :=
    S2MillerRefinements.RatNiemytzki.ratPt 0 1 (by norm_num)
  have hval : f (TopologyByExample.DoubleJones.Data.DeletedSpace.chart
      S2MillerRefinements.ratNiemytzkiGluing (-(n : ℤ)) p0) = (n : ℝ) := by
    rw [hf_chart]
    have hp0 : p0.val.toPlane.2 = 1 := by
      simpa using congrArg Prod.snd
        (S2MillerRefinements.RatNiemytzki.toPlane_ratPt 0 1 (by norm_num))
    rw [hp0, min_self, mul_one]
    have hmax : max (0 : ℤ) (-(-(n : ℤ))) = (n : ℤ) := by
      rw [neg_neg, max_eq_right (Int.natCast_nonneg n)]
    exact_mod_cast hmax
  have hle : (n : ℝ) ≤ M := by
    have hmem : (n : ℝ) ∈ range (ContinuousMap.mk f hf_cont) :=
      ⟨TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing (-(n : ℤ)) p0, hval⟩
    exact hM hmem
  have hgt : M < (n : ℝ) := by
    change M < ((Nat.floor (max 0 M) + 1 : ℕ) : ℝ)
    push_cast
    exact lt_of_le_of_lt (le_max_right 0 M) (Nat.lt_floor_add_one (max 0 M))
  linarith

/-- `DeletedRatNiemytzkiCorkscrew` is not scattered: the rational upper half-plane in chart `0`
is nonempty and dense-in-itself. -/
theorem deletedRatNiemytzkiCorkscrew_not_scattered :
    ¬ ScatteredSpace DeletedRatNiemytzkiCorkscrew := by
  intro hsc
  let S : Set DeletedRatNiemytzkiCorkscrew :=
    TopologyByExample.DoubleJones.Data.DeletedSpace.chart
      S2MillerRefinements.ratNiemytzkiGluing 0 '' S2MillerRefinements.RatNiemytzki.upperRat
  have hS_ne : S.Nonempty :=
    ⟨_, S2MillerRefinements.RatNiemytzki.ratPt 0 1 (by norm_num),
      by
        change 0 < (S2MillerRefinements.RatNiemytzki.ratPt 0 1 (by norm_num)).val.toPlane.2
        rw [congrArg Prod.snd (S2MillerRefinements.RatNiemytzki.toPlane_ratPt 0 1 (by norm_num))]
        norm_num,
      rfl⟩
  have hS_prep : Preperfect S := by
    rintro _ ⟨p, hpU, rfl⟩
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.1 hU
    have hcont : Continuous (TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing 0) :=
      (S2MillerRefinements.ratNiemytzkiGluing.continuous_chart 0).subtype_mk _
    have hpre_open : IsOpen (TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing 0 ⁻¹' V) := hVo.preimage hcont
    -- In `RatNiemytzki`, `p` has positive `y`-coordinate, so `p` is an interior point of the
    -- Euclidean upper half-plane, hence its neighbourhood contains another rational point `q ≠ p`.
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 hpre_open
    have hpW : p.val ∈ W := by
      have : p ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hpV
      exact this
    have hpW_nhds : W ∈ 𝓝 p.val := hWo.mem_nhds hpW
    rw [Niemytzki.nhds_of_pos hpU, Filter.mem_comap] at hpW_nhds
    obtain ⟨T, hTnhds, hTW⟩ := hpW_nhds
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hTnhds
    have hp_rat : ∃ q₁ q₂ : ℚ, p.val.toPlane.1 = q₁ ∧ p.val.toPlane.2 = q₂ :=
      p.property.resolve_left (ne_of_gt hpU)
    obtain ⟨q₁, q₂, hq₁, hq₂⟩ := hp_rat
    have hq₂_pos : (0 : ℚ) < q₂ := by exact_mod_cast (hq₂ ▸ hpU : (0 : ℝ) < (q₂ : ℝ))
    obtain ⟨q₁', hq₁_lt, hq₁'_lt⟩ := exists_rat_btwn (lt_add_of_pos_right (q₁ : ℝ) hε)
    let q : S2MillerRefinements.RatNiemytzki :=
      S2MillerRefinements.RatNiemytzki.ratPt q₁' q₂ hq₂_pos
    have hq_dist : dist q.val.toPlane p.val.toPlane < ε := by
      rw [S2MillerRefinements.RatNiemytzki.toPlane_ratPt,
        show p.val.toPlane = ((q₁ : ℝ), (q₂ : ℝ)) from Prod.ext hq₁ hq₂,
        Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self, abs_zero]
      rw [max_eq_left (abs_nonneg _), abs_of_pos (sub_pos.2 hq₁_lt)]
      linarith
    have hqV : TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing 0 q ∈ V := by
      have : q ∈ Subtype.val ⁻¹' W := hTW (hball hq_dist)
      rw [hWeq] at this; exact this
    have hq_ne : TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing 0 q ≠
        TopologyByExample.DoubleJones.Data.DeletedSpace.chart
          S2MillerRefinements.ratNiemytzkiGluing 0 p := by
      intro h
      have hval := congrArg Subtype.val h
      simp only [TopologyByExample.DoubleJones.Data.DeletedSpace.chart,
        TopologyByExample.DoubleJones.Data.chart,
        TopologyByExample.DoubleJones.Space.point.injEq] at hval
      have hx := congrArg (fun r : S2MillerRefinements.RatNiemytzki ↦ r.val.toPlane.1) hval.2
      rw [congrArg Prod.fst (S2MillerRefinements.RatNiemytzki.toPlane_ratPt q₁' q₂ hq₂_pos),
        hq₁] at hx
      exact ne_of_gt hq₁_lt hx
    refine ⟨TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing 0 q,
      ⟨hVU hqV, q, by
        change 0 < q.val.toPlane.2
        rw [congrArg Prod.snd (S2MillerRefinements.RatNiemytzki.toPlane_ratPt q₁' q₂ hq₂_pos)]
        exact Rat.cast_pos.2 hq₂_pos, rfl⟩, hq_ne⟩
  exact hS_ne.ne_empty (hsc.eq_empty_of_preperfect S hS_prep)

/-- `DeletedRatNiemytzkiCorkscrew` is meagre in itself (not of second category): it is the
countable union of the nowhere-dense `x`-axes of all charts, the countable dense set of upper
rational points (none isolated), and the nowhere-dense singleton `{.pos}`. -/
theorem deletedRatNiemytzkiCorkscrew_not_secondCategory :
    ¬ ¬ IsMeagre (Set.univ : Set DeletedRatNiemytzkiCorkscrew) := by
  rw [not_not]
  let E : Set DeletedRatNiemytzkiCorkscrew :=
    ⋃ n : ℤ, TopologyByExample.DoubleJones.Data.DeletedSpace.chart
      S2MillerRefinements.ratNiemytzkiGluing n '' S2MillerRefinements.RatNiemytzki.upperRat
  have hEc : E.Countable :=
    countable_iUnion fun _ ↦ S2MillerRefinements.RatNiemytzki.countable_upperRat.image _
  have hEd : Dense E := by
    refine dense_iff_inter_open.2 fun U hUo ⟨w, hwU⟩ ↦ ?_
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hUo
    have hwV : w.val ∈ V := by
      have : w ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hwU; exact this
    obtain ⟨x, hxV, hxE⟩ :=
      S2MillerRefinements.RatNiemytzkiCorkscrew.dense_upperRat_union.inter_open_nonempty
        V hVo ⟨w.val, hwV⟩
    obtain ⟨n, q, hqRat, rfl⟩ := mem_iUnion.1 hxE
    refine ⟨TopologyByExample.DoubleJones.Data.DeletedSpace.chart
        S2MillerRefinements.ratNiemytzkiGluing n q, ?_, mem_iUnion.2 ⟨n, q, hqRat, rfl⟩⟩
    exact (Set.ext_iff.1 hVeq _).1 hxV
  -- Every singleton in `E` is nowhere dense (the rational upper half-plane has no isolated points).
  have hE_meagre : IsMeagre E := by
    have hsing : ∀ x ∈ E, IsNowhereDense ({x} : Set DeletedRatNiemytzkiCorkscrew) := by
      intro x hxE
      rw [IsNowhereDense, isClosed_singleton.closure_eq]
      by_contra h
      obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.1 h
      have hyeq : y = x := interior_subset hy
      have hopen : IsOpen ({x} : Set DeletedRatNiemytzkiCorkscrew) := by
        have hsub : interior ({x} : Set DeletedRatNiemytzkiCorkscrew) = {x} :=
          subset_antisymm interior_subset (singleton_subset_iff.2 (hyeq ▸ hy))
        rw [← hsub]; exact isOpen_interior
      obtain ⟨n, p, hpU, rfl⟩ := mem_iUnion.1 hxE
      have hcont : Continuous (TopologyByExample.DoubleJones.Data.DeletedSpace.chart
          S2MillerRefinements.ratNiemytzkiGluing n) :=
        (S2MillerRefinements.ratNiemytzkiGluing.continuous_chart n).subtype_mk _
      have hpre_open : IsOpen (TopologyByExample.DoubleJones.Data.DeletedSpace.chart
          S2MillerRefinements.ratNiemytzkiGluing n ⁻¹'
            {TopologyByExample.DoubleJones.Data.DeletedSpace.chart
              S2MillerRefinements.ratNiemytzkiGluing n p}) := hopen.preimage hcont
      obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 hpre_open
      have hpW : p.val ∈ W := by
        have : p ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ rfl; exact this
      have hpW_nhds : W ∈ 𝓝 p.val := hWo.mem_nhds hpW
      rw [Niemytzki.nhds_of_pos hpU, Filter.mem_comap] at hpW_nhds
      obtain ⟨T, hTnhds, hTW⟩ := hpW_nhds
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hTnhds
      obtain ⟨q₁, q₂, hq₁, hq₂⟩ := p.property.resolve_left (ne_of_gt hpU)
      have hq₂_pos : (0 : ℚ) < q₂ := by exact_mod_cast (hq₂ ▸ hpU : (0 : ℝ) < (q₂ : ℝ))
      obtain ⟨q₁', hq₁_lt, hq₁'_lt⟩ := exists_rat_btwn (lt_add_of_pos_right (q₁ : ℝ) hε)
      let q : S2MillerRefinements.RatNiemytzki :=
        S2MillerRefinements.RatNiemytzki.ratPt q₁' q₂ hq₂_pos
      have hq_dist : dist q.val.toPlane p.val.toPlane < ε := by
        rw [S2MillerRefinements.RatNiemytzki.toPlane_ratPt,
          show p.val.toPlane = ((q₁ : ℝ), (q₂ : ℝ)) from Prod.ext hq₁ hq₂,
          Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self, abs_zero]
        rw [max_eq_left (abs_nonneg _), abs_of_pos (sub_pos.2 hq₁_lt)]
        linarith
      have hq_eq : TopologyByExample.DoubleJones.Data.DeletedSpace.chart
          S2MillerRefinements.ratNiemytzkiGluing n q =
          TopologyByExample.DoubleJones.Data.DeletedSpace.chart
            S2MillerRefinements.ratNiemytzkiGluing n p := by
        have : q ∈ Subtype.val ⁻¹' W := hTW (hball hq_dist)
        rw [hWeq] at this; exact this
      have hval := congrArg Subtype.val hq_eq
      simp only [TopologyByExample.DoubleJones.Data.DeletedSpace.chart,
        TopologyByExample.DoubleJones.Data.chart,
        TopologyByExample.DoubleJones.Space.point.injEq] at hval
      have hx := congrArg (fun r : S2MillerRefinements.RatNiemytzki ↦ r.val.toPlane.1) hval.2
      rw [congrArg Prod.fst (S2MillerRefinements.RatNiemytzki.toPlane_ratPt q₁' q₂ hq₂_pos),
        hq₁] at hx
      exact ne_of_gt hq₁_lt hx
    rw [(biUnion_of_singleton E).symm]
    exact isMeagre_biUnion_countable hEc fun x hx ↦ (hsing x hx).isMeagre
  -- `Eᶜ` is closed (since `E` is open: every `upperRat` point is open in `RatNiemytzki` and not
  -- glued!) with empty interior (since `E` is dense!), hence nowhere dense, hence meagre!
  have hEo : IsOpen E := by
    let V : Set S2MillerRefinements.RatNiemytzkiCorkscrew :=
      ⋃ n : ℤ, S2MillerRefinements.ratNiemytzkiGluing.chart n ''
        S2MillerRefinements.RatNiemytzki.upperRat
    have hVo : IsOpen V := by
      rw [S2MillerRefinements.ratNiemytzkiGluing.isOpen_iff]
      refine ⟨fun n ↦ ?_,
        fun h ↦ by
          obtain ⟨_, _, _, h⟩ := mem_iUnion.1 h
          exact False.elim (by cases h),
        fun h ↦ by
          obtain ⟨_, _, _, h⟩ := mem_iUnion.1 h
          exact False.elim (by cases h)⟩
      have hpre : S2MillerRefinements.ratNiemytzkiGluing.chart n ⁻¹' V =
          S2MillerRefinements.RatNiemytzki.upperRat := by
        ext p
        constructor
        · intro hp
          obtain ⟨m, q, hqU, hEq⟩ := mem_iUnion.1 hp
          simp only [TopologyByExample.DoubleJones.Data.chart,
            TopologyByExample.DoubleJones.Space.point.injEq] at hEq
          exact hEq.2 ▸ hqU
        · intro hp
          exact mem_iUnion.2 ⟨n, p, hp, rfl⟩
      rw [hpre]
      exact isOpen_Ioi.preimage
        ((continuous_snd.comp Niemytzki.continuous_toPlane).comp continuous_subtypeVal)
    have hEeq : E = Subtype.val ⁻¹' V := by
      ext ⟨w, hw⟩
      simp only [E, V, mem_iUnion, mem_image, mem_preimage,
        TopologyByExample.DoubleJones.Data.DeletedSpace.chart]
      constructor
      · rintro ⟨n, p, hpU, hEq⟩; exact ⟨n, p, hpU, congrArg Subtype.val hEq⟩
      · rintro ⟨n, p, hpU, hEq⟩; exact ⟨n, p, hpU, Subtype.ext hEq⟩
    rw [hEeq]
    exact hVo.preimage continuous_subtypeVal
  have hEc_meagre : IsMeagre Eᶜ := by
    refine IsNowhereDense.isMeagre ?_
    rw [IsNowhereDense, hEo.isClosed_compl.closure_eq, interior_compl, hEd.closure_eq, compl_univ]
  rw [← union_compl_self E]
  exact hE_meagre.union hEc_meagre

/-! ### 12. `complete-q-branching-tree` -/

/-- Piecewise-linear depth-`n` retraction profile on `[0, 1]`, ramping from `0` at
`1 - (1/2)^n` to `1` at `1 - (1/2)^(n + 1)`. -/
private def branchingPhi (n : ℕ) (t : ℝ) : ℝ :=
  max 0 (min 1 ((2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n))))

private theorem branchingPhi_nonneg (n : ℕ) (t : ℝ) : 0 ≤ branchingPhi n t :=
  le_max_left _ _

private theorem branchingPhi_le_one (n : ℕ) (t : ℝ) : branchingPhi n t ≤ 1 :=
  max_le (by norm_num) (min_le_left _ _)

private theorem branchingPhi_eq_zero {n : ℕ} {t : ℝ} (ht : t ≤ 1 - (1 / 2 : ℝ) ^ n) :
    branchingPhi n t = 0 := by
  unfold branchingPhi
  apply max_eq_left
  exact (min_le_right _ _).trans (mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith))

private theorem branchingPhi_eq_one {n : ℕ} {t : ℝ} (ht : 1 - (1 / 2 : ℝ) ^ (n + 1) ≤ t) :
    branchingPhi n t = 1 := by
  unfold branchingPhi
  have hge : 1 ≤ (2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n)) := by
    have hdiff : (1 / 2 : ℝ) ^ (n + 1) ≤ t - (1 - (1 / 2 : ℝ) ^ n) := by
      have hpow : (1 / 2 : ℝ) ^ n = 2 * (1 / 2 : ℝ) ^ (n + 1) := by
        rw [pow_succ]; ring
      linarith
    calc (1 : ℝ) = (2 : ℝ) ^ (n + 1) * (1 / 2 : ℝ) ^ (n + 1) := by
          rw [← mul_pow]; norm_num
      _ ≤ (2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n)) :=
          mul_le_mul_of_nonneg_left hdiff (by positivity)
  rw [min_eq_left hge, max_eq_right (by norm_num)]

private theorem branchingPhi_lipschitz (n : ℕ) (s t : ℝ) :
    |branchingPhi n s - branchingPhi n t| ≤ (2 : ℝ) ^ (n + 1) * |s - t| := by
  unfold branchingPhi
  have h1 : |max (0 : ℝ) (min 1 ((2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n)))) -
      max 0 (min 1 ((2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n))))| ≤
      |min (1 : ℝ) ((2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n))) -
      min 1 ((2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n)))| := by
    rw [max_comm 0, max_comm 0]; exact abs_max_sub_max_le_abs _ _ _
  have h2 : |min (1 : ℝ) ((2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n))) -
      min 1 ((2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n)))| ≤
      |(2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n)) -
      (2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n))| := by
    let a := (2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n))
    let b := (2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n))
    change |min 1 a - min 1 b| ≤ |a - b|
    rcases le_total 1 a with ha | ha <;> rcases le_total 1 b with hb | hb
    · rw [min_eq_left ha, min_eq_left hb, sub_self, abs_zero]; exact abs_nonneg _
    · rw [min_eq_left ha, min_eq_right hb, abs_of_nonneg (by linarith),
        abs_of_nonneg (by linarith)]; linarith
    · rw [min_eq_right ha, min_eq_left hb, abs_of_nonpos (by linarith),
        abs_of_nonpos (by linarith)]; linarith
    · rw [min_eq_right ha, min_eq_right hb]
  calc |max (0 : ℝ) (min 1 ((2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n)))) -
        max 0 (min 1 ((2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n))))|
      ≤ |(2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n)) -
          (2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n))| := h1.trans h2
    _ = (2 : ℝ) ^ (n + 1) * |s - t| := by
        rw [show (2 : ℝ) ^ (n + 1) * (s - (1 - (1 / 2 : ℝ) ^ n)) -
            (2 : ℝ) ^ (n + 1) * (t - (1 - (1 / 2 : ℝ) ^ n)) =
            (2 : ℝ) ^ (n + 1) * (s - t) by ring, abs_mul, abs_of_pos (by positivity)]

/-- Ambient-space retraction of a tree point `x` at time `t`. -/
private def branchingRetractE (x : CompleteQBranchingTree) (t : ℝ) : BranchingTree.E :=
  ⟨fun w ↦ branchingPhi w.length t * x.val w,
    memℓp_infty ⟨‖x.val‖, by
      rintro _ ⟨w, rfl⟩
      dsimp only
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (branchingPhi_nonneg _ _)]
      exact (mul_le_of_le_one_left (abs_nonneg _) (branchingPhi_le_one _ _)).trans
        (lp.norm_apply_le_norm (by simp) x.val w)⟩⟩

private theorem branchingRetractE_apply (x : CompleteQBranchingTree) (t : ℝ)
    (w : BranchingTree.Word) :
    branchingRetractE x t w = branchingPhi w.length t * x.val w := rfl

private theorem branchingRetractE_mem (x : CompleteQBranchingTree) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) :
    branchingRetractE x t ∈ closure BranchingTree.skeleton := by
  classical
  by_cases ht1 : t = 1
  · subst ht1
    have heq : branchingRetractE x 1 = x.val := by
      ext w
      rw [branchingRetractE_apply, branchingPhi_eq_one (by
        have : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (w.length + 1) := by positivity
        linarith), one_mul]
    rw [heq]; exact x.property
  · have htlt : t < 1 := lt_of_le_of_ne ht.2 ht1
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (sub_pos.2 htlt) (show (1 / 2 : ℝ) < 1 by norm_num)
    have hzero_ge : ∀ w : BranchingTree.Word, N ≤ w.length → branchingRetractE x t w = 0 := by
      intro w hw
      rw [branchingRetractE_apply, branchingPhi_eq_zero]
      · exact zero_mul _
      · have hle : (1 / 2 : ℝ) ^ w.length ≤ (1 / 2 : ℝ) ^ N :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) hw
        linarith
    by_cases hex : ∃ w : BranchingTree.Word, branchingRetractE x t w ≠ 0
    · let P : ℕ → Prop := fun n ↦ ∃ w : BranchingTree.Word, w.length = n ∧
        branchingRetractE x t w ≠ 0
      obtain ⟨w₀, hw₀⟩ := hex
      have hw₀_lt : w₀.length < N := by
        by_contra hge; exact hw₀ (hzero_ge w₀ (not_lt.1 hge))
      let m := Nat.findGreatest P N
      have hm_ex : P m := Nat.findGreatest_spec (m := w₀.length) hw₀_lt.le ⟨w₀, rfl, hw₀⟩
      obtain ⟨w, hwlen, hwnz⟩ := hm_ex
      have hmax : ∀ j : BranchingTree.Word, m < j.length → branchingRetractE x t j = 0 := by
        intro j hj
        by_cases hjN : j.length ≤ N
        · by_contra hne
          exact not_le.2 hj (Nat.le_findGreatest hjN ⟨j, rfl, hne⟩)
        · exact hzero_ge j (le_of_not_ge hjN)
      have hxwnz : x.val w ≠ 0 := by
        intro h; apply hwnz; rw [branchingRetractE_apply, h, mul_zero]
      have hphi_nz : branchingPhi w.length t ≠ 0 := by
        intro h; apply hwnz; rw [branchingRetractE_apply, h, zero_mul]
      have ht_gt : 1 - (1 / 2 : ℝ) ^ w.length < t := by
        by_contra hle; exact hphi_nz (branchingPhi_eq_zero (not_lt.1 hle))
      let s : ℝ := branchingPhi w.length t * x.val w / BranchingTree.scale w
      have hs : s ∈ Icc (0 : ℝ) 1 := by
        have hxb := BranchingTree.bounds x w
        have hsp := BranchingTree.scale_pos w
        refine ⟨div_nonneg (mul_nonneg (branchingPhi_nonneg _ _) hxb.1) hsp.le, ?_⟩
        rw [div_le_one hsp]
        exact (mul_le_of_le_one_left hxb.1 (branchingPhi_le_one _ _)).trans hxb.2
      have heq : branchingRetractE x t = BranchingTree.edge w s := by
        ext j
        by_cases hjw : j = w
        · subst hjw
          rw [BranchingTree.edge_self, branchingRetractE_apply]
          dsimp only [s]
          exact (mul_div_cancel₀ _ (BranchingTree.scale_pos j).ne').symm
        · by_cases hjlt : j.length < w.length
          · have hphi1 : branchingPhi j.length t = 1 := by
              apply branchingPhi_eq_one
              have hpow : (1 / 2 : ℝ) ^ w.length ≤ (1 / 2 : ℝ) ^ (j.length + 1) :=
                pow_le_pow_of_le_one (by norm_num) (by norm_num) hjlt
              linarith
            rw [branchingRetractE_apply, hphi1, one_mul,
              BranchingTree.low_match x hxwnz hjlt.le,
              BranchingTree.edge_other _ _ hjw, BranchingTree.edge_other _ _ hjw]
          · by_cases hjeq : j.length = w.length
            · have hxj0 : x.val j = 0 := by
                rw [BranchingTree.low_match x hxwnz hjeq.le,
                  BranchingTree.edge_coord_zero _ hjeq.ge hjw]
              rw [branchingRetractE_apply, hxj0, mul_zero,
                BranchingTree.edge_coord_zero _ hjeq.ge hjw]
            · have hjgt : w.length < j.length := lt_of_le_of_ne (not_lt.1 hjlt) (Ne.symm hjeq)
              rw [hmax j (hwlen ▸ hjgt), BranchingTree.edge_coord_zero _ hjgt.le hjw]
      rw [heq]
      exact subset_closure (mem_iUnion.2 ⟨w, ⟨s, hs⟩, rfl⟩)
    · push Not at hex
      have heq : branchingRetractE x t = BranchingTree.edge [] 0 := by
        ext j; rw [hex j, BranchingTree.edge_zero, BranchingTree.base_coord_zero (Nat.zero_le _)]
      rw [heq]
      exact subset_closure (mem_iUnion.2 ⟨[], 0, rfl⟩)

/-- Canonical retraction path from the root `point [] 0` to `x` in `CompleteQBranchingTree`. -/
private def branchingRetract (x : CompleteQBranchingTree) (t : unitInterval) :
    CompleteQBranchingTree :=
  ⟨branchingRetractE x t.val, branchingRetractE_mem x t.property⟩

private theorem branchingRetract_dist_le (x : CompleteQBranchingTree) (s t : unitInterval) :
    dist (branchingRetract x s) (branchingRetract x t) ≤ 2 * dist s t := by
  rw [Subtype.dist_eq, dist_eq_norm]
  refine (lp.norm_le_of_forall_le (by positivity) fun w ↦ ?_)
  change |branchingPhi w.length s.val * x.val w - branchingPhi w.length t.val * x.val w| ≤
    2 * dist s t
  rw [← sub_mul, abs_mul]
  have hxb := BranchingTree.bounds x w
  have habs : |x.val w| ≤ (1 / 2 : ℝ) ^ w.length := by
    rw [abs_of_nonneg hxb.1]; exact hxb.2
  have hlip := branchingPhi_lipschitz w.length s.val t.val
  have hmul : (2 : ℝ) ^ (w.length + 1) * (1 / 2 : ℝ) ^ w.length = 2 := by
    rw [pow_succ, mul_assoc, mul_comm (2 : ℝ), ← mul_assoc, ← mul_pow]; norm_num
  calc |branchingPhi w.length s.val - branchingPhi w.length t.val| * |x.val w|
      ≤ ((2 : ℝ) ^ (w.length + 1) * |s.val - t.val|) * (1 / 2 : ℝ) ^ w.length :=
        mul_le_mul hlip habs (abs_nonneg _) (by positivity)
    _ = ((2 : ℝ) ^ (w.length + 1) * (1 / 2 : ℝ) ^ w.length) * |s.val - t.val| := by ring
    _ = 2 * dist s t := by rw [hmul, Subtype.dist_eq, Real.dist_eq]

private theorem continuous_branchingRetract (x : CompleteQBranchingTree) :
    Continuous (branchingRetract x) :=
  (LipschitzWith.of_dist_le_mul (K := 2) fun s t ↦ by
    simpa only [NNReal.coe_ofNat] using branchingRetract_dist_le x s t).continuous

/-- Helper: leg 1 of the ball path, retracting `y` down to depth `n` inside `Metric.ball x r`. -/
private theorem completeQBranchingTree_ball_leg1 (x y : CompleteQBranchingTree) {r : ℝ}
    (n : ℕ) (hdist_lt : dist y x < r)
    (hgt_disj : ∀ j : BranchingTree.Word, n < j.length → x.val j = 0 ∨ y.val j = 0)
    (t₀I : unitInterval) (ht₀_eq : t₀I.val = 1 - (1 / 2 : ℝ) ^ (n + 1)) :
    JoinedIn (Metric.ball x r) y (branchingRetract y t₀I) := by
  let t₀ : ℝ := t₀I.val
  have ht₀ := t₀I.property
  let γ : unitInterval → CompleteQBranchingTree := fun u ↦
    branchingRetract y ⟨1 - u.val * (1 - t₀), by
      have hu1 := u.property.1; have hu2 := u.property.2
      have h1 : 0 ≤ u.val * (1 - t₀) := mul_nonneg hu1 (by linarith [ht₀.2])
      have h2 : u.val * (1 - t₀) ≤ 1 - t₀ := mul_le_of_le_one_left (by linarith [ht₀.2]) hu2
      exact ⟨by linarith [ht₀.1], by linarith⟩⟩
  have hγ_cont : Continuous γ :=
    (continuous_branchingRetract y).comp
      ((continuous_const.sub (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
  have hγ0 : γ 0 = y := by
    apply Subtype.ext; ext w
    change branchingPhi w.length (1 - 0 * (1 - t₀)) * y.val w = y.val w
    rw [zero_mul, sub_zero, branchingPhi_eq_one (by
      have : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (w.length + 1) := by positivity
      linarith), one_mul]
  have hγ1 : γ 1 = branchingRetract y t₀I := by
    apply Subtype.ext; ext w
    change branchingPhi w.length (1 - 1 * (1 - t₀)) * y.val w =
      branchingPhi w.length t₀ * y.val w
    ring_nf
  refine ⟨⟨⟨γ, hγ_cont⟩, hγ0, hγ1⟩, fun u ↦ ?_⟩
  change dist (γ u) x < r
  refine lt_of_le_of_lt ?_ hdist_lt
  rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm]
  refine lp.norm_le_of_forall_le (norm_nonneg _) fun w ↦ ?_
  let s : ℝ := 1 - u.val * (1 - t₀)
  have hs_ge : t₀ ≤ s := by
    have : u.val * (1 - t₀) ≤ 1 - t₀ := mul_le_of_le_one_left (by linarith [ht₀.2]) u.property.2
    dsimp only [s]; linarith
  change |branchingPhi w.length s * y.val w - x.val w| ≤ ‖y.val - x.val‖
  have hcoord : |y.val w - x.val w| ≤ ‖y.val - x.val‖ :=
    lp.norm_apply_le_norm (by simp) (y.val - x.val) w
  by_cases hw : w.length ≤ n
  · have hphi1 : branchingPhi w.length s = 1 := by
      apply branchingPhi_eq_one
      have hpow : (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2 : ℝ) ^ (w.length + 1) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.succ_le_succ hw)
      dsimp only [t₀] at hs_ge; linarith [ht₀_eq]
    rw [hphi1, one_mul]; exact hcoord
  · rcases hgt_disj w (not_le.1 hw) with hx0 | hy0
    · rw [hx0, sub_zero, abs_mul, abs_of_nonneg (branchingPhi_nonneg _ _)]
      rw [hx0, sub_zero] at hcoord
      exact (mul_le_of_le_one_left (abs_nonneg (y.val w)) (branchingPhi_le_one w.length s)).trans
        hcoord
    · rw [hy0, mul_zero]; simpa only [zero_sub, abs_neg, ge_iff_le, hy0] using hcoord

/-- Helper: leg 3 of the ball path, lifting `x` from depth `n` inside `Metric.ball x r`. -/
private theorem completeQBranchingTree_ball_leg3 (x y : CompleteQBranchingTree) {r : ℝ}
    (n : ℕ) (hdist_lt : dist y x < r)
    (hgt_disj : ∀ j : BranchingTree.Word, n < j.length → x.val j = 0 ∨ y.val j = 0)
    (t₀I : unitInterval) (ht₀_eq : t₀I.val = 1 - (1 / 2 : ℝ) ^ (n + 1)) :
    JoinedIn (Metric.ball x r) (branchingRetract x t₀I) x := by
  let t₀ : ℝ := t₀I.val
  have ht₀ := t₀I.property
  let γ : unitInterval → CompleteQBranchingTree := fun u ↦
    branchingRetract x ⟨t₀ + u.val * (1 - t₀), by
      have hu1 := u.property.1; have hu2 := u.property.2
      have h1 : 0 ≤ u.val * (1 - t₀) := mul_nonneg hu1 (by linarith [ht₀.2])
      have h2 : u.val * (1 - t₀) ≤ 1 - t₀ := mul_le_of_le_one_left (by linarith [ht₀.2]) hu2
      exact ⟨by linarith [ht₀.1], by linarith⟩⟩
  have hγ_cont : Continuous γ :=
    (continuous_branchingRetract x).comp
      ((continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
  have hγ0 : γ 0 = branchingRetract x t₀I := by
    apply Subtype.ext; ext w
    change branchingPhi w.length (t₀ + 0 * (1 - t₀)) * x.val w = branchingPhi w.length t₀ * x.val w
    ring_nf
  have hγ1 : γ 1 = x := by
    apply Subtype.ext; ext w
    change branchingPhi w.length (t₀ + 1 * (1 - t₀)) * x.val w = x.val w
    have h1 : t₀ + 1 * (1 - t₀) = 1 := by ring
    rw [h1, branchingPhi_eq_one (by
      have : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (w.length + 1) := by positivity
      linarith), one_mul]
  refine ⟨⟨⟨γ, hγ_cont⟩, hγ0, hγ1⟩, fun u ↦ ?_⟩
  change dist (γ u) x < r
  refine lt_of_le_of_lt ?_ hdist_lt
  rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm]
  refine lp.norm_le_of_forall_le (norm_nonneg _) fun w ↦ ?_
  let s : ℝ := t₀ + u.val * (1 - t₀)
  have hs_ge : t₀ ≤ s := by
    have : 0 ≤ u.val * (1 - t₀) := mul_nonneg u.property.1 (by linarith [ht₀.2])
    dsimp only [s]; linarith
  change |branchingPhi w.length s * x.val w - x.val w| ≤ ‖y.val - x.val‖
  have hcoord : |y.val w - x.val w| ≤ ‖y.val - x.val‖ :=
    lp.norm_apply_le_norm (by simp) (y.val - x.val) w
  by_cases hw : w.length ≤ n
  · have hphi1 : branchingPhi w.length s = 1 := by
      apply branchingPhi_eq_one
      have hpow : (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2 : ℝ) ^ (w.length + 1) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.succ_le_succ hw)
      dsimp only [t₀] at hs_ge; linarith [ht₀_eq]
    rw [hphi1, one_mul, sub_self, abs_zero]; exact norm_nonneg _
  · rcases hgt_disj w (not_le.1 hw) with hx0 | hy0
    · rw [hx0, mul_zero, sub_self, abs_zero]; exact norm_nonneg _
    · have hxb := BranchingTree.bounds x w
      have hle : |branchingPhi w.length s * x.val w - x.val w| ≤ x.val w := by
        rw [show branchingPhi w.length s * x.val w - x.val w =
          -(1 - branchingPhi w.length s) * x.val w by ring, abs_mul, abs_neg,
          abs_of_nonneg (by linarith [branchingPhi_le_one w.length s]),
          abs_of_nonneg hxb.1]
        exact mul_le_of_le_one_left hxb.1 (by linarith [branchingPhi_nonneg w.length s])
      have hcoord' : x.val w ≤ ‖y.val - x.val‖ := by
        simpa only [hy0, zero_sub, abs_neg, abs_of_nonneg hxb.1] using hcoord
      exact hle.trans hcoord'

/-- Helper: a segment along a depth-`n` edge stays in `Metric.ball x r`. -/
private theorem completeQBranchingTree_ball_seg_in (x y : CompleteQBranchingTree) {r : ℝ}
    (n : ℕ) (hdist_lt : dist y x < r)
    (hgt_disj : ∀ j : BranchingTree.Word, n < j.length → x.val j = 0 ∨ y.val j = 0)
    (w : BranchingTree.Word) (a b : unitInterval) (hwlen : w.length = n)
    (hbase : ∀ j : BranchingTree.Word, j.length < n → BranchingTree.base w j = x.val j)
    (hmid : ∀ t : ℝ, t ∈ Icc (min a.val b.val) (max a.val b.val) →
      |BranchingTree.scale w * t - x.val w| ≤ |y.val w - x.val w|)
    (hv_other : ∀ v : BranchingTree.Word, v.length = n → v ≠ w → x.val v ≤ |y.val v - x.val v|) :
    JoinedIn (Metric.ball x r) (BranchingTree.point w a) (BranchingTree.point w b) := by
  let γ : unitInterval → CompleteQBranchingTree := fun u ↦
    BranchingTree.point w ⟨(1 - u.val) * a.val + u.val * b.val, by
      have ha1 := a.property.1; have ha2 := a.property.2
      have hb1 := b.property.1; have hb2 := b.property.2
      have hu1 := u.property.1; have hu2 := u.property.2
      exact ⟨by nlinarith, by nlinarith⟩⟩
  have hγ_cont : Continuous γ :=
    (BranchingTree.continuous_point w).comp
      ((((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
  have hγ0 : γ 0 = BranchingTree.point w a := by
    dsimp only [γ]; congr 1; apply Subtype.ext; change (1 - 0) * a.val + 0 * b.val = a.val; ring
  have hγ1 : γ 1 = BranchingTree.point w b := by
    dsimp only [γ]; congr 1; apply Subtype.ext; change (1 - 1) * a.val + 1 * b.val = b.val; ring
  refine ⟨⟨⟨γ, hγ_cont⟩, hγ0, hγ1⟩, fun u ↦ ?_⟩
  change dist (γ u) x < r
  refine lt_of_le_of_lt ?_ hdist_lt
  rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm]
  refine lp.norm_le_of_forall_le (norm_nonneg _) fun j ↦ ?_
  let t : ℝ := (1 - u.val) * a.val + u.val * b.val
  have ht_mem : t ∈ Icc (min a.val b.val) (max a.val b.val) := by
    have hu1 := u.property.1; have hu2 := u.property.2
    exact ⟨by dsimp only [t]; cases le_total a.val b.val with
        | inl h => rw [min_eq_left h]; nlinarith
        | inr h => rw [min_eq_right h]; nlinarith,
      by dsimp only [t]; cases le_total a.val b.val with
        | inl h => rw [max_eq_right h]; nlinarith
        | inr h => rw [max_eq_left h]; nlinarith⟩
  change |BranchingTree.edge w t j - x.val j| ≤ ‖y.val - x.val‖
  have hcoord : |y.val j - x.val j| ≤ ‖y.val - x.val‖ :=
    lp.norm_apply_le_norm (by simp) (y.val - x.val) j
  by_cases hjw : j = w
  · subst hjw
    rw [BranchingTree.edge_self]
    exact (hmid t ht_mem).trans hcoord
  · by_cases hjlt : j.length < n
    · rw [BranchingTree.edge_other _ _ hjw, hbase j hjlt, sub_self, abs_zero]
      exact norm_nonneg _
    · by_cases hjeq : j.length = n
      · rw [BranchingTree.edge_coord_zero _ (hwlen.symm ▸ hjeq.ge) hjw, zero_sub, abs_neg,
          abs_of_nonneg (BranchingTree.bounds x j).1]
        exact (hv_other j hjeq hjw).trans hcoord
      · have hjgt : n < j.length := by omega
        rw [BranchingTree.edge_coord_zero _ (by omega) hjw, zero_sub, abs_neg,
          abs_of_nonneg (BranchingTree.bounds x j).1]
        rcases hgt_disj j hjgt with hx0 | hy0
        · rw [hx0]; exact norm_nonneg _
        · simpa only [ge_iff_le, hy0, zero_sub, abs_neg,
            abs_of_nonneg (BranchingTree.bounds x j).1] using hcoord

/-- Helper: branch case `wy ≠ wx` in leg 2 of the ball path. -/
private theorem completeQBranchingTree_ball_leg2_ne (x y : CompleteQBranchingTree) {r : ℝ}
    (n : ℕ) (hdist_lt : dist y x < r)
    (hgt_disj : ∀ j : BranchingTree.Word, n < j.length → x.val j = 0 ∨ y.val j = 0)
    (t₀I : unitInterval) (wy wx : BranchingTree.Word) (hwy_len : wy.length = n)
    (hwx_len : wx.length = n) (hwy_nz : y.val wy ≠ 0) (hwx_nz : x.val wx ≠ 0) (hweq : wy ≠ wx)
    (hwy_base : ∀ j : BranchingTree.Word, j.length < n → BranchingTree.base wy j = x.val j)
    (hwx_base : ∀ j : BranchingTree.Word, j.length < n → BranchingTree.base wx j = x.val j)
    (hy_eq : branchingRetract y t₀I = BranchingTree.point wy ⟨y.val wy / BranchingTree.scale wy, by
      have hb := BranchingTree.bounds y wy
      exact ⟨div_nonneg hb.1 (BranchingTree.scale_pos wy).le,
        (div_le_one (BranchingTree.scale_pos wy)).2 hb.2⟩⟩)
    (hx_eq : branchingRetract x t₀I = BranchingTree.point wx ⟨x.val wx / BranchingTree.scale wx, by
      have hb := BranchingTree.bounds x wx
      exact ⟨div_nonneg hb.1 (BranchingTree.scale_pos wx).le,
        (div_le_one (BranchingTree.scale_pos wx)).2 hb.2⟩⟩) :
    JoinedIn (Metric.ball x r) (branchingRetract y t₀I) (branchingRetract x t₀I) := by
  have hseg_in := completeQBranchingTree_ball_seg_in x y n hdist_lt hgt_disj
  have hxwy0 : x.val wy = 0 := by
    rw [BranchingTree.low_match x hwx_nz (hwx_len.symm ▸ hwy_len.le),
      BranchingTree.edge_coord_zero _ (hwx_len.symm ▸ hwy_len.ge) hweq]
  have hywx0 : y.val wx = 0 := by
    rw [BranchingTree.low_match y hwy_nz (hwy_len.symm ▸ hwx_len.le),
      BranchingTree.edge_coord_zero _ (hwy_len.symm ▸ hwx_len.ge) (Ne.symm hweq)]
  have h0eq : BranchingTree.point wy 0 = BranchingTree.point wx 0 := by
    apply Subtype.ext; ext j
    change BranchingTree.edge wy 0 j = BranchingTree.edge wx 0 j
    rw [BranchingTree.edge_zero, BranchingTree.edge_zero]
    by_cases hjlt : j.length < n
    · rw [hwy_base j hjlt, hwx_base j hjlt]
    · rw [BranchingTree.base_coord_zero (by omega), BranchingTree.base_coord_zero (by omega)]
  have hdown : JoinedIn (Metric.ball x r) (branchingRetract y t₀I) (BranchingTree.point wy 0) := by
    rw [hy_eq]
    refine hseg_in wy _ 0 hwy_len hwy_base (fun t ht ↦ ?_) (fun v hvlen hvw ↦ ?_)
    · have hsp := BranchingTree.scale_pos wy
      have hyb := BranchingTree.bounds y wy
      have hmin : min (y.val wy / BranchingTree.scale wy) (0 : ℝ) = 0 :=
        min_eq_right (div_nonneg hyb.1 hsp.le)
      have hmax : max (y.val wy / BranchingTree.scale wy) (0 : ℝ) =
          y.val wy / BranchingTree.scale wy :=
        max_eq_left (div_nonneg hyb.1 hsp.le)
      change t ∈ Icc (min (y.val wy / BranchingTree.scale wy) (0 : ℝ))
        (max (y.val wy / BranchingTree.scale wy) (0 : ℝ)) at ht
      rw [hmin, hmax] at ht
      rw [hxwy0, sub_zero, sub_zero, abs_of_nonneg (mul_nonneg hsp.le ht.1), abs_of_nonneg hyb.1]
      exact (mul_le_mul_of_nonneg_left ht.2 hsp.le).trans_eq (mul_div_cancel₀ _ hsp.ne')
    · by_cases hvx : v = wx
      · subst hvx; rw [hywx0, zero_sub, abs_neg, abs_of_nonneg (BranchingTree.bounds x v).1]
      · have hxv0 : x.val v = 0 := by
          rw [BranchingTree.low_match x hwx_nz (hwx_len.symm ▸ hvlen.le),
            BranchingTree.edge_coord_zero _ (hwx_len.symm ▸ hvlen.ge) hvx]
        rw [hxv0]; exact abs_nonneg _
  have hup : JoinedIn (Metric.ball x r) (BranchingTree.point wx 0) (branchingRetract x t₀I) := by
    rw [hx_eq]
    refine hseg_in wx 0 _ hwx_len hwx_base (fun t ht ↦ ?_) (fun v hvlen hvw ↦ ?_)
    · have hsp := BranchingTree.scale_pos wx
      have hxb := BranchingTree.bounds x wx
      have hmin : min (0 : ℝ) (x.val wx / BranchingTree.scale wx) = 0 :=
        min_eq_left (div_nonneg hxb.1 hsp.le)
      have hmax : max (0 : ℝ) (x.val wx / BranchingTree.scale wx) =
          x.val wx / BranchingTree.scale wx :=
        max_eq_right (div_nonneg hxb.1 hsp.le)
      change t ∈ Icc (min (0 : ℝ) (x.val wx / BranchingTree.scale wx))
        (max (0 : ℝ) (x.val wx / BranchingTree.scale wx)) at ht
      rw [hmin, hmax] at ht
      have hle : BranchingTree.scale wx * t ≤ x.val wx :=
        (mul_le_mul_of_nonneg_left ht.2 hsp.le).trans_eq (mul_div_cancel₀ _ hsp.ne')
      rw [hywx0, zero_sub, abs_neg, abs_of_nonneg hxb.1, abs_of_nonpos (by linarith)]
      have := mul_nonneg hsp.le ht.1
      linarith
    · have hxv0 : x.val v = 0 := by
        rw [BranchingTree.low_match x hwx_nz (hwx_len.symm ▸ hvlen.le),
          BranchingTree.edge_coord_zero _ (hwx_len.symm ▸ hvlen.ge) hvw]
      rw [hxv0]; exact abs_nonneg _
  exact hdown.trans (h0eq ▸ hup)

/-- Helper: every open ball in `CompleteQBranchingTree` is path-connected. -/
private theorem completeQBranchingTree_ball_joinedIn (x : CompleteQBranchingTree) {r : ℝ}
    {y : CompleteQBranchingTree} (hy : y ∈ Metric.ball x r) :
    JoinedIn (Metric.ball x r) y x := by
  classical
  by_cases hxy : y = x
  · subst hxy; exact JoinedIn.refl hy
  have hex_diff : ∃ n : ℕ, ∃ w : BranchingTree.Word, w.length = n ∧ x.val w ≠ y.val w := by
    by_contra hall
    push Not at hall
    apply hxy
    apply Subtype.ext
    ext w
    exact (hall w.length w rfl).symm
  let n := Nat.find hex_diff
  have hlt_eq : ∀ w : BranchingTree.Word, w.length < n → x.val w = y.val w := fun w hw ↦ by
    by_contra hne
    exact Nat.find_min hex_diff hw ⟨w, rfl, hne⟩
  have hgt_disj : ∀ j : BranchingTree.Word, n < j.length → x.val j = 0 ∨ y.val j = 0 := by
    intro j hj
    by_contra hboth
    push Not at hboth
    obtain ⟨w, hwlen, hne⟩ := Nat.find_spec hex_diff
    apply hne
    rw [BranchingTree.low_match x hboth.1 (hwlen ▸ hj.le),
      BranchingTree.low_match y hboth.2 (hwlen ▸ hj.le),
      BranchingTree.edge_other _ _ (fun h ↦ by subst h; omega),
      BranchingTree.edge_other _ _ (fun h ↦ by subst h; omega)]
  have hdist_lt : dist y x < r := hy
  let t₀ : ℝ := 1 - (1 / 2 : ℝ) ^ (n + 1)
  have ht₀ : t₀ ∈ Icc (0 : ℝ) 1 := by
    dsimp only [t₀]
    have h1 : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 1) := by positivity
    have h2 : (1 / 2 : ℝ) ^ (n + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    exact ⟨by linarith, by linarith⟩
  let t₀I : unitInterval := ⟨t₀, ht₀⟩
  have hleg1 := completeQBranchingTree_ball_leg1 x y n hdist_lt hgt_disj t₀I rfl
  have hleg3 := completeQBranchingTree_ball_leg3 x y n hdist_lt hgt_disj t₀I rfl
  have htrunc : ∀ (z : CompleteQBranchingTree) (w : BranchingTree.Word),
      (branchingRetract z t₀I).val w = if w.length ≤ n then z.val w else 0 := by
    intro z w
    change branchingPhi w.length t₀ * z.val w = _
    split_ifs with hw
    · rw [branchingPhi_eq_one (by
        have hpow : (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2 : ℝ) ^ (w.length + 1) :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.succ_le_succ hw)
        dsimp only [t₀]; linarith), one_mul]
    · rw [branchingPhi_eq_zero (by
        have hpow : (1 / 2 : ℝ) ^ w.length ≤ (1 / 2 : ℝ) ^ (n + 1) :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (not_le.1 hw)
        dsimp only [t₀]; linarith), zero_mul]
  have hpoint_eq : ∀ (z : CompleteQBranchingTree) (w : BranchingTree.Word),
      w.length = n → z.val w ≠ 0 →
      branchingRetract z t₀I = BranchingTree.point w ⟨z.val w / BranchingTree.scale w, by
        have hb := BranchingTree.bounds z w
        exact ⟨div_nonneg hb.1 (BranchingTree.scale_pos w).le,
          (div_le_one (BranchingTree.scale_pos w)).2 hb.2⟩⟩ := by
    intro z w hwlen hznz
    apply Subtype.ext; ext j
    rw [htrunc z j]
    by_cases hj : j.length ≤ n
    · simp only [hj, ↓reduceIte]
      exact BranchingTree.low_match z hznz (hwlen.symm ▸ hj)
    · simp only [hj, ↓reduceIte]
      have hjne : j ≠ w := fun h ↦ hj (h ▸ hwlen.le)
      exact (BranchingTree.edge_coord_zero _ (hwlen.symm ▸ (not_le.1 hj).le) hjne).symm
  have hbase_eq : ∀ (z : CompleteQBranchingTree) (w : BranchingTree.Word),
      w.length = n → (∀ v : BranchingTree.Word, v.length = n → z.val v = 0) →
      (∃ z' : CompleteQBranchingTree, (∀ j, j.length < n → z'.val j = z.val j) ∧ z'.val w ≠ 0) →
      branchingRetract z t₀I = BranchingTree.point w 0 := by
    rintro z w hwlen hz0 ⟨z', hz'eq, hz'nz⟩
    apply Subtype.ext; ext j
    rw [htrunc z j]
    by_cases hjlt : j.length < n
    · simp only [hjlt.le, ↓reduceIte]
      rw [← hz'eq j hjlt, BranchingTree.low_match z' hz'nz (hwlen.symm ▸ hjlt.le),
        BranchingTree.edge_other _ _ (fun h ↦ by subst h; omega)]
      change BranchingTree.base w j = BranchingTree.edge w 0 j
      rw [BranchingTree.edge_zero]
    · by_cases hjeq : j.length = n
      · simp only [hjeq.le, ↓reduceIte]
        rw [hz0 j hjeq]
        change 0 = BranchingTree.edge w 0 j
        rw [BranchingTree.edge_zero, BranchingTree.base_coord_zero (hwlen.symm ▸ hjeq.ge)]
      · have hjgt : ¬ j.length ≤ n := by omega
        simp only [hjgt, ↓reduceIte]
        change 0 = BranchingTree.edge w 0 j
        rw [BranchingTree.edge_zero, BranchingTree.base_coord_zero (by omega)]
  have hseg_in := completeQBranchingTree_ball_seg_in x y n hdist_lt hgt_disj
  -- Now split on whether `y` and `x` have nonzero depth-`n` words.
  have hleg2 : JoinedIn (Metric.ball x r) (branchingRetract y t₀I) (branchingRetract x t₀I) := by
    by_cases hyex : ∃ wy : BranchingTree.Word, wy.length = n ∧ y.val wy ≠ 0
    · obtain ⟨wy, hwy_len, hwy_nz⟩ := hyex
      have hwy_base : ∀ j : BranchingTree.Word, j.length < n →
          BranchingTree.base wy j = x.val j := fun j hj ↦ by
        rw [hlt_eq j hj, BranchingTree.low_match y hwy_nz (hwy_len.symm ▸ hj.le),
          BranchingTree.edge_other _ _ (fun h ↦ by subst h; omega)]
      by_cases hxex : ∃ wx : BranchingTree.Word, wx.length = n ∧ x.val wx ≠ 0
      · obtain ⟨wx, hwx_len, hwx_nz⟩ := hxex
        have hwx_base : ∀ j : BranchingTree.Word, j.length < n →
            BranchingTree.base wx j = x.val j := fun j hj ↦ by
          rw [BranchingTree.low_match x hwx_nz (hwx_len.symm ▸ hj.le),
            BranchingTree.edge_other _ _ (fun h ↦ by subst h; omega)]
        by_cases hweq : wy = wx
        · subst hweq
          rw [hpoint_eq y wy hwy_len hwy_nz, hpoint_eq x wy hwy_len hwx_nz]
          refine hseg_in wy _ _ hwy_len hwy_base (fun t ht ↦ ?_) (fun v hvlen hvw ↦ ?_)
          · have hsp := BranchingTree.scale_pos wy
            have h1 : min (y.val wy) (x.val wy) ≤ BranchingTree.scale wy * t := by
              have := mul_le_mul_of_nonneg_left ht.1 hsp.le
              rw [mul_min_of_nonneg _ _ hsp.le, mul_div_cancel₀ _ hsp.ne',
                mul_div_cancel₀ _ hsp.ne'] at this
              exact this
            have h2 : BranchingTree.scale wy * t ≤ max (y.val wy) (x.val wy) := by
              have := mul_le_mul_of_nonneg_left ht.2 hsp.le
              rw [mul_max_of_nonneg _ _ hsp.le, mul_div_cancel₀ _ hsp.ne',
                mul_div_cancel₀ _ hsp.ne'] at this
              exact this
            cases le_total (y.val wy) (x.val wy) with
            | inl h =>
              rw [min_eq_left h] at h1; rw [max_eq_right h] at h2
              rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]; linarith
            | inr h =>
              rw [min_eq_right h] at h1; rw [max_eq_left h] at h2
              rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]; linarith
          · have hxv0 : x.val v = 0 := by
              rw [BranchingTree.low_match x hwx_nz (hwy_len.symm ▸ hvlen.le),
                BranchingTree.edge_coord_zero _ (hwy_len.symm ▸ hvlen.ge) hvw]
            rw [hxv0]; exact abs_nonneg _
        · exact completeQBranchingTree_ball_leg2_ne x y n hdist_lt hgt_disj t₀I wy wx
            hwy_len hwx_len hwy_nz hwx_nz hweq hwy_base hwx_base
            (hpoint_eq y wy hwy_len hwy_nz) (hpoint_eq x wx hwx_len hwx_nz)
      · -- `y` has active depth-`n` word `wy`, while `x` has all depth-`n` words `0`.
        push Not at hxex
        rw [hpoint_eq y wy hwy_len hwy_nz,
          hbase_eq x wy hwy_len hxex ⟨y, fun j hj ↦ (hlt_eq j hj).symm, hwy_nz⟩]
        refine hseg_in wy _ 0 hwy_len hwy_base (fun t ht ↦ ?_) (fun v hvlen _ ↦ ?_)
        · have hsp := BranchingTree.scale_pos wy
          have hyb := BranchingTree.bounds y wy
          have hmin : min (y.val wy / BranchingTree.scale wy) (0 : ℝ) = 0 :=
            min_eq_right (div_nonneg hyb.1 hsp.le)
          have hmax : max (y.val wy / BranchingTree.scale wy) (0 : ℝ) =
              y.val wy / BranchingTree.scale wy :=
            max_eq_left (div_nonneg hyb.1 hsp.le)
          change t ∈ Icc (min (y.val wy / BranchingTree.scale wy) (0 : ℝ))
            (max (y.val wy / BranchingTree.scale wy) (0 : ℝ)) at ht
          rw [hmin, hmax] at ht
          rw [hxex wy hwy_len, sub_zero, sub_zero, abs_of_nonneg (mul_nonneg hsp.le ht.1),
            abs_of_nonneg hyb.1]
          exact (mul_le_mul_of_nonneg_left ht.2 hsp.le).trans_eq (mul_div_cancel₀ _ hsp.ne')
        · rw [hxex v hvlen]; exact abs_nonneg _
    · -- `y` has all depth-`n` words `0`; since `x` and `y` differ at depth `n`, `x` has an active
      -- depth-`n` word `wx`.
      push Not at hyex
      obtain ⟨wx, hwx_len, hne⟩ := Nat.find_spec hex_diff
      have hwx_nz : x.val wx ≠ 0 := by rwa [hyex wx hwx_len] at hne
      have hwx_base : ∀ j : BranchingTree.Word, j.length < n →
          BranchingTree.base wx j = x.val j := fun j hj ↦ by
        rw [BranchingTree.low_match x hwx_nz (hwx_len.symm ▸ hj.le),
          BranchingTree.edge_other _ _ (fun h ↦ by subst h; omega)]
      rw [hbase_eq y wx hwx_len hyex ⟨x, hlt_eq, hwx_nz⟩, hpoint_eq x wx hwx_len hwx_nz]
      refine hseg_in wx 0 _ hwx_len hwx_base (fun t ht ↦ ?_) (fun v hvlen hvw ↦ ?_)
      · have hsp := BranchingTree.scale_pos wx
        have hxb := BranchingTree.bounds x wx
        have hmin : min (0 : ℝ) (x.val wx / BranchingTree.scale wx) = 0 :=
          min_eq_left (div_nonneg hxb.1 hsp.le)
        have hmax : max (0 : ℝ) (x.val wx / BranchingTree.scale wx) =
            x.val wx / BranchingTree.scale wx :=
          max_eq_right (div_nonneg hxb.1 hsp.le)
        change t ∈ Icc (min (0 : ℝ) (x.val wx / BranchingTree.scale wx))
          (max (0 : ℝ) (x.val wx / BranchingTree.scale wx)) at ht
        rw [hmin, hmax] at ht
        have hle : BranchingTree.scale wx * t ≤ x.val wx :=
          (mul_le_mul_of_nonneg_left ht.2 hsp.le).trans_eq (mul_div_cancel₀ _ hsp.ne')
        rw [hyex wx hwx_len, zero_sub, abs_neg, abs_of_nonneg hxb.1,
          abs_of_nonpos (by linarith)]
        have := mul_nonneg hsp.le ht.1
        linarith
      · have hxv0 : x.val v = 0 := by
          rw [BranchingTree.low_match x hwx_nz (hwx_len.symm ▸ hvlen.le),
            BranchingTree.edge_coord_zero _ (hwx_len.symm ▸ hvlen.ge) hvw]
        rw [hxv0]; exact abs_nonneg _
  exact (hleg1.trans hleg2).trans hleg3

/-- `CompleteQBranchingTree` is locally path-connected: every open metric ball is path-connected. -/
theorem completeQBranchingTree_locallyPathConnected :
    LocallyPathConnectedSpace CompleteQBranchingTree where
  path_connected_basis x := by
    refine ⟨fun U ↦ ?_⟩
    constructor
    · intro hU
      obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.1 hU
      refine ⟨Metric.ball x r, ⟨Metric.ball_mem_nhds x hr, ?_⟩, hball⟩
      refine ⟨x, Metric.mem_ball_self hr, fun y hy ↦
        (completeQBranchingTree_ball_joinedIn x hy).symm⟩
    · rintro ⟨V, ⟨hVn, _⟩, hVU⟩
      exact mem_of_superset hVn hVU

/-- `CompleteQBranchingTree` is not biconnected: `{x | x.val [] ≤ 1/2}` and `{x | 1/2 < x.val []}`
partition it into two disjoint nondegenerate connected (in fact path-connected) sets. -/
theorem completeQBranchingTree_not_biconnected : ¬ BiconnectedSpace CompleteQBranchingTree := by
  intro hbi
  let A : Set CompleteQBranchingTree := {x | x.val [] ≤ (1 / 2 : ℝ)}
  let B : Set CompleteQBranchingTree := {x | (1 / 2 : ℝ) < x.val []}
  -- Helper: retract any `x` down to `t = 1/2` (which preserves `x.val []`!).
  have hretract_half : ∀ (x : CompleteQBranchingTree),
      JoinedIn {z : CompleteQBranchingTree | z.val [] = x.val []} x
        (BranchingTree.point [] ⟨x.val [], by
          simpa [BranchingTree.scale] using BranchingTree.bounds x []⟩) := by
    intro x
    let γ : unitInterval → CompleteQBranchingTree := fun u ↦
      branchingRetract x ⟨1 - u.val / 2, by
        have hu1 := u.property.1; have hu2 := u.property.2; exact ⟨by linarith, by linarith⟩⟩
    have hγ_cont : Continuous γ :=
      (continuous_branchingRetract x).comp
        ((continuous_const.sub (continuous_subtypeVal.div_const 2)).subtype_mk _)
    have hγ0 : γ 0 = x := by
      apply Subtype.ext; ext w
      change branchingPhi w.length (1 - 0 / 2) * x.val w = x.val w
      rw [zero_div, sub_zero, branchingPhi_eq_one (by
        have : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (w.length + 1) := by positivity
        linarith), one_mul]
    have hγ1 : γ 1 = BranchingTree.point [] ⟨x.val [], by
        simpa [BranchingTree.scale] using BranchingTree.bounds x []⟩ := by
      apply Subtype.ext; ext w
      change branchingPhi w.length (1 - 1 / 2) * x.val w = BranchingTree.edge [] (x.val []) w
      cases w with
      | nil =>
        rw [List.length_nil, branchingPhi_eq_one (by norm_num), one_mul,
          BranchingTree.edge_self, BranchingTree.scale, List.length_nil, pow_zero, one_mul]
      | cons k u =>
        rw [branchingPhi_eq_zero (by
          have : (1 / 2 : ℝ) ^ (k :: u).length ≤ 1 / 2 := by
            calc (1 / 2 : ℝ) ^ (k :: u).length ≤ (1 / 2 : ℝ) ^ 1 :=
                  pow_le_pow_of_le_one (by norm_num) (by norm_num) (by simp)
              _ = 1 / 2 := pow_one _
          linarith), zero_mul, BranchingTree.edge_coord_zero _ (Nat.zero_le _) (by simp)]
    refine ⟨⟨⟨γ, hγ_cont⟩, hγ0, hγ1⟩, fun u ↦ ?_⟩
    change branchingPhi ([] : BranchingTree.Word).length (1 - u.val / 2) * x.val [] = x.val []
    rw [List.length_nil, branchingPhi_eq_one (by have := u.property.2; norm_num; linarith), one_mul]
  -- Every point of `A` joins to `point [] 0` inside `A`.
  have hA_pre : IsPreconnected A := by
    refine (IsPathConnected.isConnected ⟨BranchingTree.point [] 0, by
      change BranchingTree.edge [] 0 [] ≤ 1 / 2
      rw [BranchingTree.edge_self, mul_zero]; norm_num, fun x hxA ↦ ?_⟩).isPreconnected
    have h1 : JoinedIn A x (BranchingTree.point [] ⟨x.val [], by
        simpa [BranchingTree.scale] using BranchingTree.bounds x []⟩) :=
      (hretract_half x).mono fun z hz ↦ by
        change z.val [] ≤ 1 / 2
        have hz' : z.val [] = x.val [] := hz
        rw [hz']; exact hxA
    let γ : unitInterval → CompleteQBranchingTree := fun u ↦
      BranchingTree.point [] ⟨u.val * x.val [], by
        have hx := BranchingTree.bounds x []
        simp only [BranchingTree.scale, List.length_nil, pow_zero] at hx
        exact ⟨mul_nonneg u.property.1 hx.1,
          (mul_le_of_le_one_left hx.1 u.property.2).trans hx.2⟩⟩
    have h2 : JoinedIn A (BranchingTree.point [] 0) (BranchingTree.point [] ⟨x.val [], by
        simpa [BranchingTree.scale] using BranchingTree.bounds x []⟩) := by
      refine ⟨⟨⟨γ, (BranchingTree.continuous_point []).comp
        ((continuous_subtypeVal.mul continuous_const).subtype_mk _)⟩,
        by dsimp only [γ]; congr 1; apply Subtype.ext; change (0 : ℝ) * x.val [] = 0; ring,
        by dsimp only [γ]; congr 1; apply Subtype.ext; change (1 : ℝ) * x.val [] = x.val []; ring⟩,
        fun u ↦ ?_⟩
      change BranchingTree.edge [] (u.val * x.val []) [] ≤ 1 / 2
      rw [BranchingTree.edge_self, BranchingTree.scale, List.length_nil, pow_zero, one_mul]
      have hx0 : 0 ≤ x.val [] := (BranchingTree.bounds x []).1
      exact (mul_le_of_le_one_left hx0 u.property.2).trans hxA
    exact h2.trans h1.symm
  -- Every point of `B` joins to `point [] 1` inside `B`.
  have hB_pre : IsPreconnected B := by
    refine (IsPathConnected.isConnected ⟨BranchingTree.point [] 1, by
      change (1 / 2 : ℝ) < BranchingTree.edge [] 1 []
      rw [BranchingTree.edge_self, BranchingTree.scale]; norm_num,
      fun x hxB ↦ ?_⟩).isPreconnected
    have h1 : JoinedIn B x (BranchingTree.point [] ⟨x.val [], by
        simpa [BranchingTree.scale] using BranchingTree.bounds x []⟩) :=
      (hretract_half x).mono fun z hz ↦ by
        change (1 / 2 : ℝ) < z.val []
        have hz' : z.val [] = x.val [] := hz
        rw [hz']; exact hxB
    let γ : unitInterval → CompleteQBranchingTree := fun u ↦
      BranchingTree.point [] ⟨(1 - u.val) * 1 + u.val * x.val [], by
        have hx := BranchingTree.bounds x []
        simp only [BranchingTree.scale, List.length_nil, pow_zero] at hx
        have hu1 := u.property.1; have hu2 := u.property.2
        exact ⟨by nlinarith [hx.1], by nlinarith [hx.2]⟩⟩
    have h2 : JoinedIn B (BranchingTree.point [] 1) (BranchingTree.point [] ⟨x.val [], by
        simpa [BranchingTree.scale] using BranchingTree.bounds x []⟩) := by
      refine ⟨⟨⟨γ, (BranchingTree.continuous_point []).comp
        ((((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)).subtype_mk _)⟩,
        by dsimp only [γ]; congr 1; apply Subtype.ext; change (1 - 0) * 1 + 0 * x.val [] = 1; ring,
        by dsimp only [γ]; congr 1; apply Subtype.ext
           change (1 - 1) * 1 + 1 * x.val [] = x.val []; ring⟩,
        fun u ↦ ?_⟩
      change (1 / 2 : ℝ) < BranchingTree.edge [] ((1 - u.val) * 1 + u.val * x.val []) []
      rw [BranchingTree.edge_self, BranchingTree.scale, List.length_nil, pow_zero, one_mul]
      have hu1 := u.property.1; have hu2 := u.property.2
      have hxb : (1 / 2 : ℝ) < x.val [] := hxB
      have h1 : 0 ≤ (1 - u.val) * (1 - 1 / 2) := mul_nonneg (by linarith) (by norm_num)
      have h2 : 0 ≤ u.val * (x.val [] - 1 / 2) := mul_nonneg hu1 (by linarith)
      by_cases hu0 : u.val = 0
      · rw [hu0]; norm_num
      · have hpos : 0 < u.val * (x.val [] - 1 / 2) :=
          mul_pos (lt_of_le_of_ne hu1 (Ne.symm hu0)) (by linarith)
        linarith
    exact h2.trans h1.symm
  have hdisj : Disjoint A B :=
    Set.disjoint_left.2 fun _ hA hB ↦ not_lt_of_ge (show _ ≤ (1 / 2 : ℝ) from hA) hB
  have hunion : A ∪ B = Set.univ := by
    ext x; simp only [mem_union, mem_univ, iff_true, A, B, Set.mem_ofPred_eq]; exact le_or_gt _ _
  rcases hbi.partition_subsingleton A B hA_pre hB_pre hdisj hunion with hA1 | hB1
  · have h0 : BranchingTree.point [] 0 ∈ A := by
      change BranchingTree.edge [] 0 [] ≤ 1 / 2
      rw [BranchingTree.edge_self, mul_zero]; norm_num
    have hq : BranchingTree.point [] ⟨1 / 2, by norm_num⟩ ∈ A := by
      change BranchingTree.edge [] (1 / 2) [] ≤ 1 / 2
      rw [BranchingTree.edge_self, BranchingTree.scale]; norm_num
    have heq := congrArg (fun z : CompleteQBranchingTree ↦ z.val []) (hA1 h0 hq)
    change BranchingTree.edge [] 0 [] = BranchingTree.edge [] (1 / 2) [] at heq
    rw [BranchingTree.edge_self, BranchingTree.edge_self, BranchingTree.scale] at heq
    norm_num at heq
  · have h1 : BranchingTree.point [] 1 ∈ B := by
      change (1 / 2 : ℝ) < BranchingTree.edge [] 1 []
      rw [BranchingTree.edge_self, BranchingTree.scale]; norm_num
    have hq : BranchingTree.point [] ⟨3 / 4, by norm_num⟩ ∈ B := by
      change (1 / 2 : ℝ) < BranchingTree.edge [] (3 / 4) []
      rw [BranchingTree.edge_self, BranchingTree.scale]; norm_num
    have heq := congrArg (fun z : CompleteQBranchingTree ↦ z.val []) (hB1 h1 hq)
    change BranchingTree.edge [] 1 [] = BranchingTree.edge [] (3 / 4) [] at heq
    rw [BranchingTree.edge_self, BranchingTree.edge_self, BranchingTree.scale] at heq
    norm_num at heq

/-- `CompleteQBranchingTree` has a countable dispersion set: removing the countable set of
rational interior points of all finite edges leaves a totally disconnected subspace. -/
theorem completeQBranchingTree_hasCountableDispersionSet :
    HasCountableDispersionSet CompleteQBranchingTree := by
  classical
  let D : Set CompleteQBranchingTree :=
    range fun p : BranchingTree.Word × {q : ℚ // (0 : ℚ) < q ∧ q < 1} ↦
      BranchingTree.point p.1 ⟨p.2.val, ⟨by exact_mod_cast p.2.property.1.le,
        by exact_mod_cast p.2.property.2.le⟩⟩
  refine ⟨D, countable_range _, fun S hSD hSpre x hxS y hyS ↦ ?_⟩
  by_contra hne
  -- Pick a word `w` where `x` and `y` differ.
  have hex : ∃ w : BranchingTree.Word, x.val w ≠ y.val w := by
    by_contra hall
    push Not at hall
    exact hne (Subtype.ext (by ext w; exact hall w))
  obtain ⟨w, hne_w⟩ := hex
  wlog hlt : x.val w < y.val w generalizing x y
  · exact this y hyS x hxS (Ne.symm hne) (Ne.symm hne_w)
      (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne_w))
  have hsp := BranchingTree.scale_pos w
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (div_lt_div_of_pos_right hlt hsp)
  have hq_pos : (0 : ℚ) < q := by
    have h0 : (0 : ℝ) ≤ x.val w / BranchingTree.scale w :=
      div_nonneg (BranchingTree.bounds x w).1 hsp.le
    exact_mod_cast h0.trans_lt hq1
  have hq_lt1 : q < (1 : ℚ) := by
    have h1 : y.val w / BranchingTree.scale w ≤ 1 :=
      (div_le_one hsp).2 (BranchingTree.bounds y w).2
    exact_mod_cast hq2.trans_le h1
  let U : Set CompleteQBranchingTree := {z | BranchingTree.scale w * (q : ℝ) < z.val w}
  have hUo : IsOpen U :=
    isOpen_lt continuous_const ((BranchingTree.coordinate_continuous w).comp continuous_subtypeVal)
  -- `Uᶜ ∩ Dᶜ` is open in `Dᶜ`: any `z ∈ Dᶜ \ U` either has `z.val w < scale w * q` (open) or
  -- `z.val w = scale w * q` with some active child `k :: w`, and `{u | u.val (k :: w) ≠ 0}` is an
  -- open neighbourhood of `z` disjoint from `U`!
  have hV_ex : ∀ z ∈ Dᶜ \ U, ∃ V : Set CompleteQBranchingTree,
      IsOpen V ∧ z ∈ V ∧ Disjoint V U := by
    rintro z ⟨hzDc, hznotU⟩
    have hle : z.val w ≤ BranchingTree.scale w * (q : ℝ) := not_lt.1 hznotU
    rcases lt_or_eq_of_le hle with hltz | heqz
    · refine ⟨{u | u.val w < BranchingTree.scale w * (q : ℝ)},
        isOpen_lt ((BranchingTree.coordinate_continuous w).comp continuous_subtypeVal)
          continuous_const, hltz, Set.disjoint_left.2 fun _ h1 h2 ↦
            not_lt_of_gt (show _ < BranchingTree.scale w * (q : ℝ) from h1) h2⟩
    · -- `z.val w = scale w * q > 0`, and `z ∉ D`, so `z ≠ point w q`.
      let pq : CompleteQBranchingTree :=
        BranchingTree.point w ⟨(q : ℝ), ⟨by exact_mod_cast hq_pos.le,
          by exact_mod_cast hq_lt1.le⟩⟩
      have hz_ne_pq : z ≠ pq := fun h ↦ hzDc (h ▸ ⟨(w, ⟨q, hq_pos, hq_lt1⟩), rfl⟩)
      have hzw_nz : z.val w ≠ 0 := by
        rw [heqz]; exact mul_ne_zero hsp.ne' (by exact_mod_cast hq_pos.ne')
      -- `z` agrees with `pq` on all words of length `≤ w.length`, so `z.val v ≠ 0` for some
      -- word `v` of length `> w.length`.
      have hex_gt : ∃ v : BranchingTree.Word, w.length < v.length ∧ z.val v ≠ 0 := by
        by_contra hall
        push Not at hall
        apply hz_ne_pq
        apply Subtype.ext; ext j
        by_cases hj : j.length ≤ w.length
        · rw [BranchingTree.low_match z hzw_nz hj, heqz, mul_div_cancel_left₀ _ hsp.ne']
          rfl
        · rw [hall j (not_le.1 hj)]
          exact (BranchingTree.edge_coord_zero _ (not_le.1 hj).le
            (fun h ↦ hj (h ▸ le_rfl))).symm
      -- Descend from `v` to a child `k :: w` of `w` with `z.val (k :: w) ≠ 0`.
      obtain ⟨v, hvgt, hvnz⟩ := hex_gt
      have hchild : ∃ k : BranchingTree.Label, z.val (k :: w) ≠ 0 := by
        have hdesc : ∀ m : ℕ, ∀ u : BranchingTree.Word,
            u.length = w.length + 1 + m → z.val u ≠ 0 → ∃ k : BranchingTree.Label,
              z.val (k :: w) ≠ 0 := by
          intro m
          induction m with
          | zero =>
            intro u hulen hunz
            cases u with
            | nil => simp only [List.length_nil, add_zero, Nat.right_eq_add, Nat.add_eq_zero_iff,
                List.length_eq_zero_iff, one_ne_zero, and_false] at hulen
            | cons k u' =>
              have hu'_len : u'.length = w.length := by simpa only [List.length_cons, add_zero,
                  Nat.add_right_cancel_iff] using hulen
              have hu'_eq : u' = w := by
                by_contra hne'
                have h1 : z.val u' = BranchingTree.scale u' * BranchingTree.attach k :=
                  BranchingTree.parent_eq z hunz
                have h2 : z.val u' = 0 := by
                  rw [BranchingTree.low_match z hzw_nz hu'_len.le,
                    BranchingTree.edge_coord_zero _ hu'_len.ge hne']
                have hpos : 0 < BranchingTree.scale u' * BranchingTree.attach k :=
                  mul_pos (BranchingTree.scale_pos _) (BranchingTree.attach_pos _)
                linarith
              exact ⟨k, hu'_eq ▸ hunz⟩
          | succ m ih =>
            intro u hulen hunz
            cases u with
            | nil => simp only [List.length_nil, reduceCtorEq] at hulen
            | cons k u' =>
              have hu'_nz : z.val u' ≠ 0 := by
                rw [BranchingTree.parent_eq z hunz]
                exact mul_ne_zero (BranchingTree.scale_pos _).ne' (BranchingTree.attach_pos _).ne'
              exact ih u' (by simp only [List.length_cons] at hulen; omega) hu'_nz
        exact hdesc (v.length - (w.length + 1)) v (by omega) hvnz
      obtain ⟨k, hknz⟩ := hchild
      have hattach : BranchingTree.scale w * BranchingTree.attach k =
          BranchingTree.scale w * (q : ℝ) := by
        rw [← BranchingTree.parent_eq z hknz, heqz]
      refine ⟨{u | u.val (k :: w) ≠ 0},
        isOpen_ne.preimage ((BranchingTree.coordinate_continuous (k :: w)).comp
          continuous_subtypeVal), hknz, Set.disjoint_left.2 fun u hu1 hu2 ↦ ?_⟩
      have huw : u.val w = BranchingTree.scale w * (q : ℝ) :=
        (BranchingTree.parent_eq u hu1).trans hattach
      exact not_lt_of_ge huw.le hu2
  let W : Set CompleteQBranchingTree :=
    ⋃ z : {u // u ∈ Dᶜ \ U}, (hV_ex z.val z.property).choose
  have hWo : IsOpen W := isOpen_iUnion fun z ↦ (hV_ex z.val z.property).choose_spec.1
  have hSW : S ⊆ U ∪ W := fun z hzS ↦ by
    by_cases hzU : z ∈ U
    · exact Or.inl hzU
    · exact Or.inr (mem_iUnion.2 ⟨⟨z, hSD hzS, hzU⟩, (hV_ex z ⟨hSD hzS, hzU⟩).choose_spec.2.1⟩)
  have hdisj : Disjoint U W := by
    rw [Set.disjoint_iUnion_right]
    intro z
    exact (hV_ex z.val z.property).choose_spec.2.2.symm
  have hxW : x ∈ W := by
    have hxnotU : x ∉ U := fun h ↦ by
      have : (q : ℝ) < x.val w / BranchingTree.scale w := (lt_div_iff₀' hsp).2 h
      linarith
    exact mem_iUnion.2 ⟨⟨x, hSD hxS, hxnotU⟩, (hV_ex x ⟨hSD hxS, hxnotU⟩).choose_spec.2.1⟩
  have hyU : y ∈ U := (lt_div_iff₀' hsp).1 hq2
  obtain ⟨z, _, hzU, hzW⟩ := hSpre U W hUo hWo hSW ⟨y, hyS, hyU⟩ ⟨x, hxS, hxW⟩
  exact hdisj.ne_of_mem hzU hzW rfl

/-! ### 13. `dow-van-mill-extremally-disconnected-dowker` -/

/-- Helper: `iota` embeds `RudinDowker.Space` topologically into
`DowVanMillExtremallyDisconnectedDowker`. -/
private theorem dowVanMillEDDowker_isEmbedding_iota :
    IsEmbedding (TbeOp0265.iota RudinDowker.Space) := by
  have hinj : Function.Injective (TbeOp0265.iota RudinDowker.Space) := by
    intro p q hpq
    by_contra hne
    obtain ⟨C, hC, hpC, hCq⟩ := TbeOp0265.exists_isClopen_separating
      (R := RudinDowker.Space) isClosed_singleton isClosed_singleton (disjoint_singleton.2 hne)
    have heq : TbeOp0265.lift p = TbeOp0265.lift q := by
      have h1 := congrArg (fun z : DowVanMillExtremallyDisconnectedDowker ↦
        TbeOp0265.proj (TbeOp0265.Stone RudinDowker.Space) z.val) hpq
      simpa only [TbeOp0265.iota, TbeOp0265.emb, TbeOp0265.proj_sec] using h1
    have htrue : (TbeOp0265.lift p).val (TbeOp0265.cylOf ⟨C, hC⟩) = true :=
      (TbeOp0265.lift_cylOf p ⟨C, hC⟩).2 (hpC rfl)
    have hqC : q ∈ C := (TbeOp0265.lift_cylOf q ⟨C, hC⟩).1 (heq ▸ htrue)
    exact hCq.ne_of_mem hqC rfl rfl
  refine ⟨⟨?_⟩, hinj⟩
  refine le_antisymm (TbeOp0265.continuous_iota (R := RudinDowker.Space)).le_induced ?_
  intro U hUo
  -- Every `p ∈ U` has a clopen `C` with `p ∈ C ⊆ U`, and `C = iota⁻¹(O₁)` for open `O₁`.
  have hex : ∀ p ∈ U, ∃ O : Set DowVanMillExtremallyDisconnectedDowker,
      IsOpen O ∧ p ∈ TbeOp0265.iota RudinDowker.Space ⁻¹' O ∧
      TbeOp0265.iota RudinDowker.Space ⁻¹' O ⊆ U := by
    intro p hpU
    obtain ⟨C, hC, hpC, hCUc⟩ := TbeOp0265.exists_isClopen_separating
      (R := RudinDowker.Space) isClosed_singleton hUo.isClosed_compl
      (disjoint_singleton_left.2 (not_not.2 hpU))
    obtain ⟨O₁, O₂, hO₁, _, hdisj, h1, h2⟩ := TbeOp0265.exists_separating_open RudinDowker.Space hC
    refine ⟨Subtype.val ⁻¹' O₁, hO₁.preimage continuous_subtypeVal, h1 p (hpC rfl), fun q hq ↦ ?_⟩
    by_contra hqnU
    have hqnC : q ∉ C := fun hqC ↦ hCUc.ne_of_mem hqC hqnU rfl
    exact hdisj.ne_of_mem hq (h2 q hqnC) rfl
  let O : Set DowVanMillExtremallyDisconnectedDowker :=
    ⋃ p : {q // q ∈ U}, (hex p.val p.property).choose
  refine ⟨O, isOpen_iUnion fun p ↦ (hex p.val p.property).choose_spec.1, ?_⟩
  ext q
  simp only [O, mem_preimage, mem_iUnion]
  constructor
  · rintro ⟨p, hp⟩; exact (hex p.val p.property).choose_spec.2.2 hp
  · intro hqU; exact ⟨⟨q, hqU⟩, (hex q hqU).choose_spec.2.1⟩

/-- Helper: `translPt` is injective on `Clop R → Bool`. -/
private theorem translPt_injective {R : Type*} [TopologicalSpace R] :
    Function.Injective (TbeOp0265.translPt (ι := TbeOp0265.Clop R)) := by
  intro a b hab
  funext C
  have heval : ∀ (f : TbeOp0265.Clop R → Bool),
      (TbeOp0265.translPt f).val (TbeOp0265.cylOf C) = f C := by
    intro f
    cases hf : f C
    · have hc : (TbeOp0265.basePt (TbeOp0265.Clop R)).val
          (TbeOp0265.transl f (TbeOp0265.cylOf C)).compl = true := by
        refine TbeOp0265.basePt_spec ?_
        have hsub : TbeOp0265.coordSet C false ⊆
            (TbeOp0265.transl f (TbeOp0265.cylOf C)).valᶜ := by
          intro x hx; simp_all only [TbeOp0265.mem_coordSet, TbeOp0265.transl, TbeOp0265.cylOf,
              mem_compl_iff, mem_preimage, TbeOp0265.xorHomeo_apply, bne_self_eq_false,
              Bool.false_eq_true, not_false_eq_true]
        exact interior_mono hsub
          (mem_interior_iff_mem_nhds.2
            ((TbeOp0265.isClopen_coordSet C false).isOpen.mem_nhds rfl))
      simpa only [TbeOp0265.translPt, TbeOp0265.RegularOpenStone.map_compl, Bool.not_eq_eq_eq_not,
          Bool.not_true] using hc
    · refine TbeOp0265.basePt_spec ?_
      simp only [TbeOp0265.transl, TbeOp0265.cylOf, mem_preimage, TbeOp0265.mem_coordSet,
          TbeOp0265.xorHomeo_apply, TbeOp0265.zeroPt, hf, Bool.bne_true, Bool.not_false]
  rw [← heval a, ← heval b, hab]

/-- `DowVanMillExtremallyDisconnectedDowker` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem dowVanMillEDDowker_not_cardLeTwoPowC :
    ¬ #DowVanMillExtremallyDisconnectedDowker ≤ 2 ^ 𝔠 := by
  classical
  -- Step 1: Build a continuous surjection `Φ : RudinDowker.Space → (ℕ → Bool)` onto the discrete
  -- space `ℕ → Bool`, yielding `2 ^ 𝔠 ≤ #(Clop RudinDowker.Space)`.
  have hω1_le : ∀ n : ℕ, Ordinal.omega 1 ≤ Ordinal.omega (n + 1) := fun n ↦
    Ordinal.omega_le_omega.2 (by exact_mod_cast Nat.succ_pos n)
  have hω1_add_le : ∀ n : ℕ,
      Ordinal.omega 1 + Ordinal.omega 1 ≤ Ordinal.omega (↑(n + 1) + 1) := by
    intro n
    have hcard : (Ordinal.omega 1 + Ordinal.omega 1).card < Cardinal.aleph 2 := by
      rw [Ordinal.card_add, Ordinal.card_omega,
        Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)]
      exact Cardinal.aleph_lt_aleph.2 (by norm_num)
    have hlt2 : Ordinal.omega 1 + Ordinal.omega 1 < Ordinal.omega 2 := by
      have hord : (Cardinal.aleph 2).ord = Ordinal.omega 2 := Cardinal.ord_aleph 2
      rw [← hord]
      exact Cardinal.lt_ord.2 hcard
    exact hlt2.le.trans (Ordinal.omega_le_omega.2 (by
      have h2 : (2 : Ordinal.{0}) ≤ (n + 1 : ℕ) + 1 := by exact_mod_cast (show 2 ≤ n + 2 by omega)
      exact h2))
  have hcof_ω1 : (Ordinal.omega 1).cof = ℵ₁ := by
    simp only [cof_omega_one]
  have hcof_add : (Ordinal.omega 1 + Ordinal.omega 1).cof = ℵ₁ := by
    rw [Ordinal.cof_add _ (Ordinal.omega_pos 1).ne', hcof_ω1]
  let Φ : RudinDowker.Space → (ℕ → Bool) := fun x n ↦
    decide (RudinDowker.ordinal (x.coord (n + 1)) ≤ Ordinal.omega 1)
  have hΦ_surj : Function.Surjective Φ := by
    intro s
    let coord : RudinDowker.Ambient := fun n ↦ match n with
      | 0 => RudinDowker.coordinate 0 (Ordinal.omega 1) (hω1_le 0)
      | k + 1 => if s k then RudinDowker.coordinate (k + 1) (Ordinal.omega 1) (hω1_le (k + 1))
          else RudinDowker.coordinate (k + 1) (Ordinal.omega 1 + Ordinal.omega 1) (hω1_add_le k)
    have hcof : ∃ i : ℕ, ∀ n : ℕ,
        ℵ₀ < (RudinDowker.ordinal (coord n)).cof ∧
        (RudinDowker.ordinal (coord n)).cof < Cardinal.aleph i := by
      refine ⟨2, fun n ↦ ?_⟩
      have h1 : (RudinDowker.ordinal (coord n)).cof = ℵ₁ := by
        cases n with
        | zero => simp only [RudinDowker.ordinal_coordinate, cof_omega_one, coord]
        | succ k =>
          dsimp only [coord]
          split_ifs
          · simp only [RudinDowker.ordinal_coordinate, cof_omega_one]
          · rw [RudinDowker.ordinal_coordinate, hcof_add]
      rw [h1]
      exact ⟨Cardinal.aleph0_lt_aleph_one, Cardinal.aleph_lt_aleph.2 (by norm_num)⟩
    refine ⟨⟨coord, hcof⟩, funext fun k ↦ ?_⟩
    dsimp only [Φ, coord]
    by_cases hsk : s k = true
    · simp only [hsk, ↓reduceIte, RudinDowker.ordinal_coordinate, le_rfl, decide_true]
    · have hsk' : s k = false := Bool.eq_false_iff.2 hsk
      simp only [hsk', Bool.false_eq_true, ↓reduceIte, RudinDowker.ordinal_coordinate,
        decide_eq_false_iff_not, not_le]
      exact lt_add_of_pos_right _ (Ordinal.omega_pos 1)
  have hΦ_clopen_fiber : ∀ s : ℕ → Bool, IsClopen (Φ ⁻¹' {s}) := by
    intro s
    let lower : RudinDowker.Ambient := fun n ↦ match n with
      | 0 => RudinDowker.zero 0
      | k + 1 => if s k then RudinDowker.zero (k + 1)
          else RudinDowker.coordinate (k + 1) (Ordinal.omega 1) (hω1_le (k + 1))
    let upper : RudinDowker.Ambient := fun n ↦ match n with
      | 0 => RudinDowker.top 0
      | k + 1 => if s k then RudinDowker.coordinate (k + 1) (Ordinal.omega 1) (hω1_le (k + 1))
          else RudinDowker.top (k + 1)
    have heq : Φ ⁻¹' {s} = RudinDowker.box lower upper := by
      ext x
      simp only [mem_preimage, mem_singleton_iff, funext_iff, RudinDowker.box, Set.mem_ofPred_eq]
      constructor
      · intro hx n
        cases n with
        | zero =>
          exact ⟨RudinDowker.zero_lt_coord x 0,
            RudinDowker.ordinal_le_ordinal.1 (by
              change RudinDowker.ordinal (x.coord 0) ≤ RudinDowker.ordinal (RudinDowker.top 0)
              simpa [RudinDowker.top] using RudinDowker.ordinal_le (x.coord 0))⟩
        | succ k =>
          have hxk := hx k
          dsimp only [Φ, lower, upper] at hxk ⊢
          cases hsk : s k
          · simp only [hsk, decide_eq_false_iff_not, not_le] at hxk
            simp only [Bool.false_eq_true, ↓reduceIte]
            exact ⟨RudinDowker.ordinal_lt_ordinal.1 (by simpa using hxk),
              RudinDowker.ordinal_le_ordinal.1 (by
                simpa [RudinDowker.top] using RudinDowker.ordinal_le (x.coord (k + 1)))⟩
          · simp only [hsk, decide_eq_true_eq] at hxk
            simp only [↓reduceIte]
            exact ⟨RudinDowker.zero_lt_coord x (k + 1),
              RudinDowker.ordinal_le_ordinal.1 (by simpa using hxk)⟩
      · intro hx k
        have hxk := hx (k + 1)
        dsimp only [Φ, lower, upper] at hxk ⊢
        cases hsk : s k
        · simp only [hsk, Bool.false_eq_true, ↓reduceIte] at hxk
          simp only [decide_eq_false_iff_not, not_le]
          simpa only [gt_iff_lt,
              RudinDowker.ordinal_coordinate] using RudinDowker.ordinal_lt_ordinal.2 hxk.1
        · simp only [hsk, ↓reduceIte] at hxk
          simp only [decide_eq_true_eq]
          simpa only [ge_iff_le,
              RudinDowker.ordinal_coordinate] using RudinDowker.ordinal_le_ordinal.2 hxk.2
    rw [heq]
    exact RudinDowker.isClopen_box lower upper
  have hΦ_clopen : ∀ A : Set (ℕ → Bool), IsClopen (Φ ⁻¹' A) := fun A ↦ by
    have hopen : ∀ B : Set (ℕ → Bool), IsOpen (Φ ⁻¹' B) := fun B ↦ by
      have : Φ ⁻¹' B = ⋃ s ∈ B, Φ ⁻¹' {s} := by ext x; simp only [mem_preimage,
          biUnion_preimage_singleton]
      rw [this]
      exact isOpen_biUnion fun s _ ↦ (hΦ_clopen_fiber s).isOpen
    exact ⟨by simpa only [preimage_compl, compl_compl] using (hopen Aᶜ).isClosed_compl, hopen A⟩
  have hclop_ge : 2 ^ 𝔠 ≤ #(TbeOp0265.Clop RudinDowker.Space) := by
    have hinj : Function.Injective (fun A : Set (ℕ → Bool) ↦
        (⟨Φ ⁻¹' A, hΦ_clopen A⟩ : TbeOp0265.Clop RudinDowker.Space)) := by
      intro A B hAB
      ext s
      obtain ⟨x, rfl⟩ := hΦ_surj s
      exact Set.ext_iff.1 (congrArg Subtype.val hAB) x
    calc 2 ^ 𝔠 = 2 ^ #(ℕ → Bool) := by
          rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id,
            Cardinal.lift_id, Cardinal.two_power_aleph0]
      _ = #(Set (ℕ → Bool)) := Cardinal.mk_set.symm
      _ ≤ #(TbeOp0265.Clop RudinDowker.Space) := Cardinal.mk_le_of_injective hinj
  have hstone_ge : 2 ^ #(TbeOp0265.Clop RudinDowker.Space) ≤
      #(TbeOp0265.Stone RudinDowker.Space) := by
    calc 2 ^ #(TbeOp0265.Clop RudinDowker.Space)
        = #(TbeOp0265.Clop RudinDowker.Space → Bool) := by
          rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ #(TbeOp0265.Stone RudinDowker.Space) := Cardinal.mk_le_of_injective translPt_injective
  have hed_ge : #(TbeOp0265.Stone RudinDowker.Space) ≤
      #DowVanMillExtremallyDisconnectedDowker := by
    refine Cardinal.mk_le_of_injective
      (f := fun k : TbeOp0265.Stone RudinDowker.Space ↦
        (⟨pure (k, 0), Or.inl ⟨(k, 0), rfl⟩⟩ : DowVanMillExtremallyDisconnectedDowker)) ?_
    intro k₁ k₂ h
    exact congrArg Prod.fst (Ultrafilter.pure_injective (congrArg Subtype.val h))
  have hlt : (2 : Cardinal) ^ 𝔠 < #DowVanMillExtremallyDisconnectedDowker :=
    (Cardinal.cantor (2 ^ 𝔠)).trans_le
      ((Cardinal.power_le_power_left (by norm_num) hclop_ge).trans (hstone_ge.trans hed_ge))
  exact not_le_of_gt hlt

/-- `DowVanMillExtremallyDisconnectedDowker` is of second category (it has isolated points). -/
theorem dowVanMillEDDowker_secondCategory :
    ¬ IsMeagre (Set.univ : Set DowVanMillExtremallyDisconnectedDowker) := by
  let x₀ : DowVanMillExtremallyDisconnectedDowker :=
    ⟨pure (TbeOp0265.basePt _, 0), Or.inl ⟨(TbeOp0265.basePt _, 0), rfl⟩⟩
  have hx₀_open : IsOpen ({x₀} : Set DowVanMillExtremallyDisconnectedDowker) :=
    TbeOp0265.isOpen_of_subset_pure RudinDowker.Space fun y hy ↦ by
      rw [mem_singleton_iff.1 hy]; exact ⟨(TbeOp0265.basePt _, 0), rfl⟩
  intro hm
  have hmem : (∅ : Set DowVanMillExtremallyDisconnectedDowker) ∈
      residual DowVanMillExtremallyDisconnectedDowker := by
    simpa only [IsMeagre, compl_univ] using hm
  rw [residual, Filter.mem_countableGenerate_iff] at hmem
  obtain ⟨T, hTsub, _, hTempty⟩ := hmem
  have hx₀_in : x₀ ∈ ⋂₀ T := by
    refine mem_sInter.2 fun t ht ↦ ?_
    obtain ⟨_, hUd⟩ := hTsub ht
    obtain ⟨y, hy1, hy2⟩ := hUd.inter_open_nonempty {x₀} hx₀_open ⟨x₀, rfl⟩
    exact (mem_singleton_iff.1 hy1) ▸ hy2
  exact hTempty hx₀_in

/-- `DowVanMillExtremallyDisconnectedDowker` fails the countable chain condition: it has
uncountably many isolated points. -/
theorem dowVanMillEDDowker_not_ccc :
    ¬ (∀ S : Set (Set DowVanMillExtremallyDisconnectedDowker),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let f : RudinDowker.Space → Set DowVanMillExtremallyDisconnectedDowker :=
    fun p ↦ {⟨pure (TbeOp0265.lift p, 0), Or.inl ⟨(TbeOp0265.lift p, 0), rfl⟩⟩}
  have hf_inj : Function.Injective f := fun p q h ↦ by
    have h1 := singleton_eq_singleton_iff.1 h
    have h2 : TbeOp0265.lift p = TbeOp0265.lift q :=
      congrArg Prod.fst (Ultrafilter.pure_injective (congrArg Subtype.val h1))
    exact dowVanMillEDDowker_isEmbedding_iota.injective (Subtype.ext (by
      change TbeOp0265.sec RudinDowker.Space (TbeOp0265.lift p) =
        TbeOp0265.sec RudinDowker.Space (TbeOp0265.lift q)
      rw [h2]))
  have hcnt : (range f).Countable := hccc (range f)
    (by
      rintro _ ⟨p, rfl⟩
      refine ⟨TbeOp0265.isOpen_of_subset_pure RudinDowker.Space fun y hy ↦ ?_, ⟨_, rfl⟩⟩
      rw [mem_singleton_iff.1 hy]; exact ⟨(TbeOp0265.lift p, 0), rfl⟩)
    (by
      rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hne
      change Disjoint (f p) (f q)
      rw [disjoint_singleton]
      intro h
      exact hne (congrArg singleton h))
  have hR_cnt : Countable RudinDowker.Space :=
    countable_univ_iff.1 (by
      rw [← preimage_range (f := f)]
      exact hcnt.preimage hf_inj)
  have hR_le : #RudinDowker.Space ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hR_cnt
  exact not_lt_of_ge hR_le
    (Cardinal.aleph0_lt_continuum.trans_le RudinDowker.continuum_le_cardinal)

/-- `DowVanMillExtremallyDisconnectedDowker` is anticompact: every compact subset is finite. -/
theorem dowVanMillEDDowker_anticompact :
    AnticompactSpace DowVanMillExtremallyDisconnectedDowker := by
  classical
  refine ⟨fun K hKc ↦ ?_⟩
  -- `K ∩ range iota` is compact in `range iota ≃ₜ RudinDowker.Space`, hence finite (since
  -- `RudinDowker.Space` is a Hausdorff P-space, in which every countable set is closed).
  have hR_fin : (TbeOp0265.iota RudinDowker.Space ⁻¹' K).Finite := by
    have hcl_range : IsClosed (range (TbeOp0265.iota RudinDowker.Space)) := by
      rw [← isOpen_compl_iff]
      refine TbeOp0265.isOpen_of_subset_pure RudinDowker.Space fun x hx ↦ ?_
      rcases x.property with h | ⟨p, hp⟩
      · exact h
      · exact (hx ⟨p, Subtype.ext hp.symm⟩).elim
    have hK_inter : IsCompact (K ∩ range (TbeOp0265.iota RudinDowker.Space)) :=
      hKc.inter_right hcl_range
    have hpre_c : IsCompact (TbeOp0265.iota RudinDowker.Space ⁻¹' K) := by
      have h1 := dowVanMillEDDowker_isEmbedding_iota.isCompact_preimage'
        (K := K ∩ range (TbeOp0265.iota RudinDowker.Space)) hK_inter inter_subset_right
      simpa only [preimage_inter, preimage_range, subset_univ, inf_of_le_left] using h1
    by_contra hinf
    let L : Set RudinDowker.Space := TbeOp0265.iota RudinDowker.Space ⁻¹' K
    have : Infinite L := Set.infinite_coe_iff.2 hinf
    let f : ℕ ↪ L := Infinite.natEmbedding L
    let s : Set RudinDowker.Space := range fun n ↦ (f n).val
    have hcl_cnt : ∀ A : Set RudinDowker.Space, A.Countable → IsClosed A := fun A hAc ↦ by
      rw [← isOpen_compl_iff]
      refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
      have hU_ex : ∀ c ∈ A, ∃ U : Set RudinDowker.Space, IsOpen U ∧ x ∈ U ∧ c ∉ U := fun c hc ↦ by
        obtain ⟨U, V, hUo, _, hxU, hcV, hUV⟩ := t2_separation (show x ≠ c from fun h ↦ hx (h ▸ hc))
        exact ⟨U, hUo, hxU, fun hcU ↦ hUV.ne_of_mem hcU hcV rfl⟩
      let W : Set RudinDowker.Space := ⋂ c : A, (hU_ex c.val c.property).choose
      have : Countable A := hAc.to_subtype
      have hWo : IsOpen W :=
        isOpen_of_isGδ (IsGδ.iInter_of_isOpen fun c ↦ (hU_ex c.val c.property).choose_spec.1)
      exact Filter.mem_of_superset (hWo.mem_nhds (mem_iInter.2 fun c ↦
        (hU_ex c.val c.property).choose_spec.2.1)) fun y hy hyA ↦
        (hU_ex y hyA).choose_spec.2.2 (mem_iInter.1 hy ⟨y, hyA⟩)
    have hsc : IsCompact s := hpre_c.of_isClosed_subset (hcl_cnt s (countable_range _))
      (by rintro _ ⟨n, rfl⟩; exact (f n).property)
    let U : ℕ → Set RudinDowker.Space := fun n ↦ (s \ {(f n).val})ᶜ
    have hUo : ∀ n, IsOpen (U n) := fun n ↦
      (hcl_cnt _ ((countable_range _).mono Set.sdiff_subset)).isOpen_compl
    have hscov : s ⊆ ⋃ n, U n := by
      rintro _ ⟨n, rfl⟩
      exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
    obtain ⟨t, htcov⟩ := hsc.elim_finite_subcover U hUo hscov
    obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
    obtain ⟨k, hk, hmem⟩ := mem_iUnion₂.1 (htcov ⟨m, rfl⟩)
    exact hmem ⟨⟨m, rfl⟩, fun h ↦ hm (by
      have hmk : m = k := f.injective (Subtype.ext h)
      exact hmk ▸ hk)⟩
  have hKiota_fin : (K ∩ range (TbeOp0265.iota RudinDowker.Space)).Finite := by
    have : K ∩ range (TbeOp0265.iota RudinDowker.Space) =
        TbeOp0265.iota RudinDowker.Space '' (TbeOp0265.iota RudinDowker.Space ⁻¹' K) := by
      ext x
      simp only [mem_inter_iff, mem_range, mem_image, mem_preimage]
      constructor
      · rintro ⟨hxK, p, rfl⟩; exact ⟨p, hxK, rfl⟩
      · rintro ⟨p, hpK, rfl⟩; exact ⟨hpK, p, rfl⟩
    rw [this]; exact hR_fin.image _
  -- Suppose `K` is infinite; then `K \ range iota` is infinite, giving an injective sequence
  -- `d : ℕ → Stone R × ℕ` with `pure (d n) ∈ Subtype.val '' K`.
  by_contra hKinf
  have hPinf : (K \ range (TbeOp0265.iota RudinDowker.Space)).Infinite := by
    have heq : K \ range (TbeOp0265.iota RudinDowker.Space) =
        K \ (K ∩ range (TbeOp0265.iota RudinDowker.Space)) := by
      ext x; simp only [Set.mem_sdiff, mem_inter_iff]; tauto
    rw [heq]
    exact Set.Infinite.sdiff hKinf hKiota_fin
  have hDinf : {d : TbeOp0265.Stone RudinDowker.Space × ℕ |
      (⟨pure d, Or.inl ⟨d, rfl⟩⟩ : DowVanMillExtremallyDisconnectedDowker) ∈ K}.Infinite := by
    intro hDfin
    apply hPinf
    refine (hDfin.image fun d ↦
      (⟨pure d, Or.inl ⟨d, rfl⟩⟩ : DowVanMillExtremallyDisconnectedDowker)).subset fun x hx ↦ ?_
    rcases x.property with ⟨d, hd⟩ | ⟨p, hp⟩
    · have hxeq : (⟨pure d, Or.inl ⟨d, rfl⟩⟩ : DowVanMillExtremallyDisconnectedDowker) = x :=
        Subtype.ext hd.symm
      exact ⟨d, by change _ ∈ K; rw [hxeq]; exact hx.1, hxeq⟩
    · exact (hx.2 ⟨p, Subtype.ext hp.symm⟩).elim
  let D : Set (TbeOp0265.Stone RudinDowker.Space × ℕ) :=
    {d | (⟨pure d, Or.inl ⟨d, rfl⟩⟩ : DowVanMillExtremallyDisconnectedDowker) ∈ K}
  have : Infinite D := hDinf.to_subtype
  let embD : ℕ ↪ D := Infinite.natEmbedding D
  let d : ℕ → TbeOp0265.Stone RudinDowker.Space × ℕ := fun n ↦ (embD n).val
  have hd_inj : Function.Injective d := fun a b h ↦ embD.injective (Subtype.ext h)
  -- Partition `ℕ` into infinitely many infinite subsets `A k = {n | (Nat.unpair n).1 = k}`; for
  -- each `k`, pick a nonprincipal ultrafilter `u k` on `ℕ` with `A k ∈ u k`.
  have huf_ex : ∀ k : ℕ, ∃ u : Ultrafilter ℕ,
      ({n : ℕ | (Nat.unpair n).1 = k} : Set ℕ) ∈ u ∧
      ∀ m : ℕ, ({m}ᶜ : Set ℕ) ∈ u := by
    intro k
    let Ak : Set ℕ := {n | (Nat.unpair n).1 = k}
    have hAk_inf : Ak.Infinite :=
      Set.infinite_of_injective_forall_mem (f := fun j ↦ Nat.pair k j)
        (fun a b h ↦ by
          have := congrArg (fun z ↦ (Nat.unpair z).2) h
          simpa only [Nat.unpair_pair] using this)
        (fun j ↦ by simp only [mem_ofPred_eq, Nat.unpair_pair, Ak])
    let F : Filter ℕ := cofinite ⊓ 𝓟 Ak
    have hFne : F.NeBot := by
      dsimp only [F]
      rw [Filter.inf_principal_neBot_iff]
      intro s hs
      obtain ⟨x, hxAk, hxnot⟩ := (hAk_inf.sdiff (mem_cofinite.1 hs)).nonempty
      exact ⟨x, not_not.1 hxnot, hxAk⟩
    exact ⟨Ultrafilter.of F,
      Ultrafilter.of_le F ((inf_le_right : F ≤ 𝓟 Ak) (mem_principal_self Ak)),
      fun m ↦ Ultrafilter.of_le F ((inf_le_left : F ≤ cofinite) (mem_cofinite.2 (by simp)))⟩
  choose u huA huNP using huf_ex
  -- Each `v k := (u k).map d` lies in `closure (Subtype.val '' K) = Subtype.val '' K` and in
  -- `remainder`, hence lies in `Subtype.val '' (K ∩ range iota)`, and the `v k` are pairwise
  -- distinct, contradicting finiteness of `K ∩ range iota`!
  have hKcl : IsClosed (Subtype.val '' K : Set (Ultrafilter _)) :=
    (hKc.image continuous_subtypeVal).isClosed
  have hv_mem : ∀ k : ℕ,
      (u k).map d ∈ Subtype.val '' (K ∩ range (TbeOp0265.iota RudinDowker.Space)) := by
    intro k
    have hv_K : (u k).map d ∈ Subtype.val '' K := by
      rw [← hKcl.closure_eq, mem_closure_iff]
      intro O hOo hvO
      have hset : {a : TbeOp0265.Stone RudinDowker.Space × ℕ | pure a ∈ O} ∈ (u k).map d :=
        Ultrafilter.tendsto_pure_self _ (hOo.mem_nhds hvO)
      rw [Ultrafilter.mem_map] at hset
      obtain ⟨n, hn⟩ := (u k).nonempty_of_mem hset
      exact ⟨pure (d n), hn, ⟨pure (d n), Or.inl ⟨d n, rfl⟩⟩, (embD n).property, rfl⟩
    obtain ⟨x, hxK, hxv⟩ := hv_K
    have hrem : (u k).map d ∈ TbeOp0265.remainder (TbeOp0265.Stone RudinDowker.Space) := by
      intro a
      rw [Ultrafilter.mem_map]
      by_cases hex : ∃ m, d m = a
      · obtain ⟨m, rfl⟩ := hex
        refine mem_of_superset (huNP k m) fun n hn hEq ↦ hn (hd_inj hEq)
      · exact Filter.univ_mem' fun n hEq ↦ hex ⟨n, hEq⟩
    have hx_iota : x ∈ range (TbeOp0265.iota RudinDowker.Space) := by
      rcases x.property with ⟨a, ha⟩ | ⟨p, hp⟩
      · exact (TbeOp0265.pure_notMem_remainder _ a (ha ▸ hxv ▸ hrem)).elim
      · exact ⟨p, Subtype.ext hp.symm⟩
    exact ⟨x, ⟨hxK, hx_iota⟩, hxv⟩
  have hv_inj : Function.Injective (fun k : ℕ ↦ (u k).map d) := by
    intro k₁ k₂ h
    dsimp only at h
    by_contra hne
    have h1 : d '' {n : ℕ | (Nat.unpair n).1 = k₁} ∈ (u k₁).map d :=
      Ultrafilter.mem_map.2 (mem_of_superset (huA k₁) (subset_preimage_image d _))
    have h2 : d '' {n : ℕ | (Nat.unpair n).1 = k₂} ∈ (u k₂).map d :=
      Ultrafilter.mem_map.2 (mem_of_superset (huA k₂) (subset_preimage_image d _))
    rw [h] at h1
    obtain ⟨y, ⟨n₁, hn₁, hEq1⟩, ⟨n₂, hn₂, hEq2⟩⟩ := (u k₂).nonempty_of_mem (inter_mem h1 h2)
    have hneq : n₁ = n₂ := hd_inj (hEq1.trans hEq2.symm)
    exact hne (hn₁.symm.trans (hneq ▸ hn₂))
  exact (Set.infinite_of_injective_forall_mem hv_inj hv_mem) (hKiota_fin.image Subtype.val)

/-- `DowVanMillExtremallyDisconnectedDowker` is not weakly locally compact: points of `range iota`
are not isolated, whereas every compact set is finite. -/
theorem dowVanMillEDDowker_not_wlc :
    ¬ WeaklyLocallyCompactSpace DowVanMillExtremallyDisconnectedDowker := by
  intro hwlc
  let p₀ : RudinDowker.Space := ⟨fun n ↦ RudinDowker.coordinate n (Ordinal.omega 1)
      (Ordinal.omega_le_omega.2 (by exact_mod_cast Nat.succ_pos n)),
    ⟨2, fun n ↦ by
      have hcof : (Ordinal.omega 1).cof = ℵ₁ := by simp only [cof_omega_one]
      rw [RudinDowker.ordinal_coordinate, hcof]
      exact ⟨Cardinal.aleph0_lt_aleph_one, Cardinal.aleph_lt_aleph.2 (by norm_num)⟩⟩⟩
  let x₀ : DowVanMillExtremallyDisconnectedDowker := TbeOp0265.iota RudinDowker.Space p₀
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds x₀
  have hKfin : K.Finite := dowVanMillEDDowker_anticompact.finite_of_isCompact K hKc
  obtain ⟨U, hUK, hUo, hx₀U⟩ := mem_nhds_iff.1 hKmem
  have hUfin : U.Finite := hKfin.subset hUK
  have hsing_open : IsOpen ({x₀} : Set DowVanMillExtremallyDisconnectedDowker) := by
    have : ({x₀} : Set DowVanMillExtremallyDisconnectedDowker) = U \ (U \ {x₀}) := by
      ext y
      simp only [mem_singleton_iff, Set.mem_sdiff]
      constructor
      · rintro rfl; exact ⟨hx₀U, fun h ↦ h.2 rfl⟩
      · rintro ⟨hyU, hnot⟩; by_contra hne; exact hnot ⟨hyU, hne⟩
    rw [this]
    exact hUo.sdiff (hUfin.subset Set.sdiff_subset).isClosed
  obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hsing_open
  have hx₀V : x₀.val ∈ V := by
    have : x₀ ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ rfl; exact this
  obtain ⟨y, hyV, ⟨d, rfl⟩⟩ := denseRange_pure.inter_open_nonempty V hVo ⟨x₀.val, hx₀V⟩
  have hmem : (⟨pure d, Or.inl ⟨d, rfl⟩⟩ : DowVanMillExtremallyDisconnectedDowker) ∈
      ({x₀} : Set _) := by
    rw [← hVeq]; exact hyV
  exact TbeOp0265.emb_ne_pure RudinDowker.Space p₀ d (congrArg Subtype.val hmem).symm

/-- `DowVanMillExtremallyDisconnectedDowker` is not completely normal: it embeds
`RudinDowker.Space`, which is not completely normal. -/
theorem dowVanMillEDDowker_not_completelyNormal :
    ¬ CompletelyNormalSpace DowVanMillExtremallyDisconnectedDowker := fun _ ↦
  RudinDowker.not_completelyNormalSpace
    (dowVanMillEDDowker_isEmbedding_iota.isInducing.completelyNormalSpace)

/-- `DowVanMillExtremallyDisconnectedDowker` is not scattered: it embeds `RudinDowker.Space`,
which is not scattered. -/
theorem dowVanMillEDDowker_not_scattered :
    ¬ ScatteredSpace DowVanMillExtremallyDisconnectedDowker := fun h ↦ by
  let _ := h
  exact RudinDowker.not_scatteredSpace
    (ScatteredSpace.of_injective dowVanMillEDDowker_isEmbedding_iota.injective
      (TbeOp0265.continuous_iota (R := RudinDowker.Space)))

/-- `DowVanMillExtremallyDisconnectedDowker` does not have countable tightness: it embeds the
non-discrete Hausdorff P-space `RudinDowker.Space`, in which every countable set is closed. -/
theorem dowVanMillEDDowker_not_countablyTight :
    ¬ CountablyTightSpace DowVanMillExtremallyDisconnectedDowker := by
  intro hct
  -- `RudinDowker.Space` is not discrete (since it is not scattered), so pick a non-isolated `p`.
  have hnot_disc : ¬ DiscreteTopology RudinDowker.Space := fun h ↦
    RudinDowker.not_scatteredSpace inferInstance
  have hex_ni : ∃ p : RudinDowker.Space, ¬ IsOpen ({p} : Set RudinDowker.Space) := by
    by_contra hall
    push Not at hall
    exact hnot_disc (discreteTopology_iff_isOpen_singleton.2 hall)
  obtain ⟨p, hp_ni⟩ := hex_ni
  -- `iota p ∈ closure (iota '' {p}ᶜ)`.
  let A : Set DowVanMillExtremallyDisconnectedDowker :=
    TbeOp0265.iota RudinDowker.Space '' ({p}ᶜ : Set RudinDowker.Space)
  have hcl : TbeOp0265.iota RudinDowker.Space p ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hmem
    have hpre_open : IsOpen (TbeOp0265.iota RudinDowker.Space ⁻¹' U) :=
      hUo.preimage (TbeOp0265.continuous_iota (R := RudinDowker.Space))
    by_contra hnone
    push Not at hnone
    have hsub : TbeOp0265.iota RudinDowker.Space ⁻¹' U = {p} := by
      ext q
      constructor
      · intro hq
        by_contra hne
        exact Set.eq_empty_iff_forall_notMem.1 hnone (TbeOp0265.iota RudinDowker.Space q)
          ⟨hq, q, hne, rfl⟩
      · rintro rfl; exact hmem
    exact hp_ni (hsub ▸ hpre_open)
  obtain ⟨C, hCA, hCc, hpC⟩ := hct.out A (TbeOp0265.iota RudinDowker.Space p) hcl
  -- Every countable subset of the Hausdorff P-space `RudinDowker.Space` is closed!
  let C' : Set RudinDowker.Space := TbeOp0265.iota RudinDowker.Space ⁻¹' C
  have hC'_cnt : C'.Countable := hCc.preimage dowVanMillEDDowker_isEmbedding_iota.injective
  have hp_not_C' : p ∉ C' := fun hp' ↦ by
    obtain ⟨q, hqp, hEq⟩ := hCA hp'
    exact hqp (dowVanMillEDDowker_isEmbedding_iota.injective hEq)
  have hC'_cl : IsClosed C' := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    have hU_ex : ∀ c ∈ C', ∃ U : Set RudinDowker.Space, IsOpen U ∧ x ∈ U ∧ c ∉ U := by
      intro c hc
      have hne : x ≠ c := fun h ↦ hx (h ▸ hc)
      obtain ⟨U, V, hUo, _, hxU, hcV, hUV⟩ := t2_separation hne
      exact ⟨U, hUo, hxU, fun hcU ↦ hUV.ne_of_mem hcU hcV rfl⟩
    let W : Set RudinDowker.Space := ⋂ c : C', (hU_ex c.val c.property).choose
    have hWo : IsOpen W := by
      have : Countable C' := hC'_cnt.to_subtype
      exact isOpen_of_isGδ (IsGδ.iInter_of_isOpen fun c ↦ (hU_ex c.val c.property).choose_spec.1)
    have hxW : x ∈ W := mem_iInter.2 fun c ↦ (hU_ex c.val c.property).choose_spec.2.1
    have hWsub : W ⊆ C'ᶜ := fun y hy hyC' ↦
      (hU_ex y hyC').choose_spec.2.2 (mem_iInter.1 hy ⟨y, hyC'⟩)
    exact Filter.mem_of_superset (hWo.mem_nhds hxW) hWsub
  -- Since `C'` is closed and `p ∉ C'`, there is an open set `O` in `EDSpace R` with `iota p ∈ O`
  -- and `O ∩ iota '' C' = ∅`, contradicting `iota p ∈ closure C` (since `C = iota '' C'`).
  obtain ⟨O, hOo, hOeq⟩ :=
    dowVanMillEDDowker_isEmbedding_iota.isInducing.isOpen_iff.1 hC'_cl.isOpen_compl
  have hpO : TbeOp0265.iota RudinDowker.Space p ∈ O := by
    have : p ∈ TbeOp0265.iota RudinDowker.Space ⁻¹' O := hOeq.symm ▸ hp_not_C'; exact this
  obtain ⟨z, hzO, hzC⟩ := mem_closure_iff.1 hpC O hOo hpO
  obtain ⟨q, _, rfl⟩ := hCA hzC
  have hqC' : q ∈ C' := hzC
  have hqnotC' : q ∈ C'ᶜ := hOeq ▸ hzO
  exact hqnotC' hqC'

/-! ### 14. `t1-core-compact-non-locally-compact` -/

/-- Helper: for any `x ∈ ℝ` and `0 ≤ a < b ≤ 1`, there is `y ∈ LowerOpenUnit` in `(a, b)`
matching `x` with respect to `hofmannLawsonDiagSet`. -/
private theorem hl_matching (x : ℝ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    ∃ y : LowerOpenUnit, a < y.val.val ∧ y.val.val < b ∧
      (x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = y.val.val) := by
  by_cases hx : x ∈ hofmannLawsonDiagSet
  · obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
    exact ⟨⟨⟨(q : ℝ), lt_of_le_of_lt ha haq, lt_of_lt_of_le hqb hb⟩⟩, haq, hqb,
      ⟨fun _ ↦ ⟨q, rfl⟩, fun _ ↦ hx⟩⟩
  · have hirr : (Set.Ioo a b \ range ((↑) : ℚ → ℝ)).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      have hcnt : (Set.Ioo a b).Countable := (countable_range _).mono hempty
      have hle : #(Set.Ioo a b) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hcnt.to_subtype
      rw [Cardinal.mk_Ioo_real hab] at hle
      exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum
    obtain ⟨r, ⟨har, hrb⟩, hnotq⟩ := hirr
    exact ⟨⟨⟨r, lt_of_le_of_lt ha har, lt_of_lt_of_le hrb hb⟩⟩, har, hrb,
      ⟨fun h ↦ (hx h).elim, fun ⟨q, hq⟩ ↦ (hnotq ⟨q, hq⟩).elim⟩⟩

/-- `T1CoreCompactNonLocallyCompact` has cardinality `𝔠`. -/
theorem t1CoreCompact_cardinality_c : #T1CoreCompactNonLocallyCompact = 𝔠 := by
  let e : T1CoreCompactNonLocallyCompact ≃ HofmannLawsonSpace × ℕ :=
    { toFun := fun p ↦ (p.base, p.index)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun ⟨_, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
  apply le_antisymm
  · have hhl : #HofmannLawsonSpace ≤ 𝔠 := by
      have hinj : Function.Injective
          (fun p : HofmannLawsonSpace ↦ (p.val.1.val, p.val.2.val.val)) := fun a b h ↦ by
        apply HofmannLawsonSpace.ext
        apply Prod.ext
        · exact Subtype.ext (congrArg Prod.fst h)
        · exact LowerOpenUnit.ext (Subtype.ext (congrArg Prod.snd h))
      calc #HofmannLawsonSpace ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective hinj
        _ = 𝔠 * 𝔠 := by rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id]
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    exact Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le hhl Cardinal.aleph0_lt_continuum.le
  · have hhl_ge : 𝔠 ≤ #HofmannLawsonSpace := by
      let f : Set.Icc (0 : ℝ) 1 → HofmannLawsonSpace := fun x ↦
        let h := hl_matching x.val le_rfl zero_lt_one le_rfl
        ⟨(x, h.choose), h.choose_spec.2.2⟩
      have hf_inj : Function.Injective f := fun a b h ↦
        congrArg (fun p : HofmannLawsonSpace ↦ p.val.1) h
      calc 𝔠 = #(Set.Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
        _ ≤ #HofmannLawsonSpace := Cardinal.mk_le_of_injective hf_inj
    calc 𝔠 ≤ #HofmannLawsonSpace := hhl_ge
      _ = #HofmannLawsonSpace * 1 := (mul_one _).symm
      _ ≤ #HofmannLawsonSpace * ℵ₀ :=
          mul_le_mul_of_nonneg_left Cardinal.one_lt_aleph0.le (zero_le (a := _))

/-! ### 15. `moore-zfc-l-space` -/

/-- `MooreZfcLSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem mooreZfcLSpace_cardLeTwoPowC : #MooreZfcLSpace ≤ 2 ^ 𝔠 := by
  let e : MooreZfcLSpace ≃ OmegaOne :=
    { toFun := MooreLSpace.MooreSpace.toΩ
      invFun := MooreLSpace.MooreSpace.mk
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e]
  exact mk_omegaOne_le_continuum.trans (Cardinal.cantor 𝔠).le

/-- `MooreZfcLSpace` is Fréchet–Urysohn: it embeds into the `Σ`-product of circles
`OmegaOne → AddCircle (1 : ℝ)` (each point `β` has countable support `Iio β`). -/
theorem mooreZfcLSpace_frechetUrysohn : FrechetUrysohnSpace MooreZfcLSpace := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  let c := MooreLSpace.osc TopologyByExample.OmegaOne.coherentSeq MooreLSpace.lowerTrace
  let w : MooreZfcLSpace → (OmegaOne → AddCircle (1 : ℝ)) :=
    MooreLSpace.embed mooreZ c
  have hind : IsInducing w := ⟨rfl⟩
  have hsupp_zero : ∀ (y : MooreZfcLSpace) (α : OmegaOne), y.toΩ ≤ α → w y α = 0 := fun y α h ↦ by
    simp only [MooreLSpace.embed, MooreLSpace.point, not_lt.2 h, ↓reduceIte, w]
  let enumIio : MooreZfcLSpace → ℕ → OmegaOne := fun y ↦
    if hne : (Set.Iio y.toΩ).Nonempty then
      fun m ↦
        ((Set.countable_iff_exists_surjective hne).1 (OmegaOne.countable_Iio y.toΩ)).choose m |>.val
    else
      fun _ ↦ ⊥
  have henum_surj : ∀ (y : MooreZfcLSpace) (α : OmegaOne), α < y.toΩ →
      ∃ m : ℕ, enumIio y m = α := by
    intro y α hα
    have hne : (Set.Iio y.toΩ).Nonempty := ⟨α, hα⟩
    have hspec :=
      ((Set.countable_iff_exists_surjective hne).1 (OmegaOne.countable_Iio y.toΩ)).choose_spec
    obtain ⟨m, hm⟩ := hspec ⟨α, hα⟩
    refine ⟨m, ?_⟩
    dsimp only [enumIio]
    simp only [hne, ↓reduceDIte]
    exact congrArg Subtype.val hm
  have hstep : ∀ (n : ℕ) (F : Finset OmegaOne),
      ∃ a ∈ A, ∀ α ∈ F, dist (w a α) (w x α) < 1 / ((n : ℝ) + 1) := by
    intro n F
    let U : Set MooreZfcLSpace :=
      ⋂ α ∈ F, {y | dist (w y α) (w x α) < 1 / ((n : ℝ) + 1)}
    have hUo : IsOpen U := isOpen_biInter_finset fun α _ ↦
      isOpen_lt (((continuous_apply α).comp hind.continuous).dist continuous_const) continuous_const
    have hxU : x ∈ U := mem_iInter₂.2 fun α _ ↦ by
      simp only [one_div, mem_ofPred_eq, dist_self, inv_pos]; positivity
    obtain ⟨a, haU, haA⟩ := mem_closure_iff.1 hx U hUo hxU
    exact ⟨a, haA, fun α hα ↦ mem_iInter₂.1 haU α hα⟩
  let coordsFin (n : ℕ) (L : List MooreZfcLSpace) : Finset OmegaOne :=
    (x :: L).toFinset.biUnion fun y ↦ (Finset.range (n + 1)).image (enumIio y)
  let hist : ℕ → List MooreZfcLSpace := fun n ↦
    Nat.rec [] (fun k L ↦ (hstep k (coordsFin k L)).choose :: L) n
  let a : ℕ → MooreZfcLSpace := fun n ↦ (hstep n (coordsFin n (hist n))).choose
  have haA : ∀ n, a n ∈ A := fun n ↦ (hstep n (coordsFin n (hist n))).choose_spec.1
  have ha_dist : ∀ (n : ℕ) (α : OmegaOne), α ∈ coordsFin n (hist n) →
      dist (w (a n) α) (w x α) < 1 / ((n : ℝ) + 1) := fun n α hα ↦
    (hstep n (coordsFin n (hist n))).choose_spec.2 α hα
  have hmem_hist : ∀ m n, m < n → a m ∈ hist n := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with hlt | rfl
      · exact List.mem_cons_of_mem _ (ih hlt)
      · exact List.mem_cons_self
  refine ⟨a, haA, ?_⟩
  rw [hind.tendsto_nhds_iff, tendsto_pi_nhds]
  intro α
  by_cases hsup : α < x.toΩ ∨ ∃ k : ℕ, α < (a k).toΩ
  · rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N₁, hN₁⟩ : ∃ N₁ : ℕ, ∀ n ≥ N₁, α ∈ coordsFin n (hist n) := by
      rcases hsup with hαx | ⟨k, hαk⟩
      · obtain ⟨m, hm⟩ := henum_surj x α hαx
        refine ⟨m, fun n hn ↦ Finset.mem_biUnion.2 ⟨x, List.mem_toFinset.2 List.mem_cons_self,
          Finset.mem_image.2 ⟨m, Finset.mem_range.2 (by omega), hm⟩⟩⟩
      · obtain ⟨m, hm⟩ := henum_surj (a k) α hαk
        refine ⟨max (k + 1) m, fun n hn ↦ Finset.mem_biUnion.2
          ⟨a k, List.mem_toFinset.2 (List.mem_cons_of_mem _ (hmem_hist k n (by omega))),
          Finset.mem_image.2 ⟨m, Finset.mem_range.2 (by omega), hm⟩⟩⟩
    obtain ⟨N₂, hN₂⟩ := exists_nat_gt (1 / ε)
    refine Filter.eventually_atTop.2 ⟨max N₁ N₂, fun n hn ↦ ?_⟩
    have hlt := ha_dist n α (hN₁ n (le_of_max_le_left hn))
    have hinv : 1 / ((n : ℝ) + 1) < ε := by
      rw [div_lt_iff₀ (by positivity)]
      have h1 : 1 < (N₂ : ℝ) * ε := (div_lt_iff₀ hε).1 hN₂
      have h2 : (N₂ : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_of_max_le_right hn
      nlinarith
    exact hlt.trans hinv
  · push Not at hsup
    have hwx : w x α = 0 := hsupp_zero x α hsup.1
    have hwa : ∀ n, w (a n) α = 0 := fun n ↦ hsupp_zero (a n) α (hsup.2 n)
    have heq : (fun n ↦ w (a n) α) = fun _ ↦ w x α := funext fun n ↦ (hwa n).trans hwx.symm
    change Tendsto (fun n ↦ w (a n) α) atTop (𝓝 (w x α))
    rw [heq]
    exact tendsto_const_nhds

end TopologyByExample.OpenProblemSpacesMainClosures

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# The poset of trees is distributive

Under GCH, for regular uncountable `κ`, the poset of trees adds no new functions from `κ` to a set
of the ground model, and so no new subsets of `κ`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-! ### Distributivity -/

/-- Let `Good ξ c q` be a definable property such that every common extension `p ≤ r` of a
decreasing chain `c` of length `ξ ∈ κ` below `r` has an extension `q` with `Good ξ c q`. Then there
is a decreasing chain of length `κ` below `r` with strictly increasing heights whose terms satisfy
`Good` over the preceding ones. -/
lemma exists_strict_kappa_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ r : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hr : r ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable3 M Good)
    (hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M,
      IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) ξ c →
      (∀ η ∈ ξ, (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le
        (apply c η) r) →
      ∀ p ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P,
        (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le p r →
        (∀ η ∈ ξ, (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le
          p (apply c η)) →
        ∃ q ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P,
          (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le q p ∧
          Good ξ c q) :
    let poset := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∃ c : ZFSet.{u}, IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) κ c ∧
      (∀ ξ ∈ κ, poset.Le (apply c ξ) r) ∧
      (∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
        apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs) ∧
      (∀ ξ ∈ κ, Good ξ (restrict c ξ) (apply c ξ)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  have hrM : r ∈ M := hT poset.P_mem hr
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    poset.Le q r ∧
    (∀ η ∈ ξ, ∀ p ∈ poset.P, ZFSet.pair η p ∈ c → poset.Le q p) ∧
    (∀ η ∈ ξ, (∀ z ∈ ξ, z = η ∨ z ∈ η) → ∀ p ∈ poset.P, ZFSet.pair η p ∈ c →
      ∃ αp ∈ κp, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
      ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        p = ZFSet.pair αp tp ∧ q = ZFSet.pair αq tq ∧ αp ∈ αq) ∧
    Good ξ c q
  have hStepDef : Definable3 M Step := by
    have hP1 : DefinablePred M (fun ρ => poset.Le (ρ 2) r) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hrM).reindex
        (fun | 0 => 2 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP2 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ p ∈ poset.P, ZFSet.pair η p ∈ ρ 1 → poset.Le (ρ 2) p) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.pair_mem_const hT hNe poset.le_mem 4 0)))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP3 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, (∀ z ∈ ρ 0, z = η ∨ z ∈ η) → ∀ p ∈ poset.P, ZFSet.pair η p ∈ ρ 1 →
          ∃ αp ∈ κp, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αp tp ∧ ρ 2 = ZFSet.pair αq tq ∧ αp ∈ αq) :=
      (Delta0Pred.ball hT 0
        ((Delta0Pred.ball hT 1 ((Delta0Pred.eq hNe 0 1).or (Delta0Pred.mem hNe 0 1))).imp
          (Delta0Pred.ball_const hT poset.P_mem
            ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
              (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
                (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
                  ((Delta0Pred.isPair hT hNe 3 2 4).and
                    ((Delta0Pred.isPair hT hNe 1 0 8).and
                      (Delta0Pred.mem hNe 3 1))))))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact (hP1.and (hP2.and (hP3.and hGoodDef))).of_iff fun _ _ => Iff.rfl
  have hStepEx : ∀ ξ ∈ κ, ∀ c ∈ M, ZFSet.IsFunc ξ poset.P c →
      (∀ η ∈ ξ, Step η (restrict c η) (apply c η)) → ∃ q ∈ poset.P, Step ξ c q := by
    intro ξ hξ c hcM hcFunc hcPrev
    have hξOrd : ZFSet.IsOrdinal ξ := hκReg.1.1.mem hξ
    have hcDec : IsDecreasingChain hκM hκReg.1 hWκ ξ c := by
      refine ⟨hcM, hcFunc, fun η₁ hη₁ η₂ hη₂ hlt => ?_⟩
      exact (hcPrev η₂ hη₂).2.1 η₁ hlt (apply c η₁) (apply_mem_codomain hcFunc hη₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hη₁), hlt⟩)
    have hcLeR : ∀ η ∈ ξ, poset.Le (apply c η) r := fun η hη => (hcPrev η hη).1
    -- Find a base condition `p₀ ≤ r` below all `apply c η`, strictly taller if `ξ = zfSucc η₀`!
    by_cases hξ0 : ξ = ∅
    · obtain ⟨q, hqP, hqr, hGood⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR r hr (poset.le_refl r hr)
        (fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim)
      exact ⟨q, hqP, hqr, fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim,
        fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim, hGood⟩
    · by_cases hSucc : ∃ η₀ ∈ ξ, ξ = zfSucc η₀
      · obtain ⟨η₀, hη₀ξ, hξEq⟩ := hSucc
        have hp₀P : apply c η₀ ∈ poset.P := apply_mem_codomain hcFunc hη₀ξ
        obtain ⟨α₀, t₀, hEq₀, hC₀⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp₀P
        obtain ⟨t₁, _, hC₁, hLe10⟩ := exists_step_ext hκM hκReg.1 hWκ hC₀
        let p₁ := ZFSet.pair (zfSucc α₀) t₁
        have hp₁P : p₁ ∈ poset.P :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨zfSucc α₀, t₁, rfl, hC₁⟩
        have hLe1c : poset.Le p₁ (apply c η₀) := hEq₀.symm ▸ hLe10
        have hLe1r : poset.Le p₁ r := poset.le_trans hLe1c (hcLeR η₀ hη₀ξ)
        have hLe1All : ∀ η ∈ ξ, poset.Le p₁ (apply c η) := by
          intro η hη
          rw [hξEq] at hη
          rcases mem_zfSucc.mp hη with rfl | hlt
          · exact hLe1c
          · exact poset.le_trans hLe1c
              (hcDec.2.2 η (hξEq ▸ mem_zfSucc.mpr (Or.inr hlt)) η₀ hη₀ξ hlt)
        obtain ⟨q, hqP, hqp₁, hGood⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR p₁ hp₁P hLe1r hLe1All
        refine ⟨q, hqP, poset.le_trans hqp₁ hLe1r, fun η hη p _ hηp => ?_,
          fun η hη hMax p _ hηp => ?_, hGood⟩
        · have hpEq : p = apply c η := (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp).symm
          exact hpEq ▸ poset.le_trans hqp₁ (hLe1All η hη)
        · have hηEq : η = η₀ := by
            rcases hMax η₀ hη₀ξ with h1 | h2
            · exact h1.symm
            · exfalso
              have hηIn : η ∈ zfSucc η₀ := hξEq ▸ hη
              rcases mem_zfSucc.mp hηIn with rfl | hlt
              · exact ZFSet.mem_irrefl _ h2
              · exact ZFSet.mem_asymm h2 hlt
          subst hηEq
          have hpEq : p = ZFSet.pair α₀ t₀ :=
            (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp).symm.trans hEq₀
          obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
          have hqLe1 := hqp₁
          rw [le_higherSouslinPoset_iff] at hqLe1
          have ht0In : t₀ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
            (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hC₀.2.1, hC₀.2.2.1⟩
          have htqIn : tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
            (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩
          exact ⟨α₀, hC₀.1, t₀, ht0In, αq, hCq.1, tq, htqIn, hpEq, rfl,
            hqLe1.2.2.1 (mem_zfSucc_self α₀)⟩
      · -- Limit `ξ ∈ κ`: apply `< κ`-closure (`exists_lt_kappa_lower_bound`)!
        obtain ⟨p₁, hp₁P, hp₁Le⟩ := exists_lt_kappa_lower_bound hGCH hκM hκReg hWκLt hξ hcDec
        have h0ξ : (∅ : ZFSet.{u}) ∈ ξ := by
          by_contra h0
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hξOrd with hlt | heq | hgt
          · exact h0 hlt
          · exact hξ0 heq.symm
          · exact ZFSet.notMem_empty _ hgt
        have hp₁r : poset.Le p₁ r := poset.le_trans (hp₁Le ∅ h0ξ) (hcLeR ∅ h0ξ)
        obtain ⟨q, hqP, hqp₁, hGood⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR p₁ hp₁P hp₁r hp₁Le
        refine ⟨q, hqP, poset.le_trans hqp₁ hp₁r, fun η hη p _ hηp => ?_,
          fun η hη hMax => ?_, hGood⟩
        · have hpEq : p = apply c η := (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp).symm
          exact hpEq ▸ poset.le_trans hqp₁ (hp₁Le η hη)
        · exfalso
          exact hSucc ⟨η, hη, ZFSet.ext fun z => by
            rw [mem_zfSucc]
            exact ⟨fun hz => hMax z hz, fun h => h.elim (fun h => h ▸ hη)
              (fun h => hξOrd.isTransitive _ hη h)⟩⟩
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step hκM hκReg.1.1 poset.P_mem hr hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hκM poset.P_mem).mp hcIn
  refine ⟨c, ⟨hcM, hcFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ hlt =>
      (hcStep ξ₂ hξ₂).2.1 ξ₁ hlt (apply c ξ₁) (apply_mem_codomain hcFunc hξ₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hξ₁), hlt⟩)⟩,
    fun ξ hξ => (hcStep ξ hξ).1, fun ξ hξ αξ tξ αs ts hEqξ hEqs => ?_,
    fun ξ hξ => (hcStep ξ hξ).2.2.2⟩
  have hsξ : zfSucc ξ ∈ κ := zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ
  have hPair : ZFSet.pair ξ (apply c ξ) ∈ restrict c (zfSucc ξ) :=
    pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
      ((dom_eq_of_isFunc hcFunc).symm ▸ hξ), mem_zfSucc_self ξ⟩
  obtain ⟨αp, _, tp, _, αq, _, tq, _, hpEq, hqEq, hlt⟩ :=
    (hcStep (zfSucc ξ) hsξ).2.2.1 ξ (mem_zfSucc_self ξ)
      (fun z hz => mem_zfSucc.mp hz) (apply c ξ) (apply_mem_codomain hcFunc hξ) hPair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEqξ.symm.trans hpEq)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEqs.symm.trans hqEq)
  exact hlt

/-- The poset of trees is `κ`-distributive. -/
theorem higherSouslinPoset_distributive {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) :
    Distributive (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) κ := by
  intro R hR hm r hr
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  obtain ⟨c, hc, hcr, hcs, hcR⟩ := exists_strict_kappa_chain hGCH hκM hκReg hWκLt hr
    (Good := fun ξ _ q ↦ (higherSouslinPoset M hκM hκReg.1 hWκ).DecidesAt R ξ q)
    ((ForcingPoset.definable_decidesAt _ hR).reindex (fun | 0 => 0 | _ => 2))
    fun ξ _ _ _ _ _ p hp _ _ ↦ by
      by_cases h : ∃ q ∈ (higherSouslinPoset M hκM hκReg.1 hWκ).P,
        (higherSouslinPoset M hκM hκReg.1 hWκ).Le q p ∧ R ξ q
      · obtain ⟨q, hq, hqp, h⟩ := h
        exact ⟨q, hq, hqp, .inl h⟩
      · exact ⟨p, hp, .refl hp, .inr fun q hq hqp hR ↦ h ⟨q, hq, hqp, hR⟩⟩
  obtain ⟨q, hq, hqc⟩ := exists_kappa_lower_bound hκM hκReg hWκ hc hcs
  have h0 : ∅ ∈ κ := hWκ (zfNat_mem_omega 0)
  exact ⟨q, hq, (hqc ∅ h0).trans (hcr ∅ h0), fun ξ hξ ↦ (hcR ξ hξ).imp
    (hm ξ hξ _ (hqc ξ hξ).mem_right q hq (hqc ξ hξ))
    fun h s hs hsq ↦ h s hs (hsq.trans (hqc ξ hξ))⟩

variable (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
  (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ) {G : Set ZFSet.{u}}
  (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
include hGCH

/-- The poset of trees adds no sequences of length at most `κ` of members of a set of the ground
model. -/
theorem higherSouslinPoset_shortSequences : ShortSequences M.carrier (M.extend
    (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier
    (cardSuccIn M.carrier κ) :=
  .of_functions hκM hκReg.1.1 (subset_genericExtension _ hG.one_mem) fun _ hZ _ hf hu ↦
    (higherSouslinPoset_distributive hGCH hκM hκReg hWκLt).mem hκM hG hZ hf hu

/-- `higherSouslinPoset M κ` adds no new functions `κ → A` for any ground-model set `A ∈ M`. -/
theorem higherSouslinPoset_no_new_funs_kappa {A f : ZFSet.{u}} (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier)
    (hfFunc : ZFSet.IsFunc κ A f) :
    f ∈ M.carrier :=
  (higherSouslinPoset_shortSequences M hGCH hκM hκReg hWκLt hG).mem
    (mem_cardSuccIn_of_isOrdinal hκM hκReg.1.1) hAM hfMG hfFunc

/-- `higherSouslinPoset M κ` adds no new subsets of any `μ ∈ M` with `μ ⊆ κ`. -/
theorem higherSouslinPoset_powersetIn_eq_of_subset {μ : ZFSet.{u}} (hμM : μ ∈ M.carrier)
    (hμSub : μ ⊆ κ) :
    TransitiveModel.powersetIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier μ =
    TransitiveModel.powersetIn M.carrier μ :=
  (higherSouslinPoset_shortSequences M hGCH hκM hκReg hWκLt hG).powersetIn_eq
    (mem_cardSuccIn_of_isOrdinal hκM hκReg.1.1) hμM (hasInjectionIn_of_subset hμM hμSub)

end HigherSouslinPoset

end TopologyByExample.Forcing

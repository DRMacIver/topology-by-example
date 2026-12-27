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
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# The poset of trees is distributive

Under GCH, for regular uncountable `κ`, the poset of trees adds no new functions from `κ` to a set
of the ground model, and so no new subsets of `κ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

/-- `higherSouslinPoset M κ` adds no new functions `κ → A` for any ground-model set `A ∈ M`. -/
theorem higherSouslinPoset_no_new_funs_kappa (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {A f : ZFSet.{u}} (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier)
    (hfFunc : ZFSet.IsFunc κ A f) :
    f ∈ M.carrier := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  -- Find `p₀ ∈ G` forcing `IsFunc κ A τ`.
  have hP0 : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc κ A (val G' τ) := by
    let φ : ZFFormula := isFunc 0 1 2
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one κ
      | 1 => check poset.one A
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hκM | exact check_mem poset.one_mem hAM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      have h0 : (val G ∘ σ) 0 = κ := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem κ
      have h1 : (val G ∘ σ) 1 = A := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem A
      have h2 : (val G ∘ σ) 2 = f := by simp only [Function.comp_apply, σ, hvalτ]
      rw [realize_isFunc (TransitiveModel.trans (M := MG))
        (h0 ▸ hSub hκM) (h1 ▸ hSub hAM) (h2 ▸ hfMG'), h0, h1, h2]
      exact hfFunc
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    have h0' : (val G' ∘ σ) 0 = κ := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem κ
    have h1' : (val G' ∘ σ) 1 = A := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem A
    have h2' : (val G' ∘ σ) 2 = val G' τ := rfl
    rw [realize_isFunc (TransitiveModel.trans (M := (M.extend poset hG').carrier))
      (h0' ▸ hSub' hκM) (h1' ▸ hSub' hAM) (h2' ▸ hτG'), h0', h1', h2'] at hEval'
    exact hEval'
  obtain ⟨p₀, hp₀G, hp₀Func⟩ := hP0
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  have hFPM := definable3_forcesCheckPairMem poset hτM
  -- Conditions `q` either incompatible with `p₀` or deciding all values of `τ`.
  let D := ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∀ ξ ∈ κ, ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ))
    poset.P
  have hDM : D ∈ M.carrier := by
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
        (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hD1 : Definable1 M.carrier (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∀ ξ ∈ κ, ∃ y ∈ A,
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)) :=
      ((DefinablePred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
          (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
        (hLeP0.and
          (DefinablePred.ball_const hT hκM
            (DefinablePred.bex_const hT hAM
              (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hDDense : poset.IsDense D := by
    intro s hsP
    by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
    · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
      let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ _ q =>
        ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ
      have hGoodDef : Definable3 M.carrier Good :=
        (DefinablePred.bex_const hT hAM
          (hFPM.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
      have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M.carrier, IsDecreasingChain hκM hκReg.1 hWκ ξ c →
          (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
          (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
        intro ξ hξ _ _ _ _ p hpP hpr _
        obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
        have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
        obtain ⟨y, hξy, _⟩ := (hp₀Func hG' hp₀G').2 ξ hξ
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp ((hp₀Func hG' hp₀G').1 hξy)).2
        have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hyA)
        have hValMem : val G' (check poset.one (ZFSet.pair ξ y)) ∈ val G' τ := by
          rw [val_check hG'.one_mem]; exact hξy
        obtain ⟨q₁, hq₁G', hq₁F⟩ := (truth_mem hG' (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mp hValMem
        obtain ⟨q, hqP, hqq₁, hqp⟩ := hG'.compat hq₁G' hpG'
        exact ⟨q, hqP, hqp, y, hyA, hq₁F.mono hqq₁⟩
      obtain ⟨c, hcDec, hcLeR, hcStrict, hcGood⟩ :=
        exists_strict_kappa_chain hGCH hκM hκReg hWκLt hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqLe⟩ := exists_kappa_lower_bound hκM hκReg hWκ hcDec hcStrict
      have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
      have hqr : poset.Le q r := poset.le_trans (hqLe ∅ h0κ) (hcLeR ∅ h0κ)
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀, fun ξ hξ => ?_⟩⟩,
        poset.le_trans hqr hrs⟩
      obtain ⟨y, hyA, hF⟩ := hcGood ξ hξ
      exact ⟨y, hyA, hF.mono (hqLe ξ hξ)⟩
    · push Not at hCompat
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
  have hqDec : ∀ ξ ∈ κ, ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ := by
    rcases hqCase with hIncomp | ⟨_, hDec⟩
    · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
      exact (hIncomp r hrP hrq hrp₀).elim
    · exact hDec
  have hqM : q ∈ M.carrier := hT poset.P_mem hqP
  let g := ZFSet.sep (fun z =>
      ∃ ξ ∈ κ, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) (ZFSet.prod κ A)
  have hgM : g ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ κ, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) :=
      (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFPM.spec hqM).reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκM hAM)
  have hfg : f = g := by
    ext z; constructor
    · intro hz
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨y', hy'A, hFy'⟩ := hqDec ξ hξ
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy'A)
      have hInF : ZFSet.pair ξ y' ∈ f := by
        rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y')]
        exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy'⟩
      have hyEq : y = y' := (isFunction_of_isFunc hfFunc).2 ξ y y' hz hInF
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, ξ, hξ, y, hy, rfl, hyEq ▸ hFy'⟩
    · intro hz
      obtain ⟨_, ξ, hξ, y, hy, rfl, hFy⟩ := ZFSet.mem_sep.mp hz
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy)
      rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y)]
      exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy⟩
  exact hfg ▸ hgM

/-- `higherSouslinPoset M κ` adds no new subsets of any `μ ∈ M` with `μ ⊆ κ`. -/
lemma higherSouslinPoset_powersetIn_eq_of_subset (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {μ : ZFSet.{u}} (hμM : μ ∈ M.carrier) (hμSub : μ ⊆ κ) :
    TransitiveModel.powersetIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier μ =
    TransitiveModel.powersetIn M.carrier μ := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have h2M : zfNat.{u} 2 ∈ M.carrier := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1M : ({∅} : ZFSet.{u}) ∈ M.carrier := TransitiveModel.singleton_mem h0M
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    rw [zfNat, zfNat]; exact mem_zfSucc.mpr (Or.inr (mem_zfSucc_self ∅))
  have h12 : ({∅} : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfSucc ∅ ∈ zfSucc (zfSucc ∅); exact mem_zfSucc_self _
  ext X
  rw [TransitiveModel.mem_powersetIn (hSub hμM), TransitiveModel.mem_powersetIn hμM]
  refine ⟨fun ⟨hXMG, hXSub⟩ => ⟨?_, hXSub⟩, fun ⟨hXM, hXSub⟩ => ⟨hSub hXM, hXSub⟩⟩
  -- Build indicator function `χ : κ → 2` of `X` in `MG`.
  let χ := ZFSet.sep (fun z =>
      ∃ ξ ∈ κ, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair ξ b ∧
        ((ξ ∈ X ∧ b = {∅}) ∨ (ξ ∉ X ∧ b = ∅))) (ZFSet.prod κ (zfNat.{u} 2))
  have hχMG : χ ∈ MG := by
    have hD : Definable1 MG (fun z =>
        ∃ ξ ∈ κ, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair ξ b ∧
          ((ξ ∈ X ∧ b = {∅}) ∨ (ξ ∉ X ∧ b = ∅))) :=
      (Delta0Pred.bex_const hTMG (hSub hκM) (Delta0Pred.bex_const hTMG (hSub h2M)
        ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and
          (((Delta0Pred.mem_const hXMG 1).and ((Delta0Pred.eq hNeMG 1 0).spec (hSub h1M))).or
           (((Delta0Pred.mem_const hXMG 1).not).and
             ((Delta0Pred.eq hNeMG 1 0).spec (hSub h0M))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD
      (TransitiveModel.prod_mem (hSub hκM) (hSub h2M))
  have hχFunc : ZFSet.IsFunc κ (zfNat.{u} 2) χ := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hξX : ξ ∈ X
    · refine ⟨{∅}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h12⟩,
        ξ, hξ, {∅}, h12, rfl, Or.inl ⟨hξX, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨_, rfl⟩ | ⟨hn, _⟩
      · rfl
      · exact (hn hξX).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
        ξ, hξ, ∅, h02, rfl, Or.inr ⟨hξX, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨h1, _⟩ | ⟨_, rfl⟩
      · exact (hξX h1).elim
      · rfl
  have hχM : χ ∈ M.carrier :=
    higherSouslinPoset_no_new_funs_kappa M hGCH hκM hκReg hWκLt hG h2M hχMG hχFunc
  have hXEq : X = ZFSet.sep (fun ξ => ZFSet.pair ξ {∅} ∈ χ) μ := by
    ext ξ; rw [ZFSet.mem_sep]
    constructor
    · intro hξX
      exact ⟨hXSub hξX, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hμSub (hXSub hξX), h12⟩,
        ξ, hμSub (hXSub hξX), {∅}, h12, rfl, Or.inl ⟨hξX, rfl⟩⟩⟩
    · rintro ⟨_, hmem⟩
      obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨hξX, _⟩ | ⟨_, h01⟩
      · exact hξX
      · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        rw [h01] at h0; exact (ZFSet.notMem_empty ∅ h0).elim
  rw [hXEq]
  have hD : Definable1 M.carrier (fun ξ => ZFSet.pair ξ {∅} ∈ χ) :=
    ((Delta0Pred.pair_mem_const hT (TransitiveModel.nonempty (M := M.carrier)) hχM 1 0).spec
      h1M).toDefinable.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hD hμM

end HigherSouslinPoset

end TopologyByExample.Forcing

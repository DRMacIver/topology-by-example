/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Layer026
public import TopologyByExample.Forcing.Layer027

/-!
# `TopologyByExample.Forcing.Layer028`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakClosed
section _Consolidated_001

/-!
# Distributivity of Add(ω₂, κ)

The union of a decreasing chain of length at most ω₁ has domain of
size at most ℵ₁ and is a lower bound. A recursion through ω₁ gives
a dense set of simultaneous decisions for any name of a function on
ω₁ into a ground-model set. The proofs adapt those in
`CountablyClosedAndCardinals` and `HigherSouslinGCH`, written by
Gemini under the same direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The range of an internal function injects into its domain. -/
theorem hasInjectionIn_ran_of_func {s a b : ZFSet.{u}} (ha : a ∈ M)
    (hsM : s ∈ M) (hsFunc : ZFSet.IsFunc a b s) : HasInjectionIn M (ran s) a :=
  hasInjectionIn_of_hasSurjectionIn (ran_mem hsM) ha
    ⟨s, hsM, ⟨fun z hz => by
        obtain ⟨n, hn, p, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hsFunc.2⟩,
        fun p hp => let ⟨n, hnp⟩ := mem_ran.mp hp
          ⟨n, (ZFSet.pair_mem_prod.mp (hsFunc.1 hnp)).1, hnp⟩⟩

/-- Bound the union of a family of domains using the same cardinal bound
for the family and each individual domain. -/
theorem hasInjectionIn_dom_sUnion {μ a : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (haM : a ∈ M) (haμ : HasInjectionIn M a μ)
    (hmem : ∀ x ∈ a, HasInjectionIn M (dom x) μ) :
    HasInjectionIn M (dom (ZFSet.sUnion a)) μ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem (F := dom) haM
    (fun _ h => dom_mem (hT haM h)) (Delta0Pred.isDom hT hNe 0 1).toDefinable
  have huM := dom_mem (TransitiveModel.sUnion_mem haM)
  refine hasInjectionIn_trans huM (TransitiveModel.sUnion_mem (ran_mem hFM)) hμM
    (hasInjectionIn_of_subset huM ?_)
    (hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ haM haμ
      hFM hFFn hFdom (fun x hx => (hFapp x hx).symm ▸ hmem x hx))
  intro x hx
  obtain ⟨y, hxy⟩ := mem_dom.mp hx
  obtain ⟨p, hp, hxy'⟩ := ZFSet.mem_sUnion.mp hxy
  refine ZFSet.mem_sUnion.mpr ⟨apply F p,
    mem_ran.mpr ⟨p, pair_apply_mem hFFn (hFdom ▸ hp)⟩, ?_⟩
  rw [hFapp p hp]
  exact mem_dom.mpr ⟨y, hxy'⟩

/-- An internal decreasing sequence indexed by δ. -/
def DescendingIn (poset : ForcingPoset M) (δ c : ZFSet.{u}) : Prop :=
  c ∈ M ∧ ZFSet.IsFunc δ poset.P c ∧
  ∀ ξ₁ ∈ δ, ∀ ξ₂ ∈ δ, ξ₁ ∈ ξ₂ → poset.Le (apply c ξ₂) (apply c ξ₁)

/-- Closure for sequences up to and including length κ, inside M. -/
def ClosedThroughIn (poset : ForcingPoset M) (κ : ZFSet.{u}) : Prop :=
  ∀ {δ c : ZFSet.{u}}, δ ∈ M → ZFSet.IsOrdinal δ → δ ⊆ κ → DescendingIn poset δ c →
    ∃ p ∈ poset.P, ∀ ξ ∈ δ, poset.Le p (apply c ξ)

/-- Unions give lower bounds for chains of length at most ω₁. -/
theorem addOmega2Poset_closedThrough {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    ClosedThroughIn (addOmega2Poset M κ hκM) (aleph1In M) := by
  intro δ s hδM hδOrd hδ1 hs
  obtain ⟨hsM, hsFunc, hdesc⟩ := hs
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (addOmega2Poset M κ hκM).P := fun p hp =>
    let ⟨_, hwp⟩ := mem_ran.mp hp; (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := fun z hz => by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_addOmega2Poset_P hκM).mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_addOmega2Poset_P hκM).mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      have hw₁δ : w₁ ∈ δ := hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩
      have hw₂δ : w₂ ∈ δ := hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩
      have hfn₁ := ((mem_addOmega2Poset_P hκM).mp (hranP _ hp₁)).2.2.1.2 a b₁ b₂ h1'
      have hfn₂ := ((mem_addOmega2Poset_P hκM).mp (hranP _ hp₂)).2.2.1.2 a b₁ b₂
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hw₁δ) (hδOrd.mem hw₂δ) with
          hlt | rfl | hgt
      · have hle := hdesc w₁ hw₁δ w₂ hw₂δ hlt
        rw [apply_eq_of_mem hsFn hw₁, apply_eq_of_mem hsFn hw₂] at hle
        exact hfn₂ (((addOmega2Poset_le_iff hκM).mp hle).2.2 h1') h2'
      · rw [hsFn.2 _ _ _ hw₂ hw₁] at h2'
        exact hfn₁ h2'
      · have hle := hdesc w₂ hw₂δ w₁ hw₁δ hgt
        rw [apply_eq_of_mem hsFn hw₁, apply_eq_of_mem hsFn hw₂] at hle
        exact hfn₁ (((addOmega2Poset_le_iff hκM).mp hle).2.2 h2')
  have hRan := hasInjectionIn_ran_of_func hδM hsM hsFunc
  have hDomCnt : SmallIn M (dom q) :=
    hasInjectionIn_dom_sUnion aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      (ran_mem hsM) (hasInjectionIn_trans (ran_mem hsM) hδM aleph1In_mem hRan
        (hasInjectionIn_of_subset hδM hδ1))
      (fun p hp => ((mem_addOmega2Poset_P hκM).mp (hranP p hp)).2.2.2)
  have hqP : q ∈ (addOmega2Poset M κ hκM).P :=
    (mem_addOmega2Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hDomCnt⟩
  exact ⟨q, hqP, fun n hn => (addOmega2Poset_le_iff hκM).mpr
    ⟨hqP, apply_mem_codomain hsFunc hn, fun _ hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hn)⟩, hz⟩⟩⟩

/-- In particular this forcing is countably closed. -/
theorem addOmega2Poset_countablyClosed {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    IsCountablyClosedIn M (addOmega2Poset M κ hκM) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro s hsM hsFunc hdesc
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m; induction m with
    | zero =>
      intro n hn
      have h0 : n = 0 := by omega
      subst h0; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have hstep := ((addOmega2Poset_le_iff hκM).mp (hdesc m)).2.2
        exact fun x hx => hstep (ih n (Nat.lt_succ_iff.mp hlt) hx)
  obtain ⟨q, hqP, hqLe⟩ := addOmega2Poset_closedThrough hκM (c := s) hW isOrdinal_omega
    (omega_subset_alephNatIn 1) ⟨hsM, hsFunc, fun x hx y hy hlt => by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hy
      exact (addOmega2Poset_le_iff hκM).mpr
        ⟨apply_mem_codomain hsFunc hy, apply_mem_codomain hsFunc hx,
          hmono m n (Nat.le_of_lt (zfNat_mem_iff.mp hlt))⟩⟩
  exact ⟨q, hqP, fun n => hqLe (zfNat n) (zfNat_mem_omega n)⟩

private lemma exists_closed_chain (poset : ForcingPoset M)
    {κ r : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hClosed : ClosedThroughIn poset κ) (hr : r ∈ poset.P)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable3 M Good)
    (hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M, DescendingIn poset ξ c →
      (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
      (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q) :
    ∃ c : ZFSet.{u}, DescendingIn poset κ c ∧ (∀ ξ ∈ κ, poset.Le (apply c ξ) r) ∧
      (∀ ξ ∈ κ, Good ξ (restrict c ξ) (apply c ξ)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hrM : r ∈ M := hT poset.P_mem hr
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    poset.Le q r ∧
    (∀ η ∈ ξ, ∀ p ∈ poset.P, ZFSet.pair η p ∈ c → poset.Le q p) ∧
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
    exact (hP1.and (hP2.and hGoodDef)).of_iff fun _ _ => Iff.rfl
  have hStepEx : ∀ ξ ∈ κ, ∀ c ∈ M, ZFSet.IsFunc ξ poset.P c →
      (∀ η ∈ ξ, Step η (restrict c η) (apply c η)) → ∃ q ∈ poset.P, Step ξ c q := by
    intro ξ hξ c hcM hcFunc hcPrev
    have hξOrd : ZFSet.IsOrdinal ξ := hκOrd.mem hξ
    have hcDec : DescendingIn poset ξ c := by
      refine ⟨hcM, hcFunc, fun η₁ hη₁ η₂ hη₂ hlt => ?_⟩
      exact (hcPrev η₂ hη₂).2.1 η₁ hlt (apply c η₁) (apply_mem_codomain hcFunc hη₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hη₁), hlt⟩)
    have hcLeR : ∀ η ∈ ξ, poset.Le (apply c η) r := fun η hη => (hcPrev η hη).1
    obtain ⟨p, hp, hpr, hpLe⟩ : ∃ p ∈ poset.P, poset.Le p r ∧
        ∀ η ∈ ξ, poset.Le p (apply c η) := by
      by_cases he : ∃ η, η ∈ ξ
      · obtain ⟨η, hη⟩ := he
        obtain ⟨p, hp, hle⟩ := hClosed (hT hκM hξ) hξOrd (hκOrd.isTransitive _ hξ) hcDec
        exact ⟨p, hp, poset.le_trans (hle η hη) (hcLeR η hη), hle⟩
      · exact ⟨r, hr, poset.le_refl r hr, fun η hη => (he ⟨η, hη⟩).elim⟩
    obtain ⟨q, hq, hqp, hg⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR p hp hpr hpLe
    refine ⟨q, hq, poset.le_trans hqp hpr, fun η hη z _ hz => ?_, hg⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hcFunc) hz]
    exact poset.le_trans hqp (hpLe η hη)
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step hκM hκOrd poset.P_mem hr hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hκM poset.P_mem).mp hcIn
  refine ⟨c, ⟨hcM, hcFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ hlt =>
      (hcStep ξ₂ hξ₂).2.1 ξ₁ hlt (apply c ξ₁) (apply_mem_codomain hcFunc hξ₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hξ₁), hlt⟩)⟩,
    fun ξ hξ => (hcStep ξ hξ).1, fun ξ hξ => (hcStep ξ hξ).2.2⟩

/-- Closure through κ gives no new functions from κ to a ground-model set. -/
theorem closedThrough_no_new_funs (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hClosed : ClosedThroughIn poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A f : ZFSet.{u}} (hAM : A ∈ M.carrier) (hfMG : f ∈ (M.extend poset hG).carrier)
    (hfFunc : ZFSet.IsFunc κ A f) : f ∈ M.carrier := by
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
      have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M.carrier, DescendingIn poset ξ c →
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
      obtain ⟨c, hcDec, hcLeR, hcGood⟩ :=
        exists_closed_chain poset hκM hκOrd hClosed hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqLe⟩ := hClosed hκM hκOrd (fun _ h => h) hcDec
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

assert_standard_axioms closedThrough_no_new_funs
assert_standard_axioms addOmega2Poset_closedThrough

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBad
section _Consolidated_002

/-!
# Forcing the absence of matching tuples

A ground condition in the generic filter already guarantees that a
given name has no distinct matching tuples with compatible labels.
Both the set of labelled tuples and the bits can vary over generics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

private def badF : ZFFormula :=
  .all (ball 4 ((pairMemF 1 0 9).imp (.all (ball 6 ((pairMemF 1 0 11).imp
    ((bex 7 (.and (pairMemF 0 3 9) (pairMemF 0 1 9))).imp
      ((matchF 4 5 6 9 10 3 1).imp (.eq 3 1))))))))

private theorem bad_iff {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Realize M badF ρ ↔ Bad (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  have ht := TransitiveModel.trans (M := M)
  have hex : Realize M badF ρ ↔
      ∀ x ∈ M, ∀ q ∈ ρ 3, ZFSet.pair x q ∈ ρ 7 →
      ∀ y ∈ M, ∀ r ∈ ρ 3, ZFSet.pair y r ∈ ρ 7 →
      (∃ t ∈ ρ 3, ZFSet.pair t q ∈ ρ 4 ∧ ZFSet.pair t r ∈ ρ 4) →
      Match (ρ 0) (ρ 1) (ρ 2) (ρ 5) (ρ 6) x y → x = y := by
    rw [badF, realize_all]
    refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
    rw [realize_ball_of_transitive ht (by simpa using hρ 3), envCons_succ]
    refine forall_congr' fun q ↦ imp_congr_right fun _ ↦ ?_
    rw [realize_imp, realize_pairMemF (by simpa using hρ 7), realize_all]
    refine imp_congr Iff.rfl (forall_congr' fun y ↦ imp_congr_right fun hy ↦ ?_)
    rw [realize_ball_of_transitive ht (by simpa using hρ 3)]
    simp only [envCons_succ]
    refine forall_congr' fun r ↦ imp_congr_right fun _ ↦ ?_
    rw [realize_imp, realize_pairMemF (by simpa using hρ 7), realize_imp, realize_imp, realize_eq,
      match_iff (by simpa using hρ 0) (by simpa using hρ 1) (by simpa using hρ 2)
        (by simpa using hρ 6) (by simpa using hx) (by simpa using hy),
      realize_bex_of_transitive ht (by simpa using hρ 3)]
    refine imp_congr Iff.rfl (imp_congr
      (exists_congr fun t ↦ and_congr_right fun _ ↦ ?_) Iff.rfl)
    rw [realize_and, realize_pairMemF (by simpa using hρ 4), realize_pairMemF (by simpa using hρ 4)]
    rfl
  rw [hex]
  constructor
  · intro h x q hq hx y r hr hy
    exact h x (ht (dom_mem (hρ 7)) (mem_dom.mpr ⟨q, hx⟩)) q hq hx y
      (ht (dom_mem (hρ 7)) (mem_dom.mpr ⟨r, hy⟩)) r hr hy
  · exact fun h x _ q hq hx y _ ↦ h x q hq hx y

theorem force_bad (M : CTM.{u}) (D : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric D G)
    {H σ C P L N n τ : ZFSet.{u}} (hh : H ∈ M.carrier)
    (hσ : σ ∈ M.carrier) (hσn : IsName D.P σ) (hc : C ∈ M.carrier)
    (hp : P ∈ M.carrier) (hl : L ∈ M.carrier) (hN : N ∈ M.carrier)
    (hn : n ∈ M.carrier) (hτ : τ ∈ M.carrier) (hτn : IsName D.P τ)
    (hb : Bad H (val G σ) C P L N n (val G τ)) :
    ∃ p ∈ G, ∀ J : Set ZFSet.{u}, IsGeneric D J → p ∈ J →
      Bad H (val J σ) C P L N n (val J τ) := by
  let ρ := envCons (check D.one H) (envCons σ (envCons (check D.one C)
    (envCons (check D.one P) (envCons (check D.one L) (envCons (check D.one N)
      (envCons (check D.one n) (envCons τ (fun _ ↦ ∅))))))))
  have hm : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem D.one_mem hh
    | 1 => hσ
    | 2 => check_mem D.one_mem hc
    | 3 => check_mem D.one_mem hp
    | 4 => check_mem D.one_mem hl
    | 5 => check_mem D.one_mem hN
    | 6 => check_mem D.one_mem hn
    | 7 => hτ
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hname : ∀ i, IsName D.P (ρ i) := fun
    | 0 => isName_check D.one_mem_P _
    | 1 => hσn
    | 2 => isName_check D.one_mem_P _
    | 3 => isName_check D.one_mem_P _
    | 4 => isName_check D.one_mem_P _
    | 5 => isName_check D.one_mem_P _
    | 6 => isName_check D.one_mem_P _
    | 7 => hτn
    | _ + 8 => isName_empty D.P
  have hReal : ∀ J : Set ZFSet.{u}, IsGeneric D J →
      (Realize (genericExtension M.carrier D.P J) badF (val J ∘ ρ) ↔
        Bad H (val J σ) C P L N n (val J τ)) := by
    intro J hj
    have : TransitiveModel (genericExtension M.carrier D.P J) := (M.extend D hj).model
    rw [bad_iff (M := genericExtension M.carrier D.P J) (ρ := val J ∘ ρ)
      (fun i ↦ ⟨_, hm i, hname i, rfl⟩)]
    simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, val_check hj.one_mem]
  obtain ⟨p, hpg, hf⟩ := (truth_lemma hg badF hm hname).mp ((hReal G hg).mpr hb)
  exact ⟨p, hpg, fun J hj h ↦ (hReal J hj).mp
    ((truth_lemma hj badF hm hname).mpr ⟨p, h, hf⟩)⟩

end TopologyByExample.Forcing.Singular

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBits
section _Consolidated_003

/-!
# A name for the one-bits of the generic

An index z contributes its check name below every condition setting
that bit. In any generic filter containing a condition with a prescribed
bit, the relation gives precisely the prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A name for the set of indices carrying value one. -/
def bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
    w = ZFSet.pair (check P.one z) p) (ZFSet.prod (dom (check P.one Z)) P.P)

theorem bitsName_mem (P : ForcingPoset M) {Z : ZFSet.{u}} (hz : Z ∈ M) :
    bitsName P Z ∈ M := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h1 : zfNat.{u} 1 ∈ M := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hD : DefinablePred M (fun ρ ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
      ∃ c ∈ M, c = check P.one z ∧ ρ 0 = ZFSet.pair c p) :=
    DefinablePred.bex_const ht hz (DefinablePred.bex_const ht P.P_mem
      (((Delta0Pred.pair_mem ht he 2 0 1).spec h1).toDefinable.and
        (DefinablePred.ex (((definable2_check P.one_mem).reindex
          (fun | 0 => 2 | 1 => 0 | i => i)).and (Delta0Pred.isPair ht he 0 1 3).toDefinable))))
  refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ ↦ ?_)
    (TransitiveModel.prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)
  constructor
  · rintro ⟨z, h, p, hp, hzp, _, _, rfl, hw⟩
    exact ⟨z, h, p, hp, hzp, hw⟩
  · rintro ⟨z, h, p, hp, hzp, hw⟩
    exact ⟨z, h, p, hp, hzp, _, check_mem P.one_mem (ht hz h), rfl, hw⟩

theorem isName_bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) :
    IsName P.P (bitsName P Z) := by
  rw [isName_iff]
  intro w hw
  obtain ⟨_, z, _, p, hp, _, rfl⟩ := ZFSet.mem_sep.mp hw
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P z⟩

theorem mem_bitsName {P : ForcingPoset M} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    {Z z : ZFSet.{u}} (hz : z ∈ Z) :
    z ∈ val G (bitsName P Z) ↔ ∃ p ∈ G, ZFSet.pair z (zfNat 1) ∈ p := by
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, h, hp, rfl⟩
    obtain ⟨_, x, _, q, _, hq, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hg.one_mem]
    exact ⟨_, hp, hq⟩
  · rintro ⟨p, hp, h⟩
    have hd : check P.one z ∈ dom (check P.one Z) :=
      mem_dom.mpr ⟨P.one, mem_check.mpr ⟨z, hz, rfl⟩⟩
    exact ⟨_, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hg.subset hp⟩, z, hz,
      p, hg.subset hp, h, rfl⟩, hp, val_check hg.one_mem z⟩

theorem mem_bitsName_iff {A : ZFSet.{u}} {ha : A ∈ M} {G : Set ZFSet.{u}}
    (hg : IsGeneric (addOmega1Poset M A ha) G) {p z b : ZFSet.{u}}
    (hp : p ∈ G) (h : ZFSet.pair z b ∈ p) :
    z ∈ val G (bitsName (addOmega1Poset M A ha) (ZFSet.prod A (aleph1In M))) ↔
    b = zfNat 1 := by
  have hz := (ZFSet.pair_mem_prod.mp
    (((mem_addOmega1Poset_P ha).mp (hg.subset hp)).2.1 h)).1
  rw [mem_bitsName hg hz]
  constructor
  · rintro ⟨q, hq, hq1⟩
    obtain ⟨t, ht, htp, htq⟩ := hg.directed hp hq
    exact ((mem_addOmega1Poset_P ha).mp (hg.subset ht)).2.2.1.2 _ _ _
      (((addOmega1Poset_le_iff ha).mp htp).2.2 h)
      (((addOmega1Poset_le_iff ha).mp htq).2.2 hq1)
  · rintro rfl
    exact ⟨_, hp, h⟩

end TopologyByExample.Forcing.Singular

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBridge
section _Consolidated_004

/-!
# High-splitting families in the ambient universe

A tuple of branches on a finite index set can be represented by a graph
on a finite ordinal, using the ordinal indices of the branches. A family
with no pair exhibiting simultaneous high splits then gives a family of
the same size with that property in the other representation. This gives
the equivalence of the internal and external existence statements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function TopologyByExample.Cardinals
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular

namespace Bridge

/-- Identify a finite type of positions with the members of its finite ordinal. -/
def positions (n : ℕ) : Fin n ≃ zfNat.{0} n :=
  Equiv.ofBijective (fun i ↦ ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt⟩) (by
    refine ⟨fun _ _ h ↦ Fin.ext (zfNat_injective (congrArg Subtype.val h)), ?_⟩
    rintro ⟨x, hx⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n))
    exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩)

variable {B : Set Branch} {R C : ZFSet.{0}} {c : I → ℕ}

theorem Rows.of_rich (r : Rows B R)
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    (h : Rich Set.univ A H R C) {J : Type} [Finite J] (E : Set (J → B))
    (he : aleph 1 < #E) (N : ℕ) :
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c N (x j).val (y j).val := by
  let k := Nat.card J
  let e := (Finite.equivFin J).trans (positions k)
  let g (x : E) := funGraph (zfNat k) (fun i ↦ (r.index (x.val (e.symm i))).val)
  have hval (x : E) (j : J) : apply (g x) (e j).val = (r.index (x.val j)).val := by
    dsimp only [g]
    rw [apply_funGraph _ (e j).property, Subtype.coe_eta, Equiv.symm_apply_apply]
  have hinj : Injective g := by
    intro x y heq
    refine Subtype.ext (funext fun j ↦ r.index.injective (Subtype.ext ?_))
    rw [← hval x j, ← hval y j, heq]
  by_contra hb
  have hs : HasInjectionIn Set.univ (ZFSet.range g) H := by
    apply h _ (zfNat_mem_omega k) _ (zfNat_mem_omega N) _ (Set.mem_univ _)
    · intro x hx
      obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
      exact isFunc_funGraph fun i ↦ (r.index (a.val (e.symm i))).property
    intro x hx y hy hm
    obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
    obtain ⟨b, rfl⟩ := ZFSet.mem_range.mp hy
    by_contra hn
    refine hb ⟨a.val, a.property, b.val, b.property,
      fun h ↦ hn (congrArg g (Subtype.ext h)), fun j ↦ r.of_high hc ?_⟩
    rw [← hval a j, ← hval b j]
    exact hm _ (e j).property
  exact he.not_ge ((mk_le_card_range hinj).trans
    ((hasInjectionIn_univ_iff.mp hs).trans_eq card_aleph1In_univ))

theorem Rows.to_rich (r : Rows B R)
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    (h : ∀ {J : Type} [Finite J] (E : Set (J → B)), aleph 1 < #E → ∀ n : ℕ,
      ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c n (x j).val (y j).val) :
    Rich Set.univ A H R C := by
  intro n hn N hN S _ hS hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
  let e := positions k
  let g (x : S) (j : Fin k) := r.index.symm
    ⟨_, apply_mem_codomain (hS _ x.property) (e j).property⟩
  have hval (x : S) (j : Fin k) : (r.index (g x j)).val = apply x.val (e j).val := by
    dsimp only [g]
    rw [Equiv.apply_symm_apply]
  have heq (x y : S)
      (hp : ∀ j, SingularTests.High c m (g x j).val (g y j).val) : x = y := by
    refine Subtype.ext (hm _ x.property _ y.property (fun i hi ↦ ?_))
    obtain ⟨j, hj⟩ := e.surjective ⟨i, hi⟩
    have hji : (e j).val = i := congrArg Subtype.val hj
    rw [← hji, ← hval, ← hval]
    exact r.to_high hc (hp j)
  have hinj : Injective g := by
    intro x y he
    apply heq
    rw [he]
    exact fun _ _ _ h ↦ (h rfl).elim
  have hb : #(Set.range g) ≤ aleph 1 := by
    by_contra! hlt
    obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne, hp⟩ := h _ hlt m
    exact hne (congrArg g (heq x y hp))
  have hi : S.card ≤ #(Set.range g) :=
    card_le_mk (g := fun x : S ↦ ⟨g x, Set.mem_range_self x⟩)
      fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact hasInjectionIn_univ_iff.mpr ((hi.trans hb).trans_eq card_aleph1In_univ.symm)

end Bridge

open Bridge

/-- The internal predicate in the universe expresses exactly the external
existence of a family of ℵ_ω branches. -/
theorem existsFamilyIn_univ_iff :
    ExistsFamilyIn (Set.univ : Set ZFSet.{0}) ↔
      Nonempty (SingularTests.Family (aleph.{0} Ordinal.omega0)) := by
  constructor
  · rintro ⟨R, _, C, _, hc, hs, hp, hr⟩
    obtain ⟨B, hb, ⟨r⟩⟩ := of_separated hs
    obtain ⟨c, h⟩ := of_boundedColors hc
    exact ⟨⟨c, B, hb, r.prefixes hp, r.of_rich h hr⟩⟩
  · rintro ⟨f⟩
    obtain ⟨R, ⟨r⟩⟩ := to_rows f.mk_B
    obtain ⟨C, hc, h⟩ := to_boundedColors f.color
    exact ⟨R, Set.mem_univ _, C, Set.mem_univ _, hc, r.separated,
      r.smallLevels f.prefixes, r.to_rich h f.rich⟩

assert_standard_axioms existsFamilyIn_univ_iff

end TopologyByExample.Forcing.Singular

end
end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularCohen
section _Consolidated_005

/-!
# Preservation of high splitting by auxiliary forcing

Label the possible members of a name by conditions forcing membership.
Two compatible labels allow both tuples to be read in a single extension.
Thus a bound for labelled families in the ground model gives the required
bound for ordinary families in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

theorem labelled_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) {τ : ZFSet.{u}} (hτ : τ ∈ M) :
    Definable2 M (fun q x ↦ ForcesMem Q q (check Q.one x) τ) := by
  have hC := definable2_check (M := M) Q.one_mem
  have hF := definable3_forcesMem Q
  have hFτ : Definable2 M (fun q c ↦ ForcesMem Q q c τ) :=
    ((hF.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτ).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : Definable2 M (fun q x ↦
      ∃ c ∈ M, c = check Q.one x ∧ ForcesMem Q q c τ) :=
    (DefinablePred.ex ((hC.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ ↦ ⟨?_, fun hf ↦ ⟨_, check_mem Q.one_mem (hρ 1), rfl, hf⟩⟩
  rintro ⟨_, _, h1, hf⟩
  rw [← h1]
  exact hf

/-- A bound on compatible labelled tuples gives a bound on tuples after forcing. -/
theorem rich_of_richWith (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric Q G) {A H R C : ZFSet.{u}}
    (ha : A ∈ M.carrier) (hh : H ∈ M.carrier) (hr : R ∈ M.carrier) (hc : C ∈ M.carrier)
    (h : RichWith M.carrier A H R C Q.P Q.le) :
    Rich (M.extend Q hg).carrier A H R C := by
  intro n hn N hN S hS hfun hgood
  have ht := TransitiveModel.trans (M := M.carrier)
  have hne := TransitiveModel.nonempty (M := M.carrier)
  have hnM := ht TransitiveModel.omega_mem hn
  have hNM := ht TransitiveModel.omega_mem hN
  have hSE := hS
  obtain ⟨τ, hτM, hτName, rfl⟩ := hS
  let ψ := ball 0 (ball 1 ((matchF 3 4 5 6 7 1 0).imp (.eq 1 0)))
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => τ
    | 1 => check Q.one H
    | 2 => check Q.one R
    | 3 => check Q.one C
    | 4 => check Q.one N
    | _ => check Q.one n
  have hσM : ∀ i, σ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _ | _)
    · exact hτM
    · exact check_mem Q.one_mem hh
    · exact check_mem Q.one_mem hr
    · exact check_mem Q.one_mem hc
    · exact check_mem Q.one_mem hNM
    · exact check_mem Q.one_mem hnM
  have hσName : ∀ i, IsName Q.P (σ i) := by
    rintro (_ | _ | _ | _ | _ | _) <;> first | exact isName_check Q.one_mem_P _ | exact hτName
  have hEval {D : Set ZFSet.{u}} (hd : IsGeneric Q D) :
      Realize (M.extend Q hd).carrier ψ (val D ∘ σ) ↔
        ∀ x ∈ val D τ, ∀ y ∈ val D τ, Match H R C N n x y → x = y := by
    let E := (M.extend Q hd).carrier
    have : TransitiveModel E := (M.extend Q hd).model
    have hρ (i : ℕ) : (val D ∘ σ) i ∈ E := ⟨σ i, hσM i, hσName i, rfl⟩
    have hu := TransitiveModel.trans (M := E)
    dsimp only [ψ]
    rw [realize_ball_of_transitive hu (hρ 0)]
    refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    rw [realize_ball_of_transitive hu (by simpa using hρ 0)]
    refine forall_congr' fun y ↦ forall_congr' fun hy ↦ ?_
    rw [realize_imp, realize_eq, match_iff (by simpa using hρ 1) (by simpa using hρ 2)
      (by simpa using hρ 3) (by simpa using hρ 5)
      (hu (hρ 0) hx) (hu (hρ 0) hy)]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, σ, val_check hd.one_mem]
  obtain ⟨p, hpG, hp⟩ := (truth_lemma hg ψ hσM hσName).mp ((hEval hg).mpr hgood)
  have hpP := hg.subset hpG
  let U := TransitiveModel.funsIn M.carrier n A
  have huM : U ∈ M.carrier := TransitiveModel.funsIn_mem hnM ha
  let T := ZFSet.sep (fun z ↦ ∃ x ∈ U, ∃ q ∈ Q.P, z = ZFSet.pair x q ∧
    Q.Le q p ∧ ForcesMem Q q (check Q.one x) τ) (ZFSet.prod U Q.P)
  have hTM : T ∈ M.carrier := by
    have hl : DefinablePred M.carrier (fun ρ ↦ Q.Le (ρ 0) p) :=
      ((Delta0Pred.pair_mem_const ht hne Q.le_mem 1 0).spec
        (ht Q.P_mem hpP)).toDefinable.of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    have hd : Definable1 M.carrier (fun z ↦ ∃ x ∈ U, ∃ q ∈ Q.P, z = ZFSet.pair x q ∧
        Q.Le q p ∧ ForcesMem Q q (check Q.one x) τ) :=
      (DefinablePred.bex_const ht huM (DefinablePred.bex_const ht Q.P_mem
        ((Delta0Pred.isPair ht hne 1 0 2).toDefinable.and
          (hl.and (labelled_definable Q hτM))))).of_iff fun _ _ ↦ by
            simp only [envCons_succ, envCons_zero]
    exact TransitiveModel.sep_mem_of_definable hd (TransitiveModel.prod_mem huM Q.P_mem)
  have hread {x q : ZFSet.{u}} (hx : ZFSet.pair x q ∈ T)
      {D : Set ZFSet.{u}} (hd : IsGeneric Q D) (hq : q ∈ D) :
      p ∈ D ∧ x ∈ val D τ := by
    obtain ⟨_, _, hxu, _, _, he, hl, hf⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨hd.upward hq hpP hl, ?_⟩
    have hm := (truth_mem hd (check_mem Q.one_mem (ht huM hxu)) hτM
      (isName_check Q.one_mem_P _) hτName).mpr ⟨_, hq, hf⟩
    rwa [val_check hd.one_mem] at hm
  have hb : Bad H R C Q.P Q.le N n T := by
    rintro x q hq hx y r hr' hy ⟨t, htP, htq, htr⟩ hm
    obtain ⟨D, hd, htd⟩ := exists_generic M Q htP
    obtain ⟨hpd, hxd⟩ := hread hx hd (hd.upward htd hq htq)
    have hyd := (hread hy hd (hd.upward htd hr' htr)).2
    exact (hEval hd).mp ((truth_lemma hd ψ hσM hσName).mpr ⟨p, hpd, hp⟩) x hxd y hyd hm
  obtain ⟨j, hjM, hj⟩ := h n hn N hN T hTM (fun _ hz ↦ (ZFSet.mem_sep.mp hz).1) hb
  have hi : M.carrier ⊆ (M.extend Q hg).carrier := subset_genericExtension Q hg.one_mem
  refine hasInjectionIn_trans hSE (hi (dom_mem hTM)) (hi hh)
    (hasInjectionIn_of_subset hSE ?_) ⟨j, hi hjM, hj⟩
  intro x hx
  have hxM := tuple_ground hn ha (TransitiveModel.trans hSE hx) (hfun x hx)
  have hxu := (TransitiveModel.mem_funsIn hnM ha).mpr ⟨hxM, hfun x hx⟩
  have hv : val G (check Q.one x) ∈ val G τ := by rwa [val_check hg.one_mem]
  obtain ⟨r, hrG, hf⟩ := (truth_mem hg (check_mem Q.one_mem hxM) hτM
    (isName_check Q.one_mem_P _) hτName).mp hv
  obtain ⟨q, hq, hqr, hqp⟩ := hg.compat hrG hpG
  exact mem_dom.mpr ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxu, hq⟩,
    x, hxu, q, hq, rfl, hqp, hf.mono hqr⟩⟩

assert_standard_axioms rich_of_richWith

end TopologyByExample.Forcing.Singular

end
end _Consolidated_005

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.ChainStep
section _Consolidated_006

/-!
# The step predicate of the `ω₁`-chain builder

The `ω₁`-chain builder recurses over `ω₁` inside `M`. This file defines the step predicate
`ChainStep` of the recursion and proves that it is definable over `M`. Its clauses say that the new
condition extends the base condition and all earlier ones, has a strictly larger top than all of
them, records the set of earlier tops as its value at their supremum when the stage is a nonzero
limit, and satisfies a prescribed definable property `Good`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section ChainStep

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `T` is the set of tops of the values of the function `r` on `ξ`. -/
def TopSet (M : Set ZFSet.{u}) (ξ r T : ZFSet.{u}) : Prop :=
  ∀ x ∈ M, x ∈ T ↔ ∃ η ∈ ξ, ∃ v ∈ M, ZFSet.pair η v ∈ r ∧ TopRel M v x

/-- `S` is the union of `T`. -/
def UnionOf (M : Set ZFSet.{u}) (S T : ZFSet.{u}) : Prop :=
  ∀ z ∈ M, z ∈ S ↔ ∃ x ∈ T, z ∈ x

/-- The limit clause: the value of `y` at the supremum of the earlier tops is the set of tops. -/
def LimClause (M : Set ZFSet.{u}) (ξ r y : ZFSet.{u}) : Prop :=
  ∀ T ∈ M, TopSet M ξ r T → ∀ S ∈ M, UnionOf M S T → ZFSet.pair S T ∈ y

/-- The step predicate of the chain builder, relative to a base condition `p` and a property
`Good`. -/
def ChainStep (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop) (ξ r y : ZFSet.{u}) : Prop :=
  IsSqCond M y ∧ p ⊆ y ∧
  (∀ η ∈ ξ, ∀ v ∈ M, ZFSet.pair η v ∈ r → v ⊆ y ∧
    ∀ x ∈ M, TopRel M v x → ∀ z ∈ M, TopRel M y z → x ∈ z) ∧
  (IsLimitOrdinal ξ → LimClause M ξ r y) ∧ Good ξ y

theorem definablePred_topSet (i j k : ℕ) :
    DefinablePred M (fun ρ => TopSet M (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => TopSet M (ρ 0) (ρ 1) (ρ 2)) :=
    (DefinablePred.all ((Delta0Pred.mem hNe 0 3).toDefinable.iff
      (DefinablePred.bex hT 1 (DefinablePred.ex
        ((Delta0Pred.pair_mem hT hNe 1 0 4).toDefinable.and
          (definablePred_topRel 0 2)))))).of_iff fun _ _ => by
    simp only [TopSet, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | 2 => k | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_unionOf (i j : ℕ) :
    DefinablePred M (fun ρ => UnionOf M (ρ i) (ρ j)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => UnionOf M (ρ 0) (ρ 1)) :=
    (DefinablePred.all ((Delta0Pred.mem hNe 0 1).toDefinable.iff
      (Delta0Pred.bex hT 2 (Delta0Pred.mem hNe 1 0)).toDefinable)).of_iff fun _ _ => by
    simp only [UnionOf, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_limClause (i j k : ℕ) :
    DefinablePred M (fun ρ => LimClause M (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => LimClause M (ρ 0) (ρ 1) (ρ 2)) :=
    (DefinablePred.all ((definablePred_topSet 1 2 0).imp
      (DefinablePred.all ((definablePred_unionOf 0 1).imp
        (Delta0Pred.pair_mem hT hNe 0 1 4).toDefinable)))).of_iff fun _ _ => by
    simp only [LimClause, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | 2 => k | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_isLimitOrdinal (i : ℕ) :
    DefinablePred M (fun ρ => IsLimitOrdinal (ρ i)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
    ((Delta0Pred.isOrdinal hT hNe 0).and ((Delta0Pred.isEmpty hT hNe 0).not.and
      (Delta0Pred.ball hT 0
        (Delta0Pred.bex hT 1 (Delta0Pred.isSucc hT hNe 1 0))))).toDefinable.of_iff
      fun _ _ => by
    simp only [IsLimitOrdinal, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun β => forall_congr'
      fun _ => ⟨fun ⟨γ, hγ, e⟩ => e ▸ hγ, fun h => ⟨_, h, rfl⟩⟩
  exact (h0.reindex (fun | 0 => i | n => n)).of_iff fun _ _ => Iff.rfl

theorem definable3_chainStep {p : ZFSet.{u}} (hpM : p ∈ M)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGood : Definable2 M Good) :
    Definable3 M (ChainStep M p Good) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hA : DefinablePred M (fun ρ => IsSqCond M (ρ 2)) :=
    (definable1_isSqCond (M := M)).reindex (fun | 0 => 2 | n => n)
  have hB : DefinablePred M (fun ρ => p ⊆ ρ 2) :=
    ((Delta0Pred.subset hT hNe 0 3).spec hpM).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hC : DefinablePred M (fun ρ => ∀ η ∈ ρ 0, ∀ v ∈ M, ZFSet.pair η v ∈ ρ 1 →
      v ⊆ ρ 2 ∧ ∀ x ∈ M, TopRel M v x → ∀ z ∈ M, TopRel M (ρ 2) z → x ∈ z) :=
    (DefinablePred.ball hT 0 (DefinablePred.all
      ((Delta0Pred.pair_mem hT hNe 1 0 3).toDefinable.imp
        ((Delta0Pred.subset hT hNe 0 4).toDefinable.and
          (DefinablePred.all ((definablePred_topRel 1 0).imp
            (DefinablePred.all ((definablePred_topRel 6 0).imp
              (Delta0Pred.mem hNe 1 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hD : DefinablePred M (fun ρ => IsLimitOrdinal (ρ 0) → LimClause M (ρ 0) (ρ 1) (ρ 2)) :=
    (definablePred_isLimitOrdinal 0).imp (definablePred_limClause 0 1 2)
  have hE : DefinablePred M (fun ρ => Good (ρ 0) (ρ 2)) :=
    hGood.reindex (fun | 0 => 0 | 1 => 2 | n => n)
  exact (hA.and (hB.and (hC.and (hD.and hE)))).of_iff fun _ _ => Iff.rfl

section Consequences

variable {p ζ c : ZFSet.{u}} {Good : ZFSet.{u} → ZFSet.{u} → Prop}

theorem chain_cond (hc : ZFSet.IsFunc ζ (sqCondSet M) c) {η : ZFSet.{u}} (hη : η ∈ ζ) :
    apply c η ∈ M ∧ IsSqCond M (apply c η) :=
  mem_sqCondSet_iff.mp (apply_mem_codomain hc hη)

/-- Consequences of the steps of a chain `c : ζ → P` for the earlier values. -/
theorem ChainStep.earlier (hc : ZFSet.IsFunc ζ (sqCondSet M) c)
    (hsteps : ∀ η ∈ ζ, ChainStep M p Good η (restrict c η) (apply c η))
    {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) (h : η ∈ η') :
    apply c η ⊆ apply c η' ∧ sqTop (apply c η) ∈ sqTop (apply c η') := by
  have hpair : ZFSet.pair η (apply c η) ∈ restrict c η' :=
    pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hc)
      (by rw [dom_eq_of_isFunc hc]; exact hη), h⟩
  obtain ⟨hsub, hall⟩ := (hsteps η' hη').2.2.1 η h _ (chain_cond hc hη).1 hpair
  refine ⟨hsub, ?_⟩
  have hcη := (chain_cond hc hη).2
  have hcη' := (chain_cond hc hη').2
  exact hall _ (TransitiveModel.trans aleph2In_mem hcη.top_mem) ((topRel_iff hcη).mpr rfl) _
    (TransitiveModel.trans aleph2In_mem hcη'.top_mem) ((topRel_iff hcη').mpr rfl)

/-- The chain data at a limit stage. -/
theorem exists_boundData (hζ : ζ ∈ aleph2In M) (hlim : IsLimitOrdinal ζ)
    (hζω : ζ ⊆ aleph1In M) (hcM : c ∈ M) (hc : ZFSet.IsFunc ζ (sqCondSet M) c)
    (hsteps : ∀ η ∈ ζ, ChainStep M p Good η (restrict c η) (apply c η)) :
    ∃ t, BoundData M ζ c t := by
  obtain ⟨t, htM, ht, hte⟩ := exists_top_function hζ hcM hc
  have hcF := isFunction_of_isFunc hc
  have hζM : ζ ∈ M := TransitiveModel.trans aleph2In_mem hζ
  refine ⟨t, ?_⟩
  refine ⟨hζ, hlim, hcM, htM, hc, ht, hte, ?_, ?_, ?_, ?_⟩
  · intro η hη η' hη' hsub
    rcases ZFSet.IsOrdinal.mem_trichotomous (hlim.1.mem hη) (hlim.1.mem hη') with h | rfl | h
    · exact (ChainStep.earlier hc hsteps hη hη' h).1
    · exact fun _ h => h
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  · intro η hη
    have hs : zfSucc η ∈ ζ := hlim.2.2 η hη
    refine ⟨zfSucc η, hs, ?_⟩
    rw [hte _ hη, hte _ hs]
    exact (ChainStep.earlier hc hsteps hη hs (mem_zfSucc_self η)).2
  · intro η hη hηl
    have hηM : η ∈ M := TransitiveModel.trans hζM hη
    have hTM : tImg t η ∈ M := tImg_mem htM hηM
    have hηζ : η ⊆ ζ := hlim.1.subset_of_mem hη
    have htop : TopSet M η (restrict c η) (tImg t η) := by
      intro x _
      rw [mem_tImg]
      constructor
      · rintro ⟨η', hη', hx⟩
        have hη'ζ : η' ∈ ζ := hηζ hη'
        have hx' : x = sqTop (apply c η') := by
          rw [← hte _ hη'ζ]; exact (apply_eq_of_mem (isFunction_of_isFunc ht) hx).symm
        refine ⟨η', hη', apply c η', (chain_cond hc hη'ζ).1, ?_, ?_⟩
        · exact pair_mem_restrict.mpr ⟨pair_apply_mem hcF
            (by rw [dom_eq_of_isFunc hc]; exact hη'ζ), hη'⟩
        · exact (topRel_iff (chain_cond hc hη'ζ).2).mpr hx'
      · rintro ⟨η', hη', v, hvM, hv, hrel⟩
        obtain ⟨hv1, hv2⟩ := pair_mem_restrict.mp hv
        have hη'ζ : η' ∈ ζ := hηζ hη'
        have hveq : v = apply c η' := (apply_eq_of_mem hcF hv1).symm
        subst hveq
        refine ⟨η', hη', ?_⟩
        rw [(topRel_iff (chain_cond hc hη'ζ).2).mp hrel, ← hte _ hη'ζ]
        exact pair_apply_mem (isFunction_of_isFunc ht)
          (by rw [dom_eq_of_isFunc ht]; exact hη'ζ)
    have hS := (hsteps η hη).2.2.2.1 hηl (tImg t η) hTM htop
      (ZFSet.sUnion (tImg t η)) (TransitiveModel.sUnion_mem hTM)
      (fun z _ => ZFSet.mem_sUnion)
    exact ⟨mem_dom.mpr ⟨_, hS⟩, apply_eq_of_mem (chain_cond hc hη).2.1 hS⟩
  · intro η hη
    have hηM : η ∈ M := TransitiveModel.trans hζM hη
    exact isCountableIn_tImg htM ht aleph2In_mem hηM (hlim.1.subset_of_mem hη)
      (isCountableIn_of_mem_aleph1In (hζω hη))

end Consequences

end ChainStep

end TopologyByExample.Forcing

end
end _Consolidated_006

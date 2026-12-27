/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.Poset
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Closure of `Add(ω₂, κ)`

Decreasing sequences of length at most `ω₁` in `Add(ω₂, κ)` have lower bounds. A poset which is
closed in this sense for sequences of length at most `κ` adds no new functions on `κ` with values in
the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

The proofs adapt those for `Add(ω₁, κ)` and for the posets which add Souslin trees of larger
heights, written by Gemini under the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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

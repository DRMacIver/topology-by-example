/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Decreasing chains of trees

The union of a decreasing chain of trees and its cofinal branches. If the length of the chain is a
limit ordinal at most `κ` and its heights have no maximum, then every node of the union lies on a
cofinal branch.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-! ### Unions of chains and their cofinal branches -/

/-- The union of heights of a chain `c` of conditions in `higherSouslinPoset M κ`. -/
def chainHeight (M : Set ZFSet.{u}) [TransitiveModel M] (κ c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun α => ∃ p ∈ ran c,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t) (cardSuccIn M κ))

/-- The union of trees of a chain `c` of conditions in `higherSouslinPoset M κ`. -/
def chainTree (M : Set ZFSet.{u}) [TransitiveModel M] (κ c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u => ∃ p ∈ ran c, ∃ α ∈ cardSuccIn M κ,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t ∧ u ∈ t) (binSeqsLtIn M (cardSuccIn M κ))

/-- The set of all cofinal binary branches of height `α` through `T`. -/
def cofinalBranchesIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ α T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b => dom b = α ∧ ∀ β ∈ α, restrict b β ∈ T) (binSeqsLtIn M (cardSuccIn M κ))

lemma chainHeight_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hcM : c ∈ M) : chainHeight M κ c ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hPowBinM := TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
  have hD : Definable1 M (fun α => ∃ p ∈ ran c,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair α t) :=
    (Delta0Pred.bex_const hT (ran_mem hcM)
      (Delta0Pred.bex_const hT hPowBinM (Delta0Pred.isPair hT hNe 2 0 1))).toDefinable
  exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hD hκpM)

lemma chainTree_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hcM : c ∈ M) : chainTree M κ c ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  have hD : Definable1 M (fun u => ∃ p ∈ ran c, ∃ α ∈ κp,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair α t ∧ u ∈ t) :=
    (Delta0Pred.bex_const hT (ran_mem hcM)
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT hPowBinM
          ((Delta0Pred.isPair hT hNe 1 0 2).and (Delta0Pred.mem hNe 3 0))))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hD hBinM

lemma cofinalBranchesIn_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ α T : ZFSet.{u}} (hκM : κ ∈ M) (hαM : α ∈ M) (hTM : T ∈ M) :
    cofinalBranchesIn M κ α T ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hD : Definable1 M (fun b => dom b = α ∧ ∀ β ∈ α, restrict b β ∈ T) :=
    ((((Delta0Pred.isDom hT hNe 1 0).spec hαM).reindex (fun | 0 => 0 | n => n)).and
      (Delta0Pred.ball_const hT hαM
        (Delta0Pred.bex_const hT hTM (Delta0Pred.isRestrict hT hNe 2 1 0)))).toDefinable.of_iff
      fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
        refine and_congr_right fun _ => forall_congr' fun β => imp_congr_right fun _ => ?_
        exact ⟨fun ⟨g, hgT, hge⟩ => hge ▸ hgT, fun h => ⟨_, h, rfl⟩⟩
  exact TransitiveModel.sep_mem_of_definable hD hBinM

/-- A decreasing chain of conditions of length `δ` in `higherSouslinPoset M κ`. -/
def IsDecreasingChain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (δ c : ZFSet.{u}) : Prop :=
  c ∈ M ∧ ZFSet.IsFunc δ (higherSouslinPoset M hκM hκCard hWκ).P c ∧
  ∀ ξ₁ ∈ δ, ∀ ξ₂ ∈ δ, ξ₁ ∈ ξ₂ →
    (higherSouslinPoset M hκM hκCard hWκ).Le (apply c ξ₂) (apply c ξ₁)

/-- For a decreasing chain `c : δ → P` of ordinal length `δ ⊆ κ`, the height of the union is below
`κ⁺`, the union has size at most `κ`, and each tree of the chain consists of the nodes of the union
up to its own height. -/
lemma chain_basic_props {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hδM : δ ∈ M) (hδOrd : ZFSet.IsOrdinal δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c) :
    let α := chainHeight M κ c
    let T := chainTree M κ c
    α ∈ cardSuccIn M κ ∧
    HasInjectionIn M T κ ∧
    (∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ →
      αξ ⊆ α ∧ tξ ⊆ T ∧ ∀ u ∈ T, (u ∈ tξ ↔ dom u ⊆ αξ)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hκpReg : IsRegularCardinalIn M κp := (isRegularCardinalIn_cardSuccIn hκM hκCard hWκ).1
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  obtain ⟨hcM, hcFunc, hcDec⟩ := hc
  have hAppCond : ∀ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hcFunc hξ)
  -- Build the height function `ξ ↦ α_ξ : δ → κp` in `M`.
  let hFun := ZFSet.sep (fun z =>
      ∃ ξ ∈ δ, ∃ αξ ∈ κp, z = ZFSet.pair ξ αξ ∧
        ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧
          ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair αξ t)
    (ZFSet.prod δ κp)
  have hhFunM : hFun ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ ξ ∈ δ, ∃ αξ ∈ κp, z = ZFSet.pair ξ αξ ∧
          ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧
            ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair αξ t) :=
      (Delta0Pred.bex_const hT hδM
        (Delta0Pred.bex_const hT hκpM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.bex_const hT (ran_mem hcM)
              ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).and
                (Delta0Pred.bex_const hT hPowBinM
                  (Delta0Pred.isPair hT hNe 2 0 1))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hδM hκpM)
  have hhFunFunc : ZFSet.IsFunc δ κp hFun := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨αξ, tξ, hEq, hCξ⟩ := hAppCond ξ hξ
    have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
    have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
    refine ⟨αξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCξ.1⟩,
      ξ, hξ, αξ, hCξ.1, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem, tξ, htIn, hEq⟩,
      fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', p', _, hξp', t', _, hp'Eq⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hpEq : p' = ZFSet.pair αξ tξ :=
      ((isFunction_of_isFunc hcFunc).2 ξ p' (apply c ξ) hξp' hpMem).trans hEq
    exact (ZFSet.pair_inj.mp (hp'Eq.symm.trans hpEq)).1
  -- Show `chainHeight M κ c ∈ κp` using regularity of `κp`.
  have hδlt : δ ∈ κp := by
    have hκlt : κ ∈ κp := mem_cardSuccIn_of_isOrdinal hκM hκCard.1
    rcases ZFSet.IsOrdinal.mem_trichotomous hδOrd hκCard.1 with hlt | rfl | hgt
    · exact hκpCard.1.isTransitive _ hκlt hlt
    · exact hκlt
    · exact (ZFSet.mem_irrefl κ (hδSub hgt)).elim
  have hHeightMem : chainHeight M κ c ∈ κp := by
    obtain ⟨β, hβκp, hBdd⟩ := hκpReg.2.2 δ hδlt hFun hhFunM hhFunFunc
    have hOrdH : ZFSet.IsOrdinal (chainHeight M κ c) :=
      isOrdinal_sUnion (fun x hx => hκpCard.1.mem (ZFSet.sep_subset hx))
    have hSubβ : chainHeight M κ c ⊆ β := by
      intro γ hγ
      obtain ⟨α', hα'S, hγα'⟩ := ZFSet.mem_sUnion.mp hγ
      obtain ⟨hα'κp, p, hpRan, t, htIn, rfl⟩ := ZFSet.mem_sep.mp hα'S
      obtain ⟨ξ, hξp⟩ := mem_ran.mp hpRan
      have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hcFunc.1 hξp)).1
      have hξα' : ZFSet.pair ξ α' ∈ hFun :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ, hα'κp⟩,
          ξ, hξδ, α', hα'κp, rfl, ZFSet.pair α' t, hpRan, hξp, t, htIn, rfl⟩
      have hα'Eq : apply hFun ξ = α' := apply_eq_of_mem (isFunction_of_isFunc hhFunFunc) hξα'
      exact (hκpCard.1.mem hβκp).isTransitive _ (hα'Eq ▸ hBdd ξ hξδ) hγα'
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrdH (hκpCard.1.mem hβκp) with hlt | rfl | hgt
    · exact hκpCard.1.isTransitive _ hβκp hlt
    · exact hβκp
    · exact (ZFSet.mem_irrefl β (hSubβ hgt)).elim
  -- Build the tree family `ξ ↦ t_ξ : δ → PowBin` to bound `|chainTree M κ c| ≤ κ`.
  let tFun := ZFSet.sep (fun z =>
      ∃ ξ ∈ δ, ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), z = ZFSet.pair ξ tξ ∧
        ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ α ∈ κp, p = ZFSet.pair α tξ)
    (ZFSet.prod δ (TransitiveModel.powersetIn M (binSeqsLtIn M κp)))
  have htFunM : tFun ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ ξ ∈ δ, ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), z = ZFSet.pair ξ tξ ∧
          ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ α ∈ κp, p = ZFSet.pair α tξ) :=
      (Delta0Pred.bex_const hT hδM
        (Delta0Pred.bex_const hT hPowBinM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.bex_const hT (ran_mem hcM)
              ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).and
                (Delta0Pred.bex_const hT hκpM
                  (Delta0Pred.isPair hT hNe 0 2 1))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hδM hPowBinM)
  have htFunFunc : ZFSet.IsFunc δ (TransitiveModel.powersetIn M (binSeqsLtIn M κp)) tFun := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨αξ, tξ, hEq, hCξ⟩ := hAppCond ξ hξ
    have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
    have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
    refine ⟨tξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, htIn⟩,
      ξ, hξ, tξ, htIn, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem, αξ, hCξ.1, hEq⟩,
      fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', p', _, hξp', α', _, hp'Eq⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hpEq : p' = ZFSet.pair αξ tξ :=
      ((isFunction_of_isFunc hcFunc).2 ξ p' (apply c ξ) hξp' hpMem).trans hEq
    exact (ZFSet.pair_inj.mp (hp'Eq.symm.trans hpEq)).2
  have hTreeSub : chainTree M κ c ⊆ ZFSet.sUnion (ran tFun) := by
    intro u hu
    obtain ⟨_, p, hpRan, α, hα, t, htIn, rfl, hut⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨ξ, hξp⟩ := mem_ran.mp hpRan
    have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hcFunc.1 hξp)).1
    have hξt : ZFSet.pair ξ t ∈ tFun :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ, htIn⟩,
        ξ, hξδ, t, htIn, rfl, ZFSet.pair α t, hpRan, hξp, α, hα, rfl⟩
    exact ZFSet.mem_sUnion.mpr ⟨t, mem_ran.mpr ⟨ξ, hξt⟩, hut⟩
  have hTreeInj : HasInjectionIn M (chainTree M κ c) κ := by
    refine hasInjectionIn_trans (chainTree_mem hκM hcM)
      (TransitiveModel.sUnion_mem (ran_mem htFunM)) hκM
      (hasInjectionIn_of_subset (chainTree_mem hκM hcM) hTreeSub)
      (hasInjectionIn_sUnion_of_indexed_card hκM hκCard hWκ hδM
        (hasInjectionIn_of_subset hδM hδSub) htFunM (isFunction_of_isFunc htFunFunc)
        (dom_eq_of_isFunc htFunFunc) fun ξ hξ => ?_)
    obtain ⟨αξ, tξ, hEq, hCξ⟩ := hAppCond ξ hξ
    have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
    have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
    have hξt : ZFSet.pair ξ tξ ∈ tFun :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, htIn⟩,
        ξ, hξ, tξ, htIn, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem, αξ, hCξ.1, hEq⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc htFunFunc) hξt]
    exact hCξ.2.2.2.2.1
  refine ⟨hHeightMem, hTreeInj, fun ξ hξ αξ tξ hEq => ?_⟩
  obtain ⟨αξ', tξ', hEq', hCξ⟩ := hAppCond ξ hξ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq')
  have hpMem : ZFSet.pair ξ (ZFSet.pair αξ tξ) ∈ c :=
    hEq ▸ pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
  have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
    (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
  refine ⟨fun β hβ => ZFSet.mem_sUnion.mpr ⟨αξ, ZFSet.mem_sep.mpr
      ⟨hCξ.1, ZFSet.pair αξ tξ, mem_ran.mpr ⟨ξ, hpMem⟩, tξ, htIn, rfl⟩, hβ⟩,
    fun u hu => ZFSet.mem_sep.mpr
      ⟨hCξ.2.2.1 hu, ZFSet.pair αξ tξ, mem_ran.mpr ⟨ξ, hpMem⟩, αξ, hCξ.1, tξ, htIn, rfl, hu⟩,
    fun u hu => ⟨fun hut => hCξ.2.2.2.1 u hut, fun hdom => ?_⟩⟩
  obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hut'⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨η, hηp'⟩ := mem_ran.mp hp'Ran
  have hηδ : η ∈ δ := (ZFSet.pair_mem_prod.mp (hcFunc.1 hηp')).1
  have hAppη : apply c η = ZFSet.pair α' t' := apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp'
  rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hξ) (hδOrd.mem hηδ) with hlt | rfl | hgt
  · have hLe := hcDec ξ hξ η hηδ hlt
    rw [hEq, hAppη, le_higherSouslinPoset_iff] at hLe
    exact (hLe.2.2.2.2 u hut').mpr hdom
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hAppη)
    exact hut'
  · have hLe := hcDec η hηδ ξ hξ hgt
    rw [hEq, hAppη, le_higherSouslinPoset_iff] at hLe
    exact hLe.2.2.2.1 hut'

/-- The union of an increasing sequence of binary sequences in `M` is a binary sequence whose length
is the supremum of their lengths. -/
private lemma isFunc_sUnion_bin_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp γ r : ZFSet.{u}} (hκpM : κp ∈ M) (hκpOrd : ZFSet.IsOrdinal κp)
    (hγOrd : ZFSet.IsOrdinal γ)
    (hrFunc : IsFunction r) (hdomr : dom r = γ)
    (hBin : ∀ η ∈ γ, apply r η ∈ binSeqsLtIn M κp)
    (hMono : ∀ η₁ ∈ γ, ∀ η₂ ∈ γ, η₁ ∈ η₂ → apply r η₁ ⊆ apply r η₂) :
    let w := ZFSet.sUnion (ran r)
    let β := ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ γ, d = dom (apply r η)) κp)
    ZFSet.IsFunc β (zfNat.{u} 2) w ∧
    (∀ η ∈ γ, apply r η ⊆ w) ∧
    (∀ ζ ∈ β, ∃ η ∈ γ, ζ ∈ dom (apply r η) ∧ restrict w ζ = restrict (apply r η) ζ) := by
  let w := ZFSet.sUnion (ran r)
  let β := ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ γ, d = dom (apply r η)) κp)
  have hSub : ∀ η ∈ γ, apply r η ⊆ w := fun η hη z hz =>
    ZFSet.mem_sUnion.mpr ⟨apply r η, mem_ran.mpr ⟨η, pair_apply_mem hrFunc (hdomr ▸ hη)⟩, hz⟩
  have hDomMem : ∀ η ∈ γ, dom (apply r η) ∈ κp ∧
      ZFSet.IsFunc (dom (apply r η)) (zfNat.{u} 2) (apply r η) := by
    intro η hη
    obtain ⟨_, d, hdκp, hF⟩ := (mem_binSeqsLtIn hκpM hκpOrd).mp (hBin η hη)
    rw [dom_eq_of_isFunc hF]; exact ⟨hdκp, hF⟩
  have hwFunc : ZFSet.IsFunc β (zfNat.{u} 2) w := by
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨u, huRan, hzu⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨η, hηu⟩ := mem_ran.mp huRan
      have hηγ : η ∈ γ := hdomr ▸ mem_dom.mpr ⟨u, hηu⟩
      have huEq : u = apply r η := (apply_eq_of_mem hrFunc hηu).symm
      rw [huEq] at hzu
      obtain ⟨hdk, hF⟩ := hDomMem η hηγ
      obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hzu)
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sUnion.mpr ⟨dom (apply r η), ZFSet.mem_sep.mpr ⟨hdk, η, hηγ, rfl⟩, hx⟩, hb⟩
    · obtain ⟨d, hdS, hxd⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨_, η, hηγ, rfl⟩ := ZFSet.mem_sep.mp hdS
      obtain ⟨_, hF⟩ := hDomMem η hηγ
      obtain ⟨b, hxb, huniq⟩ := hF.2 x hxd
      refine ⟨b, hSub η hηγ hxb, fun b' hxb' => ?_⟩
      obtain ⟨u, huRan, hxu⟩ := ZFSet.mem_sUnion.mp hxb'
      obtain ⟨η', hη'u⟩ := mem_ran.mp huRan
      have hη'γ : η' ∈ γ := hdomr ▸ mem_dom.mpr ⟨u, hη'u⟩
      rw [(apply_eq_of_mem hrFunc hη'u).symm] at hxu
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hη'γ) (hγOrd.mem hηγ) with hlt | rfl | hgt
      · exact huniq b' (hMono η' hη'γ η hηγ hlt hxu)
      · exact huniq b' hxu
      · exact (isFunction_of_isFunc (hDomMem η' hη'γ).2).2 x b' b hxu
          (hMono η hηγ η' hη'γ hgt hxb)
  refine ⟨hwFunc, hSub, fun ζ hζ => ?_⟩
  obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
  obtain ⟨_, η, hηγ, rfl⟩ := ZFSet.mem_sep.mp hdS
  refine ⟨η, hηγ, hζd, ?_⟩
  have hζSub : ζ ⊆ dom (apply r η) :=
    (hκpOrd.mem (hDomMem η hηγ).1).isTransitive _ hζd
  have hRes1 := isFunc_restrict_of_subset (hDomMem η hηγ).2 hζSub
  have hResSub : restrict (apply r η) ζ ⊆ w := fun z hz => hSub η hηγ (restrict_subset_self hz)
  exact restrict_eq_of_subset_isFunc hRes1 hwFunc hResSub

/-- Let `0 ≠ ξ ∈ δ ⊆ κ`, and let `r` be an increasing sequence of nodes on `ξ` such that `r(η)` lies
on the top level of the tree `c(η)`. Then the union of the `r(η)` belongs to the tree of `c(ξ)`. -/
private lemma sUnion_branch_mem_tree_at_limit {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c ξ r αξ tξ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c) (hξ : ξ ∈ δ) (hξ0 : ξ ≠ ∅)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc ξ (chainTree M κ c) r)
    (hEqξ : apply c ξ = ZFSet.pair αξ tξ) (hCξ : IsHigherSouslinCond M κ αξ tξ)
    (hPrevMono : ∀ η₁ ∈ ξ, ∀ η₂ ∈ ξ, η₁ ∈ η₂ → apply r η₁ ⊆ apply r η₂)
    (hPrevIn : ∀ η ∈ ξ, ∃ αη tη, apply c η = ZFSet.pair αη tη ∧
      apply r η ∈ tη ∧ dom (apply r η) = αη) :
    ZFSet.sUnion (ran r) ∈ tξ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have hξOrd : ZFSet.IsOrdinal ξ := hδLim.1.mem hξ
  have hαξOrd : ZFSet.IsOrdinal αξ := hκpCard.1.mem hCξ.1
  let w := ZFSet.sUnion (ran r)
  let γ := ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ ξ, d = dom (apply r η)) κp)
  have hUnion := isFunc_sUnion_bin_chain hκpM hκpCard.1 hξOrd
    (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc)
    (fun η hη => ZFSet.sep_subset (apply_mem_codomain hrFunc hη)) hPrevMono
  have hwM : w ∈ M := TransitiveModel.sUnion_mem (ran_mem hrM)
  have hγSub : γ ⊆ αξ := by
    intro ζ hζ
    obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
    obtain ⟨_, η, hηξ, rfl⟩ := ZFSet.mem_sep.mp hdS
    obtain ⟨αη, tη, hEqη, _, hdw⟩ := hPrevIn η hηξ
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hηξ) ξ hξ hηξ
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    exact hLe.2.2.1 (hdw ▸ hζd)
  have hγOrd : ZFSet.IsOrdinal γ :=
    isOrdinal_sUnion (fun x hx => hκpCard.1.mem (ZFSet.sep_subset hx))
  have hγκp : γ ∈ κp := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd hαξOrd with hlt | rfl | hgt'
    · exact hκpCard.1.isTransitive _ hCξ.1 hlt
    · exact hCξ.1
    · exact (ZFSet.mem_irrefl αξ (hγSub hgt')).elim
  by_cases hMax : ∃ η ∈ ξ, γ = dom (apply r η)
  · obtain ⟨η, hηξ, hγEq⟩ := hMax
    obtain ⟨αη, tη, hEqη, hrtη, _⟩ := hPrevIn η hηξ
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hηξ) ξ hξ hηξ
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    obtain ⟨_, dη, _, hηF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
      (ZFSet.sep_subset (apply_mem_codomain hrFunc hηξ))
    rw [dom_eq_of_isFunc hηF] at hγEq
    have hwEq : w = apply r η := by
      dsimp only [w]
      rw [← restrict_eq_self_of_isFunc hUnion.1]
      change restrict (ZFSet.sUnion (ran r)) γ = apply r η
      rw [hγEq, restrict_eq_of_subset_isFunc hηF hUnion.1 (hUnion.2.1 η hηξ)]
    change w ∈ tξ; rw [hwEq]; exact hLe.2.2.2.1 hrtη
  · have hStrict : ∀ η ∈ ξ, dom (apply r η) ∈ γ := by
      intro η hηξ
      obtain ⟨_, dη, hdκp, hηF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
        (ZFSet.sep_subset (apply_mem_codomain hrFunc hηξ))
      have hSubγ : dom (apply r η) ⊆ γ := fun z hz =>
        ZFSet.mem_sUnion.mpr ⟨dom (apply r η), ZFSet.mem_sep.mpr
          ⟨dom_eq_of_isFunc hηF ▸ hdκp, η, hηξ, rfl⟩, hz⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (hκpCard.1.mem (dom_eq_of_isFunc hηF ▸ hdκp)) hγOrd with hlt | heq' | hgt'
      · exact hlt
      · exact (hMax ⟨η, hηξ, heq'.symm⟩).elim
      · exact (ZFSet.mem_irrefl _ (hSubγ hgt')).elim
    have hγLim : IsLimitOrd γ := by
      refine ⟨hγOrd, fun h0 => ?_, fun ζ hζ => ?_⟩
      · have hneξ : ∃ η, η ∈ ξ := by
          by_contra h
          exact hξ0 (ZFSet.ext fun x => ⟨fun hx => (h ⟨x, hx⟩).elim,
            fun hx => (ZFSet.notMem_empty x hx).elim⟩)
        obtain ⟨η, hη⟩ := hneξ
        exact ZFSet.notMem_empty _ (h0 ▸ hStrict η hη)
      · obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
        obtain ⟨_, η, hηξ, rfl⟩ := ZFSet.mem_sep.mp hdS
        have hSuccSub : zfSucc ζ ⊆ dom (apply r η) := fun z hz => by
          rcases mem_zfSucc.mp hz with rfl | hzζ
          · exact hζd
          · obtain ⟨_, dη, hdκp, hηF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
              (ZFSet.sep_subset (apply_mem_codomain hrFunc hηξ))
            exact (hκpCard.1.mem (dom_eq_of_isFunc hηF ▸ hdκp)).isTransitive _ hζd hzζ
        rcases ZFSet.IsOrdinal.mem_trichotomous
            (isOrdinal_zfSucc (hγOrd.mem hζ)) hγOrd with hlt | heq' | hgt'
        · exact hlt
        · have hIn : dom (apply r η) ∈ zfSucc ζ := heq'.symm ▸ hStrict η hηξ
          exact (ZFSet.mem_irrefl _ (hSuccSub hIn)).elim
        · exact (ZFSet.mem_irrefl _ (hγOrd.isTransitive _ (hStrict η hηξ) (hSuccSub hgt'))).elim
    let fCof := ZFSet.sep (fun z =>
        ∃ η ∈ ξ, ∃ d ∈ γ, z = ZFSet.pair η d ∧
          ∃ u ∈ T, ZFSet.pair η u ∈ r ∧ d = dom u) (ZFSet.prod ξ γ)
    have hξM : ξ ∈ M := hT hδM hξ
    have hγM : γ ∈ M := hT hκpM hγκp
    have hfCofM : fCof ∈ M := by
      have hD : Definable1 M (fun z =>
          ∃ η ∈ ξ, ∃ d ∈ γ, z = ZFSet.pair η d ∧
            ∃ u ∈ T, ZFSet.pair η u ∈ r ∧ d = dom u) :=
        (Delta0Pred.bex_const hT hξM (Delta0Pred.bex_const hT hγM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.bex_const hT hTM
              ((Delta0Pred.pair_mem_const hT hNe hrM 2 0).and
                (Delta0Pred.isDom hT hNe 0 1)))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hξM hγM)
    have hfCofFunc : ZFSet.IsFunc ξ γ fCof := by
      refine ⟨ZFSet.sep_subset, fun η hη => ?_⟩
      have hdγ : dom (apply r η) ∈ γ := hStrict η hη
      have hηu : ZFSet.pair η (apply r η) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hη)
      refine ⟨dom (apply r η), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hdγ⟩, η, hη, dom (apply r η), hdγ, rfl,
          apply r η, apply_mem_codomain hrFunc hη, hηu, rfl⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', u', _, hηu', hd'Eq⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rw [hd'Eq, (isFunction_of_isFunc hrFunc).2 η u' (apply r η) hηu' hηu]
    have hCofγ : HasSmallCofinalityIn M κ γ := by
      refine ⟨ξ, hδSub hξ, fCof,
        (TransitiveModel.mem_funsIn hξM hγM).mpr ⟨hfCofM, hfCofFunc⟩, fun ζ hζ => ?_⟩
      obtain ⟨η, hηξ, hζd, _⟩ := hUnion.2.2 ζ hζ
      have hηu : ZFSet.pair η (apply r η) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hηξ)
      have hηd : ZFSet.pair η (dom (apply r η)) ∈ fCof :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hηξ, hStrict η hηξ⟩,
          η, hηξ, dom (apply r η), hStrict η hηξ, rfl,
          apply r η, apply_mem_codomain hrFunc hηξ, hηu, rfl⟩
      exact ⟨η, hηξ, by rwa [apply_eq_of_mem (isFunction_of_isFunc hfCofFunc) hηd]⟩
    have hwBin : w ∈ binSeqsLtIn M κp :=
      (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨hwM, γ, hγκp, hUnion.1⟩
    refine hCξ.2.2.2.2.2.2.2.2.2 γ hγκp hγSub hγLim hCofγ w hwBin
      (dom_eq_of_isFunc hUnion.1) fun ζ hζ => ?_
    obtain ⟨η, hηξ, hζd, hResEq⟩ := hUnion.2.2 ζ hζ
    obtain ⟨αη, tη, hEqη, hrtη, _⟩ := hPrevIn η hηξ
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hηξ) ξ hξ hηξ
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    rw [hResEq]
    exact hLe.2.2.2.1 (hLe.2.1.2.2.2.2.2.2.1 (apply r η) hrtη ζ hζd)

/-- One step of the recursion for `exists_cofinal_branch_extending`: above the nodes chosen before
`ξ` there is a node on the top level of the tree `c(ξ)` which is comparable with `u₀`. -/
private lemma cofinal_branch_step_exists {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c u₀ ξ r : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c) (hu₀ : u₀ ∈ chainTree M κ c)
    (hξ : ξ ∈ δ) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc ξ (chainTree M κ c) r)
    (hrPrev : ∀ η ∈ ξ,
      (∃ p ∈ ran c, ZFSet.pair η p ∈ c ∧ ∃ αη ∈ cardSuccIn M κ,
        ∃ tη ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
          p = ZFSet.pair αη tη ∧ apply r η ∈ tη ∧ dom (apply r η) = αη) ∧
      (u₀ ⊆ apply r η ∨ apply r η ⊆ u₀) ∧
      ∀ ζ ∈ η, ∀ w ∈ chainTree M κ c, ZFSet.pair ζ w ∈ restrict r η → w ⊆ apply r η) :
    ∃ v ∈ chainTree M κ c,
      (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ cardSuccIn M κ,
        ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
          p = ZFSet.pair αξ tξ ∧ v ∈ tξ ∧ dom v = αξ) ∧
      (u₀ ⊆ v ∨ v ⊆ u₀) ∧
      ∀ η ∈ ξ, ∀ w ∈ chainTree M κ c, ZFSet.pair η w ∈ r → w ⊆ v := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  let T := chainTree M κ c
  have ⟨_, _, hBasic⟩ := chain_basic_props hκM hκCard hWκ hδM hδLim.1 hδSub hc
  have hAppCond : ∀ ζ ∈ δ, ∃ αζ tζ, apply c ζ = ZFSet.pair αζ tζ ∧
      IsHigherSouslinCond M κ αζ tζ := fun ζ hζ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hc.2.1 hζ)
  obtain ⟨αξ, tξ, hEqξ, hCξ⟩ := hAppCond ξ hξ
  have hpξMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
    pair_apply_mem (isFunction_of_isFunc hc.2.1) ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ)
  have htξIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
    (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
  have hP1Of : ∀ v ∈ tξ, dom v = αξ →
      ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ α' ∈ κp,
        ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          p = ZFSet.pair α' t' ∧ v ∈ t' ∧ dom v = α' := fun v hv hdv =>
    ⟨apply c ξ, mem_ran.mpr ⟨ξ, hpξMem⟩, hpξMem, αξ, hCξ.1, tξ, htξIn, hEqξ, hv, hdv⟩
  obtain ⟨_, β₀, hβ₀κp, hu₀Func⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hu₀)
  have hdu₀ : dom u₀ = β₀ := dom_eq_of_isFunc hu₀Func
  have hαξOrd : ZFSet.IsOrdinal αξ := hκpCard.1.mem hCξ.1
  have hβ₀Ord : ZFSet.IsOrdinal β₀ := hκpCard.1.mem hβ₀κp
  have hPrevMono : ∀ η₁ ∈ ξ, ∀ η₂ ∈ ξ, η₁ ∈ η₂ → apply r η₁ ⊆ apply r η₂ := by
    intro η₁ hη₁ η₂ hη₂ hlt
    have hSt := (hrPrev η₂ hη₂).2.2 η₁ hlt (apply r η₁) (apply_mem_codomain hrFunc hη₁)
    have hPair : ZFSet.pair η₁ (apply r η₁) ∈ restrict r η₂ :=
      pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hrFunc)
        ((dom_eq_of_isFunc hrFunc).symm ▸ hη₁), hlt⟩
    exact hSt hPair
  have hPrevIn : ∀ η ∈ ξ, ∃ αη tη, apply c η = ZFSet.pair αη tη ∧
      apply r η ∈ tη ∧ dom (apply r η) = αη := by
    intro η hη
    obtain ⟨p', _, hηp', α', _, t', _, hp'Eq, hv', hdv'⟩ := (hrPrev η hη).1
    have hp'App : apply c η = p' := apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hηp'
    exact ⟨α', t', hp'App.trans hp'Eq, hv', hdv'⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous hαξOrd hβ₀Ord with hlt | heq | hgt
  · let v := restrict u₀ αξ
    have hvFunc : ZFSet.IsFunc αξ (zfNat.{u} 2) v :=
      isFunc_restrict_of_subset hu₀Func (hβ₀Ord.isTransitive _ hlt)
    have hdv : dom v = αξ := dom_eq_of_isFunc hvFunc
    have hvT : v ∈ T := by
      obtain ⟨_, p0, hp0Ran, α0, _, t0, _, hp0Eq, hu0t0⟩ := ZFSet.mem_sep.mp hu₀
      obtain ⟨η0, hη0p0⟩ := mem_ran.mp hp0Ran
      have hη0δ : η0 ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hη0p0)).1
      obtain ⟨α0', t0', hEq0, hC0⟩ := hAppCond η0 hη0δ
      have hp0App : apply c η0 = ZFSet.pair α0 t0 :=
        (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hη0p0).trans hp0Eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp0App.symm.trans hEq0)
      exact (hBasic η0 hη0δ α0 t0 hp0App).2.1
        (hC0.2.2.2.2.2.2.1 u₀ hu0t0 αξ (hdu₀.symm ▸ hlt))
    have hvtξ : v ∈ tξ := ((hBasic ξ hξ αξ tξ hEqξ).2.2 v hvT).mpr (by rw [hdv])
    refine ⟨v, hvT, hP1Of v hvtξ hdv, Or.inr restrict_subset_self, fun η hη w _ hηw => ?_⟩
    have hwEq : w = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw).symm
    rw [hwEq]
    obtain ⟨αη, tη, hEqη, _, hdw⟩ := hPrevIn η hη
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hη) ξ hξ hη
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    obtain ⟨_, dη, _, hwFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
      (ZFSet.sep_subset (apply_mem_codomain hrFunc hη))
    rw [(dom_eq_of_isFunc hwFunc).symm.trans hdw] at hwFunc
    rcases (hrPrev η hη).2.1 with huw | hwu
    · have hβSub : β₀ ⊆ αη := fun z hz => by
        have hzdom : z ∈ dom u₀ := hdu₀ ▸ hz
        obtain ⟨b, hzb⟩ := mem_dom.mp hzdom
        exact hdw ▸ mem_dom.mpr ⟨b, huw hzb⟩
      exact (ZFSet.mem_irrefl αξ (hLe.2.2.1 (hβSub hlt))).elim
    · intro z hz
      obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (hwFunc.1 hz)
      exact pair_mem_restrict.mpr ⟨hwu hz, hLe.2.2.1 hx⟩
  · have hu₀tξ : u₀ ∈ tξ := ((hBasic ξ hξ αξ tξ hEqξ).2.2 u₀ hu₀).mpr (by rw [hdu₀, heq])
    refine ⟨u₀, hu₀, hP1Of u₀ hu₀tξ (hdu₀.trans heq.symm), Or.inl fun _ h => h,
      fun η hη w _ hηw => ?_⟩
    have hwEq : w = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw).symm
    rw [hwEq]
    obtain ⟨αη, tη, hEqη, _, hdw⟩ := hPrevIn η hη
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hη) ξ hξ hη
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    rcases (hrPrev η hη).2.1 with huw | hwu
    · obtain ⟨_, dη, _, hwFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
        (ZFSet.sep_subset (apply_mem_codomain hrFunc hη))
      rw [(dom_eq_of_isFunc hwFunc).symm.trans hdw] at hwFunc
      have hEqSub : αη = β₀ := by
        ext z; constructor
        · intro hz; exact heq ▸ hLe.2.2.1 hz
        · intro hz
          obtain ⟨b, hzb⟩ := mem_dom.mp (hdu₀.symm ▸ hz)
          exact hdw ▸ mem_dom.mpr ⟨b, huw hzb⟩
      have hwEqU : apply r η = u₀ := by
        rw [← restrict_eq_of_subset_isFunc hu₀Func (hEqSub ▸ hwFunc) huw,
          restrict_eq_self_of_isFunc (hEqSub ▸ hwFunc)]
      rw [hwEqU]
    · exact hwu
  · have hu₀tξ : u₀ ∈ tξ :=
      ((hBasic ξ hξ αξ tξ hEqξ).2.2 u₀ hu₀).mpr (by rw [hdu₀]; exact hαξOrd.isTransitive _ hgt)
    by_cases hξ0 : ξ = ∅
    · obtain ⟨v, hvtξ, hdv, huv⟩ := hCξ.2.2.2.2.2.2.2.2.1 u₀ hu₀tξ
      exact ⟨v, (hBasic ξ hξ αξ tξ hEqξ).2.1 hvtξ, hP1Of v hvtξ hdv, Or.inl huv,
        fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim⟩
    · by_cases hSucc : ∃ η₀ ∈ ξ, ξ = zfSucc η₀
      · obtain ⟨η₀, hη₀ξ, hξEq⟩ := hSucc
        obtain ⟨αη₀, tη₀, hEqη₀, hw₀t, _⟩ := hPrevIn η₀ hη₀ξ
        have hLe0 := hc.2.2 η₀ (hδLim.1.isTransitive _ hξ hη₀ξ) ξ hξ hη₀ξ
        rw [hEqξ, hEqη₀, le_higherSouslinPoset_iff] at hLe0
        have hw₀tξ : apply r η₀ ∈ tξ := hLe0.2.2.2.1 hw₀t
        have hBase : ∃ u1 ∈ tξ, u₀ ⊆ u1 ∧ apply r η₀ ⊆ u1 := by
          rcases (hrPrev η₀ hη₀ξ).2.1 with h1 | h2
          · exact ⟨apply r η₀, hw₀tξ, h1, fun _ h => h⟩
          · exact ⟨u₀, hu₀tξ, fun _ h => h, h2⟩
        obtain ⟨u1, hu1tξ, hu₀u1, hw₀u1⟩ := hBase
        obtain ⟨v, hvtξ, hdv, hu1v⟩ := hCξ.2.2.2.2.2.2.2.2.1 u1 hu1tξ
        refine ⟨v, (hBasic ξ hξ αξ tξ hEqξ).2.1 hvtξ, hP1Of v hvtξ hdv,
          Or.inl (fun z hz => hu1v (hu₀u1 hz)), fun η hη w _ hηw => ?_⟩
        have hwEq : w = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw).symm
        rw [hwEq]
        rw [hξEq] at hη
        rcases mem_zfSucc.mp hη with rfl | hlt
        · exact fun z hz => hu1v (hw₀u1 hz)
        · exact fun z hz => hu1v (hw₀u1 (hPrevMono η (hξEq ▸ mem_zfSucc.mpr (Or.inr hlt))
            η₀ hη₀ξ hlt hz))
      · let w := ZFSet.sUnion (ran r)
        have hUnion := isFunc_sUnion_bin_chain hκpM hκpCard.1 (hδLim.1.mem hξ)
          (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc)
          (fun η hη => ZFSet.sep_subset (apply_mem_codomain hrFunc hη)) hPrevMono
        have hwtξ : w ∈ tξ :=
          sUnion_branch_mem_tree_at_limit hκM hκCard hWκ hδM hδLim hδSub hc hξ hξ0 hrM hrFunc
            hEqξ hCξ hPrevMono hPrevIn
        have hBase : ∃ u1 ∈ tξ, u₀ ⊆ u1 ∧ w ⊆ u1 := by
          by_cases hex : ∃ η ∈ ξ, u₀ ⊆ apply r η
          · obtain ⟨η, hη, hsub⟩ := hex
            exact ⟨w, hwtξ, fun z hz => hUnion.2.1 η hη (hsub hz), fun _ h => h⟩
          · refine ⟨u₀, hu₀tξ, fun _ h => h, fun z hz => ?_⟩
            obtain ⟨u, huRan, hzu⟩ := ZFSet.mem_sUnion.mp hz
            obtain ⟨η, hηu⟩ := mem_ran.mp huRan
            have hηξ : η ∈ ξ := (dom_eq_of_isFunc hrFunc) ▸ mem_dom.mpr ⟨u, hηu⟩
            rw [(apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηu).symm] at hzu
            rcases (hrPrev η hηξ).2.1 with h1 | h2
            · exact (hex ⟨η, hηξ, h1⟩).elim
            · exact h2 hzu
        obtain ⟨u1, hu1tξ, hu₀u1, hwu1⟩ := hBase
        obtain ⟨v, hvtξ, hdv, hu1v⟩ := hCξ.2.2.2.2.2.2.2.2.1 u1 hu1tξ
        refine ⟨v, (hBasic ξ hξ αξ tξ hEqξ).2.1 hvtξ, hP1Of v hvtξ hdv,
          Or.inl (fun z hz => hu1v (hu₀u1 hz)), fun η hη w' _ hηw' => ?_⟩
        have hw'Eq : w' = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw').symm
        exact hw'Eq ▸ fun z hz => hu1v (hwu1 (hUnion.2.1 η hη hz))

/-- Let `c : δ → P` be a decreasing chain of limit length `δ ⊆ κ` whose heights all lie below
`chainHeight M κ c`. Then every node `u₀ ∈ chainTree M κ c` extends to a cofinal branch
`b ∈ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)`. -/
lemma exists_cofinal_branch_extending {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c u₀ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c)
    (hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c)
    (hu₀ : u₀ ∈ chainTree M κ c) :
    ∃ b ∈ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c), u₀ ⊆ b := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have ⟨hακp, _, hBasic⟩ := chain_basic_props hκM hκCard hWκ hδM hδLim.1 hδSub hc
  have hu₀M : u₀ ∈ M := hT hTM hu₀
  have hAppCond : ∀ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hc.2.1 hξ)
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ r v =>
    (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
      ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        p = ZFSet.pair αξ tξ ∧ v ∈ tξ ∧ dom v = αξ) ∧
    (u₀ ⊆ v ∨ v ⊆ u₀) ∧
    ∀ η ∈ ξ, ∀ w ∈ T, ZFSet.pair η w ∈ r → w ⊆ v
  have hStepDef : Definable3 M Step := by
    have hP1 : Delta0Pred M (fun ρ =>
        ∃ p ∈ ran c, ZFSet.pair (ρ 0) p ∈ c ∧ ∃ αξ ∈ κp,
          ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αξ tξ ∧ ρ 2 ∈ tξ ∧ dom (ρ 2) = αξ) :=
      (Delta0Pred.bex_const hT (ran_mem hc.1)
        ((Delta0Pred.pair_mem_const hT hNe hc.1 1 0).and
          (Delta0Pred.bex_const hT hκpM
            (Delta0Pred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 2).and
                ((Delta0Pred.mem hNe 5 0).and
                  (Delta0Pred.isDom hT hNe 5 1))))))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, eq_comm]
    have hP2 : Delta0Pred M (fun ρ => u₀ ⊆ ρ 2 ∨ ρ 2 ⊆ u₀) :=
      ((Delta0Pred.ball_const hT hu₀M (Delta0Pred.mem hNe 0 3)).or
        (Delta0Pred.ball hT 2 (Delta0Pred.mem_const hu₀M 0))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    have hP3 : Delta0Pred M (fun ρ => ∀ η ∈ ρ 0, ∀ w ∈ T, ZFSet.pair η w ∈ ρ 1 → w ⊆ ρ 2) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT hTM
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 5))))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    exact (hP1.and (hP2.and hP3)).toDefinable
  have hStepEx : ∀ ξ ∈ δ, ∀ r ∈ M, ZFSet.IsFunc ξ T r →
      (∀ η ∈ ξ, Step η (restrict r η) (apply r η)) → ∃ v ∈ T, Step ξ r v :=
    fun _ hξ _ hrM hrFunc hrPrev =>
      cofinal_branch_step_exists hκM hκCard hWκ hδM hδLim hδSub hc hu₀ hξ hrM hrFunc hrPrev
  -- Run `exists_ord_seq_of_step` along `δ`!
  obtain ⟨f, hfIn, hfStep⟩ := exists_ord_seq_of_step hδM hδLim.1 hTM hu₀ hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hfIn
  have hfMono : ∀ η₁ ∈ δ, ∀ η₂ ∈ δ, η₁ ∈ η₂ → apply f η₁ ⊆ apply f η₂ := by
    intro η₁ hη₁ η₂ hη₂ hlt
    have hSt := (hfStep η₂ hη₂).2.2 η₁ hlt (apply f η₁) (apply_mem_codomain hfFunc hη₁)
    exact hSt (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ hη₁), hlt⟩)
  let b := ZFSet.sUnion (ran f)
  have hUnion := isFunc_sUnion_bin_chain hκpM hκpCard.1 hδLim.1
    (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc)
    (fun η hη => ZFSet.sep_subset (apply_mem_codomain hfFunc hη)) hfMono
  have hDomEqα : ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ δ, d = dom (apply f η)) κp) = α := by
    ext ζ; constructor
    · intro hζ
      obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
      obtain ⟨_, η, hηδ, rfl⟩ := ZFSet.mem_sep.mp hdS
      obtain ⟨p', _, hηp', α', _, t', _, hp'Eq, _, hdv'⟩ := (hfStep η hηδ).1
      have hAppEq : apply c η = ZFSet.pair α' t' :=
        (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hηp').trans hp'Eq
      exact (hBasic η hηδ α' t' hAppEq).1 (hdv' ▸ hζd)
    · intro hζ
      obtain ⟨α', hα'S, hζα'⟩ := ZFSet.mem_sUnion.mp hζ
      obtain ⟨hα'κp, p', hp'Ran, t', _, rfl⟩ := ZFSet.mem_sep.mp hα'S
      obtain ⟨η, hηp'⟩ := mem_ran.mp hp'Ran
      have hηδ : η ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hηp')).1
      obtain ⟨p'', _, hηp'', α'', _, t'', _, hp''Eq, _, hdv''⟩ := (hfStep η hηδ).1
      have hEq : ZFSet.pair α' t' = ZFSet.pair α'' t'' :=
        ((isFunction_of_isFunc hc.2.1).2 η (ZFSet.pair α' t') p'' hηp' hηp'').trans hp''Eq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.mem_sUnion.mpr ⟨dom (apply f η),
        ZFSet.mem_sep.mpr ⟨hdv''.symm ▸ hα'κp, η, hηδ, rfl⟩, hdv''.symm ▸ hζα'⟩
  have hbFunc : ZFSet.IsFunc α (zfNat.{u} 2) b := hDomEqα ▸ hUnion.1
  have hbBin : b ∈ binSeqsLtIn M κp :=
    (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨TransitiveModel.sUnion_mem (ran_mem hfM), α, hακp, hbFunc⟩
  have hbRes : ∀ ζ ∈ α, restrict b ζ ∈ T := by
    intro ζ hζ
    obtain ⟨η, hηδ, hζd, hResEq⟩ := hUnion.2.2 ζ (hDomEqα.symm ▸ hζ)
    obtain ⟨p', _, hηp', α', _, t', _, hp'Eq, hvt', _⟩ := (hfStep η hηδ).1
    have hAppEq : apply c η = ZFSet.pair α' t' :=
      (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hηp').trans hp'Eq
    obtain ⟨α'', t'', hAppEq2, hCη⟩ := hAppCond η hηδ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAppEq.symm.trans hAppEq2)
    rw [hResEq]
    exact (hBasic η hηδ α' t' hAppEq).2.1 (hCη.2.2.2.2.2.2.1 (apply f η) hvt' ζ hζd)
  have hu₀b : u₀ ⊆ b := by
    -- Pick `η ∈ δ` with `dom u₀ ∈ α_η` (possible since `dom u₀ ⊆ α_ξ₀ ∈ α = ⋃ α_η`!).
    obtain ⟨_, p0, hp0Ran, α0, _, t0, _, hp0Eq, hu0t0⟩ := ZFSet.mem_sep.mp hu₀
    obtain ⟨ξ0, hξ0p0⟩ := mem_ran.mp hp0Ran
    have hξ0δ : ξ0 ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξ0p0)).1
    have hApp0 : apply c ξ0 = ZFSet.pair α0 t0 :=
      (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξ0p0).trans hp0Eq
    have hα0Inα : α0 ∈ α := hCof ξ0 hξ0δ α0 t0 hApp0
    obtain ⟨α1, hα1S, hα0α1⟩ := ZFSet.mem_sUnion.mp hα0Inα
    obtain ⟨_, p1, hp1Ran, t1, _, rfl⟩ := ZFSet.mem_sep.mp hα1S
    obtain ⟨η, hηp1⟩ := mem_ran.mp hp1Ran
    have hηδ : η ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hηp1)).1
    obtain ⟨p'', _, hηp'', α'', _, t'', _, hp''Eq, _, hdv''⟩ := (hfStep η hηδ).1
    have hEq1 : ZFSet.pair α1 t1 = ZFSet.pair α'' t'' :=
      ((isFunction_of_isFunc hc.2.1).2 η (ZFSet.pair α1 t1) p'' hηp1 hηp'').trans hp''Eq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq1
    rcases (hfStep η hηδ).2.1 with h1 | h2
    · exact fun z hz => hUnion.2.1 η hηδ (h1 hz)
    · exfalso
      obtain ⟨_, _, hApp0', hC0⟩ := hAppCond ξ0 hξ0δ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp0.symm.trans hApp0')
      have hdu₀Sub : dom u₀ ⊆ α0 := hC0.2.2.2.1 u₀ hu0t0
      have hα1Sub : α1 ⊆ dom u₀ := fun z hz => by
        obtain ⟨c0, hzc⟩ := mem_dom.mp (hdv''.symm ▸ hz)
        exact mem_dom.mpr ⟨c0, h2 hzc⟩
      exact ZFSet.mem_irrefl α0 (hdu₀Sub (hα1Sub hα0α1))
  exact ⟨b, ZFSet.mem_sep.mpr ⟨hbBin, dom_eq_of_isFunc hbFunc, hbRes⟩, hu₀b⟩

end HigherSouslinPoset

end TopologyByExample.Forcing

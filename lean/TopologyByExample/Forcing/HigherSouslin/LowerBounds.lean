/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Lower bounds of chains of trees

Let `κ` be regular and uncountable. Under GCH every decreasing chain of length less than `κ` has a
lower bound; if the heights have no maximum, its top level consists of all cofinal branches. A
decreasing chain of length `κ` with strictly increasing heights also has a lower bound. Here any
family of at most `κ` cofinal branches which covers all nodes can be the top level.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-- Let `c : δ → P` be a decreasing chain of limit length `δ ⊆ κ` with cofinal heights, and `B` a
set of at most `κ` cofinal branches such that every node lies on one of them. If the height has
cofinality `< κ`, let `B` be the set of all cofinal branches. Then the union of the chain with top
level `B` is a condition and a lower bound of `c`. -/
lemma isHigherSouslinCond_of_chain_top {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c B : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c)
    (hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c)
    (hBM : B ∈ M) (hBSub : B ⊆ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c))
    (hBInj : HasInjectionIn M B κ)
    (hBNorm : ∀ u ∈ chainTree M κ c, ∃ b ∈ B, u ⊆ b)
    (hTopClosed : HasSmallCofinalityIn M κ (chainHeight M κ c) →
      B = cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)) :
    let α := chainHeight M κ c
    let T := chainTree M κ c
    IsHigherSouslinCond M κ α (T ∪ B) ∧
    ∀ ξ ∈ δ, (higherSouslinPoset M hκM hκCard hWκ).Le (ZFSet.pair α (T ∪ B)) (apply c ξ) := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have ⟨hακp, hTInj, hBasic⟩ := chain_basic_props hκM hκCard hWκ hδM hδLim.1 hδSub hc
  have hαOrd : ZFSet.IsOrdinal α := hκpCard.1.mem hακp
  have hAppCond : ∀ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hc.2.1 hξ)
  have h0δ : (∅ : ZFSet.{u}) ∈ δ := by
    by_contra h0
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hδLim.1 with hlt | heq | hgt
    · exact h0 hlt
    · exact hδLim.2.1 heq.symm
    · exact ZFSet.notMem_empty _ hgt
  have hDomOfMemB : ∀ b ∈ B, dom b = α ∧ ∀ β ∈ α, restrict b β ∈ T := fun b hb =>
    (ZFSet.mem_sep.mp (hBSub hb)).2
  have hFindAbove : ∀ β ∈ α, ∃ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ ∧ β ∈ αξ := by
    intro β hβ
    obtain ⟨α', hα'S, hβα'⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨_, p', hp'Ran, t', _, rfl⟩ := ZFSet.mem_sep.mp hα'S
    obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
    have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
    have hApp : apply c ξ = ZFSet.pair α' t' := apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp'
    obtain ⟨α'', t'', hApp2, hCξ⟩ := hAppCond ξ hξδ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hApp2)
    exact ⟨ξ, hξδ, α', t', hApp, hCξ, hβα'⟩
  have hCond : IsHigherSouslinCond M κ α (T ∪ B) := by
    refine ⟨hακp, TransitiveModel.union_mem hTM hBM,
      fun u hu => (ZFSet.mem_union.mp hu).elim (fun h => ZFSet.sep_subset h)
        (fun h => ZFSet.sep_subset (hBSub h)),
      fun u hu => ?_,
      hasInjectionIn_union_of_card hκM hκCard hWκ hTM hBM hTInj hBInj, ?_,
      fun u hu β hβ => ?_, fun u hu hdom => ?_, fun u hu => ?_,
      fun γ hγ hγα hlim hcof b hb hdom hres => ?_⟩
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hut'⟩ := ZFSet.mem_sep.mp huT
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
        have hApp : apply c ξ = ZFSet.pair α' t' :=
          apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp'
        obtain ⟨α'', t'', hApp2, hCξ⟩ := hAppCond ξ hξδ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hApp2)
        exact fun z hz => (hBasic ξ hξδ α' t' hApp).1 (hCξ.2.2.2.1 u hut' hz)
      · rw [(hDomOfMemB u huB).1]
    · obtain ⟨α0, t0, hEq0, hC0⟩ := hAppCond ∅ h0δ
      exact ZFSet.mem_union.mpr (Or.inl ((hBasic ∅ h0δ α0 t0 hEq0).2.1 hC0.2.2.2.2.2.1))
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hut'⟩ := ZFSet.mem_sep.mp huT
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
        have hApp : apply c ξ = ZFSet.pair α' t' :=
          apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp'
        obtain ⟨α'', t'', hApp2, hCξ⟩ := hAppCond ξ hξδ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hApp2)
        exact ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ α' t' hApp).2.1
          (hCξ.2.2.2.2.2.2.1 u hut' β hβ)))
      · rw [(hDomOfMemB u huB).1] at hβ
        exact ZFSet.mem_union.mpr (Or.inl ((hDomOfMemB u huB).2 β hβ))
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨ξ, hξδ, αξ, tξ, hEqξ, hCξ, hdu⟩ := hFindAbove (dom u) hdom
        have hutξ : u ∈ tξ :=
          ((hBasic ξ hξδ αξ tξ hEqξ).2.2 u huT).mpr ((hκpCard.1.mem hCξ.1).isTransitive _ hdu)
        obtain ⟨h0, h1⟩ := hCξ.2.2.2.2.2.2.2.1 u hutξ hdu
        exact ⟨ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ αξ tξ hEqξ).2.1 h0)),
          ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ αξ tξ hEqξ).2.1 h1))⟩
      · exact (ZFSet.mem_irrefl α ((hDomOfMemB u huB).1 ▸ hdom)).elim
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨b, hbB, hub⟩ := hBNorm u huT
        exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB), (hDomOfMemB b hbB).1, hub⟩
      · exact ⟨u, hu, (hDomOfMemB u huB).1, fun _ h => h⟩
    · have hResT : ∀ β ∈ γ, restrict b β ∈ T := by
        intro β hβγ
        rcases ZFSet.mem_union.mp (hres β hβγ) with hInT | hInB
        · exact hInT
        · obtain ⟨_, γ', _, hbFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb
          rw [(dom_eq_of_isFunc hbFunc).symm.trans hdom] at hbFunc
          have hDomRes : dom (restrict b β) = β :=
            dom_eq_of_isFunc (isFunc_restrict_of_subset hbFunc (hlim.1.isTransitive _ hβγ))
          have hEq : β = α := hDomRes.symm.trans (hDomOfMemB _ hInB).1
          exact (ZFSet.mem_irrefl α (hEq ▸ hγα hβγ)).elim
      rcases ZFSet.IsOrdinal.mem_trichotomous hlim.1 hαOrd with hlt | rfl | hgt
      · obtain ⟨ξ, hξδ, αξ, tξ, hEqξ, hCξ, hγαξ⟩ := hFindAbove γ hlt
        have hγSubξ : γ ⊆ αξ := (hκpCard.1.mem hCξ.1).isTransitive _ hγαξ
        have hResξ : ∀ β ∈ γ, restrict b β ∈ tξ := by
          intro β hβγ
          obtain ⟨_, γ', _, hbFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb
          rw [(dom_eq_of_isFunc hbFunc).symm.trans hdom] at hbFunc
          have hDomRes : dom (restrict b β) = β :=
            dom_eq_of_isFunc (isFunc_restrict_of_subset hbFunc (hlim.1.isTransitive _ hβγ))
          exact ((hBasic ξ hξδ αξ tξ hEqξ).2.2 _ (hResT β hβγ)).mpr
            (by rw [hDomRes]; exact (hκpCard.1.mem hCξ.1).isTransitive _ (hγSubξ hβγ))
        exact ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ αξ tξ hEqξ).2.1
          (hCξ.2.2.2.2.2.2.2.2.2 γ hγ hγSubξ hlim hcof b hb hdom hResξ)))
      · have hbCof : b ∈ cofinalBranchesIn M κ α T := ZFSet.mem_sep.mpr ⟨hb, hdom, hResT⟩
        exact ZFSet.mem_union.mpr (Or.inr (hTopClosed hcof ▸ hbCof))
      · exact (ZFSet.mem_irrefl α (hγα hgt)).elim
  refine ⟨hCond, fun ξ hξ => ?_⟩
  obtain ⟨αξ, tξ, hEqξ, hCξ⟩ := hAppCond ξ hξ
  rw [hEqξ, le_higherSouslinPoset_iff]
  refine ⟨hCond, hCξ, (hBasic ξ hξ αξ tξ hEqξ).1,
    fun u hu => ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξ αξ tξ hEqξ).2.1 hu)), fun u hu => ?_⟩
  constructor
  · intro hutξ; exact hCξ.2.2.2.1 u hutξ
  · intro hdom
    rcases ZFSet.mem_union.mp hu with huT | huB
    · exact ((hBasic ξ hξ αξ tξ hEqξ).2.2 u huT).mpr hdom
    · exact (ZFSet.mem_irrefl αξ (hdom ((hDomOfMemB u huB).1.symm ▸ hCof ξ hξ αξ tξ hEqξ))).elim

/-- Under `GCHIn M`, for a regular uncountable `κ` and a cofinal decreasing chain `c : δ → P` of
length `δ ∈ κ`, `cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)` injects into `κ`. -/
private lemma hasInjectionIn_cofinalBranchesIn_lt {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ δ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) (hδ : δ ∈ κ)
    (hc : IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) δ c)
    (hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c) :
    HasInjectionIn M (cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)) κ := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hδM : δ ∈ M := hT hκM hδ
  have hδOrd : ZFSet.IsOrdinal δ := hκReg.1.1.mem hδ
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have ⟨hακp, hTInj, _⟩ :=
    chain_basic_props hκM hκReg.1 hWκ hδM hδOrd (hκReg.1.1.isTransitive _ hδ) hc
  have hαM : α ∈ M := hT hκpM hακp
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  let B := cofinalBranchesIn M κ α T
  have hBM : B ∈ M := cofinalBranchesIn_mem hκM hαM hTM
  let FδT := TransitiveModel.funsIn M δ T
  have hFδTM : FδT ∈ M := TransitiveModel.funsIn_mem hδM hTM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  let g := ZFSet.sep (fun z =>
      ∃ b ∈ B, ∃ f ∈ FδT, z = ZFSet.pair b f ∧
        ∀ ξ ∈ δ, ∀ p ∈ ran c, ZFSet.pair ξ p ∈ c →
          ∀ αξ ∈ κp, ∀ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αξ tξ → ZFSet.pair ξ (restrict b αξ) ∈ f)
    (ZFSet.prod B FδT)
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ b ∈ B, ∃ f ∈ FδT, z = ZFSet.pair b f ∧
          ∀ ξ ∈ δ, ∀ p ∈ ran c, ZFSet.pair ξ p ∈ c →
            ∀ αξ ∈ κp, ∀ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
              p = ZFSet.pair αξ tξ → ∃ u ∈ T, u = restrict b αξ ∧ ZFSet.pair ξ u ∈ f) :=
      (Delta0Pred.bex_const hT hBM (Delta0Pred.bex_const hT hFδTM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.ball_const hT hδM (Delta0Pred.ball_const hT (ran_mem hc.1)
            ((Delta0Pred.pair_mem_const hT hNe hc.1 1 0).imp
              (Delta0Pred.ball_const hT hκpM (Delta0Pred.ball_const hT hPowBinM
                ((Delta0Pred.isPair hT hNe 1 0 2).imp
                  (Delta0Pred.bex_const hT hTM
                    ((Delta0Pred.isRestrict hT hNe 6 2 0).and
                      (Delta0Pred.pair_mem hT hNe 4 0 5)))))))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem hBM hFδTM)
    refine exists_congr fun b => and_congr_right fun _ =>
      exists_congr fun f => and_congr_right fun hf => and_congr_right fun _ =>
        forall_congr' fun ξ => imp_congr_right fun _ =>
          forall_congr' fun p => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun αξ => imp_congr_right fun _ =>
              forall_congr' fun tξ => imp_congr_right fun _ => imp_congr_right fun _ => ?_
    obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hf
    exact ⟨fun ⟨u, _, hu, hξu⟩ => hu ▸ hξu,
      fun h => ⟨restrict b αξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 h)).2, rfl, h⟩⟩
  have hgInj : IsInjection B FδT g := by
    refine ⟨⟨ZFSet.sep_subset, fun b hb => ?_⟩, fun b₁ hb₁ b₂ hb₂ f hf h1 h2 => ?_⟩
    · obtain ⟨_, _, hbRes⟩ := ZFSet.mem_sep.mp hb
      have hbM : b ∈ M := hT hBM hb
      let fb := ZFSet.sep (fun z =>
          ∃ ξ ∈ δ, ∃ u ∈ T, z = ZFSet.pair ξ u ∧
            ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
              ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                p = ZFSet.pair αξ tξ ∧ u = restrict b αξ) (ZFSet.prod δ T)
      have hfbM : fb ∈ M := by
        have hD : Definable1 M (fun z =>
            ∃ ξ ∈ δ, ∃ u ∈ T, z = ZFSet.pair ξ u ∧
              ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
                ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                  p = ZFSet.pair αξ tξ ∧ u = restrict b αξ) :=
          (Delta0Pred.bex_const hT hδM (Delta0Pred.bex_const hT hTM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              (Delta0Pred.bex_const hT (ran_mem hc.1)
                ((Delta0Pred.pair_mem_const hT hNe hc.1 2 0).and
                  (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
                    ((Delta0Pred.isPair hT hNe 1 0 2).and
                      (((Delta0Pred.isRestrict hT hNe 0 2 1).spec hbM).reindex
                        (fun | 0 => 3 | 1 => 1 | n => n)))))))))).toDefinable.of_iff
            fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hδM hTM)
      have hfbFunc : ZFSet.IsFunc δ T fb := by
        refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
        obtain ⟨αξ, tξ, hEq, hCξ⟩ :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
        have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
          pair_apply_mem (isFunction_of_isFunc hc.2.1) ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ)
        have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
          (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
        have hResT : restrict b αξ ∈ T := hbRes αξ (hCof ξ hξ αξ tξ hEq)
        refine ⟨restrict b αξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hResT⟩,
          ξ, hξ, restrict b αξ, hResT, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem,
          αξ, hCξ.1, tξ, htIn, hEq, rfl⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', p', _, hξp', α', _, t', _, hp'Eq, hu'Eq⟩ :=
          ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        have hpEq : ZFSet.pair α' t' = ZFSet.pair αξ tξ :=
          hp'Eq.symm.trans
            (((isFunction_of_isFunc hc.2.1).2 ξ p' (apply c ξ) hξp' hpMem).trans hEq)
        rw [hu'Eq, (ZFSet.pair_inj.mp hpEq).1]
      have hfbIn : fb ∈ FδT := (TransitiveModel.mem_funsIn hδM hTM).mpr ⟨hfbM, hfbFunc⟩
      refine ⟨fb, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hfbIn⟩,
        b, hb, fb, hfbIn, rfl, fun ξ hξ p hpRan hξp αξ hαξ tξ htξ hpEq => by
          have hEq : apply c ξ = ZFSet.pair αξ tξ :=
            (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp).trans hpEq
          have hResT : restrict b αξ ∈ T := hbRes αξ (hCof ξ hξ αξ tξ hEq)
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hResT⟩,
            ξ, hξ, restrict b αξ, hResT, rfl, p, hpRan, hξp, αξ, hαξ, tξ, htξ, hpEq, rfl⟩⟩,
        fun f' hf' => ?_⟩
      obtain ⟨_, _, _, _, hf'In, hp', hSpec'⟩ := ZFSet.mem_sep.mp hf'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨_, hf'Func⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hf'In
      ext z; constructor
      · intro hz
        obtain ⟨ξ, hξ, u, _, rfl⟩ := ZFSet.mem_prod.mp (hf'Func.1 hz)
        obtain ⟨αξ, tξ, hEq, hCξ⟩ :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
        have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
          pair_apply_mem (isFunction_of_isFunc hc.2.1) ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ)
        have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
          (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
        have hInF' := hSpec' ξ hξ (apply c ξ) (mem_ran.mpr ⟨ξ, hpMem⟩) hpMem αξ hCξ.1 tξ htIn hEq
        have huEq : u = restrict b αξ := (isFunction_of_isFunc hf'Func).2 ξ u _ hz hInF'
        rw [huEq]
        have hResT : restrict b αξ ∈ T := hbRes αξ (hCof ξ hξ αξ tξ hEq)
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hResT⟩,
          ξ, hξ, restrict b αξ, hResT, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem,
          αξ, hCξ.1, tξ, htIn, hEq, rfl⟩
      · intro hz
        obtain ⟨_, ξ, hξ, u, _, rfl, p, hpRan, hξp, αξ, hαξ, tξ, htξ, hpEq, rfl⟩ :=
          ZFSet.mem_sep.mp hz
        exact hSpec' ξ hξ p hpRan hξp αξ hαξ tξ htξ hpEq
    · obtain ⟨_, _, _, _, _, hp1, hS1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, hS2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hf
      obtain ⟨hb1Bin, hdb1, _⟩ := ZFSet.mem_sep.mp hb₁
      obtain ⟨hb2Bin, hdb2, _⟩ := ZFSet.mem_sep.mp hb₂
      obtain ⟨_, α1, _, hf1⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb1Bin
      obtain ⟨_, α2, _, hf2⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb2Bin
      rw [(dom_eq_of_isFunc hf1).symm.trans hdb1] at hf1
      rw [(dom_eq_of_isFunc hf2).symm.trans hdb2] at hf2
      ext z
      have hStepEq : ∀ x ∈ α, ∀ c0, (ZFSet.pair x c0 ∈ b₁ ↔ ZFSet.pair x c0 ∈ b₂) := by
        intro x hx c0
        obtain ⟨α', hα'S, hxα'⟩ := ZFSet.mem_sUnion.mp hx
        obtain ⟨hα'κp, p', hp'Ran, t', ht'In, rfl⟩ := ZFSet.mem_sep.mp hα'S
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
        have hResEq : restrict b₁ α' = restrict b₂ α' := (isFunction_of_isFunc hfFunc).2 ξ _ _
          (hS1 ξ hξδ _ hp'Ran hξp' α' hα'κp t' ht'In rfl)
          (hS2 ξ hξδ _ hp'Ran hξp' α' hα'κp t' ht'In rfl)
        exact ⟨fun h => (pair_mem_restrict.mp (hResEq ▸ pair_mem_restrict.mpr ⟨h, hxα'⟩)).1,
          fun h => (pair_mem_restrict.mp (hResEq.symm ▸ pair_mem_restrict.mpr ⟨h, hxα'⟩)).1⟩
      exact ⟨fun hz => let ⟨x, hx, c0, _, hp⟩ := ZFSet.mem_prod.mp (hf1.1 hz)
          hp ▸ (hStepEq x hx c0).mp (hp ▸ hz),
        fun hz => let ⟨x, hx, c0, _, hp⟩ := ZFSet.mem_prod.mp (hf2.1 hz)
          hp ▸ (hStepEq x hx c0).mpr (hp ▸ hz)⟩
  exact hasInjectionIn_trans hBM hFδTM hκM ⟨g, hgM, hgInj⟩
    (hasInjectionIn_funsIn_of_gch_regular hGCH hκM hκReg hWκLt hδ hTM hTInj)

/-- Under GCH, for regular uncountable `κ`, every decreasing chain `c : δ → P` of length `δ ∈ κ` in
`higherSouslinPoset M κ` has a lower bound in `P`. -/
lemma exists_lt_kappa_lower_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ δ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) (hδ : δ ∈ κ)
    (hc : IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) δ c) :
    ∃ q ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P,
      ∀ ξ ∈ δ,
        (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le q (apply c ξ) := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  have hT := TransitiveModel.trans (M := M)
  let poset := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hδM : δ ∈ M := hT hκM hδ
  have hδOrd : ZFSet.IsOrdinal δ := hκReg.1.1.mem hδ
  have hδSub : δ ⊆ κ := hκReg.1.1.isTransitive _ hδ
  by_cases hδ0 : δ = ∅
  · exact ⟨poset.one, poset.one_mem_P, fun ξ hξ => (ZFSet.notMem_empty ξ (hδ0 ▸ hξ)).elim⟩
  by_cases hSucc : ∃ η ∈ δ, δ = zfSucc η
  · obtain ⟨η, hηδ, hδEq⟩ := hSucc
    refine ⟨apply c η, apply_mem_codomain hc.2.1 hηδ, fun ξ hξ => ?_⟩
    rw [hδEq] at hξ
    rcases mem_zfSucc.mp hξ with rfl | hlt
    · exact poset.le_refl _ (apply_mem_codomain hc.2.1 hηδ)
    · exact hc.2.2 ξ (hδEq ▸ mem_zfSucc.mpr (Or.inr hlt)) η hηδ hlt
  have hδLim : IsLimitOrd δ := by
    refine ⟨hδOrd, hδ0, fun η hη => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfSucc (hδOrd.mem hη)) hδOrd with
      hlt | heq | hgt
    · exact hlt
    · exact (hSucc ⟨η, hη, heq.symm⟩).elim
    · exact (ZFSet.mem_irrefl δ (by
        rcases mem_zfSucc.mp hgt with rfl | hIn
        · exact hη
        · exact hδOrd.isTransitive _ hη hIn)).elim
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have ⟨hακp, _, hBasic⟩ := chain_basic_props hκM hκReg.1 hWκ hδM hδOrd hδSub hc
  have hαM : α ∈ M := hT hκpM hακp
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  by_cases hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ α
  · let B := cofinalBranchesIn M κ α T
    have hBM : B ∈ M := cofinalBranchesIn_mem hκM hαM hTM
    have hBInj : HasInjectionIn M B κ :=
      hasInjectionIn_cofinalBranchesIn_lt hGCH hκM hκReg hWκLt hδ hc hCof
    have hRes := isHigherSouslinCond_of_chain_top hκM hκReg.1 hWκ hδM hδLim hδSub hc hCof
      hBM (fun _ h => h) hBInj
      (fun u hu => exists_cofinal_branch_extending hκM hκReg.1 hWκ hδM hδLim hδSub hc hCof hu)
      (fun _ => rfl)
    exact ⟨ZFSet.pair α (T ∪ B),
      (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨α, T ∪ B, rfl, hRes.1⟩, hRes.2⟩
  · push Not at hCof
    obtain ⟨ξ₀, hξ₀δ, αξ₀, tξ₀, hEq₀, hNotIn⟩ := hCof
    have hC₀ : IsHigherSouslinCond M κ αξ₀ tξ₀ := by
      obtain ⟨α', t', hEq', hC'⟩ :=
        (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ₀δ)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq₀.symm.trans hEq')
      exact hC'
    have hαEq : αξ₀ = α := by
      have hSub := (hBasic ξ₀ hξ₀δ αξ₀ tξ₀ hEq₀).1
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκpCard.1.mem hC₀.1) (hκpCard.1.mem hακp) with
        hlt | heq | hgt
      · exact (hNotIn hlt).elim
      · exact heq
      · exact (ZFSet.mem_irrefl α (hSub hgt)).elim
    refine ⟨apply c ξ₀, apply_mem_codomain hc.2.1 hξ₀δ, fun ξ hξ => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hξ) (hδOrd.mem hξ₀δ) with hlt | rfl | hgt
    · exact hc.2.2 ξ hξ ξ₀ hξ₀δ hlt
    · exact poset.le_refl _ (apply_mem_codomain hc.2.1 hξ₀δ)
    · -- Since `ξ₀ < ξ` and `α_{ξ₀} = α ≥ α_ξ ≥ α_{ξ₀}`, `apply c ξ = apply c ξ₀`!
      have hLe := hc.2.2 ξ₀ hξ₀δ ξ hξ hgt
      obtain ⟨αξ, tξ, hEqξ, hCξ⟩ :=
        (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
      rw [hEqξ, hEq₀, le_higherSouslinPoset_iff] at hLe
      have hαEq' : αξ = αξ₀ := by
        have hSub1 : αξ ⊆ αξ₀ := hαEq ▸ (hBasic ξ hξ αξ tξ hEqξ).1
        ext z; exact ⟨fun hz => hSub1 hz, fun hz => hLe.2.2.1 hz⟩
      have htEq' : tξ = tξ₀ := by
        ext u; constructor
        · intro hu; exact (hLe.2.2.2.2 u hu).mpr (hαEq' ▸ hCξ.2.2.2.1 u hu)
        · intro hu; exact hLe.2.2.2.1 hu
      rw [hEq₀, hEqξ, hαEq', htEq']
      exact poset.le_refl _ (hEq₀ ▸ apply_mem_codomain hc.2.1 hξ₀δ)

/-- For regular `κ`, the heights of a decreasing chain of length `κ` with strictly increasing
heights lie below the height of its union, and the height of the union does not have cofinality
`< κ`. -/
lemma not_hasSmallCofinalityIn_of_strict_kappa_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hc : IsDecreasingChain hκM hκReg.1 hWκ κ c)
    (hStrict : ∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
      apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs) :
    (∀ ξ ∈ κ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c) ∧
    ¬ HasSmallCofinalityIn M κ (chainHeight M κ c) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  let α := chainHeight M κ c
  have ⟨hακp, _, hBasic⟩ := chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hc
  have hAppCond : ∀ ξ ∈ κ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
  have hCof : ∀ ξ ∈ κ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ α := by
    intro ξ hξ αξ tξ hEq
    have hsξ : zfSucc ξ ∈ κ := zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ
    obtain ⟨αs, ts, hEqs, _⟩ := hAppCond (zfSucc ξ) hsξ
    exact (hBasic (zfSucc ξ) hsξ αs ts hEqs).1 (hStrict ξ hξ αξ tξ αs ts hEq hEqs)
  refine ⟨hCof, ?_⟩
  rintro ⟨θ, hθκ, f, hfIn, hfCof⟩
  have hθM : θ ∈ M := hT hκM hθκ
  have hαM : α ∈ M := hT hκpM hακp
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM hαM).mp hfIn
  -- Define `g : θ → κ` sending `ι` to the least `ξ ∈ κ` with `apply f ι ∈ α_ξ`.
  let g := ZFSet.sep (fun z =>
      ∃ ι ∈ θ, ∃ ξ ∈ κ, z = ZFSet.pair ι ξ ∧
        (∃ δ ∈ α, ZFSet.pair ι δ ∈ f ∧
          (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
            ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
              p = ZFSet.pair αξ tξ ∧ δ ∈ αξ) ∧
          ∀ ξ' ∈ ξ, ¬ ∃ p ∈ ran c, ZFSet.pair ξ' p ∈ c ∧ ∃ α' ∈ κp,
            ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
              p = ZFSet.pair α' t' ∧ δ ∈ α'))
    (ZFSet.prod θ κ)
  have hgM : g ∈ M := by
    have hP : Delta0Pred M (fun ρ =>
        ∃ p ∈ ran c, ZFSet.pair (ρ 0) p ∈ c ∧ ∃ αξ ∈ κp,
          ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αξ tξ ∧ ρ 1 ∈ αξ) :=
      Delta0Pred.bex_const hT (ran_mem hc.1)
        ((Delta0Pred.pair_mem_const hT hNe hc.1 1 0).and
          (Delta0Pred.bex_const hT hκpM
            (Delta0Pred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 2).and (Delta0Pred.mem hNe 4 1)))))
    have hD : Definable1 M (fun z =>
        ∃ ι ∈ θ, ∃ ξ ∈ κ, z = ZFSet.pair ι ξ ∧
          ∃ δ ∈ α, ZFSet.pair ι δ ∈ f ∧
            (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
              ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                p = ZFSet.pair αξ tξ ∧ δ ∈ αξ) ∧
            ∀ ξ' ∈ ξ, ¬ ∃ p ∈ ran c, ZFSet.pair ξ' p ∈ c ∧ ∃ α' ∈ κp,
              ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                p = ZFSet.pair α' t' ∧ δ ∈ α') :=
      (Delta0Pred.bex_const hT hθM (Delta0Pred.bex_const hT hκM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.bex_const hT hαM
            ((Delta0Pred.pair_mem_const hT hNe hfM 2 0).and
              ((hP.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.ball hT 1
                  (hP.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not))))))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hθM hκM)
  have hgFunc : ZFSet.IsFunc θ κ g := by
    refine ⟨ZFSet.sep_subset, fun ι hι => ?_⟩
    have hδIn : apply f ι ∈ α := apply_mem_codomain hfFunc hι
    have hιδ : ZFSet.pair ι (apply f ι) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hι)
    let S : Set ZFSet.{u} := {ξ | ξ ∈ κ ∧ ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
      ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        p = ZFSet.pair αξ tξ ∧ apply f ι ∈ αξ}
    have hSne : S.Nonempty := by
      obtain ⟨α', hα'S, hδα'⟩ := ZFSet.mem_sUnion.mp hδIn
      obtain ⟨hα'κp, p', hp'Ran, t', ht'In, rfl⟩ := ZFSet.mem_sep.mp hα'S
      obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1, _, hp'Ran, hξp',
        α', hα'κp, t', ht'In, rfl, hδα'⟩
    let ξ := ZFSet.mem_wf.min S hSne
    obtain ⟨hξκ, hPξ⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ξ' ∈ ξ, ¬ ∃ p ∈ ran c, ZFSet.pair ξ' p ∈ c ∧ ∃ α' ∈ κp,
        ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          p = ZFSet.pair α' t' ∧ apply f ι ∈ α' := fun ξ' hξ' hP' =>
      ZFSet.mem_wf.not_lt_min S ⟨hκReg.1.1.isTransitive _ hξκ hξ', hP'⟩ hξ'
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hι, hξκ⟩,
      ι, hι, ξ, hξκ, rfl, apply f ι, hδIn, hιδ, hPξ, hMin⟩, fun ξ' hξ' => ?_⟩
    obtain ⟨_, _, _, _, hξ'κ, hp', δ', _, hιδ', hP', hMin'⟩ := ZFSet.mem_sep.mp hξ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hδ'Eq : δ' = apply f ι := (isFunction_of_isFunc hfFunc).2 ι δ' _ hιδ' hιδ
    rw [hδ'Eq] at hP' hMin'
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hξ'κ) (hκReg.1.1.mem hξκ) with
      hlt | heq | hgt
    · exact (hMin ξ' hlt hP').elim
    · exact heq
    · exact (hMin' ξ hgt hPξ).elim
  obtain ⟨β, hβκ, hBdd⟩ := hκReg.2.2 θ hθκ g hgM hgFunc
  obtain ⟨αβ, tβ, hEqβ, hCβ⟩ := hAppCond β hβκ
  obtain ⟨ι, hιθ, hαβf⟩ := hfCof αβ (hCof β hβκ αβ tβ hEqβ)
  have hιg : ZFSet.pair ι (apply g ι) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hιθ)
  obtain ⟨_, _, _, _, hgκ, hp', δ', _, hιδ', ⟨p', _, hgp', α', _, t', _, hp'Eq, hδ'α'⟩, _⟩ :=
    ZFSet.mem_sep.mp hιg
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
  have hδ'Eq : δ' = apply f ι :=
    (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hιδ').symm
  have hAppG : apply c (apply g ι) = ZFSet.pair α' t' :=
    (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hgp').trans hp'Eq
  have hLe := hc.2.2 (apply g ι) hgκ β hβκ (hBdd ι hιθ)
  rw [hEqβ, hAppG, le_higherSouslinPoset_iff] at hLe
  have hαβIn : αβ ∈ α' :=
    (hκpCard.1.mem hLe.2.1.1).isTransitive _ (hδ'Eq ▸ hδ'α') hαβf
  exact ZFSet.mem_irrefl αβ (hLe.2.2.1 hαβIn)

/-- Let `c : κ → P` be a decreasing chain with strictly increasing heights, `α` and `T` the height
and the tree of its union, and `B ⊆ cofinalBranchesIn M κ α T` a set of size `≤ κ` such that every
node of `T` lies on a branch in `B`. Then `(α, T ∪ B)` is a condition and a lower bound of `c`. -/
lemma isHigherSouslinCond_of_kappa_branches {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c B : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hc : IsDecreasingChain hκM hκReg.1 hWκ κ c)
    (hStrict : ∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
      apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs)
    (hBM : B ∈ M) (hBSub : B ⊆ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c))
    (hBInj : HasInjectionIn M B κ)
    (hBNorm : ∀ u ∈ chainTree M κ c, ∃ b ∈ B, u ⊆ b) :
    let α := chainHeight M κ c
    let T := chainTree M κ c
    IsHigherSouslinCond M κ α (T ∪ B) ∧
    ∀ ξ ∈ κ, (higherSouslinPoset M hκM hκReg.1 hWκ).Le (ZFSet.pair α (T ∪ B)) (apply c ξ) := by
  have hκLim : IsLimitOrd κ :=
    ⟨hκReg.1.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hWκ (zfNat_mem_omega 0)),
      fun ξ hξ => zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ⟩
  obtain ⟨hCof, hNotSmall⟩ :=
    not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hc hStrict
  exact isHigherSouslinCond_of_chain_top hκM hκReg.1 hWκ hκM hκLim (fun _ h => h) hc hCof
    hBM hBSub hBInj hBNorm (fun hcof => (hNotSmall hcof).elim)

/-- Every strictly-increasing-height decreasing `κ`-chain in `higherSouslinPoset M κ` admits a
lower bound in `P` (choosing one cofinal branch per `u ∈ chainTree M κ c`). -/
lemma exists_kappa_lower_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hc : IsDecreasingChain hκM hκReg.1 hWκ κ c)
    (hStrict : ∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
      apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs) :
    ∃ q ∈ (higherSouslinPoset M hκM hκReg.1 hWκ).P,
      ∀ ξ ∈ κ, (higherSouslinPoset M hκM hκReg.1 hWκ).Le q (apply c ξ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have ⟨hακp, hTInj, _⟩ := chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hc
  have hαM : α ∈ M := hT hκpM hακp
  have hκLim : IsLimitOrd κ :=
    ⟨hκReg.1.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hWκ (zfNat_mem_omega 0)),
      fun ξ hξ => zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ⟩
  obtain ⟨hCof, _⟩ := not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hc hStrict
  let Ball := cofinalBranchesIn M κ α T
  have hBallM : Ball ∈ M := cofinalBranchesIn_mem hκM hαM hTM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hBallM
  -- Choose the `W`-least cofinal branch `b_u ∈ Ball` extending each `u ∈ T`.
  let ch := ZFSet.sep (fun z =>
      ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
        ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ u ⊆ b ∧
          ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ u ⊆ b') (ZFSet.prod T Ball)
  have hchM : ch ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
          ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ u ⊆ b ∧
            ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ u ⊆ b') :=
      (Delta0Pred.bex_const hT hTM (Delta0Pred.bex_const hT hBallM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.bex_const hT hθM
            ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).and
              ((Delta0Pred.ball hT 2 (Delta0Pred.mem hNe 0 2)).and
                (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT hBallM
                  ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).imp
                    (Delta0Pred.ball hT 4 (Delta0Pred.mem hNe 0 1)).not))))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hTM hBallM)
  have hchFunc : ZFSet.IsFunc T Ball ch := by
    refine ⟨ZFSet.sep_subset, fun u hu => ?_⟩
    obtain ⟨b₀, hb₀Ball, hub₀⟩ :=
      exists_cofinal_branch_extending hκM hκReg.1 hWκ hκM hκLim (fun _ h => h) hc hCof hu
    obtain ⟨ι₀, hι₀θ, hι₀b₀⟩ := hWSurj b₀ hb₀Ball
    let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ b ∈ Ball, ZFSet.pair ι b ∈ W ∧ u ⊆ b}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, b₀, hb₀Ball, hι₀b₀, hub₀⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, b, hbBall, hιb, hub⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ u ⊆ b' :=
      fun ι' hι' b' hb' hW' hub' =>
        ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', b', hb', hW', hub'⟩ hι'
    refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hbBall⟩,
      u, hu, b, hbBall, rfl, ι, hιθ, hιb, hub, hMin⟩, fun b' hb' => ?_⟩
    obtain ⟨_, _, _, _, hb'Ball, hp', ι', hι'θ, hι'b', hub', hMin'⟩ := ZFSet.mem_sep.mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hιEq : ι' = ι := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
        hlt | heq | hgt
      · exact (hMin ι' hlt b' hb'Ball hι'b' hub').elim
      · exact heq
      · exact (hMin' ι hgt b hbBall hιb hub).elim
    exact (isFunction_of_isFunc hWFunc).2 ι b' b (hιEq ▸ hι'b') hιb
  let B := ran ch
  have hBM : B ∈ M := ran_mem hchM
  have hBSub : B ⊆ Ball := fun b hb => by
    obtain ⟨u, hub⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).2
  have hBInj : HasInjectionIn M B κ := by
    have hSurj : HasSurjectionIn M T B :=
      ⟨ch, hchM, ⟨fun z hz => by
        obtain ⟨u, hu, b, _, rfl⟩ := ZFSet.mem_prod.mp (hchFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hz⟩⟩, hchFunc.2⟩,
       fun b hb => by
        obtain ⟨u, hub⟩ := mem_ran.mp hb
        exact ⟨u, (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).1, hub⟩⟩
    exact hasInjectionIn_trans hBM hTM hκM
      (hasInjectionIn_of_hasSurjectionIn hBM hTM hSurj) hTInj
  have hBNorm : ∀ u ∈ T, ∃ b ∈ B, u ⊆ b := fun u hu => by
    obtain ⟨b, hub, _⟩ := hchFunc.2 u hu
    obtain ⟨_, _, _, _, _, hp', _, _, _, hsub, _⟩ := ZFSet.mem_sep.mp hub
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨b, mem_ran.mpr ⟨u, hub⟩, hsub⟩
  have hRes := isHigherSouslinCond_of_kappa_branches hκM hκReg hWκ hc hStrict hBM hBSub hBInj hBNorm
  exact ⟨ZFSet.pair α (T ∪ B),
    (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨α, T ∪ B, rfl, hRes.1⟩, hRes.2⟩

end HigherSouslinPoset

end TopologyByExample.Forcing

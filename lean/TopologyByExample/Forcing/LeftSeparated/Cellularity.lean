/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Disjoint families of generic basic sets

If the ground model satisfies GCH, then in both generic systems every disjoint family of basic sets
has size at most `ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section GenericBases

/-- Suppose that for all `α ∈ ω₂^M` and `n ∈ ω` some `b ∈ ω₂^M` bounds the `ξ` for which a condition
below `s` forces `(ξ, (α, n)) ∈ τ`. Then for each `γStar ∈ ω₂^M` some `B ∈ ω₂^M` is such that no
condition below `s` forces `(B + 1, (α, n)) ∈ τ` for any `α ∈ γStar` and `n ∈ ω`. -/
private lemma genericLeftSepBase_cellularity_bound (M : CTM.{u})
    {τ s γStar : ZFSet.{u}} (hτM : τ ∈ M.carrier) (hsP : s ∈ (leftSepBasePoset M.carrier).P)
    (hγStar2 : γStar ∈ aleph2In M.carrier)
    (hUnb : ∀ α ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega,
      ∃ b ∈ aleph2In M.carrier, ∀ ξ ∈ aleph2In M.carrier, b ∈ ξ →
        ∀ q ∈ (leftSepBasePoset M.carrier).P, (leftSepBasePoset M.carrier).Le q s →
          ¬ ForcesMem (leftSepBasePoset M.carrier) q
              (check (leftSepBasePoset M.carrier).one (ZFSet.pair ξ (ZFSet.pair α n))) τ) :
    ∃ B ∈ aleph2In M.carrier, ∀ α ∈ γStar, ∀ n ∈ ZFSet.omega,
      ∀ q ∈ (leftSepBasePoset M.carrier).P, (leftSepBasePoset M.carrier).Le q s →
        ¬ ForcesMem (leftSepBasePoset M.carrier) q
            (check (leftSepBasePoset M.carrier).one (ZFSet.pair (zfSucc B) (ZFSet.pair α n)))
              τ := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hsM : s ∈ M.carrier := hT hPM hsP
  have hγStarM : γStar ∈ M.carrier := hT h2M hγStar2
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  let GW := ZFSet.prod γStar ZFSet.omega
  have hGWM : GW ∈ M.carrier := TransitiveModel.prod_mem hγStarM hW
  have hBoundDef : DefinablePred M.carrier (fun ρ =>
      ∀ ξ ∈ aleph2In M.carrier, ρ 2 ∈ ξ →
        ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ (ρ 0) (ρ 1)) := by
    have hLeS : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) s) :=
      ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hsM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hExQ := (DefinablePred.bex_const hT hPM
      (hLeS.and (hFValDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)))).not
    have hAll := DefinablePred.ball_const hT h2M
      (((PureDelta0.mem 3 0).toDefinablePred (M := M.carrier)).imp hExQ)
    exact hAll.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  let bFunc := ZFSet.sep (fun pr => ∃ α ∈ γStar, ∃ n ∈ ZFSet.omega, ∃ b ∈ aleph2In M.carrier,
      pr = ZFSet.pair (ZFSet.pair α n) b ∧
      (∀ ξ ∈ aleph2In M.carrier, b ∈ ξ → ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n) ∧
      ∀ b' ∈ b, ∃ ξ ∈ aleph2In M.carrier, b' ∈ ξ ∧ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n)
    (ZFSet.prod GW (aleph2In M.carrier))
  have hbFuncM : bFunc ∈ M.carrier := by
    have hNotMin : DefinablePred M.carrier (fun ρ =>
        ∀ b' ∈ M.carrier, b' ∈ ρ 0 → ¬ (∀ ξ ∈ aleph2In M.carrier, b' ∈ ξ →
          ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ (ρ 2) (ρ 1))) :=
      (DefinablePred.all (((PureDelta0.mem 0 1).toDefinablePred (M := M.carrier)).imp
        (hBoundDef.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | n => n)).not)).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD := DefinablePred.bex_const hT hγStarM (DefinablePred.bex_const hT hW
      (DefinablePred.bex_const hT h2M
        ((DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 2 0).and
          (Delta0Pred.isPair hT hNe 0 1 4)).toDefinable)).and
        ((hBoundDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and hNotMin))))
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hGWM h2M)
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun α => and_congr_right fun hα => exists_congr fun n =>
      and_congr_right fun hn => exists_congr fun b => and_congr_right fun hb => and_congr ?_
        (and_congr_right fun _ => ?_)
    · exact ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
        ⟨ZFSet.pair α n, TransitiveModel.pair_mem (hT hγStarM hα) (hT hW hn), rfl, h0⟩⟩
    · refine forall_congr' fun b' => ⟨fun h hb' => ?_, fun h _ hb' hAll => ?_⟩
      · have hNeg := h (hT (hT h2M hb) hb') hb'
        push Not at hNeg; exact hNeg
      · obtain ⟨ξ, hξ2, hb'ξ, q, hqP, hqs, hqF⟩ := h hb'
        exact hAll ξ hξ2 hb'ξ ⟨q, hqP, hqs, hqF⟩
  have hbFuncF : ZFSet.IsFunc GW (aleph2In M.carrier) bFunc := ⟨ZFSet.sep_subset, fun pr hpr => by
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hα2 : α ∈ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive.mem_trans hα hγStar2
    let BSet : Set Ordinal.{u} := { γ | ∃ b ∈ aleph2In M.carrier, γ = b.rank ∧
      ∀ ξ ∈ aleph2In M.carrier, b ∈ ξ → ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n }
    have hBNe : BSet.Nonempty := by
      obtain ⟨b, hb2, hbAll⟩ := hUnb α hα2 n hn
      exact ⟨b.rank, b, hb2, rfl, fun ξ hξ hbξ ⟨q, hqP, hqs, hqF⟩ => hbAll ξ hξ hbξ q hqP hqs hqF⟩
    obtain ⟨b0, hb02, hb0R, hb0All⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) BSet hBNe
    have hb0Min : ∀ b' ∈ b0, ∃ ξ ∈ aleph2In M.carrier, b' ∈ ξ ∧
        ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n := fun b' hb' => by
      by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) BSet
        ⟨b', isOrdinal_aleph2In.isTransitive.mem_trans hb' hb02, rfl,
          fun ξ hξ hb'ξ ⟨q, hqP, hqs, hqF⟩ => hNo ξ hξ hb'ξ q hqP hqs hqF⟩
        (hb0R ▸ ZFSet.rank_lt_of_mem hb')
    refine ⟨b0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hb02⟩, α, hα, n, hn, b0, hb02,
      rfl, hb0All, hb0Min⟩, fun b1 hb1 => ?_⟩
    obtain ⟨_, _, _, _, _, _, hb12, hE, hb1All, hb1Min⟩ := ZFSet.mem_sep.mp hb1
    obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hb12)
        (isOrdinal_aleph2In.mem hb02) with hlt | hEq | hgt
    · obtain ⟨ξ, hξ, hb1ξ, hEx⟩ := hb0Min b1 hlt; exact (hb1All ξ hξ hb1ξ hEx).elim
    · exact hEq
    · obtain ⟨ξ, hξ, hb0ξ, hEx⟩ := hb1Min b0 hgt; exact (hb0All ξ hξ hb0ξ hEx).elim⟩
  have hGWInj1 : HasInjectionIn M.carrier GW (aleph1In M.carrier) :=
    hasInjectionIn_trans hGWM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hγStarM hW h1M h1M (hasInjectionIn_of_mem_cardSuccIn h1M hγStar2)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hRanInj1 : HasInjectionIn M.carrier (ran bFunc) (aleph1In M.carrier) :=
    hasInjectionIn_trans (ran_mem hbFuncM) hGWM h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hbFuncM) hGWM
        ⟨bFunc, hbFuncM, ⟨⟨fun pr hpr =>
          let ⟨a, ha, b, _, hE⟩ := ZFSet.mem_prod.mp (hbFuncF.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hE ▸ hpr⟩⟩, hbFuncF.2⟩,
          fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb
            ⟨a, (ZFSet.pair_mem_prod.mp (hbFuncF.1 hab)).1, hab⟩⟩⟩)
      hGWInj1
  have hRanSub2 : ran bFunc ⊆ aleph2In M.carrier := fun b hb => by
    obtain ⟨a, hab⟩ := mem_ran.mp hb; exact (ZFSet.pair_mem_prod.mp (hbFuncF.1 hab)).2
  obtain ⟨B, hB2, hBBound⟩ :=
    exists_bound_of_aleph1_subset_aleph2 (ran_mem hbFuncM) hRanSub2 hRanInj1
  refine ⟨B, hB2, fun α hα n hn q hqP hqs hqF => ?_⟩
  have hξ22 : zfSucc B ∈ aleph2In M.carrier :=
    zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hB2
  have hpGW : ZFSet.pair α n ∈ GW := ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
  have hPb := pair_apply_mem (isFunction_of_isFunc hbFuncF) (dom_eq_of_isFunc hbFuncF ▸ hpGW)
  have hbLtξ2 : apply bFunc (ZFSet.pair α n) ∈ zfSucc B :=
    mem_zfSucc.mpr (Or.inr (hBBound _ (mem_ran.mpr ⟨_, hPb⟩)))
  obtain ⟨_, _, _, _, _, _, _, hE, hbAll, _⟩ := ZFSet.mem_sep.mp hPb
  obtain ⟨hPr, hBE⟩ := ZFSet.pair_inj.mp hE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
  exact hbAll (zfSucc B) hξ22 (hBE ▸ hbLtξ2) ⟨q, hqP, hqs, hqF⟩

/-- If for one pair `(αs, ns)` conditions below `s` force `(ξ, (αs, ns)) ∈ τ` for unboundedly many
`ξ ∈ ω₂^M`, then one condition below `s` forces `τ` to contain `(ξ1, (α1, n1))` and `(ξ2, (α2, n2))`
with `ξ1 ≠ ξ2`, and its basic sets at `(α1, n1)` and `(α2, n2)` meet. -/
private lemma exists_compatible_of_unbounded_cells (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (useB1 : Bool) {τ s αs ns : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hsP : s ∈ (leftSepBasePoset M.carrier).P)
    (hαs2 : αs ∈ aleph2In M.carrier) (hnsW : ns ∈ ZFSet.omega)
    (hUnbS : ∀ b ∈ aleph2In M.carrier, ∃ ξ ∈ aleph2In M.carrier, b ∈ ξ ∧
      ∃ q ∈ (leftSepBasePoset M.carrier).P, (leftSepBasePoset M.carrier).Le q s ∧
        ForcesMem (leftSepBasePoset M.carrier) q
          (check (leftSepBasePoset M.carrier).one (ZFSet.pair ξ (ZFSet.pair αs ns))) τ) :
    let poset := leftSepBasePoset M.carrier
    let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
    ∃ Dr Br1 Br2, IsLeftSepBaseCond M.carrier Dr Br1 Br2 ∧
      poset.Le (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) s ∧
      ∃ ξ1 ∈ aleph2In M.carrier, ∃ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 ∧
      ∃ α1 ∈ Dr, ∃ n1 ∈ ZFSet.omega, ∃ α2 ∈ Dr, ∃ n2 ∈ ZFSet.omega,
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ1 (ZFSet.pair α1 n1))) τ ∧
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ2 (ZFSet.pair α2 n2))) τ ∧
        ∃ z ∈ Dr, z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) ∧
          z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M.carrier ∈ M.carrier := leftSepBaseSpace_mem
  have hsM : s ∈ M.carrier := hT poset.P_mem hsP
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  let Pred1 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ n =>
    poset.Le q s ∧ FVal q ξ αs ns ∧ n = ∅ ∧
    ∃ Dq ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
    ∃ B1 ∈ leftSepBaseSpace M.carrier, ∃ B2 ∈ leftSepBaseSpace M.carrier,
      q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ αs ∈ Dq ∧ ξ ∈ Dq
  have hPred1Def : Definable3 M.carrier Pred1 := by
    have hLeS : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) s) :=
      ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hsM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hFValS : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) αs ns) :=
      (((hFValDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1 | n => n)).spec
        (hT h2M hαs2)).spec (hT hW hnsW)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD := hLeS.and (hFValS.and
      ((Delta0Pred.eq_const (TransitiveModel.empty_mem M.carrier) 2).toDefinable.and
      (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
          ((((PureDelta0.mem 0 3).toDefinablePred (M := M.carrier)).spec (hT h2M hαs2)).and
           ((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)))))))))
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred1]
  obtain ⟨γStar, hγStar2, hRefl1⟩ := exists_leftSepBase_reflection_chain hGCH hPred1Def
  obtain ⟨ξ2, hξ22, hStarLt, q0, hq0P, hq0s, hq0F⟩ := hUnbS γStar hγStar2
  obtain ⟨q1, hq1P, hq1q0, D1, B1a, B1b, hq1Eq, hαsD1⟩ := exists_leftSepBase_extend_domain hq0P hαs2
  obtain ⟨q2, hq2P, hq2q1, Dq, Bq1, Bq2, rfl, hξ2Dq⟩ := exists_leftSepBase_extend_domain hq1P hξ22
  have hq2s : poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) s :=
    poset.le_trans hq2q1 (poset.le_trans hq1q0 hq0s)
  have hq2F : FVal (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ξ2 αs ns :=
    ForcesMem.mono hq0F (poset.le_trans hq2q1 hq1q0)
  obtain ⟨Dq', Bq1', Bq2', hEq', hCQ⟩ := mem_leftSepBasePoset_P.mp hq2P
  obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
  have hαsDq : αs ∈ Dq := by
    rw [hq1Eq, le_leftSepBasePoset_iff] at hq2q1; exact hq2q1.2.2.1.1 hαsD1
  have hξ2NStar : ξ2 ∉ γStar := fun hIn =>
    ZFSet.mem_irrefl γStar ((isOrdinal_aleph2In.mem hγStar2).isTransitive.mem_trans hStarLt hIn)
  have hPrQ : Pred1 (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ξ2 ∅ :=
    ⟨hq2s, hq2F, rfl, Dq, hCQ.1,
      Bq1, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
      Bq2, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hαsDq, hξ2Dq⟩
  obtain ⟨Dp, Bp1, Bp2, ξ1, φ, hCP, hDpStar, hPrP, hξ1Dp, _, _, hφBij,
    hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, _⟩ :=
    hRefl1 Dq Bq1 Bq2 ξ2 ∅ hCQ hξ2Dq hξ2NStar ZFSet.omega_zero hPrQ
  have hξ1Ne : ξ1 ≠ ξ2 := fun hEq => hξ2NStar (hDpStar (hEq ▸ hξ1Dp))
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, _, _⟩ := leftSepBase_amalgamate hCP hCQ h0M h0M h0M h0M
    hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2 (Or.inl ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩)
  obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_leftSepBasePoset_P.mp hrP
  obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
  have hαsDr : αs ∈ Dp ∪ Dq := ZFSet.mem_union.mpr (Or.inr hαsDq)
  have hαsInU : αs ∈ apply (if useB1 then Br1 else Br2) (ZFSet.pair αs ns) := by
    cases useB1
    · exact hCR.2.2.2.2.2.1 αs hαsDr ns hnsW
    · exact hCR.2.2.2.1.2.1 αs hαsDr ns hnsW
  exact ⟨Dp ∪ Dq, Br1, Br2, hCR, poset.le_trans hrLeQ hq2s,
    ξ1, ((mem_cntSubsetsIn h2M).mp hCP.1).2.1 hξ1Dp, ξ2, hξ22, hξ1Ne,
    αs, hαsDr, ns, hnsW, αs, hαsDr, ns, hnsW,
    ForcesMem.mono hPrP.2.1 hrLeP, ForcesMem.mono hq2F hrLeQ, αs, hαsDr, hαsInU, hαsInU⟩

/-- Let `p₀` force `τ` to be a function from `ω₂` to `ω₂ × ω`. Below each `s ≤ p₀` some condition
forces `τ` to contain `(ξ1, (α1, n1))` and `(ξ2, (α2, n2))` with `ξ1 ≠ ξ2`, and its basic sets at
`(α1, n1)` and `(α2, n2)` meet. -/
private lemma genericLeftSepBase_cellularity_dense (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (useB1 : Bool) {τ p₀ s : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (leftSepBasePoset M.carrier).P τ)
    (hp₀P : p₀ ∈ (leftSepBasePoset M.carrier).P)
    (hp₀Spec : ∀ {G' : Set ZFSet.{u}}, IsGeneric (leftSepBasePoset M.carrier) G' → p₀ ∈ G' →
      ZFSet.IsFunc (aleph2In M.carrier) (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) (val G' τ))
    (hsP : s ∈ (leftSepBasePoset M.carrier).P) (hsp₀ : (leftSepBasePoset M.carrier).Le s p₀) :
    let poset := leftSepBasePoset M.carrier
    let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
    ∃ Dr Br1 Br2, IsLeftSepBaseCond M.carrier Dr Br1 Br2 ∧
      poset.Le (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) s ∧
      ∃ ξ1 ∈ aleph2In M.carrier, ∃ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 ∧
      ∃ α1 ∈ Dr, ∃ n1 ∈ ZFSet.omega, ∃ α2 ∈ Dr, ∃ n2 ∈ ZFSet.omega,
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ1 (ZFSet.pair α1 n1))) τ ∧
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ2 (ZFSet.pair α2 n2))) τ ∧
        ∃ z ∈ Dr, z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) ∧
          z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M.carrier ∈ M.carrier := leftSepBaseSpace_mem
  have hsM : s ∈ M.carrier := hT hPM hsP
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  have hLeS : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) s) :=
    ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hsM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  by_cases hUnb : ∃ αs ∈ aleph2In M.carrier, ∃ ns ∈ ZFSet.omega,
      ∀ b ∈ aleph2In M.carrier, ∃ ξ ∈ aleph2In M.carrier, b ∈ ξ ∧
        ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ αs ns
  · obtain ⟨αs, hαs2, ns, hnsW, hUnbS⟩ := hUnb
    exact exists_compatible_of_unbounded_cells M hGCH useB1 hτM hsP hαs2 hnsW hUnbS
  · push Not at hUnb
    let Pred2 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q α n =>
      poset.Le q s ∧ (∃ ξ ∈ aleph2In M.carrier, FVal q ξ α n) ∧
      ∃ Dq ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
      ∃ B1 ∈ leftSepBaseSpace M.carrier, ∃ B2 ∈ leftSepBaseSpace M.carrier,
        q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ α ∈ Dq
    have hPred2Def : Definable3 M.carrier Pred2 := by
      have hExξ : DefinablePred M.carrier (fun ρ =>
        ∃ ξ ∈ aleph2In M.carrier, FVal (ρ 0) ξ (ρ 1) (ρ 2)) :=
        (DefinablePred.bex_const hT h2M
          (hFValDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | n => n))).of_iff fun _ _ =>
            by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hD := hLeS.and (hExξ.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
             ((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)))))))
      exact hD.of_iff fun _ _ =>
        by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred2]
    obtain ⟨γStar, hγStar2, hRefl2⟩ := exists_leftSepBase_reflection_chain hGCH hPred2Def
    obtain ⟨B, hB2, hBNot⟩ := genericLeftSepBase_cellularity_bound M hτM hsP hγStar2 hUnb
    let ξ2 := zfSucc B
    have hξ22 : ξ2 ∈ aleph2In M.carrier :=
      zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hB2
    -- Decide `τ(ξ2̌) = (α2̌, n2̌)` below `s`!
    obtain ⟨q0, hq0P, hq0s, α2, hα22, n2, hn2W, hq0F⟩ :
        ∃ q ∈ poset.P, poset.Le q s ∧ ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega, FVal q ξ2 α n :=
          by
      obtain ⟨G', hG', hsG'⟩ := exists_generic M poset hsP
      have hFunc' := hp₀Spec hG' (hG'.upward hsG' hp₀P hsp₀)
      obtain ⟨α, hα2, n, hnW, hAppEq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hFunc' hξ22)
      have hPairIn : ZFSet.pair ξ2 (ZFSet.pair α n) ∈ val G' τ :=
        hAppEq ▸ pair_apply_mem (isFunction_of_isFunc hFunc') (dom_eq_of_isFunc hFunc' ▸ hξ22)
      have hPairM : ZFSet.pair ξ2 (ZFSet.pair α n) ∈ M.carrier :=
        TransitiveModel.pair_mem (hT h2M hξ22) (TransitiveModel.pair_mem (hT h2M hα2) (hT hW hnW))
      obtain ⟨t, htG', htF⟩ := (truth_mem hG' (check_mem poset.one_mem hPairM) hτM
        (isName_check poset.one_mem_P _) hτName).mp (by rwa [val_check hG'.one_mem])
      obtain ⟨q, hqG', hqs, hqt⟩ := hG'.directed hsG' htG'
      exact ⟨q, hG'.subset hqG', hqs, α, hα2, n, hnW, ForcesMem.mono htF hqt⟩
    obtain ⟨q, hqP, hqq0, Dq, Bq1, Bq2, rfl, hα2Dq⟩ := exists_leftSepBase_extend_domain hq0P hα22
    have hqs : poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) s := poset.le_trans hqq0 hq0s
    have hqF : FVal (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ξ2 α2 n2 := ForcesMem.mono hq0F hqq0
    obtain ⟨Dq', Bq1', Bq2', hEq', hCQ⟩ := mem_leftSepBasePoset_P.mp hqP
    obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hα2NStar : α2 ∉ γStar := fun hIn => hBNot α2 hIn n2 hn2W _ hqP hqs hqF
    have hPrQ : Pred2 (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) α2 n2 :=
      ⟨hqs, ⟨ξ2, hξ22, hqF⟩, Dq, hCQ.1,
        Bq1, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
        Bq2, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hα2Dq⟩
    obtain ⟨Dp, Bp1, Bp2, α1, φ, hCP, hDpStar, hPrP, hα1Dp, hα1NDq, _, hφBij,
      hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, hφα1⟩ :=
      hRefl2 Dq Bq1 Bq2 α2 n2 hCQ hα2Dq hα2NStar hn2W hPrQ
    obtain ⟨ξ1, hξ12, hpF⟩ := hPrP.2.1
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    have hDpM := ((mem_cntSubsetsIn h2M).mp hCP.1).1
    have hDqM := ((mem_cntSubsetsIn h2M).mp hCQ.1).1
    have hNeOfCompat : ∀ r ∈ poset.P,
        poset.Le r (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) →
        poset.Le r (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) → ξ1 ≠ ξ2 := by
      intro r hrP hrp hrq hEq; subst hEq
      obtain ⟨G', hG', hrG'⟩ := exists_generic M poset hrP
      have hFunc' :=
        hp₀Spec hG' (hG'.upward hrG' hp₀P (poset.le_trans hrq (poset.le_trans hqs hsp₀)))
      have hP1M := TransitiveModel.pair_mem (hT h2M hξ12)
        (TransitiveModel.pair_mem (hT h2M (((mem_cntSubsetsIn h2M).mp hCP.1).2.1 hα1Dp))
          (hT hW hn2W))
      have hP2M := TransitiveModel.pair_mem (hT h2M hξ12)
        (TransitiveModel.pair_mem (hT h2M hα22) (hT hW hn2W))
      have hIn1 : ZFSet.pair ξ2 (ZFSet.pair α1 n2) ∈ val G' τ := by
        have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP1M) hτM
          (isName_check poset.one_mem_P _) hτName).mp (ForcesMem.mono hpF hrp) G' hG' hrG'
        rwa [val_check hG'.one_mem] at this
      have hIn2 : ZFSet.pair ξ2 (ZFSet.pair α2 n2) ∈ val G' τ := by
        have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP2M) hτM
          (isName_check poset.one_mem_P _) hτName).mp (ForcesMem.mono hqF hrq) G' hG' hrG'
        rwa [val_check hG'.one_mem] at this
      have hαEq := (ZFSet.pair_inj.mp ((isFunction_of_isFunc hFunc').2 ξ2 _ _ hIn1 hIn2)).1
      exact hα2NStar (hαEq ▸ hDpStar hα1Dp)
    cases useB1 with
    | true =>
      let U1 := apply Bp1 (ZFSet.pair α1 n2); let V1 := apply Bq1 (ZFSet.pair α2 n2)
      have hU1M : U1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDpM).mp
        (apply_mem_codomain hCP.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hα1Dp, hn2W⟩))).1
      have hV1M : V1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDqM).mp
        (apply_mem_codomain hCQ.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hα2Dq, hn2W⟩))).1
      obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, hInc1, _⟩ := leftSepBase_amalgamate hCP hCQ
        hU1M hV1M h0M h0M hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2
        (Or.inr ⟨α1, hα1Dp, hα1NDq, n2, hn2W, rfl, by rw [hφα1]⟩) (Or.inl ⟨rfl, rfl⟩)
      obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_leftSepBasePoset_P.mp hrP
      obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
      have hU1Ne : U1 ≠ ∅ := fun h0 => ZFSet.notMem_empty α1 (h0 ▸ hCP.2.2.2.1.2.1 α1 hα1Dp n2 hn2W)
      exact ⟨Dp ∪ Dq, Br1, Br2, hCR, poset.le_trans hrLeQ hqs,
        ξ1, hξ12, ξ2, hξ22, hNeOfCompat _ hrP hrLeP hrLeQ,
        α1, ZFSet.mem_union.mpr (Or.inl hα1Dp), n2, hn2W,
        α2, ZFSet.mem_union.mpr (Or.inr hα2Dq), n2, hn2W,
        ForcesMem.mono hpF hrLeP, ForcesMem.mono hqF hrLeQ,
        α2, ZFSet.mem_union.mpr (Or.inr hα2Dq),
        hInc1 α1 hα1Dp hα1NDq n2 hn2W hU1Ne (fun _ h => h) (hCQ.2.2.2.1.2.1 α2 hα2Dq n2 hn2W),
        hCR.2.2.2.1.2.1 α2 (ZFSet.mem_union.mpr (Or.inr hα2Dq)) n2 hn2W⟩
    | false =>
      obtain ⟨_, β0, hβ0U, hβ0Not⟩ := hCP.2.2.2.2.2.2.2.1 α1 hα1Dp n2 hn2W
      have hβ0Ne : β0 ≠ α1 := fun hE =>
        hβ0Not (hE ▸ hCP.2.2.2.2.2.1 α1 hα1Dp (zfSucc n2) (zfSucc_mem_omega hn2W))
      have hβ0Dp : β0 ∈ Dp := ((TransitiveModel.mem_powersetIn hDpM).mp
        (apply_mem_codomain hCP.2.2.2.2.1 (ZFSet.pair_mem_prod.mpr ⟨hα1Dp, hn2W⟩))).2 hβ0U
      have hβ0NDq : β0 ∉ Dq := fun hInQ => by
        rcases hCP.2.2.2.2.2.2.1 α1 hα1Dp n2 hn2W β0 hβ0U with rfl | hlt
        · exact hα1NDq hInQ
        · have hlt2 := hInitP β0 hβ0Dp hInQ α1 hα1Dp hα1NDq
          have hα12 := ((mem_cntSubsetsIn h2M).mp hCP.1).2.1 hα1Dp
          exact ZFSet.mem_irrefl α1 ((isOrdinal_aleph2In.mem hα12).isTransitive.mem_trans hlt hlt2)
      have hβ0NE : β0 ∉ limitOrdsOmega2 M.carrier := fun hE =>
        hβ0Ne (hCP.2.2.2.2.2.2.2.2.2.2.2 α1 hα1Dp n2 hn2W β0 hβ0U hE)
      obtain ⟨m0, hm0W, hSub0⟩ := hCP.2.2.2.2.2.2.2.2.2.1 α1 hα1Dp n2 hn2W β0 hβ0U
      let U2 := apply Bp2 (ZFSet.pair β0 m0); let V2 := apply Bq2 (ZFSet.pair (apply φ β0) m0)
      have hU2NE : ∀ z ∈ U2, z ∉ limitOrdsOmega2 M.carrier := fun z hz hzE =>
        hβ0NE ((hCP.2.2.2.2.2.2.2.2.2.2.2 β0 hβ0Dp m0 hm0W z hz hzE) ▸ hzE)
      have hU2M : U2 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDpM).mp
        (apply_mem_codomain hCP.2.2.2.2.1 (ZFSet.pair_mem_prod.mpr ⟨hβ0Dp, hm0W⟩))).1
      have hφβ0Dq : apply φ β0 ∈ Dq := apply_mem_codomain hφBij.1.1 hβ0Dp
      have hV2M : V2 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDqM).mp
        (apply_mem_codomain hCQ.2.2.2.2.1 (ZFSet.pair_mem_prod.mpr ⟨hφβ0Dq, hm0W⟩))).1
      obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, _, hInc2⟩ := leftSepBase_amalgamate hCP hCQ
        h0M h0M hU2M hV2M hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2
        (Or.inl ⟨rfl, rfl⟩) (Or.inr ⟨β0, hβ0Dp, hβ0NDq, m0, hm0W, rfl, rfl, hU2NE⟩)
      obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_leftSepBasePoset_P.mp hrP
      obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
      have hU2Ne : U2 ≠ ∅ := fun h0 => ZFSet.notMem_empty β0 (h0 ▸ hCP.2.2.2.2.2.1 β0 hβ0Dp m0 hm0W)
      have hzInQ : apply φ β0 ∈ apply Bq2 (ZFSet.pair α2 n2) :=
        hφα1 ▸ (hφB2 α1 hα1Dp n2 hn2W β0 hβ0Dp).mp hβ0U
      have hzIn2 : apply φ β0 ∈ apply Br2 (ZFSet.pair α2 n2) := by
        rw [le_leftSepBasePoset_iff] at hrLeQ
        exact (ZFSet.mem_inter.mp ((hrLeQ.2.2.2.2.1 α2 hα2Dq n2 hn2W).symm ▸ hzInQ)).1
      exact ⟨Dp ∪ Dq, Br1, Br2, hCR, poset.le_trans hrLeQ hqs,
        ξ1, hξ12, ξ2, hξ22, hNeOfCompat _ hrP hrLeP hrLeQ,
        α1, ZFSet.mem_union.mpr (Or.inl hα1Dp), n2, hn2W,
        α2, ZFSet.mem_union.mpr (Or.inr hα2Dq), n2, hn2W,
        ForcesMem.mono hpF hrLeP, ForcesMem.mono hqF hrLeQ,
        apply φ β0, ZFSet.mem_union.mpr (Or.inr hφβ0Dq),
        hInc2 α1 hα1Dp hα1NDq n2 hn2W hU2Ne hSub0 (hCQ.2.2.2.2.2.1 _ hφβ0Dq m0 hm0W), hzIn2⟩

/-- Under GCH in `M`, disjoint families of basic sets of the first generic base (`useB1 = true`) and
of the second (`useB1 = false`) have size at most `ℵ₁`. -/
lemma genericLeftSepBase_cellularity (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (leftSepBasePoset M.carrier) G) (useB1 : Bool)
    {BG : ZFSet.{u}}
    (hIncG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
      ∀ z, z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n) → z ∈ apply BG (ZFSet.pair α n)) :
    let MG := (M.extend (leftSepBasePoset M.carrier) hG).carrier
    HasBasicCellularityAleph1In MG BG := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M.carrier ∈ M.carrier := leftSepBaseSpace_mem
  have hClosed := leftSepBasePoset_countablyClosed (M := M.carrier)
  have hCC := leftSepBasePoset_aleph2_cc (M := M.carrier) hGCH
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
  dsimp only
  intro A hAM hASub hDisj
  by_contra hNotInj
  have hInj2A : HasInjectionIn MG (aleph2In MG) A := by
    by_contra hNo
    obtain ⟨γ, hγ2, hAγ⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn (M := MG)
      aleph2In_mem isOrdinal_aleph2In hAM hNo
    exact hNotInj (hasInjectionIn_trans (M := MG) hAM
      (TransitiveModel.trans (M := MG) aleph2In_mem hγ2) aleph1In_mem hAγ
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) aleph1In_mem hγ2))
  obtain ⟨F, hFM, hFInj⟩ := hInj2A
  have hFFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) F := by
    rw [← hAleph2Eq]
    exact ⟨fun pr hpr =>
      let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hFInj.1.1 hpr)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hASub hb⟩, hFInj.1.2⟩
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hFM
  rw [← hτVal] at hFFunc
  have h2WM : ZFSet.prod (aleph2In M.carrier) ZFSet.omega ∈ M.carrier :=
    TransitiveModel.prod_mem h2M hW
  obtain ⟨p₀, hp₀G, hp₀Spec⟩ := exists_cond_forcing_isFunc M poset hG h2M h2WM hτM hτName hFFunc
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  -- Helper: `ForcesVal q ξ α n := ForcesMem poset q (check poset.one (pair ξ (pair α n))) τ`!
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  let Dhit := ZFSet.sep (fun r => ∃ ξ1 ∈ aleph2In M.carrier, ∃ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 ∧
      ∃ α1 ∈ aleph2In M.carrier, ∃ n1 ∈ ZFSet.omega, ∃ α2 ∈ aleph2In M.carrier, ∃ n2 ∈ ZFSet.omega,
      FVal r ξ1 α1 n1 ∧ FVal r ξ2 α2 n2 ∧
      ∃ Dr ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
      ∃ Br1 ∈ leftSepBaseSpace M.carrier, ∃ Br2 ∈ leftSepBaseSpace M.carrier,
        r = ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∧ α1 ∈ Dr ∧ α2 ∈ Dr ∧
        ∃ z ∈ Dr,
          (∃ U1 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair α1 n1) U1 ∈ Sel Br1 Br2 ∧ z ∈ U1) ∧
          (∃ U2 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair α2 n2) U2 ∈ Sel Br1 Br2 ∧ z ∈ U2))
    poset.P
  have hDhitM : Dhit ∈ M.carrier := by
    have hInBase : DefinablePred M.carrier (fun ρ =>
        ∃ Dr ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
        ∃ Br1 ∈ leftSepBaseSpace M.carrier, ∃ Br2 ∈ leftSepBaseSpace M.carrier,
          ρ 0 = ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∧ ρ 1 ∈ Dr ∧ ρ 3 ∈ Dr ∧
          ∃ z ∈ Dr,
            (∃ U1 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) U1 ∈ Sel Br1 Br2 ∧
              z ∈ U1) ∧
            (∃ U2 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair (ρ 3) (ρ 4)) U2 ∈ Sel Br1 Br2 ∧
              z ∈ U2)) := by
      have hRawZ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 2,
            (∃ p1 ∈ dom (if useB1 then ρ 1 else ρ 0), p1 = ZFSet.pair (ρ 4) (ρ 5) ∧
              ∃ U1 ∈ ran (if useB1 then ρ 1 else ρ 0),
                ZFSet.pair p1 U1 ∈ (if useB1 then ρ 1 else ρ 0) ∧ z ∈ U1) ∧
            (∃ p2 ∈ dom (if useB1 then ρ 1 else ρ 0), p2 = ZFSet.pair (ρ 6) (ρ 7) ∧
              ∃ U2 ∈ ran (if useB1 then ρ 1 else ρ 0),
                ZFSet.pair p2 U2 ∈ (if useB1 then ρ 1 else ρ 0) ∧ z ∈ U2)) := by
        cases useB1
        · exact PureDelta0.bex 2
            ((PureDelta0.bex_dom 1 ((PureDelta0.isPair 6 7 0).and
              (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 2 0))))).and
             (PureDelta0.bex_dom 1 ((PureDelta0.isPair 8 9 0).and
              (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 2 0))))))
        · exact PureDelta0.bex 2
            ((PureDelta0.bex_dom 2 ((PureDelta0.isPair 6 7 0).and
              (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.mem 2 0))))).and
             (PureDelta0.bex_dom 2 ((PureDelta0.isPair 8 9 0).and
              (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.mem 2 0))))))
      refine (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
          (((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)).and
          (((PureDelta0.mem 6 2).toDefinablePred (M := M.carrier)).and
            (hRawZ.toDefinablePred (M := M.carrier)))))))).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Sel]
      refine exists_congr fun Dr => and_congr_right fun _ => exists_congr fun Br1 =>
        and_congr_right fun _ => exists_congr fun Br2 => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun z => and_congr_right fun _ => and_congr ?_ ?_
      · exact ⟨fun ⟨p1, _, hp1, U1, hU1R, hU1M, hz⟩ => ⟨U1, hU1R, hp1 ▸ hU1M, hz⟩,
          fun ⟨U1, hU1R, hU1M, hz⟩ =>
            ⟨ZFSet.pair (ρ 1) (ρ 2), mem_dom.mpr ⟨U1, hU1M⟩, rfl, U1, hU1R, hU1M, hz⟩⟩
      · exact ⟨fun ⟨p2, _, hp2, U2, hU2R, hU2M, hz⟩ => ⟨U2, hU2R, hp2 ▸ hU2M, hz⟩,
          fun ⟨U2, hU2R, hU2M, hz⟩ =>
            ⟨ZFSet.pair (ρ 3) (ρ 4), mem_dom.mpr ⟨U2, hU2M⟩, rfl, U2, hU2R, hU2M, hz⟩⟩
    have hD := DefinablePred.bex_const hT h2M (DefinablePred.bex_const hT h2M
      (((PureDelta0.eq 1 0).not.toDefinablePred (M := M.carrier)).and
      (DefinablePred.bex_const hT h2M (DefinablePred.bex_const hT hW
        (DefinablePred.bex_const hT h2M (DefinablePred.bex_const hT hW
          ((hFValDef.reindex (fun | 0 => 6 | 1 => 5 | 2 => 3 | 3 => 2 | n => n)).and
          ((hFValDef.reindex (fun | 0 => 6 | 1 => 4 | 2 => 1 | 3 => 0 | n => n)).and
           (hInBase.reindex (fun | 0 => 6 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | n => n))))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]) hPM
  -- Helper to pack `r ∈ Dhit` from concrete witnesses!
  have hMkDhit : ∀ Dr Br1 Br2, IsLeftSepBaseCond M.carrier Dr Br1 Br2 →
      ∀ ξ1 ∈ aleph2In M.carrier, ∀ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 →
      ∀ α1 ∈ Dr, ∀ n1 ∈ ZFSet.omega, ∀ α2 ∈ Dr, ∀ n2 ∈ ZFSet.omega,
      FVal (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) ξ1 α1 n1 →
      FVal (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) ξ2 α2 n2 →
      ∀ z ∈ Dr, z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) →
        z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) →
      ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∈ Dhit := by
    intro Dr Br1 Br2 hCR ξ1 hξ1 ξ2 hξ2 hne α1 hα1D n1 hn1 α2 hα2D n2 hn2 hF1 hF2 z hzD hz1 hz2
    have hSub2 := ((mem_cntSubsetsIn h2M).mp hCR.1).2.1
    have hSF : ZFSet.IsFunc (ZFSet.prod Dr ZFSet.omega) (TransitiveModel.powersetIn M.carrier Dr)
      (Sel Br1 Br2) := by
      cases useB1 <;> dsimp only [Sel]
      · exact hCR.2.2.2.2.1
      · exact hCR.2.2.2.1.1
    have hU1 :=
      pair_apply_mem (isFunction_of_isFunc hSF) (dom_eq_of_isFunc hSF ▸
      ZFSet.pair_mem_prod.mpr ⟨hα1D, hn1⟩)
    have hU2 :=
      pair_apply_mem (isFunction_of_isFunc hSF) (dom_eq_of_isFunc hSF ▸
      ZFSet.pair_mem_prod.mpr ⟨hα2D, hn2⟩)
    exact ZFSet.mem_sep.mpr ⟨mem_leftSepBasePoset_P.mpr ⟨Dr, Br1, Br2, rfl, hCR⟩,
      ξ1, hξ1, ξ2, hξ2, hne, α1, hSub2 hα1D, n1, hn1, α2, hSub2 hα2D, n2, hn2, hF1, hF2,
      Dr, hCR.1, Br1, mem_leftSepBaseSpace_of_isLeftSepBase hCR.1 hCR.2.1 hCR.2.2.2.1,
      Br2, mem_leftSepBaseSpace_of_isLeftSepBase hCR.1 hCR.2.2.1 hCR.2.2.2.2,
      rfl, hα1D, hα2D, z, hzD, ⟨_, mem_ran.mpr ⟨_, hU1⟩, hU1, hz1⟩, ⟨_, mem_ran.mpr ⟨_, hU2⟩, hU2,
        hz2⟩⟩
  have hDense : ∀ s ∈ poset.P, poset.Le s p₀ → ∃ r ∈ Dhit, poset.Le r s := by
    intro s hsP hsp₀
    obtain ⟨Dr, Br1, Br2, hCR, hrLe, ξ1, hξ1, ξ2, hξ2, hne, α1, hα1D, n1, hn1,
      α2, hα2D, n2, hn2, hF1, hF2, z, hzD, hz1, hz2⟩ :=
      genericLeftSepBase_cellularity_dense M hGCH useB1 hτM hτName hp₀P hp₀Spec hsP hsp₀
    exact ⟨_, hMkDhit Dr Br1 Br2 hCR ξ1 hξ1 ξ2 hξ2 hne α1 hα1D n1 hn1 α2 hα2D n2 hn2
      hF1 hF2 z hzD hz1 hz2, hrLe⟩
  -- Meet `Dhit` below `p₀ ∈ G`!
  obtain ⟨r, hrG, hrDhit⟩ := generic_meets_dense_below hG hp₀G hDhitM ZFSet.sep_subset hDense
  obtain ⟨hrP, ξ1, hξ1, ξ2, hξ2, hne, α1, hα1, n1, hn1, α2, hα2, n2, hn2, hF1, hF2,
    Dr, _, Br1, _, Br2, _, rfl, hα1D, hα2D, z, hzD, ⟨U1, _, hU1M, hzU1⟩, ⟨U2, _, hU2M, hzU2⟩⟩ :=
    ZFSet.mem_sep.mp hrDhit
  have hP1M :=
    TransitiveModel.pair_mem (hT h2M hξ1) (TransitiveModel.pair_mem (hT h2M hα1) (hT hW hn1))
  have hP2M :=
    TransitiveModel.pair_mem (hT h2M hξ2) (TransitiveModel.pair_mem (hT h2M hα2) (hT hW hn2))
  have hEv1 : ZFSet.pair ξ1 (ZFSet.pair α1 n1) ∈ F := by
    rw [← hτVal]
    have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP1M) hτM
      (isName_check poset.one_mem_P _) hτName).mp hF1 G hG hrG
    rwa [val_check hG.one_mem] at this
  have hEv2 : ZFSet.pair ξ2 (ZFSet.pair α2 n2) ∈ F := by
    rw [← hτVal]
    have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP2M) hτM
      (isName_check poset.one_mem_P _) hτName).mp hF2 G hG hrG
    rwa [val_check hG.one_mem] at this
  obtain ⟨D', B1', B2', hEr, hCR⟩ := mem_leftSepBasePoset_P.mp hrP
  obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
  have hSF : ZFSet.IsFunc (ZFSet.prod Dr ZFSet.omega) (TransitiveModel.powersetIn M.carrier Dr)
    (Sel Br1 Br2) := by
    cases useB1 <;> dsimp only [Sel]
    · exact hCR.2.2.2.2.1
    · exact hCR.2.2.2.1.1
  have hz1 : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) :=
    (apply_eq_of_mem (isFunction_of_isFunc hSF) hU1M) ▸ hzU1
  have hz2 : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) :=
    (apply_eq_of_mem (isFunction_of_isFunc hSF) hU2M) ▸ hzU2
  have hp1A : ZFSet.pair α1 n1 ∈ A := (ZFSet.pair_mem_prod.mp (hFInj.1.1 hEv1)).2
  have hp2A : ZFSet.pair α2 n2 ∈ A := (ZFSet.pair_mem_prod.mp (hFInj.1.1 hEv2)).2
  have hpNe : ZFSet.pair α1 n1 ≠ ZFSet.pair α2 n2 := fun hEq =>
    hne (hFInj.2 ξ1 (hAleph2Eq.symm ▸ hξ1) ξ2 (hAleph2Eq.symm ▸ hξ2) _ hp1A hEv1 (hEq ▸ hEv2))
  exact ZFSet.notMem_empty z (hDisj _ hp1A _ hp2A hpNe ▸
    ZFSet.mem_inter.mpr ⟨hIncG Dr Br1 Br2 hrG α1 hα1D n1 hn1 z hz1,
      hIncG Dr Br1 Br2 hrG α2 hα2D n2 hn2 z hz2⟩)

end GenericBases

end TopologyByExample.Forcing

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
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Covers by generic basic sets

If the ground model satisfies GCH, then in the first generic system every cover by basic
neighbourhoods, one for each point, has a subcover of size at most `ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section GenericBases

/-- Under GCH in `M`, every cover by basic sets of the first generic base, one for each point, has a
subcover of size at most `ℵ₁`. -/
lemma genericLeftSepBase_lindelof (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (leftSepBasePoset M.carrier) G)
    {B1G : ZFSet.{u}}
    (hSelf : ∀ α ∈ aleph2In (M.extend (leftSepBasePoset M.carrier) hG).carrier, ∀ n ∈ ZFSet.omega,
      α ∈ apply B1G (ZFSet.pair α n))
    (hIncG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
      ∀ z, z ∈ apply B1 (ZFSet.pair α n) → z ∈ apply B1G (ZFSet.pair α n)) :
    let MG := (M.extend (leftSepBasePoset M.carrier) hG).carrier
    HasBasicLindelofAleph1In MG B1G := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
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
  have hAleph1Eq : aleph1In MG = aleph1In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 1
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  dsimp only
  intro f hfFuns
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn (M := MG)
    aleph2In_mem TransitiveModel.omega_mem).mp hfFuns
  rw [hAleph2Eq] at hfFunc
  rw [hAleph1Eq, hAleph2Eq]
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hfM
  rw [← hτVal] at hfFunc
  obtain ⟨p₀, hp₀G, hp₀Spec⟩ := exists_cond_forcing_isFunc M poset hG h2M hW hτM hτName hfFunc
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT hPM hp₀P
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q α n =>
    poset.Le q p₀ ∧ ForcesMem poset q (check poset.one (ZFSet.pair α n)) τ ∧
    ∃ Dq ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
    ∃ B1 ∈ leftSepBaseSpace M.carrier, ∃ B2 ∈ leftSepBaseSpace M.carrier,
      q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ α ∈ Dq
  have hPredDef : Definable3 M.carrier Pred := by
    have hLeDef : Definable2 M.carrier poset.Le :=
      (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hp₀M).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD := hLeP0.and (hFMDef.and
      (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
           ((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)))))))
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred]
  obtain ⟨γStar, hγStar2, hRefl⟩ := exists_leftSepBase_reflection_chain hGCH hPredDef
  have hγStarM : γStar ∈ M.carrier := hT h2M hγStar2
  -- `C := γStar` covers all of `ω₂^M`!
  refine ⟨γStar, hSub hγStarM, fun z hz =>
    isOrdinal_aleph2In.isTransitive.mem_trans hz hγStar2, ?_, ?_⟩
  · obtain ⟨g, hgM, hgInj⟩ := hasInjectionIn_of_mem_cardSuccIn h1M hγStar2
    exact ⟨g, hSub hgM, hgInj⟩
  · intro β hβ2
    by_cases hIn : β ∈ γStar
    · have hApp := apply_mem_codomain hfFunc hβ2
      exact ⟨β, hIn, hτVal ▸ hSelf β (hAleph2Eq.symm ▸ hβ2) _ hApp⟩
    · -- Define `Dcov(β) ⊆ poset.P`!
      let Dcov := ZFSet.sep (fun r => ∃ α ∈ γStar, ∃ n ∈ ZFSet.omega,
          ForcesMem poset r (check poset.one (ZFSet.pair α n)) τ ∧
          ∃ Dr ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
          ∃ Br1 ∈ leftSepBaseSpace M.carrier, ∃ Br2 ∈ leftSepBaseSpace M.carrier,
            r = ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∧ α ∈ Dr ∧
            ∃ U ∈ ran Br1, ZFSet.pair (ZFSet.pair α n) U ∈ Br1 ∧ β ∈ U) poset.P
      have hDcovM : Dcov ∈ M.carrier := by
        have hβM : β ∈ M.carrier := hT h2M hβ2
        have hRawβ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ p1 ∈ dom (ρ 1), p1 = ZFSet.pair (ρ 4) (ρ 5) ∧
              ∃ U ∈ ran (ρ 1), ZFSet.pair p1 U ∈ ρ 1 ∧ ρ 6 ∈ U) :=
          PureDelta0.bex_dom 1 ((PureDelta0.isPair 5 6 0).and
            (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 8 0))))
        have hInB1 : DefinablePred M.carrier (fun ρ =>
            ∃ p1 ∈ dom (ρ 1), p1 = ZFSet.pair (ρ 4) (ρ 5) ∧
              ∃ U ∈ ran (ρ 1), ZFSet.pair p1 U ∈ ρ 1 ∧ β ∈ U) :=
          (((hRawβ.toDefinablePred (M := M.carrier)).reindex
            (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 0 | n => n)).spec
            hβM).of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        -- Bind `α(1), n(0)` over `r(2)`, then `Dr(2), Br1(1), Br2(0)` over `n(3), α(4), r(5)`:
        have hInner := DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 5 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
            (((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)).and
             (hInB1.reindex
               (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 5 | 4 => 4 | 5 => 3 | n => n))))))
        have hD := DefinablePred.bex_const hT hγStarM (DefinablePred.bex_const hT hW
          ((hFMDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and hInner))
        refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_) hPM
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine exists_congr fun α => and_congr_right fun _ => exists_congr fun n =>
          and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun Dr => and_congr_right fun _ => exists_congr fun Br1 =>
          and_congr_right fun _ => exists_congr fun Br2 => and_congr_right fun _ =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨p1, _, hp1, U, hUR, hUM, hβU⟩ => ⟨U, hUR, hp1 ▸ hUM, hβU⟩,
           fun ⟨U, hUR, hUM, hβU⟩ => ⟨ZFSet.pair α n, mem_dom.mpr ⟨U, hUM⟩, rfl, U, hUR, hUM, hβU⟩⟩
      have hDense : ∀ s ∈ poset.P, poset.Le s p₀ → ∃ r ∈ Dcov, poset.Le r s := by
        intro s hsP hsp₀
        obtain ⟨G', hG', hsG'⟩ := exists_generic M poset hsP
        have hFunc' := hp₀Spec hG' (hG'.upward hsG' hp₀P hsp₀)
        have hnW := apply_mem_codomain hFunc' hβ2
        let n := apply (val G' τ) β
        have hPM' := TransitiveModel.pair_mem (hT h2M hβ2) (hT hW hnW)
        have hIn' : ZFSet.pair β n ∈ val G' τ :=
          pair_apply_mem (isFunction_of_isFunc hFunc') (dom_eq_of_isFunc hFunc' ▸ hβ2)
        obtain ⟨t, htG', htF⟩ := (truth_mem hG' (check_mem poset.one_mem hPM') hτM
          (isName_check poset.one_mem_P _) hτName).mp (by rwa [val_check hG'.one_mem])
        obtain ⟨q0, hq0G', hq0s, hq0t⟩ := hG'.directed hsG' htG'
        obtain ⟨q, hqP, hqq0, Dq, Bq1, Bq2, rfl, hβDq⟩ :=
          exists_leftSepBase_extend_domain (hG'.subset hq0G') hβ2
        have hqs : poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) s := poset.le_trans hqq0 hq0s
        have hqF : ForcesMem poset (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2))
            (check poset.one (ZFSet.pair β n)) τ :=
          ForcesMem.mono htF (poset.le_trans hqq0 hq0t)
        obtain ⟨Dq', Bq1', Bq2', hEq', hCQ⟩ := mem_leftSepBasePoset_P.mp hqP
        obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        have hPrQ : Pred (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) β n :=
          ⟨poset.le_trans hqs hsp₀, hqF, Dq, hCQ.1,
            Bq1, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
            Bq2, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hβDq⟩
        obtain ⟨Dp, Bp1, Bp2, α, φ, hCP, hDpStar, hPrP, hαDp, hαNDq, _, hφBij,
          hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, hφα⟩ :=
          hRefl Dq Bq1 Bq2 β n hCQ hβDq hIn hnW hPrQ
        have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
        have hDpM := ((mem_cntSubsetsIn h2M).mp hCP.1).1
        have hDqM := ((mem_cntSubsetsIn h2M).mp hCQ.1).1
        let U1 := apply Bp1 (ZFSet.pair α n)
        let V1 := apply Bq1 (ZFSet.pair β n)
        have hU1M : U1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDpM).mp
          (apply_mem_codomain hCP.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hαDp, hnW⟩))).1
        have hV1M : V1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDqM).mp
          (apply_mem_codomain hCQ.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hβDq, hnW⟩))).1
        obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, hInc1, _⟩ := leftSepBase_amalgamate hCP hCQ
          hU1M hV1M h0M h0M hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2
          (Or.inr ⟨α, hαDp, hαNDq, n, hnW, rfl, by rw [hφα]⟩) (Or.inl ⟨rfl, rfl⟩)
        obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_leftSepBasePoset_P.mp hrP
        obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
        have hU1Ne : U1 ≠ ∅ := fun h0 => ZFSet.notMem_empty α (h0 ▸ hCP.2.2.2.1.2.1 α hαDp n hnW)
        have hβInBr1 : β ∈ apply Br1 (ZFSet.pair α n) :=
          hInc1 α hαDp hαNDq n hnW hU1Ne (fun _ h => h) (hCQ.2.2.2.1.2.1 β hβDq n hnW)
        have hP1 := pair_apply_mem (isFunction_of_isFunc hCR.2.2.2.1.1)
          (dom_eq_of_isFunc hCR.2.2.2.1.1 ▸ ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_union.mpr (Or.inl hαDp), hnW⟩)
        refine ⟨_, ZFSet.mem_sep.mpr ⟨hrP, α, hDpStar hαDp, n, hnW,
          ForcesMem.mono hPrP.2.1 hrLeP, Dp ∪ Dq, hCR.1,
          Br1, mem_leftSepBaseSpace_of_isLeftSepBase hCR.1 hCR.2.1 hCR.2.2.2.1,
          Br2, mem_leftSepBaseSpace_of_isLeftSepBase hCR.1 hCR.2.2.1 hCR.2.2.2.2,
          rfl, ZFSet.mem_union.mpr (Or.inl hαDp), _, mem_ran.mpr ⟨_, hP1⟩, hP1, hβInBr1⟩,
          poset.le_trans hrLeQ hqs⟩
      obtain ⟨r, hrG, hrDcov⟩ := generic_meets_dense_below hG hp₀G hDcovM ZFSet.sep_subset hDense
      obtain ⟨hrP, α, hαStar, n, hnW, hrF, Dr, _, Br1, _, Br2, _, rfl, hαDr, U, _, hUM, hβU⟩ :=
        ZFSet.mem_sep.mp hrDcov
      have hα2 := isOrdinal_aleph2In.isTransitive.mem_trans hαStar hγStar2
      have hPM' := TransitiveModel.pair_mem (hT h2M hα2) (hT hW hnW)
      have hEv : ZFSet.pair α n ∈ f := by
        rw [← hτVal]
        have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hPM') hτM
          (isName_check poset.one_mem_P _) hτName).mp hrF G hG hrG
        rwa [val_check hG.one_mem] at this
      obtain ⟨D', B1', B2', hEr, hCR⟩ := mem_leftSepBasePoset_P.mp hrP
      obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
      have hβApp : β ∈ apply Br1 (ZFSet.pair α n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hCR.2.2.2.1.1) hUM) ▸ hβU
      have hAppEq : apply f α = n :=
        apply_eq_of_mem (isFunction_of_isFunc (hτVal ▸ hfFunc)) hEv
      exact ⟨α, hαStar, hAppEq.symm ▸ hIncG Dr Br1 Br2 hrG α hαDr n hnW β hβApp⟩

end GenericBases

end TopologyByExample.Forcing

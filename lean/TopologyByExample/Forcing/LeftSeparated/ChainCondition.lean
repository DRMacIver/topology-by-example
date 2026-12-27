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
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# The `ℵ₂`-chain condition

Under GCH the poset of left-separated bases has the `ℵ₂`-chain condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `leftSepBasePoset M` satisfies the `ℵ₂`-chain condition under `GCHIn M`. -/
theorem leftSepBasePoset_aleph2_cc (hGCH : GCHIn M) : HasAleph2CC M (leftSepBasePoset M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  intro A hAM hAnti
  have hASub := hAnti.1
  have hAntichain := hAnti.2
  -- Apply `exists_leftSepBase_reflection_chain` to `Pred p α n := p ∈ A ∧ α ∈ Dom(p) ∧ n = ∅`.
  let Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun p α n =>
    p ∈ A ∧ n = ∅ ∧ ∃ D ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ leftSepBaseSpace M,
      ∃ B2 ∈ leftSepBaseSpace M, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ α ∈ D
  have hPredDef : Definable3 M Pred := by
    have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hD := (Delta0Pred.mem_const hAM 0).toDefinable.and
      ((Delta0Pred.eq_const (TransitiveModel.empty_mem M) 2).toDefinable.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
             ((PureDelta0.mem 4 2).toDefinablePred (M := M)))))))
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred]
  obtain ⟨γStar, hγStar2, hRefl⟩ := exists_leftSepBase_reflection_chain hGCH hPredDef
  -- Only `≤ ℵ₁` conditions in `P` have `Dom(p) ⊆ γStar`, and `A` CANNOT contain any `q` with
  -- `∃ β ∈ Dq, β ∉ γStar` (by reflection + simple amalgamation).
  have hγStarM : γStar ∈ M := hT h2M hγStar2
  have hReg1 := isRegularCardinalIn_cardSuccIn (M := M) hW (isCardinalIn_alephNatIn 0) (fun _ h =>
    h)
  have hγStar1 : HasInjectionIn M γStar (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hγStar2
  have h1Prod : HasInjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hComb : ∀ {X Y : ZFSet.{u}}, X ∈ M → Y ∈ M →
      HasInjectionIn M X (aleph1In M) → HasInjectionIn M Y (aleph1In M) →
      HasInjectionIn M (ZFSet.prod X Y) (aleph1In M) := fun {X Y} hXM hYM hX hY =>
    hasInjectionIn_trans (TransitiveModel.prod_mem hXM hYM) (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hXM hYM h1M h1M hX hY) h1Prod
  have hCntγM : cntSubsetsIn M γStar ∈ M := cntSubsetsIn_mem hγStarM
  have hCntγ1 : HasInjectionIn M (cntSubsetsIn M γStar) (aleph1In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h1M hReg1.1 hReg1.2 hγStarM hγStar1
  let BAmb := cntSubsetsIn M (ZFSet.prod (ZFSet.prod γStar ZFSet.omega) (cntSubsetsIn M γStar))
  have hBAmbM : BAmb ∈ M := cntSubsetsIn_mem
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem hγStarM hW) hCntγM)
  have hBAmb1 : HasInjectionIn M BAmb (aleph1In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h1M hReg1.1 hReg1.2
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hγStarM hW) hCntγM)
      (hComb (TransitiveModel.prod_mem hγStarM hW) hCntγM
        (hComb hγStarM hW hγStar1 (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))) hCntγ1)
  let SmallP := ZFSet.prod (cntSubsetsIn M γStar) (ZFSet.prod BAmb BAmb)
  have hSmallPM : SmallP ∈ M :=
    TransitiveModel.prod_mem hCntγM (TransitiveModel.prod_mem hBAmbM hBAmbM)
  have hSmallP1 : HasInjectionIn M SmallP (aleph1In M) :=
    hComb hCntγM (TransitiveModel.prod_mem hBAmbM hBAmbM) hCntγ1 (hComb hBAmbM hBAmbM hBAmb1 hBAmb1)
  have hNoOut : ∀ q ∈ A, ∀ Dq Bq1 Bq2, q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) →
      IsLeftSepBaseCond M Dq Bq1 Bq2 → ∀ β ∈ Dq, β ∈ γStar := by
    intro q hqA Dq Bq1 Bq2 hqEq hCQ β hβDq
    by_contra hβNStar
    subst hqEq
    have hPrQ : Pred (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) β ∅ :=
      ⟨hqA, rfl, Dq, hCQ.1,
        Bq1, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
        Bq2, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hβDq⟩
    obtain ⟨Dp, Bp1, Bp2, α, φ, hCP, hDpStar, hPrP, _, _, _, hφBij,
      hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, _⟩ :=
      hRefl Dq Bq1 Bq2 β ∅ hCQ hβDq hβNStar ZFSet.omega_zero hPrQ
    have hpA : ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∈ A := hPrP.1
    have hpNeq : ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ≠ ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) :=
      fun hEq => by
      have hDEq := (ZFSet.pair_inj.mp hEq).1
      exact hβNStar (hDpStar (hDEq ▸ hβDq))
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, _, _⟩ := leftSepBase_amalgamate hCP hCQ h0M h0M h0M h0M
      hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2 (Or.inl ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩)
    exact hAntichain _ hpA _ hqA hpNeq ⟨_, hrP, hrLeP, hrLeQ⟩
  have hASubSmall : A ⊆ SmallP := fun q hqA => by
    obtain ⟨Dq, Bq1, Bq2, rfl, hCQ⟩ := mem_leftSepBasePoset_P.mp (hASub hqA)
    have hDqSubγ : Dq ⊆ γStar := fun β hβ => hNoOut _ hqA Dq Bq1 Bq2 rfl hCQ β hβ
    obtain ⟨hDqM, _, hDqCnt⟩ := (mem_cntSubsetsIn h2M).mp hCQ.1
    have hDqIn : Dq ∈ cntSubsetsIn M γStar := (mem_cntSubsetsIn hγStarM).mpr ⟨hDqM, hDqSubγ, hDqCnt⟩
    have hBaseIn : ∀ {B : ZFSet.{u}}, B ∈ M →
        ZFSet.IsFunc (ZFSet.prod Dq ZFSet.omega) (TransitiveModel.powersetIn M Dq) B → B ∈ BAmb :=
          by
      intro B hBM' hBF
      refine (mem_cntSubsetsIn (TransitiveModel.prod_mem
        (TransitiveModel.prod_mem hγStarM hW) hCntγM)).mpr
        ⟨hBM', fun pr hpr => ?_, ?_⟩
      · obtain ⟨p1, hp1, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBF.1 hpr)
        obtain ⟨α, hα, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
        obtain ⟨hUM', hUSub⟩ := (TransitiveModel.mem_powersetIn hDqM).mp hU
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hDqSubγ hα, hk⟩,
          (mem_cntSubsetsIn hγStarM).mpr ⟨hUM', fun z hz => hDqSubγ (hUSub hz),
            isCountableIn_of_subset hUM' hDqM hUSub hDqCnt⟩⟩
      · have hDWM := TransitiveModel.prod_mem hDqM hW
        have hDWCnt : IsCountableIn M (ZFSet.prod Dq ZFSet.omega) :=
          hasInjectionIn_trans hDWM (TransitiveModel.prod_mem hW hW) hW
            (hasInjectionIn_prod_map hDqM hW hW hW hDqCnt (hasInjectionIn_refl hW))
            hasInjectionIn_omega_prod_omega
        let proj := ZFSet.sep (fun z => ∃ p1 ∈ ZFSet.prod Dq ZFSet.omega,
            ∃ U ∈ TransitiveModel.powersetIn M Dq, ZFSet.pair p1 U ∈ B ∧
            z = ZFSet.pair (ZFSet.pair p1 U) p1) (ZFSet.prod B (ZFSet.prod Dq ZFSet.omega))
        have hProjM : proj ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ p1 ∈ ρ 1, ∃ U ∈ ρ 2, ∃ pr ∈ ρ 3, pr = ZFSet.pair p1 U ∧ ρ 0 = ZFSet.pair pr p1) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
              ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 0 2 3))))
          have hD1 := hRaw.toDefinable1 (M := M)
            [ZFSet.prod Dq ZFSet.omega, TransitiveModel.powersetIn M Dq, B] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl
            · exact hDWM
            · exact TransitiveModel.powersetIn_mem hDqM
            · exact hBM')
          refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
            (TransitiveModel.prod_mem hBM' hDWM)
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun p1 => and_congr_right fun _ => exists_congr fun U =>
            and_congr_right fun _ => ⟨fun ⟨pr, hpr, hE, h0⟩ => ⟨hE ▸ hpr, hE ▸ h0⟩,
              fun ⟨hpr, h0⟩ => ⟨ZFSet.pair p1 U, hpr, rfl, h0⟩⟩
        have hProjInj : IsInjection B (ZFSet.prod Dq ZFSet.omega) proj :=
          ⟨⟨ZFSet.sep_subset, fun pr hpr => by
            obtain ⟨p1, hp1, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBF.1 hpr)
            refine ⟨p1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hp1⟩,
              p1, hp1, U, hU, hpr, rfl⟩, fun p' hp' => ?_⟩
            obtain ⟨_, p2, _, U2, _, _, hE⟩ := ZFSet.mem_sep.mp hp'
            obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
            exact (ZFSet.pair_inj.mp hPr).1.symm⟩,
           fun pr1 _ pr2 _ p1 _ h1 h2 => by
            obtain ⟨_, a1, _, U1, _, hIn1, hE1⟩ := ZFSet.mem_sep.mp h1
            obtain ⟨_, a2, _, U2, _, hIn2, hE2⟩ := ZFSet.mem_sep.mp h2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
            rw [(isFunction_of_isFunc hBF).2 p1 U1 U2 hIn1 hIn2]⟩
        exact isCountableIn_of_hasInjectionIn hBM' hDWM ⟨proj, hProjM, hProjInj⟩ hDWCnt
    exact ZFSet.pair_mem_prod.mpr ⟨hDqIn, ZFSet.pair_mem_prod.mpr
      ⟨hBaseIn hCQ.2.1 hCQ.2.2.2.1.1, hBaseIn hCQ.2.2.1 hCQ.2.2.2.2.1⟩⟩
  exact hasInjectionIn_trans hAM hSmallPM h1M (hasInjectionIn_of_subset hAM hASubSmall) hSmallP1

end

end TopologyByExample.Forcing

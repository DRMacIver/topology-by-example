/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Stages
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# The size and the chain condition of the iteration

Let `κ` be supercompact in `M`, and let the iteration be guided by a function from `κ` to `V_κ`.
Then the stages before `κ` lie in `V_κ`, and the iteration has size at most `κ` and the `κ`-chain
condition in `M`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- When `κ` is supercompact in `M` and `f : κ → V_κ^M`, every proper initial stage `(P_α, le_α)`
(`α ∈ κ`) belongs to `V_κ^M`. -/
theorem pfaIter_stage_mem_vStageIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    ∀ α ∈ κ, csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∈ vStageIn M.carrier κ ∧
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∈ vStageIn M.carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκCard : IsCardinalIn M.carrier κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hακ
    have hαM : α ∈ M.carrier := hTrans hκM hακ
    have hαV : α ∈ vStageIn M.carrier κ :=
      (mem_vStageIn_iff hκM hκOrd).mpr ⟨hαM, ZFSet.rank_lt_of_mem hακ⟩
    -- First show `U_α := ⋃ { stageB β P_β le_β | β ∈ α } ∈ vStageIn M κ`.
    let gr := wfRecGraph (csIterStep M spec) α
    have hgrM : gr ∈ M.carrier :=
      wfRecGraph_mem (fun _ ha _ hr => csIterStep_mem spec ha hr) (definable3_csIterStep spec) hαM
    have hgrFn : IsFunction gr :=
      ⟨fun pr hpr => let ⟨β, _, hEq⟩ := mem_wfRecGraph.mp hpr; ⟨β, _, hEq⟩,
       fun x y₁ y₂ h1 h2 => by
         obtain ⟨_, _, hE1⟩ := mem_wfRecGraph.mp h1
         obtain ⟨_, _, hE2⟩ := mem_wfRecGraph.mp h2
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
         obtain ⟨hEqX, hEqY⟩ := ZFSet.pair_inj.mp hE2
         rw [hEqY, hEqX]⟩
    obtain ⟨U, hUM, hUSpec⟩ := exists_csIterStepU spec hαM hgrM
    -- Build `Fam := { stageB β P_β le_β | β ∈ α } ⊆ V_κ^M`, show `|Fam| ≤ |α| < κ`, hence
    -- `Fam ∈ V_κ^M`, hence `U = ⋃ Fam ∈ V_κ^M`.
    have hNe := TransitiveModel.nonempty (M := M.carrier)
    have hStageBAtDef : Definable2 M.carrier (fun β B =>
        ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
          ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ) :=
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        (((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hgrM 3 0).toDefinable).and
          (spec.stageB_def.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 4)))))).of_iff
        fun ρ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          refine exists_congr fun Pβ => and_congr_right fun h1 =>
            exists_congr fun leβ => and_congr_right fun h2 => ?_
          exact ⟨fun ⟨pr, _, ⟨hEqPr, hIn⟩, hEq⟩ => ⟨hEqPr ▸ hIn, hEq⟩,
            fun ⟨hIn, hEq⟩ => ⟨ZFSet.pair Pβ leβ, TransitiveModel.pair_mem h1 h2, ⟨rfl, hIn⟩, hEq⟩⟩
    let Fam := ZFSet.sep (fun B => ∃ β ∈ α, ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
        ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ)
      (TransitiveModel.powersetIn M.carrier U)
    have hFamM : Fam ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hαM hStageBAtDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem hUM)
    have hBAtV : ∀ β ∈ α,
        spec.stageB β (csIterP M spec β) (csIterLe M spec β) ∈ vStageIn M.carrier κ := by
      intro β hβα
      have hβκ : β ∈ κ := hκOrd.isTransitive.mem_trans hβα hακ
      have hPV : csIterP M spec β ∈ vStageIn M.carrier κ := (ih β hβα hβκ).1
      by_cases hG : PFAStageGood M.carrier f β (csIterP M spec β) (csIterLe M spec β)
      · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
        rw [show spec.stageB β _ _ = insert Qone (niceNamePool M.carrier (csIterP M spec β) QP)
          from (pfaStageGood_eq hfFn hMem hGood).2.2.2]
        have htV : ZFSet.pair (ZFSet.pair QP Qle) Qone ∈ vStageIn M.carrier κ :=
          (ZFSet.pair_mem_prod.mp (hfFunc.1 hMem)).2
        have hwV : ZFSet.pair QP Qle ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd htV (ZFSet.mem_pair.mpr (Or.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
        have hQPV : QP ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd hwV (ZFSet.mem_pair.mpr (Or.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
        have hQoneV : Qone ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd htV (ZFSet.mem_pair.mpr (Or.inr rfl)))
            (ZFSet.mem_pair.mpr (Or.inr rfl))
        exact insert_mem_vStageIn hκM hWκ hκCard hQoneV
          (niceNamePool_mem_vStageIn hκM hWκ hκCard hPV hQPV)
      · rw [show spec.stageB β _ _ = trivB from (pfaStageNotGood_eq hG).2.2.2]
        exact singleton_mem_vStageIn hκM hWκ hκCard (empty_mem_vStageIn hκM hWκ hκOrd)
    have hGrEq : ∀ β ∈ α, ∀ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr →
        Pβ = csIterP M spec β ∧ leβ = csIterLe M spec β := by
      intro β _ Pβ leβ hIn
      obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hIn
      obtain ⟨rfl, hPrEq⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.pair_inj.mp (hPrEq.trans (wfRec_csIterStep M spec β))
    have hFamSubV : Fam ⊆ vStageIn M.carrier κ := fun B hB => by
      obtain ⟨_, β, hβα, Pβ, _, leβ, _, hIn, rfl⟩ := ZFSet.mem_sep.mp hB
      obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ leβ hIn
      exact hBAtV β hβα
    have hFamSmall : ∃ μ ∈ κ, HasInjectionIn M.carrier Fam μ := by
      let g := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ B ∈ Fam, pr = ZFSet.pair β B ∧
          ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
            ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ)
        (ZFSet.prod α Fam)
      have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hαM (DefinablePred.bex_const hTrans hFamM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hStageBAtDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hαM hFamM)
      have hSurj : HasSurjectionIn M.carrier α Fam := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun β hβα => ?_⟩, fun B hB => ?_⟩
        · have hβM := hTrans hαM hβα
          have hPβM := csIterP_mem spec hβM
          have hLeβM := csIterLe_mem spec hβM
          have hGrIn : ZFSet.pair β (ZFSet.pair (csIterP M spec β) (csIterLe M spec β)) ∈ gr :=
            (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβα, rfl, rfl⟩
          let Bβ := spec.stageB β (csIterP M spec β) (csIterLe M spec β)
          have hBβM : Bβ ∈ M.carrier := spec.stageB_mem β _ _ hβM hPβM hLeβM
          have hBβSubU : Bβ ⊆ U := fun x hx =>
            (hUSpec x).mpr ⟨hgrFn, β, hβα, _, _, hGrIn, hx⟩
          have hBβFam : Bβ ∈ Fam := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hUM).mpr ⟨hBβM, hBβSubU⟩,
             β, hβα, _, hPβM, _, hLeβM, hGrIn, rfl⟩
          refine ⟨Bβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hBβFam⟩,
            β, hβα, Bβ, hBβFam, rfl, _, hPβM, _, hLeβM, hGrIn, rfl⟩, fun B' hB' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, Pβ', _, leβ', _, hIn', hEq'⟩ := ZFSet.mem_sep.mp hB'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ' leβ' hIn'
          exact hEq'
        · obtain ⟨_, β, hβα, Pβ, h1, leβ, h2, hIn, hEq⟩ := ZFSet.mem_sep.mp hB
          exact ⟨β, hβα, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hB⟩, β, hβα, B, hB, rfl, Pβ, h1, leβ, h2, hIn, hEq⟩⟩
      exact ⟨α, hακ, hasInjectionIn_of_hasSurjectionIn hFamM hαM hSurj⟩
    have hFamV : Fam ∈ vStageIn M.carrier κ :=
      mem_vStageIn_of_subset_and_small hκM hWκ hκReg hFamM hFamSubV hFamSmall
    have hUSubUnion : U ⊆ ZFSet.sUnion Fam := fun x hxU => by
      obtain ⟨_, β, hβα, Pβ, leβ, hIn, hxB⟩ := (hUSpec x).mp hxU
      obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ leβ hIn
      have hβM := hTrans hαM hβα
      have hPβM := csIterP_mem spec hβM
      have hLeβM := csIterLe_mem spec hβM
      have hBSubU : spec.stageB β (csIterP M spec β) (csIterLe M spec β) ⊆ U := fun z hz =>
        (hUSpec z).mpr ⟨hgrFn, β, hβα, _, _, hIn, hz⟩
      exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hUM).mpr
          ⟨spec.stageB_mem β _ _ hβM hPβM hLeβM, hBSubU⟩,
         β, hβα, _, hPβM, _, hLeβM, hIn, rfl⟩, hxB⟩
    have hUV : U ∈ vStageIn M.carrier κ := by
      obtain ⟨_, hFamRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hFamV
      refine (mem_vStageIn_iff hκM hκOrd).mpr ⟨hUM, lt_of_le_of_lt
        (ZFSet.rank_le_iff.mpr fun x hxU => ?_) hFamRk⟩
      obtain ⟨B, hBFam, hxB⟩ := ZFSet.mem_sUnion.mp (hUSubUnion hxU)
      exact (ZFSet.rank_lt_of_mem hxB).trans (ZFSet.rank_lt_of_mem hBFam)
    have hPSub : csIterP M spec α ⊆ TransitiveModel.powersetIn M.carrier (ZFSet.prod α U) := by
      intro p hp
      obtain ⟨hpM, hpFn, hDomSub, _, hCoords⟩ := (mem_csIterP_raw spec hαM).mp hp
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hαM hUM)).mpr
        ⟨hpM, fun pr hpr => ?_⟩
      obtain ⟨β, τ, rfl⟩ := hpFn.1 pr hpr
      have hβd : β ∈ dom p := mem_dom.mpr ⟨τ, hpr⟩
      have hβα : β ∈ α := hDomSub hβd
      have hτEq : τ = apply p β := (apply_eq_of_mem hpFn hpr).symm
      have hτB := (hCoords β hβd).1
      have hGrIn : ZFSet.pair β (ZFSet.pair (csIterP M spec β) (csIterLe M spec β)) ∈ gr :=
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβα, rfl, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨hβα, (hUSpec τ).mpr
        ⟨hgrFn, β, hβα, _, _, hGrIn, hτEq ▸ hτB⟩⟩
    have hPV : csIterP M spec α ∈ vStageIn M.carrier κ :=
      subset_mem_vStageIn hκM hκCard (csIterP_mem spec hαM) hPSub
        (powersetIn_mem_vStageIn hκM hWκ hκCard (prod_mem_vStageIn hκM hWκ hκCard hαV hUV))
    have hLeSub : csIterLe M spec α ⊆ ZFSet.prod (csIterP M spec α) (csIterP M spec α) := by
      unfold csIterLe csIterStepLe; exact ZFSet.sep_subset
    have hLeV : csIterLe M spec α ∈ vStageIn M.carrier κ :=
      subset_mem_vStageIn hκM hκCard (csIterLe_mem spec hαM) hLeSub
        (prod_mem_vStageIn hκM hWκ hκCard hPV hPV)
    exact ⟨hPV, hLeV⟩

/-- Every supercompact cardinal `κ` in `M` satisfies `ω₁^M ∈ κ`. -/
theorem aleph1In_mem_of_isSupercompactIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) : aleph1In M ∈ κ := by
  obtain ⟨γ, hγκ, hPowInj⟩ :=
    (isStronglyInaccessibleIn_of_isSupercompactIn hSC).2.1 ZFSet.omega.{u} hSC.2.1
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hSC.2.2.1.1.1 with
    hlt | hEq | hgt
  · exact hlt
  · exfalso
    have hγCnt : IsCountableIn M γ := isCountableIn_of_mem_aleph1In (hEq ▸ hγκ)
    exact not_isCountableIn_powersetIn_omega (isCountableIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.trans hSC.1 hγκ) hPowInj hγCnt)
  · exfalso
    have hγCnt : IsCountableIn M γ :=
      isCountableIn_of_mem_aleph1In (isOrdinal_aleph1In.isTransitive.mem_trans hγκ hgt)
    exact not_isCountableIn_powersetIn_omega (isCountableIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.trans hSC.1 hγκ) hPowInj hγCnt)

/-- The length-`κ` Laver-guided CS iteration `pfaIterPoset` has the `κ`-chain condition. -/
theorem pfaIterPoset_hasKappaCC (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    HasKappaCC M.carrier (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκM : κ ∈ M.carrier := hSC.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  have h1κ : aleph1In M.carrier ∈ κ := aleph1In_mem_of_isSupercompactIn hSC
  refine csIter_hasKappaCC_of_inaccessible (pfaIterSpec M hκM hκOrd hfM) hκReg h1κ fun α hακ => ?_
  have hPV := (pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ).1
  obtain ⟨hPM, hPRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hPV
  let β := (csIterP M (pfaIterSpec M hκM hκOrd hfM) α).rank.toZFSet
  have hβκ : β ∈ κ := by
    rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨_, hPRk, rfl⟩
  have hβM : β ∈ M.carrier := hTrans hκM hβκ
  have hβOrd : ZFSet.IsOrdinal β := hκOrd.mem hβκ
  have hSubV : csIterP M (pfaIterSpec M hκM hκOrd hfM) α ⊆ vStageIn M.carrier β := fun x hx =>
    (mem_vStageIn_iff hβM hβOrd).mpr
      ⟨hTrans hPM hx, by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hx⟩
  obtain ⟨μ, hμκ, hVInj⟩ := exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hβκ
  exact ⟨μ, hμκ, hasInjectionIn_trans hPM (vStageIn_mem hβM) (hTrans hκM hμκ)
    (hasInjectionIn_of_subset hPM hSubV) hVInj⟩

/-- Every condition `p ∈ (pfaIterPoset M κ f).P` lies in `V_κ^M` (hence is fixed by every
ultrapower embedding `j_U`). -/
theorem pfaIterPoset_subset_vStageIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P ⊆ vStageIn M.carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro p hp
  obtain ⟨hpM, hpFn, hDomSub, hDomCnt, hCoords⟩ :=
    (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp hp
  obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
    ⟨ZFSet.omega.{u}, hWκ, hDomCnt⟩
  have hpα : p ∈ csIterP M spec α :=
    (mem_csIterP spec (ZFSet.mem_insert_of_mem κ hακ)).mpr
      ⟨hpM, hpFn, fun β hβd => hαBd β hβd, hDomCnt,
       fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
  exact vStageIn_trans hκM hκOrd (pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ).1 hpα

/-- The forcing poset `(pfaIterPoset M κ f).P` has size `≤ κ` inside `M`. -/
theorem hasInjectionIn_pfaIterPoset_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    HasInjectionIn M.carrier (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P κ :=
  haveI : TransitiveModel M.carrier := M.model
  hasInjectionIn_trans (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P_mem (vStageIn_mem hSC.1) hSC.1
    (hasInjectionIn_of_subset (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P_mem
      (pfaIterPoset_subset_vStageIn M hSC hfM hfFunc))
    (hasInjectionIn_vStageIn_kappa_of_isSupercompactIn hSC)

end

end TopologyByExample.Forcing

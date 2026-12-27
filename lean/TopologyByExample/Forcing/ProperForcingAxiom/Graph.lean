/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.PairFormula
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.StageFormulas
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
# The iteration as a definable sequence

A formula which determines the sequence of all stages of the iteration.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Clause P of `isPfaIterGraphF`: at env `0=leα, 1=Pα, 2=α, 3=κ, 4=f, 5=g, 6=trivB, 7=trivQP,
8=trivQle, 9=ω`, expresses `Pα = csIterP M spec α` given `g` on `< α`. -/
def ZFFormula.isPfaIterPClauseF : ZFFormula :=
  .all ((ZFFormula.mem 0 2).iff
    (.and (isFunctionF 0)
      (.ex (.and (isDomF 1 0)
        (.and (subset 0 4)
          (.and (hasInjectionF 0 11)
            (ball 0 (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (isPair 6 5 0) (pairMemF 7 0 15)))
                (.and (pairMemF 6 3 8)
                  (.and (isRestrictF 8 6 2)
                    (.and (isPfaStageBF 13 6 5 4 1 15)
                      (.and (isPfaStageQPF 13 6 5 4 0 16)
                        (.and (ZFFormula.mem 3 1)
                          (forcesMemF 5 4 2 3 0))))))))))))))))))))

/-- Clause Le of `isPfaIterGraphF`: at env `0=leα, 1=Pα, 2=α, 3=κ, 4=f, 5=g, 6=trivB, 7=trivQP,
8=trivQle, 9=ω`, expresses `leα = csIterLe M spec α` given `Pα = csIterP M spec α` and `g` on
`< α`. -/
def ZFFormula.isPfaIterLeClauseF : ZFFormula :=
  .all ((ZFFormula.mem 0 1).iff
    (bex 2 (bex 3 (.and (isPair 1 0 2)
      (.ex (.and (isDomF 2 0)
        (.ex (.and (isDomF 2 0)
          (.and (subset 0 1)
            (ball 0 (.ex (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (isPair 7 6 0) (pairMemF 8 0 19)))
                (.and (pairMemF 7 4 11)
                  (.and (pairMemF 7 3 10)
                    (.and (isRestrictF 11 7 2)
                      (.and (isOpairName0F 4 3 1)
                        (.and (isPfaStageQleF 17 7 6 5 0 21)
                          (forcesMemF 6 5 2 1 0))))))))))))))))))))))))

/-- First-order formula characterizing the PFA iteration graph `g` on `insert κ κ`:
variables are `0=κ, 1=f, 2=g, 3=trivB, 4=trivQP, 5=trivQle, 6=ω`. -/
def ZFFormula.isPfaIterGraphF : ZFFormula :=
  .and (isFunctionF 2)
    (.and (.ex (.and (isDomF 3 0)
        (.all ((ZFFormula.mem 0 1).iff (.or (.eq 0 2) (.mem 0 2))))))
      (.all (ZFFormula.imp (.or (.eq 0 1) (.mem 0 1))
        (.ex (.ex (.and (.ex (.and (isPair 2 1 0) (pairMemF 3 0 6)))
          (.and isPfaIterPClauseF isPfaIterLeClauseF)))))))

/-- The graph `g_M = { (α, (csIterP M spec α, csIterLe M spec α)) | α ∈ insert κ κ } ∈ M`. -/
def pfaIterFullGraph (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) : ZFSet.{u} :=
  let spec := pfaIterSpec M hκM hκOrd hfM
  insert (ZFSet.pair κ (ZFSet.pair (csIterP M spec κ) (csIterLe M spec κ)))
    (wfRecGraph (csIterStep M spec) κ)

theorem pfaIterFullGraph_mem (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    pfaIterFullGraph M hκM hκOrd hfM ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  let spec := pfaIterSpec M hκM hκOrd hfM
  exact TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hκM
      (TransitiveModel.pair_mem (csIterP_mem spec hκM) (csIterLe_mem spec hκM)))
    (wfRecGraph_mem (fun _ ha _ hr => csIterStep_mem spec ha hr) (definable3_csIterStep spec) hκM)

theorem mem_pfaIterFullGraph {M : CTM.{u}} {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) {pr : ZFSet.{u}} :
    pr ∈ pfaIterFullGraph M hκM hκOrd hfM ↔
      ∃ α ∈ insert κ κ, pr = ZFSet.pair α
        (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) α)
          (csIterLe M (pfaIterSpec M hκM hκOrd hfM) α)) := by
  unfold pfaIterFullGraph
  rw [ZFSet.mem_insert_iff, mem_wfRecGraph]
  constructor
  · rintro (rfl | ⟨α, hακ, rfl⟩)
    · exact ⟨κ, ZFSet.mem_insert κ κ, rfl⟩
    · exact ⟨α, ZFSet.mem_insert_of_mem κ hακ, congrArg (ZFSet.pair α) (wfRec_csIterStep M _ α)⟩
  · rintro ⟨α, hα, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
    · exact Or.inl rfl
    · exact Or.inr ⟨α, hακ, (congrArg (ZFSet.pair α) (wfRec_csIterStep M _ α)).symm⟩

private theorem realize_isPfaIterPClauseF (M : CTM.{u}) {κ f g α Pα leα : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    (hgM : g ∈ M.carrier) (hgFn : IsFunction g)
    (hα : α ∈ insert κ κ) (hPαM : Pα ∈ M.carrier)
    (hgLt : ∀ β ∈ α, ZFSet.pair β (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) β)
      (csIterLe M (pfaIterSpec M hκM hκOrd hfM) β)) ∈ g) :
    Realize M.carrier ZFFormula.isPfaIterPClauseF
      (envCons leα (envCons Pα (envCons α (envCons κ (envCons f (envCons g
        (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅))))))))))) ↔
      Pα = csIterP M (pfaIterSpec M hκM hκOrd hfM) α := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  have hαM : α ∈ M.carrier := csIter_mem_M spec hα
  unfold ZFFormula.isPfaIterPClauseF
  rw [realize_all]
  have hOne : ∀ p ∈ M.carrier,
      Realize M.carrier (.and (ZFFormula.isFunctionF 0)
        (.ex (.and (ZFFormula.isDomF 1 0) (.and (ZFFormula.subset 0 4)
          (.and (ZFFormula.hasInjectionF 0 11) (ZFFormula.ball 0
            (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (ZFFormula.isPair 6 5 0) (ZFFormula.pairMemF 7 0 15)))
                (.and (ZFFormula.pairMemF 6 3 8) (.and (ZFFormula.isRestrictF 8 6 2)
                  (.and (ZFFormula.isPfaStageBF 13 6 5 4 1 15)
                    (.and (ZFFormula.isPfaStageQPF 13 6 5 4 0 16)
                      (.and (ZFFormula.mem 3 1) (ZFFormula.forcesMemF 5 4 2 3 0)))))))))))))))))))
        (envCons p (envCons leα (envCons Pα (envCons α (envCons κ (envCons f (envCons g
          (envCons trivB (envCons trivQP (envCons trivQle
            (envCons ZFSet.omega.{u} (fun _ => ∅)))))))))))) ↔
        p ∈ csIterP M spec α := by
    intro p hpM
    rw [realize_and, realize_isFunctionF hpM, realize_ex,
      show (p ∈ csIterP M spec α) ↔ p ∈ (csIterPoset M spec hα).P from Iff.rfl, mem_csIterP spec hα]
    constructor
    · rintro ⟨hpFn, d, hdM, hR⟩
      rw [realize_and, realize_isDomF hpM hdM, realize_and, realize_subset hT hdM, realize_and,
        realize_hasInjectionF hT hdM TransitiveModel.omega_mem,
        realize_ball_of_transitive hT hdM] at hR
      obtain ⟨hdEq, hDomSub, hDomCnt, hAllβ⟩ := hR
      simp only [envCons_zero, envCons_succ] at hdEq hDomSub hDomCnt; subst hdEq
      refine ⟨hpM, hpFn, hDomSub, hDomCnt, fun β hβα hβd => ?_⟩
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hC := hAllβ β hβd; simp only [realize_ex, realize_and] at hC
      obtain ⟨Pβ, hPβM, leβ, hLeβM, τ, hτM, r, hrM, Bβ, hBM, QPβ, hQPM,
        ⟨w, hwM, hwP, hwG⟩, hβτ, hrEq, hBEq, hQPEq, hτB, hFM⟩ := hC
      have hwP' : w = ZFSet.pair Pβ leβ := (realize_isPair hT hwM).mp hwP
      have hEqG := hgFn.2 β w _ ((realize_pairMemF hgM).mp hwG) (hgLt β hβα)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hwP'.symm.trans hEqG)
      have hβτ' : ZFSet.pair β τ ∈ p := by
        rw [realize_pairMemF (by simpa using hpM)] at hβτ; exact hβτ
      have hτApp : τ = apply p β := (apply_eq_of_mem hpFn hβτ').symm
      have hrEq' : r = restrict p β :=
        (realize_isRestrictF (by simpa using hpM) (by simpa using hβM) (by simpa using hrM)).mp hrEq
      have hBEq' : Bβ = spec.stageB β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageBF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa only [envCons_succ, envCons_zero] using hBM) rfl).mp hBEq
      have hQPEq' : QPβ = spec.stageQP β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageQPF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa only [envCons_zero] using hQPM) rfl).mp hQPEq
      have hFM' := (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl
        (by simpa using hτM) (by simpa using hQPM)).mp hFM
      dsimp only
      rw [csIterStageQ_B, csIterStageQ_QP, ← hτApp, ← hrEq', ← hBEq', ← hQPEq']
      exact ⟨hτB, hFM'⟩
    · rintro ⟨_, hpFn, hDomSub, hDomCnt, hCoords⟩
      refine ⟨hpFn, dom p, dom_mem hpM, ?_⟩
      rw [realize_and, realize_isDomF hpM (dom_mem hpM), realize_and,
        realize_subset hT (dom_mem hpM), realize_and,
        realize_hasInjectionF hT (dom_mem hpM) TransitiveModel.omega_mem,
        realize_ball_of_transitive hT (dom_mem hpM)]
      refine ⟨rfl, hDomSub, hDomCnt, fun β hβd => ?_⟩
      have hβα : β ∈ α := hDomSub hβd
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hPβM := csIterP_mem spec hβM; have hLeβM := csIterLe_mem spec hβM
      have hτM := apply_mem hpM hβM; have hrM := restrict_mem hpM hβM
      have hBM := spec.stageB_mem β _ _ hβM hPβM hLeβM
      have hQPM := spec.stageQP_mem β _ _ hβM hPβM hLeβM
      obtain ⟨hτB, hFM⟩ := hCoords β hβα hβd
      rw [csIterStageQ_B] at hτB; rw [csIterStageQ_QP] at hFM
      simp only [realize_ex]
      refine ⟨csIterP M spec β, hPβM, csIterLe M spec β, hLeβM, apply p β, hτM,
        restrict p β, hrM, spec.stageB β (csIterP M spec β) (csIterLe M spec β), hBM,
        spec.stageQP β (csIterP M spec β) (csIterLe M spec β), hQPM, ?_⟩
      simp only [realize_and]
      refine ⟨?_, (realize_pairMemF hpM).mpr (pair_apply_mem hpFn hβd),
        (realize_isRestrictF hpM hβM hrM).mpr rfl,
        (realize_isPfaStageBF hfM hPβM hLeβM hBM rfl).mpr rfl,
        (realize_isPfaStageQPF hfM hPβM hLeβM hQPM rfl).mpr rfl,
        hτB, (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl hτM hQPM).mpr hFM⟩
      rw [realize_ex]
      exact ⟨ZFSet.pair (csIterP M spec β) (csIterLe M spec β),
        TransitiveModel.pair_mem hPβM hLeβM,
        (realize_isPair hT (TransitiveModel.pair_mem hPβM hLeβM)).mpr rfl,
        (realize_pairMemF hgM).mpr (hgLt β hβα)⟩
  constructor
  · intro hall; ext p
    constructor
    · intro hp
      have h := hall p (hT hPαM hp); rw [realize_iff, realize_mem] at h
      exact (hOne p (hT hPαM hp)).mp (h.mp hp)
    · intro hp
      have h := hall p (hT (csIterP_mem spec hαM) hp); rw [realize_iff, realize_mem] at h
      exact h.mpr ((hOne p (hT (csIterP_mem spec hαM) hp)).mpr hp)
  · rintro rfl p hpM
    rw [realize_iff, realize_mem]; exact (hOne p hpM).symm

private theorem realize_isPfaIterLeClauseF (M : CTM.{u}) {κ f g α leα : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    (hgM : g ∈ M.carrier) (hgFn : IsFunction g)
    (hα : α ∈ insert κ κ) (hLeαM : leα ∈ M.carrier)
    (hgLt : ∀ β ∈ α, ZFSet.pair β (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) β)
      (csIterLe M (pfaIterSpec M hκM hκOrd hfM) β)) ∈ g) :
    Realize M.carrier ZFFormula.isPfaIterLeClauseF
      (envCons leα (envCons (csIterP M (pfaIterSpec M hκM hκOrd hfM) α) (envCons α
        (envCons κ (envCons f (envCons g (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅))))))))))) ↔
      leα = csIterLe M (pfaIterSpec M hκM hκOrd hfM) α := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  have hαM : α ∈ M.carrier := csIter_mem_M spec hα
  have hPαM : csIterP M spec α ∈ M.carrier := csIterP_mem spec hαM
  unfold ZFFormula.isPfaIterLeClauseF
  rw [realize_all]
  have hOne : ∀ pr ∈ M.carrier,
      Realize M.carrier (ZFFormula.bex 2 (ZFFormula.bex 3 (.and (ZFFormula.isPair 1 0 2)
        (.ex (.and (ZFFormula.isDomF 2 0) (.ex (.and (ZFFormula.isDomF 2 0)
          (.and (ZFFormula.subset 0 1) (ZFFormula.ball 0
            (.ex (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (ZFFormula.isPair 7 6 0) (ZFFormula.pairMemF 8 0 19)))
                (.and (ZFFormula.pairMemF 7 4 11) (.and (ZFFormula.pairMemF 7 3 10)
                  (.and (ZFFormula.isRestrictF 11 7 2) (.and (ZFFormula.isOpairName0F 4 3 1)
                    (.and (ZFFormula.isPfaStageQleF 17 7 6 5 0 21)
                      (ZFFormula.forcesMemF 6 5 2 1 0)))))))))))))))))))))))
        (envCons pr (envCons leα (envCons (csIterP M spec α) (envCons α (envCons κ (envCons f
          (envCons g (envCons trivB (envCons trivQP (envCons trivQle
            (envCons ZFSet.omega.{u} (fun _ => ∅)))))))))))) ↔
        pr ∈ csIterLe M spec α := by
    intro pr hprM
    rw [realize_bex_of_transitive hT hPαM]
    constructor
    · rintro ⟨p', hp', hR1⟩
      have hp'M := hT hPαM hp'
      rw [realize_bex_of_transitive hT hPαM] at hR1
      obtain ⟨p, hp, hR2⟩ := hR1
      have hpM := hT hPαM hp
      rw [realize_and, realize_isPair hT hprM, realize_ex] at hR2
      obtain ⟨hPrEq, dp', hdp'M, hR3⟩ := hR2
      simp only [envCons_zero, envCons_succ] at hPrEq; subst hPrEq
      rw [realize_and, realize_isDomF hp'M hdp'M, realize_ex] at hR3
      obtain ⟨hdp'Eq, dp, hdpM, hR4⟩ := hR3
      simp only [envCons_zero, envCons_succ] at hdp'Eq; subst hdp'Eq
      rw [realize_and, realize_isDomF hpM hdpM, realize_and, realize_subset hT hdpM,
        realize_ball_of_transitive hT hdpM] at hR4
      obtain ⟨hdpEq, hDomSub, hAllβ⟩ := hR4
      simp only [envCons_zero, envCons_succ] at hdpEq hDomSub; subst hdpEq
      refine (csIterPoset_le_iff spec hα).mpr ⟨hp', hp, hDomSub, fun β hβα hβd => ?_⟩
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hC := hAllβ β hβd; simp only [realize_ex, realize_and] at hC
      obtain ⟨Pβ, hPβM, leβ, hLeβM, τ', hτ'M, τ, hτM, r', hr'M, op, hopM, Qleβ, hQleM,
        ⟨w, hwM, hwP, hwG⟩, hβτ', hβτ, hr'Eq, hopEq, hQleEq, hFM⟩ := hC
      have hwP' : w = ZFSet.pair Pβ leβ := (realize_isPair hT hwM).mp hwP
      have hEqG := hgFn.2 β w _ ((realize_pairMemF hgM).mp hwG) (hgLt β hβα)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hwP'.symm.trans hEqG)
      have hτ'App : τ' = apply p' β := (apply_eq_of_mem ((mem_csIterP spec hα).mp hp').2.1
        ((realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hp'M)).mp hβτ')).symm
      have hτApp : τ = apply p β := (apply_eq_of_mem ((mem_csIterP spec hα).mp hp).2.1
        ((realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hpM)).mp hβτ)).symm
      have hr'Eq' : r' = restrict p' β :=
        (realize_isRestrictF (by simpa using hp'M) (by simpa using hβM) (by simpa using hr'M)).mp
          hr'Eq
      have hopEq' : op = opairName ∅ τ' τ :=
        (realize_isOpairName0F (by simpa using hτ'M) (by simpa using hτM) (by simpa using hopM)).mp
          hopEq
      have hQleEq' : Qleβ = spec.stageQle β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageQleF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa only [envCons_zero] using hQleM) rfl).mp hQleEq
      have hFM' := (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl
        (by simpa using hopM) (by simpa using hQleM)).mp hFM
      dsimp only
      rw [csIterStageQ_Qle, ← hτ'App, ← hτApp, ← hr'Eq', ← hopEq', ← hQleEq']
      exact hFM'
    · intro hprLe
      obtain ⟨p', hp', p, hp, rfl⟩ := ZFSet.mem_prod.mp ((csIterPoset M spec hα).le_subset hprLe)
      have hp'M := hT hPαM hp'; have hpM := hT hPαM hp
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff spec hα).mp hprLe
      refine ⟨p', hp', ?_⟩
      rw [realize_bex_of_transitive hT hPαM]; refine ⟨p, hp, ?_⟩
      rw [realize_and, realize_isPair hT hprM, realize_ex]
      refine ⟨rfl, dom p', dom_mem hp'M, ?_⟩
      rw [realize_and, realize_isDomF hp'M (dom_mem hp'M), realize_ex]
      refine ⟨rfl, dom p, dom_mem hpM, ?_⟩
      rw [realize_and, realize_isDomF hpM (dom_mem hpM), realize_and,
        realize_subset hT (dom_mem hpM), realize_ball_of_transitive hT (dom_mem hpM)]
      refine ⟨rfl, hDomSub, fun β hβd => ?_⟩
      have hβα : β ∈ α := ((mem_csIterP spec hα).mp hp).2.2.1 hβd
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hPβM := csIterP_mem spec hβM; have hLeβM := csIterLe_mem spec hβM
      have hτ'M := apply_mem hp'M hβM; have hτM := apply_mem hpM hβM
      have hr'M := restrict_mem hp'M hβM
      have hopM := opairName_mem (TransitiveModel.empty_mem M.carrier) hτ'M hτM
      have hQleM := spec.stageQle_mem β _ _ hβM hPβM hLeβM
      have hFM : ForcesMem (csIterPoset M spec hβIn) (restrict p' β)
          (opairName ∅ (apply p' β) (apply p β))
          (spec.stageQle β (csIterP M spec β) (csIterLe M spec β)) := by
        have h := hAllβ β hβα hβd; dsimp only at h; rwa [csIterStageQ_Qle] at h
      simp only [realize_ex]
      refine ⟨csIterP M spec β, hPβM, csIterLe M spec β, hLeβM, apply p' β, hτ'M,
        apply p β, hτM, restrict p' β, hr'M, opairName ∅ (apply p' β) (apply p β), hopM,
        spec.stageQle β (csIterP M spec β) (csIterLe M spec β), hQleM, ?_⟩
      simp only [realize_and]
      refine ⟨?_,
        (realize_pairMemF hp'M).mpr
          (pair_apply_mem ((mem_csIterP spec hα).mp hp').2.1 (hDomSub hβd)),
        (realize_pairMemF hpM).mpr (pair_apply_mem ((mem_csIterP spec hα).mp hp).2.1 hβd),
        (realize_isRestrictF hp'M hβM hr'M).mpr rfl,
        (realize_isOpairName0F hτ'M hτM hopM).mpr rfl,
        (realize_isPfaStageQleF hfM hPβM hLeβM hQleM rfl).mpr rfl,
        (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl hopM hQleM).mpr hFM⟩
      rw [realize_ex]
      exact ⟨ZFSet.pair (csIterP M spec β) (csIterLe M spec β),
        TransitiveModel.pair_mem hPβM hLeβM,
        (realize_isPair hT (TransitiveModel.pair_mem hPβM hLeβM)).mpr rfl,
        (realize_pairMemF hgM).mpr (hgLt β hβα)⟩
  constructor
  · intro hall; ext pr
    constructor
    · intro hpr
      have h := hall pr (hT hLeαM hpr); rw [realize_iff, realize_mem] at h
      exact (hOne pr (hT hLeαM hpr)).mp (h.mp hpr)
    · intro hpr
      have h := hall pr (hT (csIterLe_mem spec hαM) hpr); rw [realize_iff, realize_mem] at h
      exact h.mpr ((hOne pr (hT (csIterLe_mem spec hαM) hpr)).mpr hpr)
  · rintro rfl pr hprM
    rw [realize_iff, realize_mem]; exact (hOne pr hprM).symm

theorem realize_isPfaIterGraphF_self (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    Realize M.carrier ZFFormula.isPfaIterGraphF
      (envCons κ (envCons f (envCons (pfaIterFullGraph M hκM hκOrd hfM)
        (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅)))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  let g := pfaIterFullGraph M hκM hκOrd hfM
  have hgM : g ∈ M.carrier := pfaIterFullGraph_mem M hκM hκOrd hfM
  have hgFn : IsFunction g :=
    ⟨fun pr hpr => let ⟨α, _, hEq⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp hpr; ⟨α, _, hEq⟩,
     fun α y₁ y₂ h1 h2 => by
       obtain ⟨α₁, _, hE1⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp h1
       obtain ⟨α₂, _, hE2⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
       obtain ⟨hA, hY⟩ := ZFSet.pair_inj.mp hE2; rw [hY, hA]⟩
  have hDomG : dom g = insert κ κ := by
    ext α; rw [mem_dom, ZFSet.mem_insert_iff]
    exact ⟨fun ⟨_, hy⟩ => let ⟨_, hα', hEq⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp hy
        (ZFSet.pair_inj.mp hEq).1 ▸ ZFSet.mem_insert_iff.mp hα',
      fun hα => ⟨_, (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, ZFSet.mem_insert_iff.mpr hα, rfl⟩⟩⟩
  have hInG : ∀ α ∈ insert κ κ,
      ZFSet.pair α (ZFSet.pair (csIterP M spec α) (csIterLe M spec α)) ∈ g := fun α hα =>
    (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, hα, rfl⟩
  unfold ZFFormula.isPfaIterGraphF
  rw [realize_and, realize_isFunctionF hgM, realize_and, realize_ex, realize_all]
  refine ⟨hgFn, ⟨insert κ κ, TransitiveModel.insert_mem hκM hκM, ?_⟩, fun α hαM => ?_⟩
  · rw [realize_and, realize_isDomF (by simpa using hgM) (TransitiveModel.insert_mem hκM hκM),
      realize_all]
    refine ⟨hDomG.symm, fun x _ => ?_⟩
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem]
    exact ZFSet.mem_insert_iff
  · rw [realize_imp, realize_or, realize_eq, realize_mem]
    intro hαIn
    have hα : α ∈ insert κ κ := ZFSet.mem_insert_iff.mpr hαIn
    have hPαM := csIterP_mem spec hαM; have hLeαM := csIterLe_mem spec hαM
    rw [realize_ex]; refine ⟨csIterP M spec α, hPαM, ?_⟩
    rw [realize_ex]; refine ⟨csIterLe M spec α, hLeαM, ?_⟩
    rw [realize_and, realize_ex, realize_and]
    refine ⟨⟨ZFSet.pair (csIterP M spec α) (csIterLe M spec α),
        TransitiveModel.pair_mem hPαM hLeαM,
        (realize_isPair hT (TransitiveModel.pair_mem hPαM hLeαM)).mpr rfl,
        (realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)).mpr (hInG α hα)⟩,
      (realize_isPfaIterPClauseF M hκM hκOrd hfM hgM hgFn hα hPαM (fun β hβα =>
        hInG β (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα)))).mpr rfl,
      (realize_isPfaIterLeClauseF M hκM hκOrd hfM hgM hgFn hα hLeαM (fun β hβα =>
        hInG β (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα)))).mpr rfl⟩

/-- Any `g ∈ M` which satisfies `isPfaIterGraphF` equals `pfaIterFullGraph M hκM hκOrd hfM`. -/
theorem eq_pfaIterFullGraph_of_realize (M : CTM.{u}) {κ f g : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) (hgM : g ∈ M.carrier)
    (hReal : Realize M.carrier ZFFormula.isPfaIterGraphF
      (envCons κ (envCons f (envCons g (envCons trivB (envCons trivQP (envCons trivQle
        (envCons ZFSet.omega.{u} (fun _ => ∅))))))))) :
    g = pfaIterFullGraph M hκM hκOrd hfM := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  unfold ZFFormula.isPfaIterGraphF at hReal
  rw [realize_and, realize_isFunctionF hgM, realize_and, realize_ex, realize_all] at hReal
  obtain ⟨hgFn, ⟨d, hdM, hdR⟩, hAllα⟩ := hReal
  rw [realize_and, realize_isDomF hgM hdM, realize_all] at hdR
  obtain ⟨hdEq, hdAll⟩ := hdR
  simp only [envCons_zero, envCons_succ] at hdEq; subst hdEq
  have hDomG : dom g = insert κ κ := by
    ext x; rw [ZFSet.mem_insert_iff]
    constructor
    · intro hx
      have h := hdAll x (hT (dom_mem hgM) hx)
      rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h; exact h.mp hx
    · rintro (hEq | hxκ)
      · subst hEq; have h := hdAll x hκM
        rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h
        exact h.mpr (Or.inl rfl)
      · have h := hdAll x (hT hκM hxκ)
        rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h
        exact h.mpr (Or.inr hxκ)
  have hAt : ∀ α, α ∈ insert κ κ →
      ZFSet.pair α (ZFSet.pair (csIterP M spec α) (csIterLe M spec α)) ∈ g := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      have hαM : α ∈ M.carrier := csIter_mem_M spec hα
      have hαR := hAllα α hαM
      rw [realize_imp, realize_or, realize_eq, realize_mem] at hαR
      have hEx := hαR (ZFSet.mem_insert_iff.mp hα)
      rw [realize_ex] at hEx; obtain ⟨Pα, hPαM, hEx2⟩ := hEx
      rw [realize_ex] at hEx2; obtain ⟨leα, hLeαM, hBody⟩ := hEx2
      rw [realize_and, realize_ex, realize_and] at hBody
      obtain ⟨⟨w, hwM, hwR⟩, hPR, hLeR⟩ := hBody
      rw [realize_and, realize_isPair hT hwM, realize_pairMemF hgM] at hwR
      obtain ⟨hwEq, hwG⟩ := hwR
      simp only [envCons_zero, envCons_succ] at hwEq; subst hwEq
      have hgLt := fun β hβα =>
        ih β hβα (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα))
      have hPαEq : Pα = csIterP M spec α :=
        (realize_isPfaIterPClauseF M hκM hκOrd hfM hgM hgFn hα hPαM hgLt).mp hPR
      subst hPαEq
      have hLeαEq : leα = csIterLe M spec α :=
        (realize_isPfaIterLeClauseF M hκM hκOrd hfM hgM hgFn hα hLeαM hgLt).mp hLeR
      exact hLeαEq ▸ hwG
  ext pr; rw [mem_pfaIterFullGraph hκM hκOrd hfM]
  exact ⟨fun hpr => let ⟨α, y, hEq⟩ := hgFn.1 pr hpr
      have hα : α ∈ insert κ κ := hDomG ▸ mem_dom.mpr ⟨y, hEq ▸ hpr⟩
      ⟨α, hα, hEq.trans (congrArg (ZFSet.pair α) (hgFn.2 α y _ (hEq ▸ hpr) (hAt α hα)))⟩,
    fun ⟨α, hα, hEq⟩ => hEq ▸ hAt α hα⟩

end

end TopologyByExample.Forcing

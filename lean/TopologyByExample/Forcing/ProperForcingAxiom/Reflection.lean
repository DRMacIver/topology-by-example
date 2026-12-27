/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Lift
public import TopologyByExample.Forcing.ProperForcingAxiom.MixNames
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Size
public import TopologyByExample.Forcing.ProperForcingAxiom.Stages
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.ProperForcingAxiom.Ultrapower
public import TopologyByExample.Forcing.ProperForcingAxiom.UltrapowerProper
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
# Reflection of proper posets

Let `κ` be supercompact in `M`, and let `V` be an extension of `M` by the iteration guided by a
Laver function. For every proper poset `Q` of `V` there are an elementary embedding of `V` into a
countable transitive model and a filter generic for `Q` over `V` whose pointwise image is a set of
that model. The embedding fixes the elements of `V_κ` of `M`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Given a surjection `e : λ ↠ dom QP'` in `M`, builds `je : λ → ran (j_U e)` inside `N_U`
satisfying `apply je α = j_U (apply e α)` for all `α ∈ λ`. -/
private theorem exists_je_map_mem_ultrapower (M : CTM.{u}) {κ lam U QP' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hDomNe : (dom QP').Nonempty) :
    ∃ e ∈ M.carrier, ∃ je ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier,
      e ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier ∧
      IsSurjection lam (dom QP') e ∧
      IsFunction je ∧
      ∀ α σ, ZFSet.pair α σ ∈ je ↔
        α ∈ lam ∧ σ = ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU (apply e α) := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hQP'M : QP' ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hQP'H).1
  have hDomM : dom QP' ∈ M.carrier := dom_mem hQP'M
  have hDomH : dom QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := by
    have hDomSub : dom QP' ⊆ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := fun σ hσ => by
      obtain ⟨p, hσp⟩ := mem_dom.mp hσ
      have hPrH := hHTrans _ hQP'H hσp
      exact hHTrans _ (hHTrans _ hPrH (ZFSet.mem_insert {σ} { {σ, p} }))
        (ZFSet.mem_singleton.mpr rfl)
    have hDomSubTc : dom QP' ⊆ tc QP' := fun σ hσ => by
      obtain ⟨p, hσp⟩ := mem_dom.mp hσ
      exact isTransitive_tc _ _ (isTransitive_tc _ _ (subset_tc _ hσp)
        (ZFSet.mem_insert {σ} { {σ, p} })) (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨_, ν, hνθ, hTcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hQP'H
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hDomM hDomSub
      ⟨ν, hνθ, hasInjectionIn_trans hDomM (tc_mem hQP'M) (TransitiveModel.trans hθM hνθ)
        (hasInjectionIn_of_subset hDomM hDomSubTc) hTcInj⟩
  have hDomInjLam : HasInjectionIn M.carrier (dom QP') lam := by
    obtain ⟨μ, hμθ, hInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hDomH
    exact hasInjectionIn_trans hDomM (TransitiveModel.trans hθM hμθ) hlamM hInj
      (hasInjectionIn_of_mem_cardSuccIn hlamM hμθ)
  obtain ⟨σ₀, hσ₀⟩ := hDomNe
  obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hDomM hlamM hσ₀ hDomInjLam
  have hlamH : lam ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    ordinal_mem_heredCardLtIn hθM hθReg.1 (mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1)
  have heH : e ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 heM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hlamH hDomH) heFunc.1
  have heN : e ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU e heH
  have hjeN : j_U e ∈ N_U.carrier := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU heM
  have hjeFn : IsFunction (j_U e) := by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isFunctionF 0)
      (envCons e (fun _ => ∅)) (fun | 0 => heM | _ + 1 => TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isFunctionF heM).mpr (isFunction_of_isFunc heFunc))
    exact (realize_isFunctionF hjeN).mp hR
  obtain ⟨jLam, hjLamN, hjLamFn, hjLamDom, hjLamApp⟩ :=
    exists_jLamFun_mem_ultrapower M hSC hlamM hlamCard.1 hU
  have hlamN : lam ∈ N_U.carrier :=
    ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamCard.1
  let je := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ σ ∈ ran (j_U e),
      pr = ZFSet.pair α σ ∧ ∃ w ∈ ran jLam, ZFSet.pair α w ∈ jLam ∧ ZFSet.pair w σ ∈ j_U e)
    (ZFSet.prod lam (ran (j_U e)))
  have hjeMapN : je ∈ N_U.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ σ ∈ ρ 2, ρ 0 = ZFSet.pair α σ ∧
          ∃ w ∈ ρ 3, ZFSet.pair α w ∈ ρ 4 ∧ ZFSet.pair w σ ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
    have hD := hRaw.toDefinable1 (M := N_U.carrier) [lam, ran (j_U e), ran jLam, jLam, j_U e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hlamN
        · exact ran_mem hjeN
        · exact ran_mem hjLamN
        · exact hjLamN
        · exact hjeN)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamN (ran_mem hjeN))
  have hjPair : ∀ a b, a ∈ M.carrier → b ∈ M.carrier →
      j_U (ZFSet.pair a b) = ZFSet.pair (j_U a) (j_U b) := fun a b haM hbM => by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isPair 0 1 2)
      (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
      (fun | 0 => haM | 1 => hbM | 2 => TransitiveModel.pair_mem haM hbM
           | _ + 3 => TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isPair (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.pair_mem haM hbM)).mpr rfl)
    exact (realize_isPair (TransitiveModel.trans (M := N_U.carrier))
      (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU (TransitiveModel.pair_mem haM hbM))).mp hR
  have hjeMapMem : ∀ α σ, ZFSet.pair α σ ∈ je ↔ α ∈ lam ∧ σ = j_U (apply e α) := fun α σ => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hα, _⟩, α', _, σ', _, hEq, w, _, hαw, hwσ⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hwEq : w = j_U α := (apply_eq_of_mem hjLamFn hαw).symm.trans (hjLamApp α hα)
      have heApp := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hjIn : ZFSet.pair (j_U α) (j_U (apply e α)) ∈ j_U e := by
        rw [← hjPair α (apply e α) (TransitiveModel.trans hlamM hα)
          (apply_mem heM (TransitiveModel.trans hlamM hα))]
        exact (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.pair_mem (TransitiveModel.trans hlamM hα)
            (apply_mem heM (TransitiveModel.trans hlamM hα))) heM).mpr heApp
      exact ⟨hα, hjeFn.2 (j_U α) σ (j_U (apply e α)) (hwEq ▸ hwσ) hjIn⟩
    · rintro ⟨hα, rfl⟩
      have heApp := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hjIn : ZFSet.pair (j_U α) (j_U (apply e α)) ∈ j_U e := by
        rw [← hjPair α (apply e α) (TransitiveModel.trans hlamM hα)
          (apply_mem heM (TransitiveModel.trans hlamM hα))]
        exact (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.pair_mem (TransitiveModel.trans hlamM hα)
            (apply_mem heM (TransitiveModel.trans hlamM hα))) heM).mpr heApp
      have hjLamIn : ZFSet.pair α (j_U α) ∈ jLam := by
        have h1 := pair_apply_mem hjLamFn (hjLamDom.symm ▸ hα)
        rwa [hjLamApp α hα] at h1
      exact ⟨⟨hα, mem_ran.mpr ⟨j_U α, hjIn⟩⟩, α, hα, j_U (apply e α), mem_ran.mpr ⟨j_U α, hjIn⟩,
        rfl, j_U α, mem_ran.mpr ⟨α, hjLamIn⟩, hjLamIn, hjIn⟩
  have hjeMapFn : IsFunction je :=
    ⟨fun pr hpr => let ⟨α, _, σ, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr); ⟨α, σ, hE⟩,
     fun α s₁ s₂ h1 h2 => ((hjeMapMem α s₁).mp h1).2.trans ((hjeMapMem α s₂).mp h2).2.symm⟩
  exact ⟨e, heM, je, hjeMapN, heN, ⟨heFunc, heSurj⟩, hjeMapFn, hjeMapMem⟩

/-- Membership in `N` of the `Pκ'`-name `τH'` coding the pointwise image `H' = liftEmb '' H`. -/
private theorem liftedHName_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    (PκN : ForcingPoset N) {P₁P lam κ e je : ZFSet.{u}}
    (hP₁P : P₁P ∈ N) (hlam : lam ∈ N) (hκ : κ ∈ N) (he : e ∈ N) (hje : je ∈ N)
    (heFunc : ZFSet.IsFunc lam (ran e) e)
    (hjeFn : IsFunction je) (hjeDom : ∀ α ∈ lam, ZFSet.pair α (apply je α) ∈ je)
    (hP₁Fn : ∀ p ∈ P₁P, IsFunction p) :
    ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁P,
      pr = ZFSet.pair (apply je α) p ∧ κ ∈ dom p ∧
      ForcesEq PκN (restrict p κ) (apply e α) (apply p κ)) (ZFSet.prod (ran je) P₁P) ∈ N := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  have hFEq := definable3_forcesEq PκN
  have hRestrDef : Definable2 N (fun p r => r = restrict p κ) :=
    ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκ, fun ρ hρ => by
      have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
      have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
      have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
      rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκ) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
  have hInner : DefinablePred N (fun ρ =>
      ∃ r ∈ N, r = restrict (ρ 2) κ ∧ ForcesEq PκN r (ρ 0) (ρ 1)) :=
    (DefinablePred.ex
      ((hRestrDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
        (hFEq.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hMid : DefinablePred N (fun ρ =>
      ∃ v ∈ N, ZFSet.pair κ v ∈ ρ 0 ∧
        ∃ σ ∈ ran e, ZFSet.pair (ρ 1) σ ∈ e ∧
        ∃ r ∈ N, r = restrict (ρ 0) κ ∧ ForcesEq PκN r σ v) :=
    (DefinablePred.ex
      ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
          (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκ).toDefinable.and
        (DefinablePred.bex_const hT (ran_mem he)
          ((Delta0Pred.pair_mem_const hT hNe he 3 0).toDefinable.and hInner)))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 N (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁P,
      (∃ s ∈ ran je, ZFSet.pair α s ∈ je ∧ pr = ZFSet.pair s p) ∧
      (∃ v ∈ N, ZFSet.pair κ v ∈ p ∧
        ∃ σ ∈ ran e, ZFSet.pair α σ ∈ e ∧
        ∃ r ∈ N, r = restrict p κ ∧ ForcesEq PκN r σ v)) :=
    (DefinablePred.bex_const hT hlam
      (DefinablePred.bex_const hT hP₁P
        ((DefinablePred.bex_const hT (ran_mem hje)
            ((Delta0Pred.pair_mem_const hT hNe hje 2 0).toDefinable.and
              (Delta0Pred.isPair hT hNe 0 1 3).toDefinable)).and
          hMid))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (ran_mem hje) hP₁P)
  refine exists_congr fun α => and_congr_right fun hα =>
    exists_congr fun p => and_congr_right fun hp => ?_
  have hpN := hT hP₁P hp
  have hpFn := hP₁Fn p hp
  have heApp := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
  have hjeApp := hjeDom α hα
  refine and_congr
    ⟨fun ⟨s, _, hαs, hEq⟩ => by rw [apply_eq_of_mem hjeFn hαs]; exact hEq,
     fun hEq => ⟨apply je α, mem_ran.mpr ⟨α, hjeApp⟩, hjeApp, hEq⟩⟩ ?_
  constructor
  · rintro ⟨v, _, hκv, σ, _, hασ, r, _, rfl, hF⟩
    have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
    have hσEq : σ = apply e α := (apply_eq_of_mem (isFunction_of_isFunc heFunc) hασ).symm
    exact ⟨mem_dom.mpr ⟨v, hκv⟩, hvEq ▸ hσEq ▸ hF⟩
  · rintro ⟨hκd, hF⟩
    exact ⟨apply p κ, apply_mem hpN hκ, pair_apply_mem hpFn hκd, apply e α,
      mem_ran.mpr ⟨α, heApp⟩, heApp, restrict p κ, restrict_mem hpN hκ, rfl, hF⟩

/-- Given the generic lifting setup where stage `κ` of `specN` is `(QP', Qle', Qone')` and
`G_full` extends `G₁ = csIterSuccFilter specN hκLt G_κ H` (and restricts back to `G₁` on `P₁`),
the pointwise image `H' = { liftEmb q | q ∈ H }` belongs to `N_U[G_full]`. -/
theorem exists_lifted_H_mem (M : CTM.{u}) {κ f lam U QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hQP'N : IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P QP')
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G_κ : Set ZFSet.{u}}
    (hStageEq :
      let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
      let specN := pfaIterSpec N_U (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)
      let hκLt := (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1
      (csIterStageQ N_U specN hκLt).qP = QP' ∧
      (csIterStageQ N_U specN hκLt).qLe = Qle' ∧
      (csIterStageQ N_U specN hκLt).qOne = Qone')
    {H G_full : Set ZFSet.{u}} {liftEmb : ZFSet.{u} → ZFSet.{u}}
    (hG_κN : IsGeneric (csIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (ZFSet.mem_insert_of_mem _
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1)) G_κ)
    (hH : IsGeneric ((csIterStageQ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1).eval hG_κN) H)
    (hG_full : IsGeneric
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) G_full)
    (hG₁Sub : ∀ p ∈ csIterSuccFilter
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1 G_κ H,
      p ∈ G_full)
    (hG₁Back : ∀ p ∈ (csIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (csIter_succ_mem_insert
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1)).P,
      p ∈ G_full → p ∈ csIterSuccFilter
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1 G_κ H)
    (hLiftVal : ∀ τ ∈ M.carrier, IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P τ →
      liftEmb (val G_κ τ) =
        val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU τ)) :
    ∃ H' ∈ ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier,
      ∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM
  have hκ'N := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1
  have hκ'Ord := ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1
  have hf'N := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  obtain ⟨hκLt, hjP, _, hStageκP, _, _⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU
  let PκN := csIterPoset N_U specN (ZFSet.mem_insert_of_mem _ hκLt)
  let P₁ := csIterPoset N_U specN (csIter_succ_mem_insert specN hκLt)
  let Pκ' := pfaIterPoset N_U hκ'N hκ'Ord hf'N
  have hQP'M : QP' ∈ M.carrier :=
    ((mem_heredCardLtIn (cardSuccIn_mem hlamM) (isCardinalIn_cardSuccIn hlamM)).mp hQP'H).1
  have hDomM : dom QP' ∈ M.carrier := dom_mem hQP'M
  have hDomNe : (dom QP').Nonempty := by
    have hOneIn : ((csIterStageQ N_U specN hκLt).eval hG_κN).one ∈ val G_κ QP' := by
      rw [← hStageEq.1, ← (csIterStageQ N_U specN hκLt).eval_P hG_κN]
      exact ((csIterStageQ N_U specN hκLt).eval hG_κN).one_mem_P
    obtain ⟨σ, p, hσp, _, _⟩ := mem_val.mp hOneIn
    exact ⟨σ, mem_dom.mpr ⟨p, hσp⟩⟩
  obtain ⟨e, heM, je, hjeMapN, heN, ⟨heFunc, heSurj⟩, hjeMapFn, hjeMapMem⟩ :=
    exists_je_map_mem_ultrapower M hSC hlamM hlamCard hκLam hU hQP'H hDomNe
  have hlamN : lam ∈ N_U.carrier :=
    ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamCard.1
  -- Build the `Pκ'`-name `τ_H' ∈ N_U.carrier`!
  let τH' := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁.P,
      pr = ZFSet.pair (apply je α) p ∧ κ ∈ dom p ∧
      ForcesEq PκN (restrict p κ) (apply e α) (apply p κ)) (ZFSet.prod (ran je) P₁.P)
  have hκN : κ ∈ N_U.carrier := ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1
  have hτH'N : τH' ∈ N_U.carrier :=
    liftedHName_mem PκN P₁.P_mem hlamN hκN heN hjeMapN
      ⟨fun z hz => by
        obtain ⟨α, hα, σ, _, rfl⟩ := ZFSet.mem_prod.mp (heFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, heFunc.2⟩
      hjeMapFn
      (fun α hα => by
        have hjeApp : ZFSet.pair α (j_U (apply e α)) ∈ je := (hjeMapMem α _).mpr ⟨hα, rfl⟩
        rw [apply_eq_of_mem hjeMapFn hjeApp]; exact hjeApp)
      (fun p hp => ((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp).2.1)
  have hτH'Name : IsName Pκ'.P τH' := by
    rw [isName_iff]; intro pr hpr
    obtain ⟨_, α, hα, p, hpP₁, rfl, _, _⟩ := ZFSet.mem_sep.mp hpr
    have hσDom : apply e α ∈ dom QP' := apply_mem_codomain heFunc hα
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hEq, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hσM : apply e α ∈ M.carrier := TransitiveModel.trans hDomM hσDom
    have hjσName : IsName Pκ'.P (j_U (apply e α)) := by
      have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isNameF 0 1)
        (envCons Pκ.P (envCons (apply e α) (fun _ => ∅)))
        (fun
          | 0 => Pκ.P_mem
          | 1 => hσM
          | _ + 2 => TransitiveModel.empty_mem M.carrier)).mp
        ((realize_isNameF Pκ.P_mem hσM).mpr hσName)
      have hP' : (j_U ∘ envCons Pκ.P (envCons (apply e α) (fun _ => ∅))) 0 = Pκ'.P := hjP
      have hR' := (realize_isNameF (hP'.symm ▸ Pκ'.P_mem)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hσM)).mp hR
      rwa [hP'] at hR'
    have hjeEq : apply je α = j_U (apply e α) :=
      apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)
    have hSuccSub : insert κ κ ⊆ j_U κ := fun z hz => by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzκ
      · exact hκLt
      · exact hκ'Ord.isTransitive.mem_trans hzκ hκLt
    have hpPκ' : p ∈ Pκ'.P :=
      csIterP_mono specN (TransitiveModel.insert_mem hκN hκN) hκ'N hSuccSub hpP₁
    exact ⟨apply je α, p, rfl, hpPκ', hjeEq.symm ▸ hjσName⟩
  refine ⟨val G_full τH', ⟨τH', hτH'N, hτH'Name, rfl⟩, fun y => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨s, p, hsp, hpGF, rfl⟩
    obtain ⟨_, α, hα, p', hpP₁, hEq, hκd, hFEq⟩ := ZFSet.mem_sep.mp hsp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hpG₁ := hG₁Back p hpP₁ hpGF
    have hrGκ : restrict p κ ∈ G_κ := hpG₁.2.1
    have hqH : val G_κ (apply p κ) ∈ H := hpG₁.2.2 hκd
    have hσDom : apply e α ∈ dom QP' := apply_mem_codomain heFunc hα
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hE, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hσN : apply e α ∈ N_U.carrier := apply_mem heN (TransitiveModel.trans hlamN hα)
    have hpκB := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hpP₁).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκd).1
    have hValEq : val G_κ (apply e α) = val G_κ (apply p κ) :=
      (truth_eq hG_κN hσN (TransitiveModel.trans (csIterStageQ N_U specN hκLt).B_mem hpκB)
        (by change IsName (csIterP N_U specN κ) _; rw [hStageκP]; exact hσName)
        ((csIterStageQ N_U specN hκLt).B_names _ hpκB)).mpr ⟨restrict p κ, hrGκ, hFEq⟩
    have hjeEq : apply je α = j_U (apply e α) :=
      apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)
    refine ⟨val G_κ (apply p κ), hqH, ?_⟩
    rw [hjeEq, ← hValEq, hLiftVal (apply e α) (TransitiveModel.trans hDomM hσDom) hσName]
  · rintro ⟨q, hqH, rfl⟩
    have hqVal : q ∈ val G_κ QP' := by
      rw [← hStageEq.1, ← (csIterStageQ N_U specN hκLt).eval_P hG_κN]; exact hH.subset hqH
    obtain ⟨σ, r₀, hσr₀, _, rfl⟩ := mem_val.mp hqVal
    have hσDom : σ ∈ dom QP' := mem_dom.mpr ⟨r₀, hσr₀⟩
    obtain ⟨σ', r₀', hE, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσr₀
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨α, hα, hασ⟩ := heSurj σ hσDom
    have hσEq : apply e α = σ := apply_eq_of_mem (isFunction_of_isFunc heFunc) hασ
    obtain ⟨_, _, hRealizeH⟩ := csIter_extend_succ_generic specN hκLt hG_κN hH
    obtain ⟨p₀, hp₀G₁, hκp₀, hp₀Val⟩ := hRealizeH (val G_κ σ) hqH
    have hp₀B := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp₀G₁.1).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκp₀).1
    have hp₀FM := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp₀G₁.1).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκp₀).2
    have hσN : σ ∈ N_U.carrier := hσEq ▸ apply_mem heN (TransitiveModel.trans hlamN hα)
    obtain ⟨r₁, hr₁G, hr₁Eq⟩ := (truth_eq hG_κN hσN
      (TransitiveModel.trans (csIterStageQ N_U specN hκLt).B_mem hp₀B)
      (by change IsName (csIterP N_U specN κ) _; rw [hStageκP]; exact hσName)
      ((csIterStageQ N_U specN hκLt).B_names _ hp₀B)).mp hp₀Val.symm
    obtain ⟨r, hrG, hrr₁, hrrp₀⟩ := hG_κN.directed hr₁G hp₀G₁.2.1
    obtain ⟨hpP₁, hpRestr, hκp, hpApp, _⟩ := csIterInsertCoord_props specN hκLt (hG_κN.subset hrG)
      hp₀B (ForcesMem.mono hp₀FM hrrp₀)
    let p := insert (ZFSet.pair κ (apply p₀ κ)) r
    have hpG₁ : p ∈ csIterSuccFilter specN hκLt G_κ H :=
      ⟨hpP₁, hpRestr.symm ▸ hrG, fun _ => hpApp.symm ▸ hp₀Val.symm ▸ hqH⟩
    have hjeEq : apply je α = j_U σ :=
      (apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)).trans (congrArg j_U hσEq)
    have hPrIn : ZFSet.pair (apply je α) p ∈ τH' :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨α, hjeEq.symm ▸ (hjeMapMem α _).mpr ⟨hα, congrArg j_U hσEq.symm⟩⟩, hpP₁⟩,
        α, hα, p, hpP₁, rfl, hκp, hpRestr.symm ▸ hpApp.symm ▸ hσEq.symm ▸ ForcesEq.mono hr₁Eq hrr₁⟩
    exact ⟨apply je α, p, hPrIn, hG₁Sub p hpG₁,
      by rw [hjeEq, hLiftVal σ (TransitiveModel.trans hDomM hσDom) hσName]⟩

/-- Let `κ` be supercompact in `M`, let `f` be a Laver function, and let `Q` be a proper poset in
`M[G_κ]`. Then there are a countable transitive model `N_ext`, an elementary embedding
`liftEmb : M[G_κ] ≺ N_ext` fixing the elements of `V_κ^M`, a filter `H` generic for `Q` over
`M[G_κ]`, and a set `H' ∈ N_ext` equal to `{ liftEmb q | q ∈ H }`. -/
theorem pfa_reflection_lemma (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (Q : ForcingPoset (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier)
    (hProper :
      IsProperIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier Q) :
    ∃ (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u}) (H' : ZFSet.{u}),
      (∀ x ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier,
        liftEmb x ∈ N_ext.carrier) ∧
      (∀ φ ρ, (∀ i, ρ i ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier) →
        (Realize (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier φ ρ ↔
          Realize N_ext.carrier φ (liftEmb ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, liftEmb x = x) ∧
      IsGeneric Q H ∧
      H' ∈ N_ext.carrier ∧
      (∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hfM := hfLaver.1; have hfFunc := hfLaver.2.1
  let Pκ := pfaIterPoset M hκM hκOrd hfM
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hKcc : HasKappaCC M.carrier Pκ κ := pfaIterPoset_hasKappaCC M hSC hfM hfFunc
  -- Step 1: Mix `Q` into globally proper `P_κ`-names `(QP', Qle', Qone')`!
  obtain ⟨QP', Qle', Qone', hQP'M, hQle'M, hQone'M, hGoodM, hValP, hValLe, hValOne⟩ :=
    mixProperPosetNames M Pκ rfl hG_κ Q hProper
  let xTriple := ZFSet.pair (ZFSet.pair QP' Qle') Qone'
  have hxM : xTriple ∈ M.carrier :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem hQP'M hQle'M) hQone'M
  -- Step 2: Choose a cardinal `lam ≥ κ` large enough to capture `P_κ, xTriple, 𝒫^M(dom QP' × P_κ)`!
  let PowDom := TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') Pκ.P)
  have hPowDomM : PowDom ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (dom_mem hQP'M) Pκ.P_mem)
  let Big := κ ∪ tc Pκ.P ∪ tc Pκ.le ∪ tc {xTriple} ∪ PowDom
  have hBigM : Big ∈ M.carrier := TransitiveModel.union_mem
    (TransitiveModel.union_mem (TransitiveModel.union_mem
      (TransitiveModel.union_mem hκM (tc_mem Pκ.P_mem)) (tc_mem Pκ.le_mem))
      (tc_mem (TransitiveModel.singleton_mem hxM))) hPowDomM
  let lam := cardIn M.carrier Big
  have hlamM : lam ∈ M.carrier := cardIn_mem hBigM
  have hlamCard : IsCardinalIn M.carrier lam := isCardinalIn_cardIn hBigM
  have hBigInjLam : HasInjectionIn M.carrier Big lam := hasInjectionIn_cardIn hBigM
  have hκSubBig : κ ⊆ Big := fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
    (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))))))
  have hκLam : κ ⊆ lam := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlamCard.1 with hlt | hEq | hgt
    · exact hlamCard.1.isTransitive _ hlt
    · exact hEq ▸ fun _ h => h
    · exact (hκReg.1.2 lam hgt (hasInjectionIn_trans hκM hBigM hlamM
        (hasInjectionIn_of_subset hκM hκSubBig) hBigInjLam)).elim
  have hSubBigInj : ∀ A ∈ M.carrier, A ⊆ Big → HasInjectionIn M.carrier A lam := fun A hAM hSub =>
    hasInjectionIn_trans hAM hBigM hlamM (hasInjectionIn_of_subset hAM hSub) hBigInjLam
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCard := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  have hlamθ : lam ∈ cardSuccIn M.carrier lam := mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1
  have hMemHOfTc : ∀ z ∈ M.carrier, tc z ⊆ Big →
      z ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := fun z hzM hSub =>
    (mem_heredCardLtIn hθM hθCard).mpr ⟨hzM, lam, hlamθ, hSubBigInj (tc z) (tc_mem hzM) hSub⟩
  have hPH : Pκ.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.P Pκ.P_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))))
  have hLeH : Pκ.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.le Pκ.le_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))
  have hxTcSubBig : tc {xTriple} ⊆ Big := fun z hz =>
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
  have hPowDomInj : HasInjectionIn M.carrier PowDom lam :=
    hSubBigInj PowDom hPowDomM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
  have hxH : xTriple ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc xTriple hxM (fun z hz => hxTcSubBig (tc_subset_of_isTransitive
      (isTransitive_tc _ xTriple (subset_tc _ (ZFSet.mem_singleton.mpr rfl)))
      (isTransitive_tc _) hz))
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hPair12H : ZFSet.pair QP' Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert {ZFSet.pair QP' Qle'} _))
      (ZFSet.mem_singleton.mpr rfl)
  have hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert {QP'} _)) (ZFSet.mem_singleton.mpr rfl)
  have hQle'H : Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hQone'H : Qone' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  -- Step 3: Invoke the Laver function `f` to get `U` with `apply (j_U f) κ = xTriple`!
  obtain ⟨hκM', hWκ', hlamM', U, hU, hfHit⟩ := hfLaver.2.2 xTriple hxM lam hlamM hlamCard.1 hκLam
    (hSubBigInj (tc {xTriple}) (tc_mem (TransitiveModel.singleton_mem hxM)) hxTcSubBig)
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hκM hWκ hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  obtain ⟨hκLt, hjP, hjLe, hStageκP, hStageκLe, hjFixP⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU
  -- Step 4: Verify stage `κ` of `specN` is literally `(QP', Qle', Qone')`!
  have hGoodN : IsGoodStageTriple N_U.carrier Pκ.P Pκ.le QP' Qle' Qone' :=
    isProperIn_ultrapower_transfer M Pκ hSC rfl hKcc hlamM hlamCard hκLam hU
      hPH hLeH hQP'H hQle'H hQone'H hPowDomInj hGoodM
  have hjfFunc : ZFSet.IsFunc (j_U κ) (j_U (vStageIn M.carrier κ)) (j_U f) := by
    have hVκM : vStageIn M.carrier κ ∈ M.carrier := vStageIn_mem hκM
    have hR := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isFunc 0 1 2)
      (envCons κ (envCons (vStageIn M.carrier κ) (envCons f (fun _ => ∅))))
      (fun | 0 => hκM | 1 => hVκM | 2 => hfM
           | _ + 3 => TransitiveModel.empty_mem M.carrier)).mp
      ((ZFFormula.realize_isFunc (TransitiveModel.trans (M := M.carrier)) hκM hVκM hfM).mpr hfFunc)
    exact (ZFFormula.realize_isFunc (TransitiveModel.trans (M := N_U.carrier)) hκ'N
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hVκM) hf'N).mp hR
  have hjfMem : ZFSet.pair κ (ZFSet.pair (ZFSet.pair QP' Qle') Qone') ∈ j_U f := by
    have hκDom : κ ∈ dom (j_U f) := by rw [dom_eq_of_isFunc hjfFunc]; exact hκLt
    have h1 := pair_apply_mem (isFunction_of_isFunc hjfFunc) hκDom
    rwa [hfHit] at h1
  have hGoodN' : IsGoodStageTriple N_U.carrier (csIterP N_U specN κ) (csIterLe N_U specN κ)
      QP' Qle' Qone' := by
    rw [hStageκP, hStageκLe]; exact hGoodN
  have hStageGood := pfaStageGood_eq (M := N_U.carrier) (isFunction_of_isFunc hjfFunc) hjfMem
    hGoodN'
  have hStageEq : (csIterStageQ N_U specN hκLt).qP = QP' ∧
      (csIterStageQ N_U specN hκLt).qLe = Qle' ∧
      (csIterStageQ N_U specN hκLt).qOne = Qone' := by
    refine ⟨?_, ?_, ?_⟩
    · rw [csIterStageQ_QP]; exact hStageGood.1
    · rw [csIterStageQ_Qle]; exact hStageGood.2.1
    · rw [csIterStageQ_Qone]; exact hStageGood.2.2.1
  -- Step 5: `G_κ` is `N_U`-generic for `P_κ^N_U = P_κ`, take `H` generic for `Q` over `N_U[G_κ]`
  -- (which is also `M[G_κ]`-generic because `𝒫^{M[G_κ]}(Q.P) ⊆ N_U[G_κ]`!)!
  let PκN := csIterPoset N_U specN (ZFSet.mem_insert_of_mem _ hκLt)
  have hG_κN : IsGeneric PκN G_κ := by
    have hPκNP : PκN.P = Pκ.P := hStageκP
    have hPκNLe : PκN.le = Pκ.le := hStageκLe
    refine ⟨⟨fun p hp => hPκNP.symm ▸ hG_κ.subset hp, hG_κ.one_mem,
      fun p' p hp' hpP hLe => hG_κ.upward hp' (hPκNP ▸ hpP)
        (by change ZFSet.pair p' p ∈ Pκ.le; rw [← hPκNLe]; exact hLe),
      fun p₁ p₂ h1 h2 => let ⟨r, hrG, hr1, hr2⟩ := hG_κ.directed h1 h2
        ⟨r, hrG, by change ZFSet.pair r p₁ ∈ PκN.le; rw [hPκNLe]; exact hr1,
         by change ZFSet.pair r p₂ ∈ PκN.le; rw [hPκNLe]; exact hr2⟩⟩, fun D hDN hDDense => ?_⟩
    have hDM : D ∈ M.carrier := ultrapowerCarrier_subset hκM hWκ hlamM hU hDN
    have hDDenseM : Pκ.IsDense D := fun p hp =>
      let ⟨q, hqD, hqp⟩ := hDDense p (hPκNP.symm ▸ hp)
      ⟨q, hqD, by change ZFSet.pair q p ∈ Pκ.le; rw [← hPκNLe]; exact hqp⟩
    exact hG_κ.meets_dense D hDM hDDenseM
  let Q_N := (csIterStageQ N_U specN hκLt).eval hG_κN
  have hQN_P : Q_N.P = Q.P := ((csIterStageQ N_U specN hκLt).eval_P hG_κN).trans
    (hStageEq.1.symm ▸ hValP)
  have hQN_le : Q_N.le = Q.le := ((csIterStageQ N_U specN hκLt).eval_le hG_κN).trans
    (hStageEq.2.1.symm ▸ hValLe)
  have hQN_one : Q_N.one = Q.one := ((csIterStageQ N_U specN hκLt).eval_one hG_κN).trans
    (hStageEq.2.2.symm ▸ hValOne)
  obtain ⟨H, hH_N, _⟩ := exists_generic (N_U.extend PκN hG_κN) Q_N Q_N.one_mem_P
  -- Show `H` is also `MG`-generic for `Q` (since `𝒫^{MG}(Q.P) ⊆ H(λ^+)^{MG} ⊆ N_U[G_κ]`)!
  have hH_MG : IsGeneric Q H := by
    have hQN_eq_poset : PκN = ⟨Pκ.P, Pκ.le, Pκ.one,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := N_U.carrier)
          (heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH) Pκ.one_mem_P,
        Pκ.one_mem_P, Pκ.le_subset, Pκ.le_refl, Pκ.le_trans, Pκ.le_one⟩ :=
      ForcingPoset.ext_fields hStageκP hStageκLe rfl
    have hG_κN' : IsGeneric _ G_κ := hQN_eq_poset ▸ hG_κN
    have hSubNG : ∀ x ∈ heredCardLtIn MG (cardSuccIn MG lam),
        x ∈ (N_U.extend PκN hG_κN).carrier := fun x hxH => by
      have h1 := heredCardLtIn_extension_subset_ultrapower M Pκ hSC hKcc hlamM hlamCard hκLam hU
        hPH hLeH hG_κN' x hxH
      change x ∈ genericExtension N_U.carrier PκN.P G_κ
      rwa [show PκN.P = Pκ.P from hStageκP]
    obtain ⟨hValH, _⟩ := val_and_powerset_mem_heredCardLtIn M Pκ hSC hKcc hlamM hlamCard hκLam
      hGoodM.2.2.2.1 hQP'H hPowDomInj hG_κ
    have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
      hκLam (hκOrd.isTransitive.mem_trans hz hWκ)
    have hlamCardMG := hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ hKcc hG_κ hlamM
      hlamCard hκLam
    have hθMG := cardSuccIn_mem (M := MG) (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    have hθCardMG := isCardinalIn_cardSuccIn (M := MG)
      (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    refine ⟨⟨fun q hq => hQN_P ▸ hH_N.subset hq, hQN_one ▸ hH_N.one_mem,
      fun q' q hq' hqP hLe => hH_N.upward hq' (hQN_P.symm ▸ hqP)
        (by change ZFSet.pair q' q ∈ Q_N.le; rw [hQN_le]; exact hLe),
      fun q₁ q₂ h1 h2 => let ⟨r, hrH, hr1, hr2⟩ := hH_N.directed h1 h2
        ⟨r, hrH, by change ZFSet.pair r q₁ ∈ Q.le; rw [← hQN_le]; exact hr1,
         by change ZFSet.pair r q₂ ∈ Q.le; rw [← hQN_le]; exact hr2⟩⟩, fun D hDMG hDDense => ?_⟩
    have hDIntMG : D ∩ Q.P ∈ MG := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.of_iff fun _ _ => Iff.rfl) hDMG
    have hDIntH : D ∩ Q.P ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
      subset_mem_heredCardLtIn_of_mem hθMG hθCardMG hDIntMG (hValP ▸ hValH)
        (fun z hz => (ZFSet.mem_sep.mp hz).2)
    have hDIntNG : D ∩ Q.P ∈ (N_U.extend PκN hG_κN).carrier := hSubNG _ hDIntH
    have hDIntDense : Q_N.IsDense (D ∩ Q.P) := fun q hq => by
      obtain ⟨r, hrD, hrq⟩ := hDDense q (hQN_P ▸ hq)
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrD, hrq.mem_left⟩,
        by change ZFSet.pair r q ∈ Q_N.le; rw [hQN_le]; exact hrq⟩
    obtain ⟨q, hqH, hqDP⟩ := hH_N.meets_dense (D ∩ Q.P) hDIntNG hDIntDense
    exact ⟨q, hqH, (ZFSet.mem_sep.mp hqDP).1⟩
  -- Step 6: Extend `G_κ` to `G₁` on `P_{κ+1}` and `G_full` on `P_{j_U(κ)}`, lift `j_U`, get `H'`!
  obtain ⟨hG₁, hGκSubG₁, _⟩ := csIter_extend_succ_generic specN hκLt hG_κN hH_N
  obtain ⟨G_full, hG_full, hG₁Sub, hG₁Back⟩ :=
    csIter_extend_tail_generic specN (csIter_succ_mem_insert specN hκLt) hG₁
  obtain ⟨liftEmb, hLiftVal, hLiftMem, hLiftElem, hLiftFix⟩ :=
    ultrapower_generic_lift M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU hG_κ hG_full
      (fun p hp => hG₁Sub p (hGκSubG₁ p hp))
  obtain ⟨H', hH'Mem, hH'Iff⟩ := exists_lifted_H_mem M hSC hfM hfFunc hlamM hlamCard hκLam hU
    hGoodM.2.2.2.1 hQP'H hStageEq hG_κN hH_N hG_full hG₁Sub hG₁Back hLiftVal
  exact ⟨N_U.extend (pfaIterPoset N_U hκ'N hκ'Ord hf'N) hG_full, liftEmb, H, H',
    hLiftMem, hLiftElem, hLiftFix, hH_MG, hH'Mem, hH'Iff⟩

end

end TopologyByExample.Forcing

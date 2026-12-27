/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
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
# Stages at which a Laver function names a proper poset

A formula says that the value of a function at a stage is a triple of names which the empty
condition forces to be a proper poset. We also define names for the poset with one element, which is
proper in every extension.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Trivial 1-element forcing poset carrier name `{∅}` over any poset with `P.one = ∅`. -/
def trivQP : ZFSet.{u} := check (∅ : ZFSet.{u}) {∅}
/-- Trivial 1-element forcing poset order name `{(∅, ∅)}` over any poset with `P.one = ∅`. -/
def trivQle : ZFSet.{u} := check (∅ : ZFSet.{u}) {ZFSet.pair ∅ ∅}
/-- Trivial 1-element forcing poset top-element name `∅`. -/
def trivQone : ZFSet.{u} := ∅
/-- Ambient name pool `{∅}` for the trivial 1-element forcing poset. -/
def trivB : ZFSet.{u} := {∅}

theorem trivQP_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivQP ∈ M :=
  check_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))

theorem trivQle_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivQle ∈ M :=
  check_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)))

theorem trivB_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivB ∈ M :=
  TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)

theorem trivForcedPosetData (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅) :
    ∃ Q : ForcedPosetData M P,
      Q.B = trivB ∧ Q.qP = trivQP ∧ Q.qLe = trivQle ∧ Q.qOne = trivQone ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
        IsProperIn (M.extend P hG).carrier (Q.eval hG) := by
  have : TransitiveModel M.carrier := M.model
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := hOne ▸ P.one_mem_P
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let Q : ForcedPosetData M P := {
    B := trivB
    qP := trivQP
    qLe := trivQle
    qOne := trivQone
    B_mem := trivB_mem
    Q_P_mem := trivQP_mem
    Q_le_mem := trivQle_mem
    Q_one_mem := h0M
    B_names := fun τ hτ => (ZFSet.mem_singleton.mp hτ) ▸ isName_empty P.P
    Q_P_name := isName_check h0P {∅}
    Q_le_name := isName_check h0P {ZFSet.pair ∅ ∅}
    Q_one_name := isName_empty P.P
    Q_one_mem_B := ZFSet.mem_singleton.mpr rfl
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
      have hVP : val G trivQP = {∅} := val_check h0G {∅}
      have hVLe : val G trivQle = {ZFSet.pair ∅ ∅} := val_check h0G {ZFSet.pair ∅ ∅}
      have hVOne : val G trivQone = ∅ := val_empty G
      have hRaw : IsRawForcingPoset ({∅} : ZFSet.{u}) {ZFSet.pair ∅ ∅} ∅ :=
        ⟨ZFSet.mem_singleton.mpr rfl,
         fun pr hpr => (ZFSet.mem_singleton.mp hpr) ▸
           ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩,
         fun p hp => (ZFSet.mem_singleton.mp hp) ▸ ZFSet.mem_singleton.mpr rfl,
         fun p hp _ _ r hr _ _ => by
           have h1 := ZFSet.mem_singleton.mp hp
           have h2 := ZFSet.mem_singleton.mp hr
           rw [h1, h2]; exact ZFSet.mem_singleton.mpr rfl,
         fun p hp => by
           have hp0 := ZFSet.mem_singleton.mp hp; subst hp0; exact ZFSet.mem_singleton.mpr rfl⟩
      refine ⟨mkForcingPosetOfRaw
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
        (TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem (TransitiveModel.empty_mem MG) (TransitiveModel.empty_mem MG)))
        (TransitiveModel.empty_mem MG) hRaw, hVP.symm, hVLe.symm, hVOne.symm⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      refine ⟨∅, ZFSet.mem_singleton.mpr rfl,
        (forcesEq_iff_forall_generic M P hrP h0M hσM (isName_empty P.P) hσN).mpr
          fun G hG hrG => ?_⟩
      have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
      have hIn := (truth_mem hG hσM trivQP_mem hσN (isName_check h0P {∅})).mpr ⟨r, hrG, hrMem⟩
      unfold trivQP at hIn
      rw [val_check h0G {∅}, ZFSet.mem_singleton] at hIn
      rw [val_empty, hIn]
  }
  refine ⟨Q, rfl, rfl, rfl, rfl, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
  refine isProperIn_of_hasCCC (Q.eval hG) fun A hAM hAAnti => ?_
  have hASub : A ⊆ {∅} := by
    have h1 := hAAnti.1
    rw [Q.eval_P hG] at h1
    change A ⊆ val G trivQP at h1
    unfold trivQP at h1
    rwa [val_check h0G {∅}] at h1
  exact isCountableIn_of_subset hAM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)) hASub
    (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
      (by have hEq : ({∅} : ZFSet.{u}) = insert ∅ ∅ := by ext z; simp only [ZFSet.mem_singleton,
          insert_empty_eq]
          rw [hEq]; exact isFiniteIn_insert (TransitiveModel.empty_mem MG)
            (TransitiveModel.empty_mem MG) isFiniteIn_empty))

/-- First-order formula expressing `IsGoodStageTriple`:
`(ρ iP, ρ iLe, ∅)` is a raw forcing poset, `ρ iQP, ρ iQle, ρ iQone` are `(ρ iP)`-names, and
`∅` forces `isProperPosetF (ρ iQP) (ρ iQle) (ρ iQone)` over `(ρ iP, ρ iLe)`. -/
def ZFFormula.isGoodStageTripleF (iP iLe iQP iQle iQone : ℕ) : ZFFormula :=
  .ex (.and (ZFFormula.isEmpty 0)
    (.and (isRawForcingPosetF (iP + 1) (iLe + 1) 0)
      (.and (isNameF (iP + 1) (iQP + 1))
        (.and (isNameF (iP + 1) (iQle + 1))
          (.and (isNameF (iP + 1) (iQone + 1))
            ((forcesF (isProperPosetF 0 1 2)).reindex
              (fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
                   | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0)))))))

/-- Semantic predicate for a valid proper stage-poset triple `(QP, Qle, Qone)` over `(P, le)`. -/
def IsGoodStageTriple (M : Set ZFSet.{u}) [TransitiveModel M]
    (P le QP Qle Qone : ZFSet.{u}) : Prop :=
  ∃ hPM : P ∈ M, ∃ hLeM : le ∈ M, ∃ hRaw : IsRawForcingPoset P le ∅,
    IsName P QP ∧ IsName P Qle ∧ IsName P Qone ∧
    Forces (mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw)
      (ZFFormula.isProperPosetF 0 1 2) ∅
      (envCons QP (envCons Qle (envCons Qone (fun _ => ∅))))

theorem realize_isGoodStageTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iLe iQP iQle iQone : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M)
    (hQPM : ρ iQP ∈ M) (hQleM : ρ iQle ∈ M) (hQoneM : ρ iQone ∈ M) :
    Realize M (ZFFormula.isGoodStageTripleF iP iLe iQP iQle iQone) ρ ↔
      IsGoodStageTriple M (ρ iP) (ρ iLe) (ρ iQP) (ρ iQle) (ρ iQone) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isGoodStageTripleF IsGoodStageTriple
  rw [realize_ex]
  constructor
  · rintro ⟨z, hzM, hR⟩
    simp only [realize_and] at hR
    obtain ⟨hz0, hRawR, hN1, hN2, hN3, hFR⟩ := hR
    have hzEq : z = ∅ := (realize_isEmpty hT (i := 0) (ρ := envCons z ρ) hzM).mp hz0
    subst hzEq
    have hRaw : IsRawForcingPoset (ρ iP) (ρ iLe) ∅ :=
      (realize_isRawForcingPosetF (by simpa using hPM) (by simpa using hLeM) hzM).mp hRawR
    have h1 : IsName (ρ iP) (ρ iQP) :=
      (realize_isNameF (by simpa only using hPM) (by simpa only using hQPM)).mp hN1
    have h2 : IsName (ρ iP) (ρ iQle) :=
      (realize_isNameF (by simpa only using hPM) (by simpa only using hQleM)).mp hN2
    have h3 : IsName (ρ iP) (ρ iQone) :=
      (realize_isNameF (by simpa only using hPM) (by simpa only using hQoneM)).mp hN3
    rw [realize_reindex] at hFR
    have hEnv : (envCons ∅ ρ ∘
        fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
            | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0) =
        envCons (ρ iP) (envCons (ρ iLe) (envCons ∅
          (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | n <;> rfl
    rw [hEnv] at hFR
    let poset := mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw
    have hF : Forces poset (ZFFormula.isProperPosetF 0 1 2) ∅
        (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))) :=
      (realize_forcesF poset (ZFFormula.isProperPosetF 0 1 2) (fun i => by
        rcases i with _ | _ | _ | i <;>
          [exact hQPM; exact hQleM; exact hQoneM; exact TransitiveModel.empty_mem M])).mp hFR
    exact ⟨hPM, hLeM, hRaw, h1, h2, h3, hF⟩
  · rintro ⟨_, _, hRaw, h1, h2, h3, hF⟩
    refine ⟨∅, TransitiveModel.empty_mem M, ?_⟩
    simp only [realize_and]
    refine ⟨(realize_isEmpty hT (i := 0) (ρ := envCons ∅ ρ) (TransitiveModel.empty_mem M)).mpr rfl,
      (realize_isRawForcingPosetF (by simpa using hPM) (by simpa using hLeM)
        (TransitiveModel.empty_mem M)).mpr hRaw,
      (realize_isNameF (by simpa using hPM) (by simpa using hQPM)).mpr h1,
      (realize_isNameF (by simpa using hPM) (by simpa using hQleM)).mpr h2,
      (realize_isNameF (by simpa using hPM) (by simpa using hQoneM)).mpr h3, ?_⟩
    rw [realize_reindex]
    have hEnv : (envCons ∅ ρ ∘
        fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
            | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0) =
        envCons (ρ iP) (envCons (ρ iLe) (envCons ∅
          (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | n <;> rfl
    rw [hEnv]
    let poset := mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw
    exact (realize_forcesF poset (ZFFormula.isProperPosetF 0 1 2) (fun i => by
      rcases i with _ | _ | _ | i <;>
        [exact hQPM; exact hQleM; exact hQoneM; exact TransitiveModel.empty_mem M])).mpr hF

/-- First-order formula expressing `ρ iB = insert (ρ iOne) (niceNamePool M (ρ iP) (ρ iA))`. -/
def ZFFormula.isNicePoolInsertF (iP iA iOne iB : ℕ) : ZFFormula :=
  .ex (.and (isTcSingletonF (iA + 1) 0)
    (.all ((ZFFormula.mem 0 (iB + 2)).iff
      (.or (.eq 0 (iOne + 2))
        (.and (isNameF (iP + 2) 0)
          (ball 0 (bex 2 (bex (iP + 4) (isPair 1 0 2)))))))))

theorem realize_isNicePoolInsertF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iA iOne iB : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hAM : ρ iA ∈ M) (hOneM : ρ iOne ∈ M) (hBM : ρ iB ∈ M) :
    Realize M (ZFFormula.isNicePoolInsertF iP iA iOne iB) ρ ↔
      ρ iB = insert (ρ iOne) (niceNamePool M (ρ iP) (ρ iA)) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isNicePoolInsertF
  rw [realize_ex]
  constructor
  · rintro ⟨T, hTM, hR⟩
    rw [realize_and, realize_isTcSingletonF (by simpa using hAM) hTM, realize_all] at hR
    obtain ⟨hTEq, hAll⟩ := hR
    simp only [envCons_zero, envCons_succ] at hTEq
    subst hTEq
    ext τ
    rw [ZFSet.mem_insert_iff, mem_niceNamePool hPM hAM]
    constructor
    · intro hτB
      have hτM := hT hBM hτB
      have hTτ := hAll τ hτM; rw [realize_iff] at hTτ
      have hI := hTτ.mp hτB
      rw [realize_or, realize_eq, realize_and] at hI
      rcases hI with hEq | ⟨hN, hSub⟩
      · exact Or.inl hEq
      · refine Or.inr ⟨hτM, fun pr hpr => ?_,
          (realize_isNameF (by simpa only [envCons_succ] using hPM) hτM).mp hN⟩
        rw [realize_ball_of_transitive hT hτM] at hSub
        have hP := hSub pr hpr
        rw [realize_bex_of_transitive hT hTM] at hP
        obtain ⟨σ, hσT, hP2⟩ := hP
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hP2
        obtain ⟨p, hpP, hEq⟩ := hP2
        have hEq' : pr = ZFSet.pair σ p := (realize_isPair hT (by simpa using hT hτM hpr)).mp hEq
        exact hEq' ▸ ZFSet.pair_mem_prod.mpr ⟨hσT, hpP⟩
    · rintro (rfl | ⟨hτM, hτSub, hτN⟩)
      · have hT1 := hAll (ρ iOne) hOneM; rw [realize_iff] at hT1
        refine hT1.mpr ?_
        rw [realize_or, realize_eq]; exact Or.inl rfl
      · have hTτ := hAll τ hτM; rw [realize_iff] at hTτ
        refine hTτ.mpr ?_
        rw [realize_or, realize_and]
        refine Or.inr ⟨(realize_isNameF (by simpa only [envCons_succ] using hPM) hτM).mpr hτN, ?_⟩
        rw [realize_ball_of_transitive hT hτM]
        intro pr hpr
        obtain ⟨σ, hσT, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hτSub hpr)
        rw [realize_bex_of_transitive hT hTM]
        refine ⟨σ, hσT, ?_⟩
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
        exact ⟨p, hpP, (realize_isPair hT (by simpa using hT hτM hpr)).mpr rfl⟩
  · intro hEq
    have hTM : tc ({ρ iA} : ZFSet.{u}) ∈ M := tc_mem (TransitiveModel.singleton_mem hAM)
    refine ⟨tc ({ρ iA} : ZFSet.{u}), hTM, ?_⟩
    rw [realize_and, realize_isTcSingletonF (by simpa using hAM) hTM, realize_all]
    refine ⟨rfl, fun τ hτM => ?_⟩
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_and,
      realize_isNameF (by simpa using hPM) hτM, realize_ball_of_transitive hT hτM]
    simp only [envCons_zero, envCons_succ, hEq, ZFSet.mem_insert_iff, mem_niceNamePool hPM hAM]
    refine or_congr_right ⟨fun ⟨_, hSub, hN⟩ => ⟨hN, fun pr hpr => ?_⟩, fun ⟨hN, hSub⟩ =>
      ⟨hτM, fun pr hpr => ?_, hN⟩⟩
    · obtain ⟨σ, hσT, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
      rw [realize_bex_of_transitive hT hTM]
      refine ⟨σ, hσT, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      exact ⟨p, hpP, (realize_isPair hT (by simpa using hT hτM hpr)).mpr rfl⟩
    · have hP := hSub pr hpr
      rw [realize_bex_of_transitive hT hTM] at hP
      obtain ⟨σ, hσT, hP2⟩ := hP
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hP2
      obtain ⟨p, hpP, hPair⟩ := hP2
      have hPairEq : pr = ZFSet.pair σ p :=
        (realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hT hτM hpr)).mp hPair
      exact hPairEq ▸ ZFSet.pair_mem_prod.mpr ⟨hσT, hpP⟩

/-- Stage-`β` goodness predicate for the Laver-guided iteration with function `f`:
`f` is a function and `f(β)` is a triple `((QP, Qle), Qone)` of `P`-names forced by `∅` to be a
proper forcing poset over `(P, le)`. -/
def PFAStageGood (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : Prop :=
  IsFunction f ∧ ∃ QP Qle Qone : ZFSet.{u},
    ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f ∧
    IsGoodStageTriple M P le QP Qle Qone

/-- First-order formula which says that `ρ if_` is a function, that its value at `ρ iβ` is the
triple `((ρ iQP, ρ iQle), ρ iQone)`, and that this triple satisfies `IsGoodStageTriple` over
`(ρ iP, ρ iLe)`. -/
def ZFFormula.isPfaStageTripleF (if_ iβ iP iLe iQP iQle iQone : ℕ) : ZFFormula :=
  .and (isFunctionF if_)
    (.and (isGoodStageTripleF iP iLe iQP iQle iQone)
      (.ex (.and (isPair (iQP + 1) (iQle + 1) 0)
        (.ex (.and (isPair 1 (iQone + 2) 0) (pairMemF (iβ + 2) 0 (if_ + 2)))))))

theorem realize_isPfaStageTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQP iQle iQone : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M)
    (hQPM : ρ iQP ∈ M) (hQleM : ρ iQle ∈ M) (hQoneM : ρ iQone ∈ M) :
    Realize M (ZFFormula.isPfaStageTripleF if_ iβ iP iLe iQP iQle iQone) ρ ↔
      IsFunction (ρ if_) ∧
      ZFSet.pair (ρ iβ) (ZFSet.pair (ZFSet.pair (ρ iQP) (ρ iQle)) (ρ iQone)) ∈ ρ if_ ∧
      IsGoodStageTriple M (ρ iP) (ρ iLe) (ρ iQP) (ρ iQle) (ρ iQone) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isPfaStageTripleF
  rw [realize_and, realize_isFunctionF hfM, realize_and,
    realize_isGoodStageTripleF hPM hLeM hQPM hQleM hQoneM, realize_ex]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨hG, w, hwM, hW, t, htM, hT', hIn⟩
    have hwEq : w = ZFSet.pair (ρ iQP) (ρ iQle) := (realize_isPair hT hwM).mp hW
    have htEq : t = ZFSet.pair w (ρ iQone) := (realize_isPair hT htM).mp hT'
    rw [realize_pairMemF (by simpa only [envCons_succ] using hfM)] at hIn
    simp only [envCons_zero, envCons_succ, htEq, hwEq] at hIn
    exact ⟨hIn, hG⟩
  · rintro ⟨hIn, hG⟩
    have hwM : ZFSet.pair (ρ iQP) (ρ iQle) ∈ M := TransitiveModel.pair_mem hQPM hQleM
    have htM : ZFSet.pair (ZFSet.pair (ρ iQP) (ρ iQle)) (ρ iQone) ∈ M :=
      TransitiveModel.pair_mem hwM hQoneM
    refine ⟨hG, _, hwM, (realize_isPair hT hwM).mpr rfl, _, htM, (realize_isPair hT htM).mpr rfl,
      (realize_pairMemF (by simpa only [envCons_succ] using hfM)).mpr hIn⟩

end

end TopologyByExample.Forcing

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
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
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
# The iteration guided by a Laver function

Let `κ` be an ordinal and `f` a set in `M`. We define the countable support iteration of length `κ`
which uses at stage `β` the poset named by `f(β)` if this is a triple of names forced to be a proper
poset, and the poset with one element otherwise. It is proper in `M` and preserves `ω₁`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- The countable support iteration guided by `f`, for an ordinal `κ ∈ M` and a parameter
`f ∈ M`. -/
def pfaIterSpec (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    CSIterSpec M κ where
  κ_mem := hκM
  κ_ord := hκOrd
  stageB := pfaStageB M.carrier f
  stageQP := pfaStageQP M.carrier f
  stageQle := pfaStageQle M.carrier f
  stageQone := pfaStageQone M.carrier f
  stageB_mem := fun β P le _ hPM _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      obtain ⟨h1, _, h3⟩ := triple_components_mem hfM hMem
      rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
      exact TransitiveModel.insert_mem h3 (niceNamePool_mem hPM h1)
    · rw [(pfaStageNotGood_eq hG).2.2.2]; exact trivB_mem
  stageQP_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).1]
      exact (triple_components_mem hfM hMem).1
    · rw [(pfaStageNotGood_eq hG).1]; exact trivQP_mem
  stageQle_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
      exact (triple_components_mem hfM hMem).2.1
    · rw [(pfaStageNotGood_eq hG).2.1]; exact trivQle_mem
  stageQone_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).2.2.1]
      exact (triple_components_mem hfM hMem).2.2
    · rw [(pfaStageNotGood_eq hG).2.2.1]; exact TransitiveModel.empty_mem M.carrier
  stageB_def := haveI : TransitiveModel M.carrier := M.model; pfaStageB_def hfM
  stageQP_def := haveI : TransitiveModel M.carrier := M.model; pfaStageQP_def hfM
  stageQle_def := haveI : TransitiveModel M.carrier := M.model; pfaStageQle_def hfM
  stage_forced := fun β _ P hOne => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P.P P.le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, _, _, hRaw, hN1, hN2, hN3, hF⟩ := hG
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      have hEqs := pfaStageGood_eq hfFn hMem ⟨P.P_mem, P.le_mem, hRaw, hN1, hN2, hN3, hF⟩
      have hPEq : mkForcingPosetOfRaw P.P_mem P.le_mem (TransitiveModel.empty_mem M.carrier) hRaw =
          P := ForcingPoset.ext_fields rfl rfl hOne.symm
      have hF' : Forces P (ZFFormula.isProperPosetF 0 1 2) ∅
          (envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))) := hPEq ▸ hF
      let Q : ForcedPosetData M P := {
        B := insert Qone (niceNamePool M.carrier P.P QP)
        qP := QP
        qLe := Qle
        qOne := Qone
        B_mem := TransitiveModel.insert_mem h3 (niceNamePool_mem P.P_mem h1)
        Q_P_mem := h1
        Q_le_mem := h2
        Q_one_mem := h3
        B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hN3)
          (fun h => ((mem_niceNamePool P.P_mem h1).mp h).2.2)
        Q_P_name := hN1
        Q_le_name := hN2
        Q_one_name := hN3
        Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
        evalPoset := fun {G} hG' => by
          let MG := (M.extend P hG').carrier
          have : TransitiveModel MG := (M.extend P hG').model
          have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG'.one_mem
          let ρN := envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))
          have hReal : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρN) :=
            (truth_lemma hG' (ZFFormula.isProperPosetF 0 1 2)
              (fun i => by rcases i with _ | _ | _ | i <;>
                [exact h1; exact h2; exact h3; exact TransitiveModel.empty_mem M.carrier])
              (fun i => by rcases i with _ | _ | _ | i <;>
                [exact hN1; exact hN2; exact hN3; exact isName_empty P.P])).mpr ⟨∅, h0G, hF'⟩
          have hV1 : val G QP ∈ MG := ⟨QP, h1, hN1, rfl⟩
          have hV2 : val G Qle ∈ MG := ⟨Qle, h2, hN2, rfl⟩
          have hV3 : val G Qone ∈ MG := ⟨Qone, h3, hN3, rfl⟩
          obtain ⟨hRawQ, _⟩ := (realize_isProperPosetF (iP := 0) (ile := 1) (ione := 2)
            (ρ := val G ∘ ρN) hV1 hV2 hV3).mp hReal
          exact ⟨mkForcingPosetOfRaw hV1 hV2 hV3 hRawQ, rfl, rfl, rfl⟩
        B_full := fun r hrP σ hσM hσN hrMem => by
          obtain ⟨τ, hτP, hEq⟩ := niceNamePool_full M P h1 hN1 r hrP σ hσM hσN hrMem
          exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτP), hEq⟩
      }
      exact ⟨Q, hEqs.2.2.2.symm, hEqs.1.symm, hEqs.2.1.symm, hEqs.2.2.1.symm⟩
    · obtain ⟨Q, hB, hQP, hQle, hQone, _⟩ := trivForcedPosetData M P hOne
      have hEqs := pfaStageNotGood_eq hG
      exact ⟨Q, hB.trans hEqs.2.2.2.symm, hQP.trans hEqs.1.symm, hQle.trans hEqs.2.1.symm,
        hQone.trans hEqs.2.2.1.symm⟩

/-- The length-`κ` Laver-guided countable-support proper forcing poset `P_κ`. -/
def pfaIterPoset (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    ForcingPoset M.carrier :=
  csIterPoset M (pfaIterSpec M hκM hκOrd hfM) (ZFSet.mem_insert κ κ)

/-- Every stage iterand of `pfaIterSpec M κ f` is forced to be proper. -/
theorem pfaIterSpec_allProper (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    CSIterAllProper M (pfaIterSpec M hκM hκOrd hfM) := by
  have : TransitiveModel M.carrier := M.model
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro β hβ G hG
  let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hβ)
  let Q := csIterStageQ M spec hβ
  let MG := (M.extend Pβ hG).carrier
  have : TransitiveModel MG := (M.extend Pβ hG).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  by_cases hGood : PFAStageGood M.carrier f β Pβ.P Pβ.le
  · obtain ⟨hfFn, QP, Qle, Qone, hMem, _, _, hRaw, hN1, hN2, hN3, hF⟩ := hGood
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    have hEqs := pfaStageGood_eq hfFn hMem ⟨Pβ.P_mem, Pβ.le_mem, hRaw, hN1, hN2, hN3, hF⟩
    have hPEq : mkForcingPosetOfRaw Pβ.P_mem Pβ.le_mem (TransitiveModel.empty_mem M.carrier) hRaw =
        Pβ := ForcingPoset.ext_fields rfl rfl rfl
    have hF' : Forces Pβ (ZFFormula.isProperPosetF 0 1 2) ∅
        (envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))) := hPEq ▸ hF
    let ρN := envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))
    have hReal : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρN) :=
      (truth_lemma hG (ZFFormula.isProperPosetF 0 1 2)
        (fun i => by rcases i with _ | _ | _ | i <;>
          [exact h1; exact h2; exact h3; exact TransitiveModel.empty_mem M.carrier])
        (fun i => by rcases i with _ | _ | _ | i <;>
          [exact hN1; exact hN2; exact hN3; exact isName_empty Pβ.P])).mpr ⟨∅, h0G, hF'⟩
    have hV1 : val G QP ∈ MG := ⟨QP, h1, hN1, rfl⟩
    have hV2 : val G Qle ∈ MG := ⟨Qle, h2, hN2, rfl⟩
    have hV3 : val G Qone ∈ MG := ⟨Qone, h3, hN3, rfl⟩
    obtain ⟨hRawQ, hPropQ⟩ := (realize_isProperPosetF (iP := 0) (ile := 1) (ione := 2)
      (ρ := val G ∘ ρN) hV1 hV2 hV3).mp hReal
    have hQEq : Q.eval hG = mkForcingPosetOfRaw hV1 hV2 hV3 hRawQ := by
      have hP : (Q.eval hG).P = val G QP := by
        rw [Q.eval_P hG, csIterStageQ_QP]; exact congrArg (val G) hEqs.1
      have hL : (Q.eval hG).le = val G Qle := by
        rw [Q.eval_le hG, csIterStageQ_Qle]; exact congrArg (val G) hEqs.2.1
      have hO : (Q.eval hG).one = val G Qone := by
        rw [Q.eval_one hG, csIterStageQ_Qone]; exact congrArg (val G) hEqs.2.2.1
      exact ForcingPoset.ext_fields hP hL hO
    rwa [hQEq]
  · have hEqs := pfaStageNotGood_eq hGood
    refine isProperIn_of_hasCCC (Q.eval hG) fun A hAM hAAnti => ?_
    have hASub : A ⊆ {∅} := by
      have h1 := hAAnti.1
      rw [Q.eval_P hG, csIterStageQ_QP] at h1
      have h2 : A ⊆ val G trivQP := (congrArg (val G) hEqs.1) ▸ h1
      unfold trivQP at h2
      rwa [val_check h0G {∅}] at h2
    exact isCountableIn_of_subset hAM
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)) hASub
      (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
        (by have hEq : ({∅} : ZFSet.{u}) = insert ∅ ∅ := by ext z; simp only [ZFSet.mem_singleton,
            insert_empty_eq]
            rw [hEq]; exact isFiniteIn_insert (TransitiveModel.empty_mem MG)
              (TransitiveModel.empty_mem MG) isFiniteIn_empty))

/-- The poset `pfaIterPoset` of the iteration of length `κ` is proper in `M`. -/
theorem pfaIterPoset_isProper (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    IsProperIn M.carrier (pfaIterPoset M hκM hκOrd hfM) :=
  csIter_isProper (pfaIterSpec M hκM hκOrd hfM) (pfaIterSpec_allProper M hκM hκOrd hfM)

/-- Every generic extension by `pfaIterPoset` preserves `ω₁^M`. -/
theorem pfaIterPoset_preserves_aleph1 (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (pfaIterPoset M hκM hκOrd hfM) G) :
    aleph1In (M.extend (pfaIterPoset M hκM hκOrd hfM) hG).carrier = aleph1In M.carrier :=
  csIter_preserves_aleph1 (pfaIterSpec M hκM hκOrd hfM)
    (pfaIterSpec_allProper M hκM hκOrd hfM) hG

end

end TopologyByExample.Forcing

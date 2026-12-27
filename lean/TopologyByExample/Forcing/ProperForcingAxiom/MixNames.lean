/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.MixTwo
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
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
# Names which are always proper posets

Let `P` be a poset of `M` with greatest element `∅`. Every proper poset of a generic extension by
`P` is the value of a triple of names which the condition `∅` forces to be a proper poset.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Given any proper forcing poset `Q` in `M[G]` (for `P` with `P.one = ∅`), there exist `P`-names
`QP', Qle', Qone' ∈ M` forced by `∅` to be a proper forcing poset (`IsGoodStageTriple M P.P P.le
QP' Qle' Qone'`) whose `G`-evaluations equal `Q.P, Q.le, Q.one`. -/
theorem mixProperPosetNames (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hOne : poset.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (Q : ForcingPoset (M.extend poset hG).carrier)
    (hProper : IsProperIn (M.extend poset hG).carrier Q) :
    ∃ QP' Qle' Qone', QP' ∈ M.carrier ∧ Qle' ∈ M.carrier ∧ Qone' ∈ M.carrier ∧
      IsGoodStageTriple M.carrier poset.P poset.le QP' Qle' Qone' ∧
      val G QP' = Q.P ∧ val G Qle' = Q.le ∧ val G Qone' = Q.one := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  obtain ⟨σP, hσPM, hσPN, hValP⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hValLe⟩ := Q.le_mem
  obtain ⟨σOne, hσOneM, hσOneN, hValOne⟩ := Q.one_mem
  let ρ : ℕ → ZFSet.{u} := envCons σP (envCons σLe (envCons σOne (fun _ => ∅)))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hσOneM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hσOneN | _ + 3 => isName_empty poset.P
  have hRealG : Realize (M.extend poset hG).carrier
      (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρ) := by
    rw [realize_isProperPosetF (by simpa [ρ, hValP] using Q.P_mem)
      (by simpa [ρ, hValLe] using Q.le_mem) (by simpa [ρ, hValOne] using Q.one_mem)]
    have hRawQ : IsRawForcingPoset ((val G ∘ ρ) 0) ((val G ∘ ρ) 1) ((val G ∘ ρ) 2) := by
      simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, hValP, hValLe, hValOne]
      exact ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
        fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2, Q.le_one⟩
    refine ⟨hRawQ, ?_⟩
    have hQEq : mkForcingPosetOfRaw (by simpa [ρ, hValP] using Q.P_mem)
        (by simpa [ρ, hValLe] using Q.le_mem) (by simpa [ρ, hValOne] using Q.one_mem) hRawQ = Q :=
      ForcingPoset.ext_fields hValP hValLe hValOne
    rw [hQEq]; exact hProper
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isProperPosetF 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h0P : (∅ : ZFSet.{u}) ∈ poset.P := hOne ▸ poset.one_mem_P
  let QP' := mixTwo poset p₀ σP trivQP
  let Qle' := mixTwo poset p₀ σLe trivQle
  let Qone' := mixTwo poset p₀ σOne trivQone
  have hQP'M : QP' ∈ M.carrier := mixTwo_mem poset hp₀M hσPM trivQP_mem
  have hQle'M : Qle' ∈ M.carrier := mixTwo_mem poset hp₀M hσLeM trivQle_mem
  have hQone'M : Qone' ∈ M.carrier := mixTwo_mem poset hp₀M hσOneM (TransitiveModel.empty_mem _)
  have hQP'N : IsName poset.P QP' := isName_mixTwo poset hσPN (isName_check h0P _)
  have hQle'N : IsName poset.P Qle' := isName_mixTwo poset hσLeN (isName_check h0P _)
  have hQone'N : IsName poset.P Qone' := isName_mixTwo poset hσOneN (isName_empty poset.P)
  have hRawP : IsRawForcingPoset poset.P poset.le ∅ :=
    ⟨h0P, poset.le_subset, poset.le_refl, fun _ _ _ _ _ _ h1 h2 => poset.le_trans h1 h2,
     hOne ▸ poset.le_one⟩
  have hPEq : mkForcingPosetOfRaw poset.P_mem poset.le_mem (TransitiveModel.empty_mem M.carrier)
      hRawP = poset := ForcingPoset.ext_fields rfl rfl hOne.symm
  refine ⟨QP', Qle', Qone', hQP'M, hQle'M, hQone'M,
    ⟨poset.P_mem, poset.le_mem, hRawP, hQP'N, hQle'N, hQone'N, ?_⟩,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValP,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValLe,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValOne⟩
  rw [hPEq]
  let ρ' : ℕ → ZFSet.{u} := envCons QP' (envCons Qle' (envCons Qone' (fun _ => ∅)))
  have hρ'M : ∀ i, ρ' i ∈ M.carrier := fun
    | 0 => hQP'M | 1 => hQle'M | 2 => hQone'M | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρ'N : ∀ i, IsName poset.P (ρ' i) := fun
    | 0 => hQP'N | 1 => hQle'N | 2 => hQone'N | _ + 3 => isName_empty poset.P
  refine (forces_iff_forall_generic M poset (ZFFormula.isProperPosetF 0 1 2) h0P hρ'M hρ'N).mpr ?_
  intro H hH _
  have : TransitiveModel (genericExtension M.carrier poset.P H) := (M.extend poset hH).model
  by_cases hp₀H : p₀ ∈ H
  · have hEnv : (val H ∘ ρ') = (val H ∘ ρ) := by
      funext i; rcases i with _ | _ | _ | i
      · exact val_mixTwo_of_mem poset hH hp₀H
      · exact val_mixTwo_of_mem poset hH hp₀H
      · exact val_mixTwo_of_mem poset hH hp₀H
      · rfl
    rw [hEnv]
    exact (truth_lemma hH (ZFFormula.isProperPosetF 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
  · have hEnv : (val H ∘ ρ') = envCons ({∅} : ZFSet.{u})
        (envCons ({ZFSet.pair ∅ ∅} : ZFSet.{u}) (envCons (∅ : ZFSet.{u}) (fun _ => ∅))) := by
      funext i; rcases i with _ | _ | _ | i
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans
          (val_check (hOne ▸ hH.one_mem) _)
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans
          (val_check (hOne ▸ hH.one_mem) _)
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans (val_empty H)
      · exact val_empty H
    rw [hEnv]
    have h0MH : (∅ : ZFSet.{u}) ∈ (M.extend poset hH).carrier := TransitiveModel.empty_mem _
    have hPMH : ({∅} : ZFSet.{u}) ∈ (M.extend poset hH).carrier :=
      TransitiveModel.singleton_mem h0MH
    have hLeMH : ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∈ (M.extend poset hH).carrier :=
      TransitiveModel.singleton_mem (TransitiveModel.pair_mem h0MH h0MH)
    rw [realize_isProperPosetF hPMH hLeMH h0MH]
    have hRawT : IsRawForcingPoset ({∅} : ZFSet.{u}) ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∅ :=
      ⟨ZFSet.mem_singleton.mpr rfl,
       fun z hz => by
          rw [ZFSet.mem_singleton.mp hz]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩,
       fun p hp => by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl,
       fun p hp q _ r hr _ _ => by
         rw [ZFSet.mem_singleton.mp hp, ZFSet.mem_singleton.mp hr]
         exact ZFSet.mem_singleton.mpr rfl,
       fun p hp => by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl⟩
    refine ⟨hRawT, isProperIn_of_hasCCC (M := genericExtension M.carrier poset.P H)
      (mkForcingPosetOfRaw hPMH hLeMH h0MH hRawT) (fun A hAM hAnti =>
        hasInjectionIn_trans hAM hPMH TransitiveModel.omega_mem
          (hasInjectionIn_of_subset hAM hAnti.1)
          (hasInjectionIn_of_subset hPMH fun z hz => by
            rw [ZFSet.mem_singleton.mp hz]; exact zfNat_mem_omega 0))⟩

end

end TopologyByExample.Forcing

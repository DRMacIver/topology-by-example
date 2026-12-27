/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# The proper forcing axiom as a sentence

A closed sentence which holds in a transitive model of ZFC if and only if the model satisfies the
proper forcing axiom.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Closed first-order sentence expressing `PFAIn M`. -/
def pfaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all ((isProperPosetF 2 1 0).imp
        (all ((ZFFormula.and (hasInjectionF 0 4)
            (ball 0 (ball 4 (bex 1 (pairMemF 0 1 5))))).imp
          (.ex (ZFFormula.and (subset 0 4)
            (ZFFormula.and (.mem 2 0)
              (ZFFormula.and (ball 0 (ball 5 ((pairMemF 1 0 5).imp (.mem 0 2))))
                (ZFFormula.and
                  (ball 0 (ball 1 (bex 2 (ZFFormula.and (pairMemF 0 2 6) (pairMemF 0 1 6)))))
                  (ball 1 (bex 1 (.mem 0 1)))))))))))))))))

theorem isSentence_pfaSentence : pfaSentence.IsSentence := rfl

theorem satisfies_pfaSentence : Satisfies M pfaSentence ↔ PFAIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  unfold Satisfies pfaSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hwOm, w1, hw1M, hw1Eq, hAll⟩
    have hwEq : w = ZFSet.omega.{u} := (realize_isOmega_iff hT hwM).mp hwOm
    subst hwEq
    rw [realize_isCardSuccF (by simpa only [envCons_succ, envCons_zero] using hW) hw1M] at hw1Eq
    simp only [envCons_zero, envCons_succ] at hw1Eq
    have hw1 : w1 = aleph1In M := hw1Eq
    subst hw1
    rw [realize_all] at hAll
    intro poset hProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    have h1 := hAll poset.P poset.P_mem
    rw [realize_all] at h1
    have h1' := h1 poset.le poset.le_mem
    rw [realize_all] at h1'
    have h1'' := h1' poset.one poset.one_mem
    rw [realize_imp, realize_isProperPosetF (by simpa using poset.P_mem)
      (by simpa using poset.le_mem) (by simpa using poset.one_mem)] at h1''
    have hRaw : IsRawForcingPoset poset.P poset.le poset.one :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
       fun _ _ _ _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h2 := h1'' ⟨hRaw, hProp⟩
    rw [realize_all] at h2
    have h2' := h2 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using h1M),
      realize_ball_of_transitive hT h𝒟M] at h2'
    have hDReal : ∀ D ∈ 𝒟,
        Realize M (ball 4 (bex 1 (pairMemF 0 1 5)))
          (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
            (envCons (aleph1In M) (envCons ZFSet.omega fun _ => ∅))))))) := fun D hD => by
      rw [realize_ball_of_transitive hT (by simpa using poset.P_mem)]
      intro u huP
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT h𝒟M hD)]
      obtain ⟨d, hdD, hdu⟩ := h𝒟Dense D hD u huP
      refine ⟨d, hdD, ?_⟩
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using poset.le_mem)]
      exact hdu
    obtain ⟨H, hHM, hHSub, hOneH, hUp, hDir, hMeet⟩ := h2' ⟨h𝒟Inj, hDReal⟩
    rw [realize_subset hT hHM] at hHSub
    rw [realize_ball_of_transitive hT hHM] at hUp hDir
    rw [realize_ball_of_transitive hT (by simpa using h𝒟M)] at hMeet
    refine ⟨H, hHM, hHSub, hOneH, fun p hpH q hqP hpq => ?_, fun p hpH q hqH => ?_, fun D hD𝒟 => ?_⟩
    · have hUp' := hUp p hpH
      rw [realize_ball_of_transitive hT (by simpa using poset.P_mem)] at hUp'
      have hUp'' := hUp' q hqP
      rw [realize_imp, realize_pairMemF (by simpa using poset.le_mem)] at hUp''
      exact hUp'' hpq
    · have hDir' := hDir p hpH
      rw [realize_ball_of_transitive hT (by simpa using hHM)] at hDir'
      have hDir'' := hDir' q hqH
      rw [realize_bex_of_transitive hT (by simpa using hHM)] at hDir''
      obtain ⟨r, hrH, hr1, hr2⟩ := hDir''
      rw [realize_pairMemF (by simpa using poset.le_mem)] at hr1 hr2
      exact ⟨r, hrH, hr1, hr2⟩
    · have hMeet' := hMeet D hD𝒟
      rw [realize_bex_of_transitive hT (by simpa using hHM)] at hMeet'
      exact hMeet'
  · intro hPFA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1M, (realize_isCardSuccF (by simpa using hW) h1M).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hLeM
    rw [realize_all]; intro one hOneM
    rw [realize_imp, realize_isProperPosetF (by simpa only [envCons_succ, envCons_zero] using hPM)
      (by simpa using hLeM) (by simpa using hOneM)]
    rintro ⟨hRaw, hProp⟩
    rw [realize_all]; intro 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using h1M),
      realize_ball_of_transitive hT h𝒟M]
    rintro ⟨h𝒟Inj, hDReal⟩
    let poset := mkForcingPosetOfRaw hPM hLeM hOneM hRaw
    have h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD u huP => by
      have h1 := hDReal D hD
      rw [realize_ball_of_transitive hT (by simpa using hPM)] at h1
      have h2 := h1 u huP
      rw [realize_bex_of_transitive hT (by simpa using hT h𝒟M hD)] at h2
      obtain ⟨d, hdD, hdu⟩ := h2
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)] at hdu
      exact ⟨d, hdD, hdu⟩
    obtain ⟨H, hHM, hHSub, hOneH, hUp, hDir, hMeet⟩ := hPFA poset hProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    refine ⟨H, hHM, (realize_subset hT hHM).mpr hHSub, hOneH, ?_, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT hHM]
      intro p hpH
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hPM)]
      intro q hqP
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)]
      exact fun hpq => hUp p hpH q hqP hpq
    · rw [realize_ball_of_transitive hT hHM]
      intro p hpH
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hHM)]
      intro q hqH
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hHM)]
      obtain ⟨r, hrH, hr1, hr2⟩ := hDir p hpH q hqH
      refine ⟨r, hrH, ?_, ?_⟩
      · rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)]; exact hr1
      · rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hLeM)]; exact hr2
    · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using h𝒟M)]
      intro D hD𝒟
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hHM)]
      exact hMeet D hD𝒟

end

end TopologyByExample.Forcing

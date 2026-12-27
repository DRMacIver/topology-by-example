/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.Formulas
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.Models
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# Independence of Martin's axiom

Closed sentences for `𝔰 = ℵ₁`, `𝔭 = 𝔠` and the two forms of Martin's axiom. Each of them is
independent of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

open ZFFormula

/-! ### The four closed sentences -/

/-- Closed first-order sentence for `𝔰 = ℵ₁`. -/
def splittingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 2 0)
        (.ex (.and (ball 0 (isInfSubOmegaF 4 0))
          (.and (hasInjectionF 0 2)
            (ball 1 ((isInfSubOmegaF 4 0).imp (bex 1 (splitsF 5 0 1))))))))))))

theorem isSentence_splittingNumberEqAleph1Sentence :
    splittingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_splittingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M splittingNumberEqAleph1Sentence ↔ SplittingNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies splittingNumberEqAleph1Sentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    rw [realize_ex] at h2
    obtain ⟨pw, hpwM, hpw, h3⟩ := h2
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    rw [realize_ex] at h3
    obtain ⟨𝒮, h𝒮M, hInf, hInj, hSplit⟩ := h3
    rw [realize_ball_of_transitive hT h𝒮M] at hInf
    rw [realize_hasInjectionF hT h𝒮M (by simpa using hW1)] at hInj
    rw [realize_ball_of_transitive hT (by simpa using hPW)] at hSplit
    refine ⟨𝒮, h𝒮M, fun S hS => ?_, by simpa using hInj, fun A hAP hAInf => ?_⟩
    · have hS' := hInf S hS
      rw [realize_isInfSubOmegaF (by simp) (hT h𝒮M hS)] at hS'; exact hS'
    · have hA1 := hSplit A hAP
      rw [realize_imp, realize_isInfSubOmegaF (by simp) (hT hPW hAP),
        realize_bex_of_transitive hT (by simpa using h𝒮M)] at hA1
      obtain ⟨S, hS, hSp⟩ := hA1 hAInf
      rw [realize_splitsF (by simp) (by simpa using hT hPW hAP)
        ((TransitiveModel.mem_powersetIn hW).mp hAP).2] at hSp
      exact ⟨S, hS, hSp⟩
  · rintro ⟨𝒮, h𝒮M, h𝒮Inf, h𝒮Inj, h𝒮Split⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨𝒮, h𝒮M, ?_, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT h𝒮M]
      intro S hS; exact (realize_isInfSubOmegaF (by simp) (hT h𝒮M hS)).mpr (h𝒮Inf S hS)
    · rw [realize_hasInjectionF hT h𝒮M (by simpa using hW1)]; simpa using h𝒮Inj
    · rw [realize_ball_of_transitive hT (by simpa using hPW)]
      intro A hAP
      rw [realize_imp, realize_isInfSubOmegaF (by simp) (hT hPW hAP),
        realize_bex_of_transitive hT (by simpa using h𝒮M)]
      intro hAInf
      obtain ⟨S, hS, hSp⟩ := h𝒮Split A hAP hAInf
      exact ⟨S, hS, (realize_splitsF (by simp) (by simpa using hT hPW hAP)
        ((TransitiveModel.mem_powersetIn hW).mp hAP).2).mpr hSp⟩

/-- Closed first-order sentence for `𝔭 = 𝔠`. -/
def pseudoIntersectionNumberEqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all ((ZFFormula.and (isOrdinal 0) (.not (hasInjectionF 1 0))).imp
        (all ((ZFFormula.and (hasInjectionF 0 1) (hasSFIPF 3 2 0)).imp
          (bex 2 (.and (isInfSubOmegaF 4 0) (ball 1 (almostSubsetF 5 1 0)))))))))))

theorem isSentence_pseudoIntersectionNumberEqContinuumSentence :
    pseudoIntersectionNumberEqContinuumSentence.IsSentence := rfl

theorem satisfies_pseudoIntersectionNumberEqContinuumSentence_iff
    {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M pseudoIntersectionNumberEqContinuumSentence ↔
      PseudoIntersectionNumberEqContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies pseudoIntersectionNumberEqContinuumSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨pw, hpwM, hpw, h2⟩ := h1
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    rw [realize_all] at h2
    intro κ hκM hκOrd hκLt ℱ hℱM hℱInj hSFIP
    have h3 := h2 κ hκM
    rw [realize_imp, realize_and, realize_isOrdinal hT hκM, realize_not,
      realize_hasInjectionF hT (by simpa using hPW) hκM, realize_all] at h3
    have h4 := h3 ⟨hκOrd, hκLt⟩ ℱ hℱM
    rw [realize_imp, realize_and, realize_hasInjectionF hT hℱM (by simpa using hκM),
      realize_hasSFIPF (by simp) (by simp) hℱM,
      realize_bex_of_transitive hT (by simpa using hPW)] at h4
    obtain ⟨P, hPP, hPBody⟩ := h4 ⟨hℱInj, hSFIP⟩
    rw [realize_and, realize_isInfSubOmegaF (by simp) (hT hPW hPP),
      realize_ball_of_transitive hT (by simpa using hℱM)] at hPBody
    refine ⟨P, hPP, hPBody.1, fun X hX => ?_⟩
    have hX' := hPBody.2 X hX
    rw [realize_almostSubsetF (by simp) (by simpa using hT hPW hPP)] at hX'; exact hX'
  · intro hP
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_and, realize_isOrdinal hT hκM, realize_not,
      realize_hasInjectionF hT (by simpa using hPW) hκM, realize_all]
    rintro ⟨hκOrd, hκLt⟩ ℱ hℱM
    rw [realize_imp, realize_and, realize_hasInjectionF hT hℱM (by simpa using hκM),
      realize_hasSFIPF (by simp) (by simp) hℱM,
      realize_bex_of_transitive hT (by simpa using hPW)]
    rintro ⟨hℱInj, hSFIP⟩
    obtain ⟨P, hPP, hPInf, hPAS⟩ := hP κ hκM hκOrd hκLt ℱ hℱM hℱInj hSFIP
    refine ⟨P, hPP, ?_⟩
    rw [realize_and, realize_isInfSubOmegaF (by simp) (hT hPW hPP),
      realize_ball_of_transitive hT (by simpa using hℱM)]
    exact ⟨hPInf, fun X hX =>
      (realize_almostSubsetF (by simp) (by simpa using hT hPW hPP)).mpr (hPAS X hX)⟩

/-- Closed first-order sentence for `MA(σ-centred)`. -/
def martinAxiomSigmaCentredSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (isSigmaCentredF 4 2 1)).imp
          (all ((ZFFormula.and (.not (hasInjectionF 4 0)) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomSigmaCentredSentence :
    martinAxiomSigmaCentredSentence.IsSentence := rfl

theorem satisfies_martinAxiomSigmaCentredSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomSigmaCentredSentence ↔ MartinAxiomSigmaCentredIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies martinAxiomSigmaCentredSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨pw, hpwM, hpw, h2⟩ := h1
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    intro poset hSig 𝒟 h𝒟M h𝒟Lt h𝒟Dense
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isSigmaCentredF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hSig⟩ 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_not, realize_hasInjectionF hT (by simpa using hPW) h𝒟M,
      realize_ball_of_transitive hT h𝒟M, realize_ex] at h6
    have hDense' : ∀ D ∈ 𝒟, Realize M (isDenseF 4 3 0)
        (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
          (envCons (TransitiveModel.powersetIn M ZFSet.omega)
            (envCons ZFSet.omega (fun _ => ∅)))))))) :=
      fun D hD => (realize_isDenseF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
        (hT h𝒟M hD)).mpr (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨h𝒟Lt, hDense'⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ball_of_transitive hT (by simpa using h𝒟M)] at hHBody
    refine ⟨H, hHM, hHBody.1.1, hHBody.1.2.1, hHBody.1.2.2.1, hHBody.1.2.2.2, fun D hD => ?_⟩
    have h7 := hHBody.2 D hD
    rw [realize_bex_of_transitive hT (by simpa using hHM)] at h7
    obtain ⟨p, hpH, hpD⟩ := h7
    exact ⟨p, hpH, by simpa using hpD⟩
  · intro hMA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isSigmaCentredF (by simp) (by simpa using hPM) (by simpa using hleM), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hSig⟩ 𝒟 h𝒟M
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_not, realize_hasInjectionF hT (by simpa using hPW) h𝒟M,
      realize_ball_of_transitive hT h𝒟M, realize_ex]
    rintro ⟨h𝒟Lt, h𝒟Dense⟩
    have hDense' : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD =>
      (realize_isDenseF (by simpa using hPM) (by simpa using hleM) (hT h𝒟M hD)).mp (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, hHMeet⟩ := hMA poset hSig 𝒟 h𝒟M h𝒟Lt hDense'
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ball_of_transitive hT (by simpa using h𝒟M)]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, fun D hD => ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    obtain ⟨p, hpH, hpD⟩ := hHMeet D hD
    exact ⟨p, hpH, by simpa using hpD⟩

/-- Closed first-order sentence for `MA(ℵ₁)` (`MartinAxiomAleph1In`). -/
def martinAxiomAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (.and (isCCCF 4 2 1) (hasInjectionF 2 3))).imp
          (all ((ZFFormula.and (hasInjectionF 0 4) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomAleph1Sentence :
    martinAxiomAleph1Sentence.IsSentence := rfl

theorem satisfies_martinAxiomAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomAleph1Sentence ↔ MartinAxiomAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  unfold Satisfies martinAxiomAleph1Sentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    intro poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isCCCF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_hasInjectionF hT (by simpa using poset.P_mem) (by simpa using hW1), realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hCCC, hPInj⟩ 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using hW1),
      realize_ball_of_transitive hT h𝒟M, realize_ex] at h6
    have hDense' : ∀ D ∈ 𝒟, Realize M (isDenseF 4 3 0)
        (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
          (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅)))))))) :=
      fun D hD => (realize_isDenseF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
        (hT h𝒟M hD)).mpr (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨h𝒟Inj, hDense'⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ball_of_transitive hT (by simpa using h𝒟M)] at hHBody
    refine ⟨H, hHM, hHBody.1.1, hHBody.1.2.1, hHBody.1.2.2.1, hHBody.1.2.2.2, fun D hD => ?_⟩
    have h7 := hHBody.2 D hD
    rw [realize_bex_of_transitive hT (by simpa using hHM)] at h7
    obtain ⟨p, hpH, hpD⟩ := h7
    exact ⟨p, hpH, by simpa using hpD⟩
  · intro hMA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isCCCF (by simp) (by simpa using hPM) (by simpa using hleM),
      realize_hasInjectionF hT (by simpa using hPM) (by simpa using hW1), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hCCC, hPInj⟩ 𝒟 h𝒟M
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using hW1),
      realize_ball_of_transitive hT h𝒟M, realize_ex]
    rintro ⟨h𝒟Inj, h𝒟Dense⟩
    have hDense' : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD =>
      (realize_isDenseF (by simpa using hPM) (by simpa using hleM) (hT h𝒟M hD)).mp (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj hDense'
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ball_of_transitive hT (by simpa using h𝒟M)]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, fun D hD => ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    obtain ⟨p, hpH, hpD⟩ := hHMeet D hD
    exact ⟨p, hpH, by simpa using hpD⟩

/-! ### Independence of ZFC -/

-- 13. `𝔰 = ℵ₁`
theorem not_provable_zfc_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_martin_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_splittingNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔰 = ℵ₁` is independent of `ZFC`. -/
theorem splittingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_splittingNumberEqAleph1, not_provable_zfc_not_splittingNumberEqAleph1⟩

-- 14. `𝔭 = 𝔠`
theorem not_provable_zfc_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_cohen_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr h⟩

/-- `𝔭 = 𝔠` is independent of `ZFC`. -/
theorem pseudoIntersectionNumberEqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence ∧
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  ⟨not_provable_zfc_pseudoIntersectionNumberEqContinuum,
   not_provable_zfc_not_pseudoIntersectionNumberEqContinuum⟩

-- 15. `MA(σ-centred)`
theorem not_provable_zfc_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_cohen_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomSigmaCentredSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr h⟩

/-- `MA(σ-centred)` is independent of `ZFC`. -/
theorem martinAxiomSigmaCentred_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence ∧
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  ⟨not_provable_zfc_martinAxiomSigmaCentred, not_provable_zfc_not_martinAxiomSigmaCentred⟩

-- 16. `MA(ℵ₁)`
theorem not_provable_zfc_martinAxiomAleph1 :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomAleph1 :
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_martin_centredMartin.{0}
    ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩

/-- `MA(ℵ₁)` is independent of `ZFC`. -/
theorem martinAxiomAleph1_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence ∧
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  ⟨not_provable_zfc_martinAxiomAleph1, not_provable_zfc_not_martinAxiomAleph1⟩

end

end TopologyByExample.Forcing

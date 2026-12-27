/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# Sentences on `𝔟`, `𝔱`, `♢`, Souslin trees and `♣*`

Sentences for the statements `𝔟 = ℵ₁`, `𝔱 = ℵ₁` and `𝔱 = 𝔠`, for `♢` and `♣*` and for the existence
of a binary Souslin tree. A transitive model satisfies each sentence if and only if the statement
holds in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Closed sentence for `𝔟 = ℵ₁` (`BoundingNumberEqAleph1In`). -/
def boundingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isOmegaFunsF 2 0)
        (.ex (.and (hasInjectionF 0 2)
          (.and (subset 0 1)
            (ball 1 (bex 1 (.not (eventuallyLeF 5 0 1))))))))))))

theorem isSentence_boundingNumberEqAleph1Sentence :
    boundingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_boundingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M boundingNumberEqAleph1Sentence ↔ BoundingNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  unfold Satisfies boundingNumberEqAleph1Sentence BoundingNumberEqAleph1In IsUnboundedIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, W, hWM, hW', F, hFM, hFInj, hFSub, hFUnb⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isOmegaFunsF rfl hWM] at hW'
    simp only [envCons_zero] at hW'; subst hW'
    rw [realize_hasInjectionF hT hFM (by simpa using aleph1In_mem)] at hFInj
    rw [realize_subset hT hFM] at hFSub
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)] at hFUnb
    refine ⟨F, hFM, hFInj, hFSub, fun g hg => ?_⟩
    have h1 := hFUnb g hg
    rw [realize_bex_of_transitive hT (by simpa using hFM)] at h1
    obtain ⟨f, hfF, h2⟩ := h1
    rw [realize_not, realize_eventuallyLeF rfl (hT hFM hfF) (by simpa using hT omegaFunsIn_mem hg)
      (mem_omegaFunsIn.mp (hFSub hfF)).2 (mem_omegaFunsIn.mp hg).2] at h2
    exact ⟨f, hfF, h2⟩
  · rintro ⟨F, hFM, hFInj, hFSub, hFUnb⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      omegaFunsIn M, omegaFunsIn_mem, (realize_isOmegaFunsF rfl omegaFunsIn_mem).mpr rfl,
      F, hFM, (realize_hasInjectionF hT hFM (by simpa using aleph1In_mem)).mpr hFInj,
      (realize_subset hT hFM).mpr hFSub, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)]
    intro g hg
    rw [realize_bex_of_transitive hT (by simpa using hFM)]
    obtain ⟨f, hfF, hnot⟩ := hFUnb g hg
    refine ⟨f, hfF, ?_⟩
    rw [realize_not, realize_eventuallyLeF rfl (hT hFM hfF) (by simpa using hT omegaFunsIn_mem hg)
      (mem_omegaFunsIn.mp (hFSub hfF)).2 (mem_omegaFunsIn.mp hg).2]
    exact hnot

/-- Closed sentence for `𝔱 = ℵ₁` (`TowerNumberEqAleph1In`). -/
def towerNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (isTowerF 3 2 1 0)))))))

theorem isSentence_towerNumberEqAleph1Sentence : towerNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_towerNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M towerNumberEqAleph1Sentence ↔ TowerNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies towerNumberEqAleph1Sentence TowerNumberEqAleph1In
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, T, hTM, hTow⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isTowerF rfl rfl (by simpa using aleph1In_mem) hTM] at hTow
    exact ⟨T, hTM, hTow⟩
  · rintro ⟨T, hTM, hTow⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      T, hTM, (realize_isTowerF rfl rfl (by simpa using aleph1In_mem) hTM).mpr hTow⟩

/-- Closed sentence for `𝔱 = 𝔠` (`TowerNumberEqContinuumIn`). -/
def towerNumberEqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all ((isOrdinal 0).imp ((ZFFormula.ex (isTowerF 3 2 1 0)).imp (hasInjectionF 1 0)))))))

theorem isSentence_towerNumberEqContinuumSentence :
    towerNumberEqContinuumSentence.IsSentence := rfl

theorem satisfies_towerNumberEqContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M towerNumberEqContinuumSentence ↔ TowerNumberEqContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies towerNumberEqContinuumSentence TowerNumberEqContinuumIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, hall⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_all] at hall
    intro κ hκM hκOrd ⟨T, hTM, hTow⟩
    have h1 := hall κ hκM
    rw [realize_imp, realize_isOrdinal hT hκM, realize_imp, realize_ex,
      realize_hasInjectionF hT (by simpa using hPW) hκM] at h1
    exact h1 hκOrd ⟨T, hTM, (realize_isTowerF rfl rfl (by simpa using hκM) hTM).mpr hTow⟩
  · intro hTC
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_isOrdinal hT hκM, realize_imp, realize_ex,
      realize_hasInjectionF hT (by simpa using hPW) hκM]
    rintro hκOrd ⟨T, hTM, hTow⟩
    rw [realize_isTowerF rfl rfl (by simpa using hκM) hTM] at hTow
    exact hTC κ hκM hκOrd ⟨T, hTM, hTow⟩

/-- Closed sentence for `♢` (`DiamondIn`). -/
def diamondSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isFunc 2 1 0)
          (.and (ball 2 (ball 2 ((pairMemF 1 0 2).imp (subset 0 1))))
            (ball 1 (all ((isClubF 4 0).imp
              (bex 0 (ball 4 ((pairMemF 1 0 4).imp
                (.and (ball 0 (.and (.mem 0 4) (.mem 0 2)))
                  (ball 1 ((ZFFormula.mem 0 4).imp (.mem 0 1))))))))))))))))))

theorem isSentence_diamondSentence : diamondSentence.IsSentence := rfl

theorem satisfies_diamondSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M diamondSentence ↔ DiamondIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := M))
  unfold Satisfies diamondSentence DiamondIn IsStationaryIn IsStationaryInAt
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, P1, hP1M, hP1', D, hDM, hDF, hDSub, hDStat⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa using aleph1In_mem) hP1M] at hP1'
    simp only [envCons_zero, envCons_succ] at hP1'; subst hP1'
    rw [realize_isFunc hT (by simpa using aleph1In_mem) (by simpa using hP1) hDM] at hDF
    have hAppMem : ∀ α ∈ aleph1In M, apply D α ∈ TransitiveModel.powersetIn M (aleph1In M) :=
      fun α hα => (ZFSet.pair_mem_prod.mp (hDF.1 (pair_apply_mem (isFunction_of_isFunc hDF)
        ((dom_eq_of_isFunc hDF).symm ▸ hα)))).2
    have hAppPair : ∀ α ∈ aleph1In M, ZFSet.pair α (apply D α) ∈ D := fun α hα =>
      pair_apply_mem (isFunction_of_isFunc hDF) ((dom_eq_of_isFunc hDF).symm ▸ hα)
    refine ⟨D, hDM, hDF, fun α hα => ?_, fun A hA => ⟨ZFSet.sep_subset, fun C hCM hClub => ?_⟩⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)] at hDSub
      have h1 := hDSub α hα
      rw [realize_ball_of_transitive hT (by simpa using hP1)] at h1
      have h2 := h1 (apply D α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hDM),
        realize_subset hT (hT hP1 (hAppMem α hα))] at h2
      exact h2 (hAppPair α hα)
    · rw [realize_ball_of_transitive hT (by simpa using hP1)] at hDStat
      have h1 := hDStat A hA
      rw [realize_all] at h1
      have h2 := h1 C hCM
      rw [realize_imp, realize_isClubF rfl hCM, realize_bex_of_transitive hT hCM] at h2
      obtain ⟨α, hαC, h3⟩ := h2 hClub
      have hα1 : α ∈ aleph1In M := hClub.1 hαC
      rw [realize_ball_of_transitive hT (by simpa using hP1)] at h3
      have h4 := h3 (apply D α) (hAppMem α hα1)
      rw [realize_imp, realize_pairMemF (by simpa using hDM), realize_and,
        realize_ball_of_transitive hT (hT hP1 (hAppMem α hα1)),
        realize_ball_of_transitive hT (by simpa using hT aleph1In_mem hα1)] at h4
      obtain ⟨hf, hb⟩ := h4 (hAppPair α hα1)
      refine ⟨α, ZFSet.mem_sep.mpr ⟨hα1, ZFSet.ext fun z => ?_⟩, hαC⟩
      rw [ZFSet.mem_inter]
      exact ⟨fun hz => by simpa [realize_and, realize_mem] using hf z hz,
        fun ⟨hzA, hzα⟩ => by
          have h := hb z hzα
          rw [realize_imp, realize_mem, realize_mem] at h
          exact h hzA⟩
  · rintro ⟨D, hDM, hDF, hDSub, hDStat⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP1,
      (realize_isPowersetF (by simpa using aleph1In_mem) hP1).mpr rfl,
      D, hDM, (realize_isFunc hT (by simpa using aleph1In_mem) (by simpa using hP1) hDM).mpr hDF,
      ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)]
      intro α hα
      rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro x hx
      rw [realize_imp, realize_pairMemF (by simpa using hDM), realize_subset hT (hT hP1 hx)]
      intro hαx
      have hxe : x = apply D α := (apply_eq_of_mem (isFunction_of_isFunc hDF) hαx).symm
      exact hxe ▸ hDSub α hα
    · rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro A hA
      rw [realize_all]
      intro C hCM
      rw [realize_imp, realize_isClubF rfl hCM, realize_bex_of_transitive hT hCM]
      intro hClub
      obtain ⟨α, hαS, hαC⟩ := (hDStat A hA).2 C hCM hClub
      obtain ⟨hα1, hEq⟩ := ZFSet.mem_sep.mp hαS
      refine ⟨α, hαC, ?_⟩
      rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro x hx
      rw [realize_imp, realize_pairMemF (by simpa using hDM), realize_and,
        realize_ball_of_transitive hT (hT hP1 hx),
        realize_ball_of_transitive hT (by simpa using hT aleph1In_mem hα1)]
      intro hαx
      have hxe : x = A ∩ α :=
        (apply_eq_of_mem (isFunction_of_isFunc hDF) hαx).symm.trans hEq
      exact ⟨fun z hz => by simpa [realize_and, realize_mem] using ZFSet.mem_inter.mp (hxe ▸ hz),
        fun z hzα => by
          simpa [realize_imp, realize_mem] using fun hzA => hxe ▸ ZFSet.mem_inter.mpr ⟨hzA, hzα⟩⟩

/-- Closed sentence for existence of a normal binary Souslin tree (`ExistsBinarySouslinTreeIn`). -/
def existsBinarySouslinTreeSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isTwoF 0)
        (.ex (isBinarySouslinTreeF 3 2 1 0)))))))

theorem isSentence_existsBinarySouslinTreeSentence :
    existsBinarySouslinTreeSentence.IsSentence := rfl

theorem satisfies_existsBinarySouslinTreeSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M existsBinarySouslinTreeSentence ↔ ExistsBinarySouslinTreeIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  unfold Satisfies existsBinarySouslinTreeSentence ExistsBinarySouslinTreeIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, two, htwoM, hTwo, T, hTM, hST⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isTwoF htwoM] at hTwo; simp only [envCons_zero] at hTwo; subst hTwo
    rw [realize_isBinarySouslinTreeF (w := 3) (w1 := 2) (two := 1) (T := 0) rfl rfl rfl hTM] at hST
    exact ⟨T, hTM, hST⟩
  · rintro ⟨T, hTM, hST⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      zfNat 2, h2M, (realize_isTwoF h2M).mpr rfl,
      T, hTM,
      (realize_isBinarySouslinTreeF (w := 3) (w1 := 2) (two := 1) (T := 0) rfl rfl rfl hTM).mpr
        hST⟩

/-- Closed sentence for `♣*` (`ClubGuessingStarIn`). -/
def clubGuessingStarSentence : ZFFormula :=
  let hitClause : ZFFormula :=
    ball 0 (bex 7 (.ex (.and (isApplyF 6 3 0)
      (.ex (.and (isApplyF 1 2 0) (.and (.mem 3 0) (.mem 0 6)))))))
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and
          (ball 2 ((isLimitOrdF 0).imp (all ((isApplyF 2 1 0).imp (isLadderF 5 1 0)))))
          (ball 1 ((ZFFormula.not (hasInjectionF 0 4)).imp
            (.ex (.and (isClubF 4 0) (ball 0 (.and (isLimitOrdF 0) hitClause)))))))))))))

theorem isSentence_clubGuessingStarSentence : clubGuessingStarSentence.IsSentence := rfl

theorem satisfies_clubGuessingStarSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M clubGuessingStarSentence ↔ ClubGuessingStarIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := M))
  unfold Satisfies clubGuessingStarSentence ClubGuessingStarIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, P1, hP1M, hP1', L, hLM, hLad, hGuess⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa using aleph1In_mem) hP1M] at hP1'
    simp only [envCons_zero, envCons_succ] at hP1'; subst hP1'
    refine ⟨L, hLM, fun α hα1 hLim => ?_, fun A hA hUnc => ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)] at hLad
      have h1 := hLad α hα1
      rw [realize_imp, realize_isLimitOrdF (hT aleph1In_mem hα1), realize_all] at h1
      have hLM' := apply_mem hLM (hT aleph1In_mem hα1)
      have h2 := h1 hLim (apply L α) hLM'
      rw [realize_imp, realize_isApplyF (by simpa using hLM) hLM',
        realize_isLadderF rfl (by simpa using hT aleph1In_mem hα1) hLM'] at h2
      exact h2 rfl
    · rw [realize_ball_of_transitive hT (by simpa using hP1)] at hGuess
      have h1 := hGuess A hA
      rw [realize_imp, realize_not, realize_hasInjectionF hT (hT hP1 hA) (by simpa using hW),
        realize_ex] at h1
      obtain ⟨C, hCM, hClub, hHit⟩ := h1 hUnc
      rw [realize_isClubF rfl hCM] at hClub
      rw [realize_ball_of_transitive hT hCM] at hHit
      refine ⟨C, hCM, hClub, fun α hαC => ?_⟩
      have h2 := hHit α hαC
      rw [realize_and, realize_isLimitOrdF (hT hCM hαC),
        realize_ball_of_transitive hT (hT hCM hαC)] at h2
      refine ⟨h2.1, fun β hβα => ?_⟩
      have h3 := h2.2 β hβα
      rw [realize_bex_of_transitive hT (by simpa using hW)] at h3
      obtain ⟨n, hnW, l, hlM, hlEq, y, hyM, hyEq, hβy, hyA⟩ := h3
      rw [realize_isApplyF (by simpa using hLM) hlM] at hlEq
      rw [realize_isApplyF (by simpa using hlM) hyM] at hyEq
      simp only [envCons_zero, envCons_succ] at hlEq hyEq
      subst hlEq; subst hyEq
      exact ⟨n, hnW, hβy, hyA⟩
  · rintro ⟨L, hLM, hLad, hGuess⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP1,
      (realize_isPowersetF (by simpa using aleph1In_mem) hP1).mpr rfl,
      L, hLM, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)]
      intro α hα1
      rw [realize_imp, realize_isLimitOrdF (hT aleph1In_mem hα1), realize_all]
      intro hLim l hlM
      rw [realize_imp, realize_isApplyF (by simpa using hLM) hlM,
        realize_isLadderF rfl (by simpa using hT aleph1In_mem hα1) hlM]
      intro hlEq; exact hlEq ▸ hLad α hα1 hLim
    · rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro A hA
      rw [realize_imp, realize_not, realize_hasInjectionF hT (hT hP1 hA) (by simpa using hW),
        realize_ex]
      intro hUnc
      obtain ⟨C, hCM, hClub, hHit⟩ := hGuess A hA hUnc
      refine ⟨C, hCM, (realize_isClubF rfl hCM).mpr hClub, ?_⟩
      rw [realize_ball_of_transitive hT hCM]
      intro α hαC
      rw [realize_and, realize_isLimitOrdF (hT hCM hαC),
        realize_ball_of_transitive hT (hT hCM hαC)]
      refine ⟨(hHit α hαC).1, fun β hβα => ?_⟩
      rw [realize_bex_of_transitive hT (by simpa using hW)]
      obtain ⟨n, hnW, hβy, hyA⟩ := (hHit α hαC).2 β hβα
      have hlM := apply_mem hLM (hT hCM hαC)
      have hyM := apply_mem hlM (hT hW hnW)
      exact ⟨n, hnW, apply L α, hlM, (realize_isApplyF (by simpa using hLM) hlM).mpr rfl,
        apply (apply L α) n, hyM, (realize_isApplyF (by simpa using hlM) hyM).mpr rfl, hβy, hyA⟩

end TopologyByExample.Forcing

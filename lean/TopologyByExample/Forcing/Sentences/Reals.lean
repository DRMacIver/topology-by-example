/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Closed
public import TopologyByExample.Forcing.FormulaMeta.Lib
public meta import TopologyByExample.Forcing.FormulaMeta.Attr
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Sentences on `𝔟`, `𝔱`, `♢`, Souslin trees and `♣*`

The sentences for `𝔟 = ℵ₁`, `𝔱 = ℵ₁` and the existence of a binary Souslin tree have
explicit syntax used in executable certificates. For `𝔱 = 𝔠`, `♢` and `♣*`, the theorem
`P.exists_sentence` supplies one closed formula working in all transitive models
at the given universe. The named abbreviations specialize it to `ZFSet.{0}`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The uniformity lemmas come from `Principles.Sentences`, written by Codex (OpenAI's AI model) and
Claude (Anthropic's AI model) under the direction of David R. MacIver. Codex refactored the
closed sentences under the direction of Vinicius de Oliveira Rodrigues.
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

open TransitiveModel TreePoset CaptureFormula FormulaMeta

/-! ### Infinite subsets of ω and towers -/

/-- Being an infinite set of numbers is uniformly definable. -/
@[zf_formula]
theorem u_isInfiniteSubOmega {Δ : Set ZFSet.{u} → Prop} :
    UniformOver Δ fun _ _ ρ ↦ IsInfiniteSubOmega (ρ 0) := by
  unfold IsInfiniteSubOmega
  uform_auto

/-- Inclusion modulo a finite set is uniformly definable. -/
@[zf_formula]
theorem u_almostSubset {Δ : Set ZFSet.{u} → Prop} :
    UniformOver Δ fun _ _ ρ ↦ AlmostSubset (ρ 0) (ρ 1) := by
  unfold AlmostSubset
  uform_auto

/-- Being a tower is uniformly definable. -/
@[zf_formula]
theorem u_isTowerIn : Uniform.{u} fun V _ ρ ↦ IsTowerIn V (ρ 0) (ρ 1) := by
  unfold IsTowerIn
  uform_auto

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A sentence expresses equality between the tower number and the continuum. -/
theorem TowerNumberEqContinuumIn.exists_sentence : HasSentence.{u} TowerNumberEqContinuumIn := by
  refine HasSentence.of_realize ?_
  unfold TowerNumberEqContinuumIn
  zf_sentence

/-- The sentence for `𝔱 = 𝔠`. -/
abbrev towerNumberEqContinuumSentence : ZFFormula :=
  TowerNumberEqContinuumIn.exists_sentence.{0}.choose

theorem isSentence_towerNumberEqContinuumSentence :
    towerNumberEqContinuumSentence.IsSentence :=
  TowerNumberEqContinuumIn.exists_sentence.{0}.choose_spec.1

theorem satisfies_towerNumberEqContinuumSentence_iff :
    Satisfies M TowerNumberEqContinuumIn.exists_sentence.{u}.choose ↔ TowerNumberEqContinuumIn M :=
  TowerNumberEqContinuumIn.exists_sentence.{u}.choose_spec.2 M

/-! ### Combinatorics of ω₁ -/

/-- A sentence expresses Jensen's diamond principle. -/
theorem DiamondIn.exists_sentence : HasSentence.{u} DiamondIn := by
  refine HasSentence.of_realize ?_
  zf_sentence

/-- The sentence for `♢`. -/
abbrev diamondSentence : ZFFormula := DiamondIn.exists_sentence.{0}.choose

theorem isSentence_diamondSentence : diamondSentence.IsSentence :=
  DiamondIn.exists_sentence.{0}.choose_spec.1

theorem satisfies_diamondSentence_iff :
    Satisfies M DiamondIn.exists_sentence.{u}.choose ↔ DiamondIn M :=
  DiamondIn.exists_sentence.{u}.choose_spec.2 M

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

/-- A sentence expresses Good's club-guessing-star principle. -/
theorem ClubGuessingStarIn.exists_sentence : HasSentence.{u} ClubGuessingStarIn := by
  refine HasSentence.of_realize ?_
  unfold ClubGuessingStarIn IsLadder
  zf_sentence

/-- The sentence for `♣*`. -/
abbrev clubGuessingStarSentence : ZFFormula := ClubGuessingStarIn.exists_sentence.{0}.choose

theorem isSentence_clubGuessingStarSentence : clubGuessingStarSentence.IsSentence :=
  ClubGuessingStarIn.exists_sentence.{0}.choose_spec.1

theorem satisfies_clubGuessingStarSentence_iff :
    Satisfies M ClubGuessingStarIn.exists_sentence.{u}.choose ↔ ClubGuessingStarIn M :=
  ClubGuessingStarIn.exists_sentence.{u}.choose_spec.2 M

end TopologyByExample.Forcing

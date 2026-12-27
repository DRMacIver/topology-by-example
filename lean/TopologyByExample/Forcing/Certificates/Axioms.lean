/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephTwoModel
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.Sentences.Cardinals
public import TopologyByExample.Forcing.Sentences.Reals
import TopologyByExample.Forcing.Cohen.AlephOmega
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.MartinAxiom.AlephOneModel
import TopologyByExample.Forcing.MartinAxiom.ClubGuessing

/-!
# Independence of statements on the continuum and `ω₁`

Each of the statements on the size of the continuum and of its power set, on `𝔟` and `𝔱`, and of the
principles `♢`, `♣*` and the existence of a binary Souslin tree is neither provable nor refutable in
ZFC. The proofs use soundness and the countable transitive models constructed in the library.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

theorem not_provable_zfc_continuumEqAleph2 :
    ¬ Provable zfcTheory continuumEqAleph2Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_continuumEqAleph2.{0}
    ⟨M, fun hsat => h (satisfies_continuumEqAleph2Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_continuumEqAleph2 :
    ¬ Provable zfcTheory (.not continuumEqAleph2Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_continuumEqAleph2.{0}
    ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr h⟩

/-- `𝔠 = ℵ₂` is independent of `ZFC`. -/
theorem continuumEqAleph2_independent_of_zfc :
    ¬ Provable zfcTheory continuumEqAleph2Sentence ∧
    ¬ Provable zfcTheory (.not continuumEqAleph2Sentence) :=
  ⟨not_provable_zfc_continuumEqAleph2, not_provable_zfc_not_continuumEqAleph2⟩

theorem not_provable_zfc_continuumGtAleph2 :
    ¬ Provable zfcTheory continuumGtAleph2Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_continuumGtAleph2.{0}
    ⟨M, fun hsat => h (satisfies_continuumGtAleph2Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_continuumGtAleph2 :
    ¬ Provable zfcTheory (.not continuumGtAleph2Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_continuumGtAleph2.{0}
    ⟨M, satisfies_continuumGtAleph2Sentence_iff.mpr h⟩

/-- `ℵ₂ < 𝔠` is independent of `ZFC`. -/
theorem continuumGtAleph2_independent_of_zfc :
    ¬ Provable zfcTheory continuumGtAleph2Sentence ∧
    ¬ Provable zfcTheory (.not continuumGtAleph2Sentence) :=
  ⟨not_provable_zfc_continuumGtAleph2, not_provable_zfc_not_continuumGtAleph2⟩

theorem not_provable_zfc_continuumGeAlephOmega :
    ¬ Provable zfcTheory continuumGeAlephOmegaSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_continuumGeAlephOmega.{0}
    ⟨M, fun hsat => h (satisfies_continuumGeAlephOmegaSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_continuumGeAlephOmega :
    ¬ Provable zfcTheory (.not continuumGeAlephOmegaSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_continuumGeAlephOmega.{0}
    ⟨M, satisfies_continuumGeAlephOmegaSentence_iff.mpr h⟩

/-- `ℵ_ω ≤ 𝔠` is independent of `ZFC`. -/
theorem continuumGeAlephOmega_independent_of_zfc :
    ¬ Provable zfcTheory continuumGeAlephOmegaSentence ∧
    ¬ Provable zfcTheory (.not continuumGeAlephOmegaSentence) :=
  ⟨not_provable_zfc_continuumGeAlephOmega, not_provable_zfc_not_continuumGeAlephOmega⟩

theorem not_provable_zfc_powerContinuumGeAlephOmega :
    ¬ Provable zfcTheory powerContinuumGeAlephOmegaSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_powerContinuumGeAlephOmega.{0}
    ⟨M, fun hsat => h (satisfies_powerContinuumGeAlephOmegaSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_powerContinuumGeAlephOmega :
    ¬ Provable zfcTheory (.not powerContinuumGeAlephOmegaSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_powerContinuumGeAlephOmega.{0}
    ⟨M, satisfies_powerContinuumGeAlephOmegaSentence_iff.mpr h⟩

/-- `ℵ_ω ≤ 2^𝔠` is independent of `ZFC`. -/
theorem powerContinuumGeAlephOmega_independent_of_zfc :
    ¬ Provable zfcTheory powerContinuumGeAlephOmegaSentence ∧
    ¬ Provable zfcTheory (.not powerContinuumGeAlephOmegaSentence) :=
  ⟨not_provable_zfc_powerContinuumGeAlephOmega, not_provable_zfc_not_powerContinuumGeAlephOmega⟩

theorem not_provable_zfc_powerAleph1EqContinuum :
    ¬ Provable zfcTheory powerAleph1EqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_powerAleph1EqContinuum.{0}
    ⟨M, fun hsat => h (satisfies_powerAleph1EqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_powerAleph1EqContinuum :
    ¬ Provable zfcTheory (.not powerAleph1EqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_powerAleph1EqContinuum.{0}
    ⟨M, satisfies_powerAleph1EqContinuumSentence_iff.mpr h⟩

/-- `2^{ℵ₁} = 𝔠` is independent of `ZFC`. -/
theorem powerAleph1EqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory powerAleph1EqContinuumSentence ∧
    ¬ Provable zfcTheory (.not powerAleph1EqContinuumSentence) :=
  ⟨not_provable_zfc_powerAleph1EqContinuum, not_provable_zfc_not_powerAleph1EqContinuum⟩

theorem not_provable_zfc_boundingNumberEqAleph1 :
    ¬ Provable zfcTheory boundingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_boundingNumberEqAleph1.{0}
    ⟨M, fun hsat => h (satisfies_boundingNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_boundingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not boundingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_boundingNumberEqAleph1.{0}
    ⟨M, satisfies_boundingNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔟 = ℵ₁` is independent of `ZFC`. -/
theorem boundingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory boundingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not boundingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_boundingNumberEqAleph1, not_provable_zfc_not_boundingNumberEqAleph1⟩

theorem not_provable_zfc_towerNumberEqAleph1 :
    ¬ Provable zfcTheory towerNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_towerNumberEqAleph1.{0}
    ⟨M, fun hsat => h (satisfies_towerNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_towerNumberEqAleph1 :
    ¬ Provable zfcTheory (.not towerNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_towerNumberEqAleph1.{0}
    ⟨M, satisfies_towerNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔱 = ℵ₁` is independent of `ZFC`. -/
theorem towerNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory towerNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not towerNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_towerNumberEqAleph1, not_provable_zfc_not_towerNumberEqAleph1⟩

theorem not_provable_zfc_towerNumberEqContinuum :
    ¬ Provable zfcTheory towerNumberEqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_towerNumberEqContinuum.{0}
    ⟨M, fun hsat => h (satisfies_towerNumberEqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_towerNumberEqContinuum :
    ¬ Provable zfcTheory (.not towerNumberEqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_towerNumberEqContinuum.{0}
    ⟨M, satisfies_towerNumberEqContinuumSentence_iff.mpr h⟩

/-- `𝔱 = 𝔠` is independent of `ZFC`. -/
theorem towerNumberEqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory towerNumberEqContinuumSentence ∧
    ¬ Provable zfcTheory (.not towerNumberEqContinuumSentence) :=
  ⟨not_provable_zfc_towerNumberEqContinuum, not_provable_zfc_not_towerNumberEqContinuum⟩

theorem not_provable_zfc_diamond :
    ¬ Provable zfcTheory diamondSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_diamond.{0}
    ⟨M, fun hsat => h (satisfies_diamondSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_diamond :
    ¬ Provable zfcTheory (.not diamondSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_diamond.{0}
    ⟨M, satisfies_diamondSentence_iff.mpr h⟩

/-- Jensen's `♢` is independent of `ZFC`. -/
theorem diamond_independent_of_zfc :
    ¬ Provable zfcTheory diamondSentence ∧
    ¬ Provable zfcTheory (.not diamondSentence) :=
  ⟨not_provable_zfc_diamond, not_provable_zfc_not_diamond⟩

theorem not_provable_zfc_existsBinarySouslinTree :
    ¬ Provable zfcTheory existsBinarySouslinTreeSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_existsBinarySouslinTree.{0}
    ⟨M, fun hsat => h (satisfies_existsBinarySouslinTreeSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_existsBinarySouslinTree :
    ¬ Provable zfcTheory (.not existsBinarySouslinTreeSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_binarySouslinTree.{0}
    ⟨M, satisfies_existsBinarySouslinTreeSentence_iff.mpr h⟩

/-- Existence of a normal binary Souslin tree (equivalently, Souslin's Hypothesis) is independent
of `ZFC`. -/
theorem existsBinarySouslinTree_independent_of_zfc :
    ¬ Provable zfcTheory existsBinarySouslinTreeSentence ∧
    ¬ Provable zfcTheory (.not existsBinarySouslinTreeSentence) :=
  ⟨not_provable_zfc_existsBinarySouslinTree, not_provable_zfc_not_existsBinarySouslinTree⟩

theorem not_provable_zfc_clubGuessingStar :
    ¬ Provable zfcTheory clubGuessingStarSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_clubGuessingStar.{0}
    ⟨M, fun hsat => h (satisfies_clubGuessingStarSentence_iff.mp hsat)⟩

/-- Good's `♣*` principle is consistent with `ZFC` (`ZFC ⊬ ¬ ♣*`). -/
theorem not_provable_zfc_not_clubGuessingStar :
    ¬ Provable zfcTheory (.not clubGuessingStarSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_clubGuessingStar.{0}
    ⟨M, satisfies_clubGuessingStarSentence_iff.mpr h⟩

/-- Good's `♣*` principle is independent of `ZFC`. -/
theorem clubGuessingStar_independent_of_zfc :
    ¬ Provable zfcTheory clubGuessingStarSentence ∧
    ¬ Provable zfcTheory (.not clubGuessingStarSentence) :=
  ⟨not_provable_zfc_clubGuessingStar, not_provable_zfc_not_clubGuessingStar⟩

end TopologyByExample.Forcing

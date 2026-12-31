/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.DenseNeighbourhoodSystem
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Forcing.OstaszewskiPreservation.LargeTower

/-!
# Consistency of a dense system of neighbourhoods with a large tower number

It is consistent with ZFC that there is a dense system of neighbourhoods on `ω₁`, that `𝔱 > ℵ₁`,
that there are no Souslin trees and that `MA(ℵ₁)` fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
Codex (OpenAI's AI model) updated the sentence proof under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open SubOstaszewski

/-- **It is consistent with ZFC that there is a dense system of neighbourhoods on `ω₁`, `𝔱 > ℵ₁` and
there are no Souslin trees, while `MA(ℵ₁)` fails.** -/
def denseSystemLargeTowerNumberConsistent : ConsistentWithZFC (ExistsDenseSystem ∧
    ¬ towerNumber = Cardinal.aleph 1 ∧ ¬ SuslinLine.ExistsBinarySouslinTree ∧
      ¬ SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) where
  sentence := .and denseSystemSentence (.and (.not towerNumberEqAleph1Sentence)
    (.and (.not existsBinarySouslinTreeSentence) (.not martinAxiomAleph1Sentence)))
  isSentence := .and ExistsDenseSystemIn.exists_sentence.choose_spec.1
    (.and isSentence_towerNumberEqAleph1Sentence.not
      (.and isSentence_existsBinarySouslinTreeSentence.not
        isSentence_martinAxiomAleph1Sentence.not))
  faithful := and_congr
    ((denseSystemSentence_iff Set.univ).trans existsDenseSystemIn_univ_iff)
    (and_congr (not_congr satisfies_towerNumberEqAleph1Sentence_univ_iff)
      (and_congr (not_congr satisfies_existsBinarySouslinTreeSentence_univ_iff)
        (not_congr satisfies_martinAxiomAleph1Sentence_univ_iff)))
  model := by
    obtain ⟨N, hD, ht, -, -, hN⟩ := exists_ctm_denseSystem_largeTowerNumber.{0}
    exact ⟨N, (denseSystemSentence_iff N.carrier).mpr hD,
      fun h ↦ ht (satisfies_towerNumberEqAleph1Sentence_iff.mp h),
      fun h ↦ hN.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h),
      fun h ↦ Bool.false_ne_true (hN.martin.mpr (satisfies_martinAxiomAleph1Sentence_iff.mp h))⟩

end TopologyByExample.Forcing

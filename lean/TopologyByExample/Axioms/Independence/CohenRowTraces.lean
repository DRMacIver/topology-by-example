/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.MeagreCovering
public import TopologyByExample.Forcing.CohenRowTraces.Model
public import TopologyByExample.Forcing.CohenRowTraces.Universe

/-!
# Independence of the joint Cohen trace hypothesis

A single sentence records the countable trace principle, the size of the
continuum and the strict lower bound on the covering number of category.
It holds after adding ℵ₂ Cohen reals over GCH and fails under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

namespace CohenRowTraces

open TransitiveModel

open CardinalCharacteristics

/-- Independence of the conjunction used for ω-Rothberger selection. -/
def independent : IndependentOfZFC SetTheory.CohenRowTraces.Hypothesis where
  sentence := .and exists_sentence.choose
    (.and continuumEqAleph2Sentence (.not meagreCoveringEqAleph1Sentence))
  isSentence := by
    change max exists_sentence.choose.freeBound
      (max continuumEqAleph2Sentence.freeBound exists_meagreCovering_sentence.choose.freeBound) = 0
    rw [exists_sentence.choose_spec.1, exists_meagreCovering_sentence.choose_spec.1,
      show continuumEqAleph2Sentence.freeBound = 0 from isSentence_continuumEqAleph2Sentence]
    rfl
  faithful := and_congr ((exists_sentence.choose_spec.2 Set.univ).trans faithful)
    (and_congr satisfies_continuumEqAleph2Sentence_univ_iff
      ((not_congr ((meagreCoveringEqAleph1Sentence_iff Set.univ).trans
        meagreCoveringEqAleph1In_univ_iff)).trans
          ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm h), fun h ↦ h.ne'⟩))
  model := by
    obtain ⟨N, ht, hc, hm⟩ := exists_model.{0}
    exact ⟨N, (exists_sentence.choose_spec.2 N.carrier).mpr ht,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc,
      fun h ↦ hm ((meagreCoveringEqAleph1Sentence_iff _).mp h)⟩
  model_not := by
    obtain ⟨N, hCH⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨N, fun h ↦ h.2.2 (meagreCoveringSentence_of_ch hCH)⟩

end CohenRowTraces

end TopologyByExample.Forcing

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Forcing.CohenPairs.Encoding
public import TopologyByExample.Forcing.CohenPairs.Model
public import TopologyByExample.Forcing.CohenPairs.Syntax

/-!
# Independence of a small Luzin set on pairs

The array sentence together with the failure of CH expresses the existence
of an uncountable Luzin set on pairs of Cantor reals of cardinality below
the continuum. The sentence holds after adding ω₂ Cohen reals. Under CH
there is no cardinality in this interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

namespace CohenPairs

/-- The array sentence together with the failure of the continuum hypothesis. -/
def sentence : ZFFormula := .and exists_sentence.choose (.not chSentence)

/-- The meaning of the joint sentence in a transitive model. -/
theorem sentence_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Satisfies M sentence ↔ HypothesisIn M ∧ ¬CHIn M :=
  and_congr (exists_sentence.choose_spec.2 M) (not_congr satisfies_chSentence_iff)

end CohenPairs

/-- The existence of a Luzin set on pairs of uncountable cardinality
below the continuum is independent of ZFC. -/
def existsSmallLuzinOnPairsIndependentOfZFC : IndependentOfZFC ExistsSmallLuzinOnPairs where
  sentence := CohenPairs.sentence
  isSentence := by
    change max CohenPairs.exists_sentence.choose.freeBound chSentence.freeBound = 0
    rw [CohenPairs.exists_sentence.choose_spec.1, isSentence_chSentence]
    rfl
  faithful := (CohenPairs.sentence_iff Set.univ).trans
    ((and_congr Iff.rfl (not_congr chIn_univ_iff)).trans CohenPairs.hypothesisIn_univ_iff)
  model := by
    obtain ⟨N, h⟩ := CohenPairs.exists_model.{0}
    exact ⟨N, (CohenPairs.sentence_iff N.carrier).mpr h⟩
  model_not := by
    obtain ⟨N, h⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨N, fun hs ↦ ((CohenPairs.sentence_iff N.carrier).mp hs).2 h⟩

end TopologyByExample.Forcing

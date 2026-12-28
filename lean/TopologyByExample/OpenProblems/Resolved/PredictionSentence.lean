/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PredictionModel
public import TopologyByExample.Forcing.Boolean.Label.Choice
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Consistency of few predictors of binary sequences

One closed first-order sentence says, in every transitive model, that `ℵ₁` predictors suffice for
all binary sequences. Together with the failure of `𝔟 = ℵ₁` it holds in the iterated Laver
extension of a model of CH, so the conjunction is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallPrediction

open FormulaMeta TransitiveModel

/-- A closed sentence saying in any transitive model that there are few predictors of binary
sequences. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ FewPredictorsIn M) :=
  HasSentence.of_uniform (by
    unfold FewPredictorsIn BinaryAt PredictsAt OneAt
    uform_auto)

/-- There are few predictors of binary sequences, and the bounding number is not `ℵ₁`. -/
@[expose] public def FewBinaryPredictors : Prop :=
  FewPredictorsIn (Set.univ : Set ZFSet.{0}) ∧ ¬ BoundingNumberEqAleph1In (Set.univ : Set ZFSet.{0})

/-- The conjunction of few predictors of binary sequences and a large bounding number is consistent
with ZFC. It holds in the iterated Laver extension of a model of CH. -/
public def fewBinaryPredictorsConsistent : ConsistentWithZFC FewBinaryPredictors where
  sentence := .and exists_sentence.choose (.not boundingNumberEqAleph1Sentence)
  isSentence := by
    change max _ boundingNumberEqAleph1Sentence.freeBound = 0
    rw [exists_sentence.choose_spec.1, isSentence_boundingNumberEqAleph1Sentence]
    rfl
  faithful := and_congr (exists_sentence.choose_spec.2 Set.univ)
    (not_congr satisfies_boundingNumberEqAleph1Sentence_iff)
  model := by
    obtain ⟨M, h1, h2⟩ := exists_ctm_fewPredictors.{0}
    exact ⟨M, (exists_sentence.choose_spec.2 M.carrier).mpr h1,
      (not_congr satisfies_boundingNumberEqAleph1Sentence_iff).mpr h2⟩

end TopologyByExample.Forcing.SmallPrediction

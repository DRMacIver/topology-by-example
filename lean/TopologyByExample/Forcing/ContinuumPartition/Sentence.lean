/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Statement
public import TopologyByExample.Forcing.Principles.Sentences

/-!
# A set-theoretic sentence for the continuum partition principle

The same closed sentence expresses the ordinal formulation in every
transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

theorem ContinuumPartitionIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ ContinuumPartitionIn M :=
  HasSentence.of_uniform (by
    unfold ContinuumPartitionIn PartitionAtIn StrictlyCofinalIn
    uform_auto)

/-- The sentence expressing the continuum partition principle. -/
def continuumPartitionSentence : ZFFormula := ContinuumPartitionIn.exists_sentence.choose

theorem isSentence_continuumPartitionSentence : continuumPartitionSentence.IsSentence :=
  ContinuumPartitionIn.exists_sentence.choose_spec.1

theorem satisfies_continuumPartitionSentence_iff {M : Set ZFSet.{0}} [TransitiveModel M] :
    Satisfies M continuumPartitionSentence ↔ ContinuumPartitionIn M :=
  ContinuumPartitionIn.exists_sentence.choose_spec.2 M

end TopologyByExample.Forcing

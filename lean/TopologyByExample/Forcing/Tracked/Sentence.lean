/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.Tracked.Witness

/-!
# The clopen basis and omitted point as a single sentence

All quantifiers over sequences and countable collections of basic sets
are interpreted in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

open FormulaMeta

/-- One closed formula expresses the condition in every transitive model. -/
theorem NoncompactIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ NoncompactIn V :=
  HasSentence.of_uniform (by
    unfold NoncompactIn ClopenBasis OmittedPoint Clusters CountableComplements
    uform_auto)

end TopologyByExample.Forcing.Tracked

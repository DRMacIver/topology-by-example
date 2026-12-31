/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.LabelledPairs.Statement
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A single closed sentence for labelled crossing

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

open LabelledPairs

/-- The statement of labelled crossing has a uniform first-order expression. -/
theorem LabelledCrossingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ LabelledCrossingIn M :=
  HasSentence.of_uniform (by
    unfold LabelledCrossingIn Rich Avoids HasClique Edge Different Cross Separates
      Bit Left Right IsCountableIn
    uform_auto)

end TopologyByExample.Forcing

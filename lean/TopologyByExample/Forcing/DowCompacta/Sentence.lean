/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Internal
public import TopologyByExample.Forcing.Principles.Sentences

/-!
# Expressing the compact neighbourhood principle

The requirements refer only to a binary relation on the second
uncountable ordinal, its restrictions and sets inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FormulaMeta

/-- A sentence for the existence of a compact neighbourhood system. -/
theorem PrincipleIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ PrincipleIn V :=
  HasSentence.of_uniform (by
    unfold PrincipleIn Complete Rows Agreement Hit Captured Special Safe mark
    uform_auto)

end TopologyByExample.Forcing.DowCompacta

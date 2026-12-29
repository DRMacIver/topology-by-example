/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.SplittingLimit.Principle
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for the capturing principle

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

/-- One sentence expresses the capturing principle in all transitive models. -/
theorem CapturingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ CapturingIn V :=
  HasSentence.of_uniform (by
    unfold CapturingIn Capturing.Agree
    uform_auto)

end TopologyByExample.Forcing

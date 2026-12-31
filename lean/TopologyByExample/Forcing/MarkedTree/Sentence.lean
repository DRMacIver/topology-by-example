/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.MarkedTree.Basic
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for the marked tree principle

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

open MarkedTree

/-- A single closed sentence expresses the marked tree principle in every
transitive model. -/
theorem MarkedTreeIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ MarkedTreeIn M :=
  HasSentence.of_uniform (by
    unfold MarkedTreeIn Labels Covers Mark Below IsClubIn IsClubInAt
    uform_auto)

end TopologyByExample.Forcing

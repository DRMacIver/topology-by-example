/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowBasic
public import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for the small-set principle

The ordinal bounds, the function and the cardinality witnesses can
all be expressed uniformly in transitive models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (V : Set ZFSet.{0}) [TransitiveModel V], Satisfies V φ ↔ InModel V :=
  HasSentence.of_uniform (by
    unfold InModel Small Hits height width
    uform_auto)

end TopologyByExample.Forcing.Narrow

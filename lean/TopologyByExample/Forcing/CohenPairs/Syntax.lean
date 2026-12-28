/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenPairs.Pairs
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A closed sentence for the property of pairs of rows

The quantifiers over the model concern the array, the dense relation and the countable exceptional
set. All other quantifiers are bounded by `ω`, `ω₁` or the set of finite binary strings, which are
uniformly definable.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.CohenPairs

open TransitiveModel FormulaMeta CohenSymmetry

/-- A sentence expressing the existence of the array on every transitive model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ HypothesisIn M) :=
  HasSentence.of_uniform (by
    unfold HypothesisIn Valid DenseRelation AllPairs Hit Writes Bit
    uform_auto)

end TopologyByExample.Forcing.CohenPairs

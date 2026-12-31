/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Internal
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence expressing the ideal dichotomy

The index tests and extraction rows are sets of ordered pairs of numbers.
The quantifiers expressing infinitude range over the finite ordinals.
All clauses are uniform in the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel

open TreePoset Hechler Avoid

/-- The ideal dichotomy is expressed by a sentence. -/
theorem dichotomy_sentence : HasSentence DichotomyIn.{0} :=
  HasSentence.of_uniform (by
    unfold DichotomyIn ObstructionIn IdealIn TestedIn Tests SplitsIn CoversIn Large Positive Often
    uform_auto)

end TopologyByExample.Forcing.Malykhin

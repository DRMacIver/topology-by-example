/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Model
public import TopologyByExample.Forcing.LaverBlocks.Sentence
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for the joint selection principles

The tests, witnesses, and quantifiers over finite subfamilies are
uniformly definable in transitive models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section


namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open FormulaMeta

private theorem intersection_sentence : HasSentence.{0} Intersections :=
  HasSentence.of_uniform (by
    unfold Intersections Meets Bounded Detects Hits
    uform_auto)

/-- One closed sentence expressing the finite block principles and the
finite intersection selection together. -/
theorem exists_sentence : HasSentence.{0} Principles := by
  obtain ⟨φ, hφ, he⟩ := LaverBlocks.exists_sentence
  obtain ⟨ψ, hψ, hd⟩ := intersection_sentence
  refine ⟨.and φ ψ, ?_, fun V _ ↦ ?_⟩
  · unfold ZFFormula.IsSentence at *
    simp only [ZFFormula.freeBound, hφ, hψ, max_self]
  simpa only [Satisfies, realize_and, Principles] using and_congr (he V) (hd V)

end LaverMasks

end TopologyByExample.Forcing

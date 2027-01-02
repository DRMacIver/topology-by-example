/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Bridge
public import TopologyByExample.Forcing.Nonmeagre.Strings
public import TopologyByExample.Forcing.AlphaModels.HittingBridge
public import TopologyByExample.Forcing.Principles.Meagre
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A consistency certificate for the separation of the two subfamily principles

Use a single model of all five sentences, including the bounds on the
continuum, the bounding number and the covering number for category.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

open CardinalCharacteristics
open scoped Cardinal

/-- The two subfamily assertions and the cardinal bounds of the string extension. -/
def Alpha.StringPrinciples : Prop :=
  Alpha.SmallNonmeagreSplitting ∧ ¬ Alpha.SmallHittingSubfamilies ∧
    (𝔠 : Cardinal.{0}) = ℵ_ 2 ∧ ℵ₁ < boundingNumber ∧ ℵ₁ < meagreCoveringNumber

namespace Forcing.Nonmeagre

open CTM.Witnesses

/-- The five assertions have a joint consistency certificate. -/
theorem consistent : Nonempty (ConsistentWithZFC Alpha.StringPrinciples) := by
  obtain ⟨N, hs, hh, hc, hb, hm⟩ := exists_model.{0}
  have h₁ : N.Witnesses Alpha.SmallNonmeagreSplitting :=
    of_sentence SplitIn.hasSentence SplitIn.univ_iff hs
  have h₂ : N.Witnesses (¬ Alpha.SmallHittingSubfamilies) :=
    of_sentence (HasSentence.not SmallHittingSubfamiliesIn.exists_sentence)
      (not_congr SmallHittingSubfamiliesIn.univ_iff) hh
  have h₃ : N.Witnesses ((𝔠 : Cardinal.{0}) = ℵ_ 2) :=
    of_sentence (R := fun K _ ↦ ContinuumEqAleph2In K)
      ⟨_, isSentence_continuumEqAleph2Sentence, fun _ _ ↦ satisfies_continuumEqAleph2Sentence_iff⟩
      continuumEqAleph2In_univ_iff hc
  have h₄ : N.Witnesses (ℵ₁ < boundingNumber) := by
    have h : HasSentence.{0} BoundingNumberEqAleph1In :=
      ⟨_, isSentence_boundingNumberEqAleph1Sentence,
        fun _ _ ↦ satisfies_boundingNumberEqAleph1Sentence_iff⟩
    exact of_sentence h.not ((not_congr boundingNumberEqAleph1In_univ_iff).trans
      ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm h), fun h ↦ h.ne'⟩) hb
  have h₅ : N.Witnesses (ℵ₁ < meagreCoveringNumber) :=
    of_sentence (HasSentence.not exists_meagreCovering_sentence)
      ((not_congr meagreCoveringEqAleph1In_univ_iff).trans
        ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm h), fun h ↦ h.ne'⟩) hm
  exact (h₁.and (h₂.and (h₃.and (h₄.and h₅)))).consistent

assert_standard_axioms consistent

end Forcing.Nonmeagre

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.SmallHittingBridge
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# The two Laver principles as a single sentence

Small ω-hitting subfamilies alone are automatic under CH. The second
conjunct ensures that every family of functions as small as the selected
subfamily has an eventual upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open Alpha

/-- A sentence expressing both hypotheses of the amalgamation theorem. -/
def laverPrinciplesSentence : ZFFormula :=
  .and SmallHittingIn.exists_sentence.choose (.not boundingNumberEqAleph1Sentence)

theorem isSentence_laverPrinciplesSentence : laverPrinciplesSentence.IsSentence := by
  change max _ boundingNumberEqAleph1Sentence.freeBound = 0
  rw [SmallHittingIn.exists_sentence.choose_spec.1, isSentence_boundingNumberEqAleph1Sentence]
  rfl

theorem laverPrinciplesSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N laverPrinciplesSentence ↔
      SmallHittingIn N ∧ ¬ BoundingNumberEqAleph1In N :=
  and_congr (SmallHittingIn.exists_sentence.choose_spec.2 N)
    (not_congr satisfies_boundingNumberEqAleph1Sentence_iff)

/-- Interpretation of the two principles in the full universe. -/
theorem laverPrinciplesSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) laverPrinciplesSentence ↔ LaverPrinciples :=
  (laverPrinciplesSentence_iff Set.univ).trans
    (and_congr SmallHittingIn.univ_iff (not_congr boundingNumberEqAleph1In_univ_iff))

end TopologyByExample.Forcing

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.SmallBridge
public import TopologyByExample.Forcing.LaverBlocks.BoundBridge

/-!
# Independence of the finite block principles

Iteration of Laver forcing over a model of the continuum hypothesis
gives both selection principles together with a large bounding number.
The constructible universe witnesses failure of the conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.LaverBlocks

/-- The finite block principles hold in the Laver extension and fail in L. -/
def schreierPrinciplesIndependentOfZFC : IndependentOfZFC Schreier.Principles where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans
    (and_congr small_univ_iff (and_congr bound_univ_iff
      (not_congr boundingNumberEqAleph1In_univ_iff)))
  model := by
    obtain ⟨N, hN⟩ := exists_ctm_principles.{0}
    exact ⟨N, (exists_sentence.choose_spec.2 N.carrier).mpr hN⟩
  model_not := by
    obtain ⟨N, hCH⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨N, fun h ↦ ((exists_sentence.choose_spec.2 N.carrier).mp h).2.2
      (chIn_implies_boundingNumberEqAleph1In hCH)⟩

end TopologyByExample.Forcing.LaverBlocks

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Sentence
public import TopologyByExample.Forcing.LaverMasks.Universe
public import TopologyByExample.Forcing.LaverBlocks.SmallBridge
public import TopologyByExample.Forcing.LaverBlocks.BoundBridge

/-!
# Independence of the joint principles

The Laver extension satisfies the conjunction, whereas the constructible
universe fails its requirement on the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

/-- A certificate for the joint selection principles. -/
def laverMasksIndependentOfZFC : IndependentOfZFC TopologyByExample.LaverMasks.Principles where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans
    (and_congr (and_congr LaverBlocks.small_univ_iff (and_congr LaverBlocks.bound_univ_iff
      (not_congr boundingNumberEqAleph1In_univ_iff))) intersections_univ_iff)
  model := by
    obtain ⟨N, hN⟩ := exists_ctm_principles.{0}
    exact ⟨N, (exists_sentence.choose_spec.2 N.carrier).mpr hN⟩
  model_not := by
    obtain ⟨N, hCH⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨N, fun h ↦ ((exists_sentence.choose_spec.2 N.carrier).mp h).1.2.2
      (chIn_implies_boundingNumberEqAleph1In hCH)⟩

end LaverMasks

end TopologyByExample.Forcing

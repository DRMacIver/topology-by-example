/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Sobrification
public import TopologyByExample.Operators.CofiniteAlpha
public import TopologyByExample.Spaces.SelectorDense

/-!
# A completely Baire Noetherian space failing α₄

The space of partial selectors with finite deletions embeds in its
sobrification, carrying the obstruction to sequence amalgamation with it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SoberSelectors

open SelectorTopology

/-- The sobrification of the Noetherian space of partial selectors with finite deletions. -/
abbrev Space := Sobrification (CofiniteRefinement Point)

theorem nontrivial : Nontrivial Space := by
  have := refined_nontrivial
  exact Sobrification.isEmbedding_point.injective.nontrivial

theorem nonempty : Nonempty Space := nontrivial.to_nonempty

theorem noetherian : NoetherianSpace Space := by
  have := CofiniteRefinement.noetherianSpace_iff.mpr SelectorTopology.noetherian
  exact Sobrification.noetherian

theorem completelyBaire : CompletelyBaire Space := by
  have := noetherian
  exact completelyBaire_of_noetherian_quasiSober

theorem not_four : ¬ Alpha.Space .four Space := by
  intro h
  exact SelectorTopology.not_four (CofiniteRefinement.alpha_iff.mp
    (Alpha.of_embedding Sobrification.isEmbedding_point))

end TopologyByExample.SoberSelectors

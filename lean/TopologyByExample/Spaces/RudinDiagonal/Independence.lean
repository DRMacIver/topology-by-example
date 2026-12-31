/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Shrinkage
public import TopologyByExample.Theorems.LeafBundle025

/-!
# A countably paracompact collectionwise normal surface failing shrinking

The translated surface supplies this separation whenever CH fails.
Its shrinking property is independent since CH gives a shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open scoped Cardinal

/-- The positive case of the shrinking equivalence. -/
theorem shrinking_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ShrinkingSpace Surface :=
  shrinking_iff.mpr h

/-- The negative case of the shrinking equivalence. -/
theorem not_shrinking (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ ShrinkingSpace Surface :=
  mt shrinking_iff.mp h

/-- If CH fails, the surface is a countably paracompact counterexample
to shrinking even with collectionwise normality and a Gδ diagonal. -/
theorem example_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    CollectionwiseNormalSpace Surface ∧ LocalModels.Variable true Surface ∧
      CountablyParacompactSpace Surface ∧ IsGδ (Set.diagonal Surface) ∧ ¬ ShrinkingSpace Surface :=
  ⟨collectionwiseNormal_of_countableExtent extent normal_hausdorff, euclidean.withBoundary.variable,
    countably_paracompact, gdelta, not_shrinking h⟩

end TopologyByExample.RudinDiagonal

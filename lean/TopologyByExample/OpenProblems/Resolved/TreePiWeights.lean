/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Small
public import TopologyByExample.Spaces.TreePiWeights.Continuum
public import TopologyByExample.OpenProblems.FrontierMined.Admissions

/-!
# Reducing the simultaneous tree π-weight question

The simultaneous assertion is equivalent to a statement about cardinal characteristics
and incomparable ultrafilters on the naturals. We do not assert consistency of these inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems

open FrontierMined TreePiWeights

/-- The exact set-theoretic inputs for the tree-layer model question. -/
theorem treeLayerTwoPiWeights_iff :
    TreeLayerTwoPiWeights ↔ ℵ₁ < (𝔠 : Cardinal.{0}) ∧
      CardinalCharacteristics.dominatingNumber = ℵ₁ ∧ HasSmallIncomparables ℵ₁ := by
  rw [TreeLayerTwoPiWeights, and_iff_left admits_continuum, admits_aleph_one_iff]

/-- The positive implication in the simultaneous tree-layer question. -/
theorem treeLayerTwoPiWeights_of_small (hc : ℵ₁ < (𝔠 : Cardinal.{0}))
    (hd : CardinalCharacteristics.dominatingNumber = ℵ₁)
    (hu : HasSmallIncomparables ℵ₁) :
    TreeLayerTwoPiWeights :=
  treeLayerTwoPiWeights_iff.mpr ⟨hc, hd, hu⟩

end TopologyByExample.OpenProblems

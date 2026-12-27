/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleOne
public import TopologyByExample.Spaces.UltrafilterScaleNegative
public import TopologyByExample.Spaces.UltrafilterScaleProducts
public import TopologyByExample.Spaces.UltrafilterScalePadding
public import TopologyByExample.Spaces.UltrafilterScaleExistence

/-!
# Complementary Michael products and their selection tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

variable {I : Type} (c : I → Bool)

theorem no_isolated [Infinite I] : ¬HasIsolatedPoint (p.Product c) :=
  fun h ↦ hasIsolatedPoint_iff_not_perfectSpace.mp h (p.perfect c)

/-- Each nonempty product has a closed nonmetrizable subspace. -/
theorem not_metrizable [Nonempty I] : ¬MetrizableSpace (p.Product c) := by
  classical
  intro h
  obtain ⟨z⟩ := p.nonempty c
  let i := Classical.arbitrary I
  have (j : I) : T2Space (p.side (c j)).Space := hausdorff
  exact (p.side (c i)).not_metric (isClosedEmbedding_update z i).isEmbedding.metrizableSpace

/-- A single pair supplied by the dominating-number hypothesis. -/
def chosen (hd : dominatingNumber = ℵ₁) : Pair := Classical.choice (exists_pair hd)

/-- The two selection properties and failure of Lindelöfness in the
mixed product hold simultaneously under 𝔡 = ℵ₁. -/
theorem example_pair (hd : dominatingNumber = ℵ₁) :
    ∃ t : Pair, (∀ n, Scheepers (Fin n → t.Space)) ∧
      (∀ n, Scheepers (Fin n → t.swap.Space)) ∧ ¬LindelofSpace (t.Space × t.swap.Space) :=
  ⟨chosen hd, (chosen hd).obstruction⟩

end Pair

end TopologyByExample.MichaelScale

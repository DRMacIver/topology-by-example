/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.EllentuckNormality

/-!
# Countable extent and closed embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- Countable extent passes to closed subspaces. -/
theorem countableExtent_of_isClosedEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f)
    (hY : ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.2
  intro s hs hd
  have hc := countableExtent_iff.1 hY (f '' s) (hf.isClosedMap s hs)
    (hd.image hf.isEmbedding.isInducing)
  exact countable_of_injective_of_countable_image hf.isEmbedding.injective.injOn hc

/-- An uncountable discrete closed subspace obstructs countable extent. -/
theorem not_countableExtent_of_uncountable_closed_discrete {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X] [Uncountable X]
    {f : X → Y} (hf : IsClosedEmbedding f) :
    ¬ ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s) := by
  intro h
  have hc := countable_of_countableExtent (countableExtent_of_isClosedEmbedding hf h)
  exact not_countable hc

/-- An uncountable particular-point space does not have countable extent. -/
theorem ClosedExtension.not_countableExtent_of_discrete {X : Type*}
    [TopologicalSpace X] [DiscreteTopology X] [Uncountable X] :
    ¬ ∀ s : Set (ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  not_countableExtent_of_uncountable_closed_discrete ClosedExtension.isClosedEmbedding_some

/-- The Ellentuck space does not have countable extent. -/
theorem Ellentuck.not_countableExtent :
    ¬ ∀ s : Set Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hF := countableExtent_of_isClosedEmbedding
    Ellentuck.isClosed_oddSupersets.isClosedEmbedding_subtypeVal h
  have hc := countableExtent_iff.1 hF _ Ellentuck.isClosed_relativeChoices
    (isDiscrete_iff_discreteTopology.2 inferInstance)
  have hcount := hc.to_subtype
  exact Cardinal.aleph0_lt_continuum.not_ge
    (Ellentuck.continuum_le_relativeChoices.trans Cardinal.mk_le_aleph0)

end TopologyByExample

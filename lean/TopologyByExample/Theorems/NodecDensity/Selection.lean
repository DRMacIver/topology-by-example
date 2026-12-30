/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensity.Closed
public import TopologyByExample.Theorems.NodecObstruction.Small
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Markov selection and networks below the bounding number

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal CardinalCharacteristics SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]

theorem profile (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D))
    (hs : R1Space X ∨ PseudonormalSpace X ∨ CollectionwiseHausdorffSpace X) :
    CountableNetwork X ∧ SigmaCompactSpace X ∧ Wins .point .one .current X ∧ OmegaGamma X := by
  have : Countable (SeparationQuotient X) := by
    rcases hs with h | h | h
    · exact quotient hb hn hc
    · exact few_classes hb hn pseudo hc
    exact few_classes hb hn cwh hc
  exact NodecObstruction.selection

theorem markov [R1Space X] (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    Wins .point .one .current X :=
  (profile hb hn hc (.inl inferInstance)).2.2.1

theorem gamma [R1Space X] (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    OmegaGamma X :=
  (profile hb hn hc (.inl inferInstance)).2.2.2

variable [CollectionwiseHausdorffSpace X]

theorem cwh_quotient (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) :
    Countable (SeparationQuotient X) :=
  few_classes hb hn cwh (countableExtent_of_collectionwiseHausdorff
    countableChainCondition_of_separableSpace)

theorem cwh_countable [T0Space X] (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) :
    Countable X :=
  separated_countable hb hn cwh (countableExtent_of_collectionwiseHausdorff
    countableChainCondition_of_separableSpace)

theorem cwh_network (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) :
    CountableNetwork X := by
  have := cwh_quotient hb hn
  exact (NodecObstruction.selection (X := X)).1

theorem cwh_markov (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) :
    Wins .point .one .current X := by
  have := cwh_quotient hb hn
  exact (NodecObstruction.selection (X := X)).2.2.1

theorem cwh_gamma (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) :
    OmegaGamma X := by
  have := cwh_quotient hb hn
  exact (NodecObstruction.selection (X := X)).2.2.2

end TopologyByExample.NodecDensity

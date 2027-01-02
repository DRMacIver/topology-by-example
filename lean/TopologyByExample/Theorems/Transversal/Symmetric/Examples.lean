/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.Profile
public import TopologyByExample.Spaces.TransversalLevels
public import TopologyByExample.Theorems.Transversal.Stars.Full
public import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Incomparability among noncompact symmetrizable Fréchet–Urysohn spaces

The tagged level space gives the partial dichotomy without the full one
on its line of common limits. The space of stars and branches gives the
reverse separation. Both lines have all the properties in
`SymmetricWitness`, including a countable network, sobriety, σ-compactness,
a countable dispersion set and dense isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.TransversalSymmetric

/-- The common limits of the sets converging to zero in the tagged level space. -/
abbrev Levels := LimitLine TaggedLevels.Space.origin

/-- The common limits of the sets converging to the root in the tree space. -/
abbrev Stars := LimitLine TransversalStars.root

/-- Partial without full. The example satisfies α₃ but fails α₂. -/
theorem levels :
    SymmetricWitness Levels ∧ Space .three Levels ∧ ¬Space .two Levels ∧
      StronglyFrechetUrysohn Levels ∧ FanTightness .one Levels ∧
      ¬StrictlyFrechetUrysohn Levels ∧
      PartialTransversalDichotomy Levels ∧ ¬FullTransversalDichotomy Levels := by
  have : Countable TaggedLevels.Space := inferInstanceAs (Countable ℕ)
  obtain ⟨hf, ht⟩ := TaggedLevels.Space.obstructions
  have hh : Space .three Levels :=
    LimitLine.selects_iff.mpr (TaggedLevels.Space.alpha_three.out _)
  have hn : ¬Space .two Levels := mt LimitLine.selects_iff.mp ht
  have hw := LimitLine.witness_of_not_full hf
  have := hw.frechet
  have := three_four hh
  exact ⟨hw, hh, hn, StronglyFrechetUrysohn.of_alphaFour,
    FanTightness.of_frechet_alphaFour this, fun h ↦ hn h.alphaTwo,
    LimitLine.partial_iff.mpr (TaggedLevels.Space.partial_dichotomy.out _),
    mt LimitLine.full_iff.mp hf⟩

/-- Full without partial. This Fréchet–Urysohn example fails even α₄. -/
theorem stars :
    SymmetricWitness Stars ∧ ¬Space .four Stars ∧ ¬StronglyFrechetUrysohn Stars ∧
      ¬FanTightness .fin Stars ∧ FullTransversalDichotomy Stars ∧
      ¬PartialTransversalDichotomy Stars := by
  have hw := LimitLine.witness_of_not_partial TransversalStars.not_partialAt
  have := hw.frechet
  have hn : ¬Space .four Stars := mt LimitLine.selects_iff.mp TransversalStars.not_selects_four
  exact ⟨hw, hn, fun h ↦ hn h.alphaFour, fun h ↦ hn h.alphaFour,
    LimitLine.full_iff.mpr TransversalStars.fullAt,
    mt LimitLine.partial_iff.mp TransversalStars.not_partialAt⟩

/-- The two dichotomies are incomparable even within the common class
of noncompact symmetrizable test spaces. -/
theorem incomparable :
    (∃ (X : Type) (_ : TopologicalSpace X), SymmetricWitness X ∧
      Space .three X ∧ ¬Space .two X ∧ PartialTransversalDichotomy X ∧
      ¬FullTransversalDichotomy X) ∧
    (∃ (Y : Type) (_ : TopologicalSpace Y), SymmetricWitness Y ∧
      ¬Space .four Y ∧ FullTransversalDichotomy Y ∧ ¬PartialTransversalDichotomy Y) := by
  obtain ⟨hl, h₃, hn₂, -, -, -, hp, hnf⟩ := levels
  obtain ⟨hs, hn₄, -, -, hf, hnp⟩ := stars
  exact ⟨⟨Levels, _, hl, h₃, hn₂, hp, hnf⟩, ⟨Stars, _, hs, hn₄, hf, hnp⟩⟩

end TopologyByExample.Alpha.TransversalSymmetric

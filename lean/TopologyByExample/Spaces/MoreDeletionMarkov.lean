/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionRefinements
public import TopologyByExample.Spaces.MoreDeletionRemainder
import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# A 2-Markov strategy and the continuum hypothesis

An injection into the Fortissimo space on ω₁ transfers its coherent
2-Markov strategy. The cardinality bound holds for compact metric
originals under CH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames Cardinal

variable {X : Type} [TopologicalSpace X]

/-- At most aleph-one points allow a 2-Markov Menger strategy on the
countable-deletion refinement of a compact space. -/
theorem two_markov [CompactSpace X] (h : #X ≤ aleph 1) :
    Wins .point .fin .two (CountableDeletion X) := by
  have h' : #(CountableDeletion X) ≤ #OmegaOne := h.trans_eq OrdinalCardinalities.omegaOne.symm
  obtain ⟨e⟩ := (le_def _ _).mp h'
  have : CountableSetsClosed (Fortissimo OmegaOne) := Fortissimo.countableSetsClosed
  exact transfer (Fortissimo.some ∘ e) (Fortissimo.some_injective.comp e.injective)
    countable_remainder Fortissimo.twoMarkov

/-- The compact second countable Hausdorff examples are 2-Markov
Menger under the continuum hypothesis. -/
theorem two_markov_ch [CompactSpace X] [SecondCountableTopology X] [T2Space X]
    (h : Cardinal.continuum.{0} = aleph 1) :
    Wins .point .fin .two (CountableDeletion X) :=
  two_markov (cardinal_mk_le_continuum_of_secondCountable_t0.trans_eq h)

variable [Nonempty X] [SecondCountableTopology X] [IsCompletelyMetrizableSpace X]

/-- The cardinality of a nonempty crowded Polish refinement under CH. -/
theorem aleph_one_ch (hn : ¬ HasIsolatedPoint X) (h : Cardinal.continuum.{0} = aleph 1) :
    #(CountableDeletion X) = aleph 1 := by
  have : Uncountable X := uncountable hn
  exact continuum.trans h

/-- The cardinality of a nonempty crowded Polish refinement without CH. -/
theorem not_aleph_one_not_ch (hn : ¬ HasIsolatedPoint X) (h : Cardinal.continuum.{0} ≠ aleph 1) :
    #(CountableDeletion X) ≠ aleph 1 := by
  have : Uncountable X := uncountable hn
  exact fun he ↦ h (continuum.symm.trans he)

end TopologyByExample.CountableDeletion

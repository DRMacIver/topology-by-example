/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.ShortWordCompact
public import TopologyByExample.Spaces.ShortWordGames
public import TopologyByExample.Spaces.EventualCoverExamples
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.ForbiddenTriples.Games

/-!
# Two alphabets for the compact cover games

The Fortissimo alphabet allows selection of a single set each round.
The interval alphabet allows a finite selection but fails even the
one-member selection principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.ShortWord

open CoverGames

namespace FortissimoWords

/-- Words on the Fortissimo space of the underlying set of real numbers. -/
abbrev Space := ShortWord (Fortissimo ℝ)

/-- Each countable trace on the isolated letters is closed. -/
theorem anticompact : AnticompactSpace Space :=
  ShortWord.anticompact fun _ hs ↦ Fortissimo.isClosed_of_countable
    (hs.preimage Fortissimo.some_injective)

/-- The space is uncountable. -/
theorem uncountable : ¬Countable Space := ShortWord.uncountable

/-- There are at most continuum many words. -/
theorem cardinality : #Space ≤ 𝔠 := by
  apply ShortWord.cardinality
  change #(Option ℝ) ≤ _
  rw [mk_option, mk_real, add_one_eq aleph0_le_continuum]

/-- One colour for the extra point and one for the isolated letters. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  classical
  refine ShortWord.countableDimensional
    ⟨fun x ↦ if x = Fortissimo.point then 0 else 1, fun x ↦ ?_⟩
  induction x with
  | point =>
    refine ⟨univ, isOpen_univ, trivial, fun y _ h ↦ ?_⟩
    simpa using h
  | coe x =>
    exact ⟨_, Fortissimo.isOpen_singleton_some x, rfl, fun _ hy _ ↦ hy⟩

/-- A single choice suffices to catch every compact set. -/
theorem strategicKRothberger : Wins .compact .one .history Space :=
  (eventualCovers (Fortissimo.eventualCovers ℝ)).wins anticompact

end FortissimoWords

namespace IntervalWords

/-- Words on the integer levels over the unit interval. -/
abbrev Space := ShortWord IntegerLevelInterval

/-- All compact sets of words are finite. -/
theorem anticompact : AnticompactSpace Space :=
  ShortWord.anticompact IntegerLevelInterval.countableClosed

/-- There are at most continuum many words. -/
theorem cardinality : #Space ≤ 𝔠 :=
  ShortWord.cardinality IntegerLevelInterval.cardinality.le

/-- The list of levels gives countably many discrete pieces. -/
theorem countableDimensional : CountableDimensionalSpace Space :=
  ShortWord.countableDimensional IntegerLevelInterval.discreteLevels

/-- Finitely many choices in each round suffice. -/
theorem strategicKMenger : Wins .compact .fin .history Space :=
  (eventualCovers IntegerLevelInterval.eventualCovers).wins anticompact

/-- A single choice would imply Rothberger selection on the alphabet. -/
theorem not_kRothberger : ¬Wins .compact .one .sequence Space :=
  fun h ↦ ForbiddenTriples.k13_4 _ (omegaRothberger anticompact h)
    IntegerLevelInterval.not_rothberger

end IntervalWords

end TopologyByExample.ShortWord

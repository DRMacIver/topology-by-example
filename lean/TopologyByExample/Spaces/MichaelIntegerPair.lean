/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelIntegerSeeds
public import TopologyByExample.Spaces.MichaelCovers
public import TopologyByExample.Theorems.LuzinPairTail

/-!
# A pair of ω-Rothberger Michael modifications

Under CH choose two sequences whose combined sumset is the full
integer sequence space and whose tails satisfy the residual requirements.
Adding the eventually one sequences makes each isolated part dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open LuzinPair CoverGames Cardinal

/-- Two subsets whose sum is the space of all integer sequences. -/
def FullSum (A B : Set (ℕ → ℤ)) : Prop :=
  ∀ z : ℕ → ℤ, ∃ x ∈ A, ∃ y ∈ B, x + y = z

/-- Under CH two generic subsets of integer sequence space have full sumset. -/
theorem exists_sum (hCH : continuum.{0} = aleph 1) :
    ∃ p : Set (ℕ → ℤ) × Set (ℕ → ℤ),
      Generic p.1 ∧ Generic p.2 ∧ FullSum p.1 p.2 := by
  obtain ⟨x, y, hx, hy, hs⟩ := exists_pair (X := ℕ → ℤ) hCH
  exact ⟨(range x, range y), ⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩, hs⟩

/-- The pair chosen by the construction, empty on both sides without CH. -/
noncomputable def chosenPair : Set (ℕ → ℤ) × Set (ℕ → ℤ) := by
  classical
  exact if h : continuum.{0} = aleph 1 then (exists_sum h).choose else (∅, ∅)

/-- The first chosen set, enlarged by the eventually one sequences. -/
noncomputable def left : Set (ℕ → ℤ) := chosenPair.1 ∪ seed 1

/-- The second chosen set, enlarged by the eventually one sequences. -/
noncomputable def right : Set (ℕ → ℤ) := chosenPair.2 ∪ seed 1

/-- The first modification retains the eventually zero sequences. -/
abbrev LeftSpace := Space (seed 0) left

/-- The second modification retains the eventually zero sequences. -/
abbrev RightSpace := Space (seed 0) right

variable (hCH : continuum.{0} = aleph 1)
include hCH

private theorem chosen_spec :
    Generic chosenPair.1 ∧ Generic chosenPair.2 ∧ FullSum chosenPair.1 chosenPair.2 := by
  simp only [chosenPair, dite_eq_left hCH]
  exact (exists_sum hCH).choose_spec

/-- The first enlarged set is generic. -/
theorem left_generic : Generic left :=
  (chosen_spec hCH).1.union_countable (countable_seed _)

/-- The second enlarged set is generic. -/
theorem right_generic : Generic right :=
  (chosen_spec hCH).2.1.union_countable (countable_seed _)

/-- The sumset is still the whole integer sequence space. -/
theorem pair_sum : FullSum left right := by
  intro z
  obtain ⟨x, hx, y, hy, he⟩ := (chosen_spec hCH).2.2 z
  exact ⟨x, .inl hx, y, .inl hy, he⟩

/-- The modified spaces are both ω-Rothberger. -/
theorem pair_selections : Wins .omega .one .sequence LeftSpace ∧
    Wins .omega .one .sequence RightSpace :=
  ⟨omegaRothberger (countable_seed _) (dense_seed _) (left_generic hCH),
    omegaRothberger (countable_seed _) (dense_seed _) (right_generic hCH)⟩

/-- The enlarged first set is Luzin. -/
theorem left_luzin : IsLuzinSet left := (left_generic hCH).isLuzin

/-- The first member has uncountably many isolated points. -/
theorem left_not_hereditarilyLindelof : ¬HereditarilyLindelofSpace LeftSpace :=
  not_hereditarilyLindelof (countable_seed _) (left_luzin hCH).not_countable

end TopologyByExample.MichaelModification

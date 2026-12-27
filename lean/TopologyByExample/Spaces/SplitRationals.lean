/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchGames
import Mathlib.Data.Rat.Encodable

/-!
# A countable core-compact space failing compact generation under CH

Use the rational numbers with the absolute value as height. Under the
continuum hypothesis choose a family of split branches detecting every
positive set of bounded height. The origin is then isolated in each
compact subspace containing it, but not in the whole space. Transversals
through the branches at height zero also refute the k-Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.SplitRationals

open SplitBranch

/-- Rational coordinates endowed with a split branch topology. -/
structure Point where
  /-- The rational coordinate. -/
  val : ℚ

instance : Countable Point :=
  Function.Injective.countable (f := Point.val) (by rintro ⟨x⟩ ⟨y⟩ h; exact congrArg Point.mk h)

instance : Nontrivial Point := ⟨⟨⟨0⟩, ⟨1⟩, by simp⟩⟩

instance : Levels Point where
  origin := ⟨0⟩
  height x := |(x.val : ℝ)|
  height_origin := by simp
  height_pos := by rintro ⟨q⟩ h; simpa using h
  between ha hb := by
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hb
    exact ⟨⟨q⟩, by simpa [abs_of_pos (ha.trans_lt hq)] using hq,
      by simpa [abs_of_pos (ha.trans_lt hq)] using hq'⟩

open scoped Classical in
/-- Choose the detecting family under CH and use the empty family otherwise. -/
instance : Family Point where
  branches := if h : continuum.{0} = aleph 1 then (exists_complete Point h).choose else ∅
  ad := by
    by_cases h : continuum.{0} = aleph 1
    · rw [dite_eq_left h]
      exact (exists_complete Point h).choose_spec.ad
    rw [dite_eq_right h]
    exact pairwise_empty _

instance : TopologicalSpace Point := topology Point

theorem not_baireSpace : ¬BaireSpace Point := SplitBranch.not_baireSpace

theorem not_closedRetracts : ¬ClosedRetracts Point := SplitBranch.not_closedRetracts

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- Under CH the chosen family detects all positive bounded sets and provides
transversals through countable families of cut-zero branches. -/
theorem complete : Complete (branches (X := Point)) := by
  classical
  change Complete (if h : continuum.{0} = aleph 1 then (exists_complete Point h).choose else ∅)
  rw [dite_eq_left hCH]
  exact (exists_complete Point hCH).choose_spec

/-- The origin is isolated in each compact subspace containing it. -/
theorem compact_not_positive (K : Set Point) (hK : IsCompact K) :
    ¬Positive branches K := by
  intro hp
  obtain ⟨B, hB, hi, hl, hu⟩ := (complete hCH).detects K (bounded hK) hp
  obtain ⟨x, hx, hx'⟩ := meets_upper hK hB (hi.mono fun _ hy ↦ ⟨hl hy, .inl hy⟩)
  exact hu hx' hx

theorem not_coherentSpace : ¬CoherentSpace Point :=
  SplitBranch.not_coherentSpace (compact_not_positive hCH)

theorem not_kOne : ¬CompactlyCoherentSpace Point :=
  SplitBranch.not_kOne (compact_not_positive hCH)

theorem not_kLindelof : ¬CoverGames.CountableSubcover .compact Point :=
  SplitBranch.not_kLindelof (complete hCH)

/-- The countable counterexample to compact generation. -/
theorem counterexample :
    Countable Point ∧ T1Space Point ∧ CoreCompactSpace Point ∧
      ¬CompactlyCoherentSpace Point ∧ ¬CoverGames.CountableSubcover .compact Point :=
  ⟨inferInstance, inferInstance, inferInstance, not_kOne hCH, not_kLindelof hCH⟩

end TopologyByExample.SplitRationals

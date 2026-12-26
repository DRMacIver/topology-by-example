/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ServingBranchGame
import Mathlib.Data.Rat.Encodable

/-!
# A countable core-compact k-Rothberger space failing compact generation

Under the continuum hypothesis choose split branches on the rationals
with countable tests for simultaneous coverage. The origin is isolated
in each compact subspace containing it, but not in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.ServingRationals

open SplitBranch ServingBranch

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
/-- Choose a family with countable tests under CH, and the empty family otherwise. -/
instance : Family Point where
  branches := if h : continuum.{0} = aleph 1 then (exists_good Point h).choose else ∅
  ad := by
    by_cases h : continuum.{0} = aleph 1
    · rw [dite_eq_left h]
      exact (exists_good Point h).choose_spec.ad
    rw [dite_eq_right h]
    exact pairwise_empty _

instance : TopologicalSpace Point := topology Point

theorem not_baireSpace : ¬BaireSpace Point := SplitBranch.not_baireSpace

theorem not_closedRetracts : ¬ClosedRetracts Point := SplitBranch.not_closedRetracts

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- Under CH the chosen branches detect bounded sets escaping all finite
unions of branches and points, and provide countable tests for coverage. -/
theorem good : Good (branches (X := Point)) := by
  classical
  change Good (if h : continuum.{0} = aleph 1 then (exists_good Point h).choose else ∅)
  rw [dite_eq_left hCH]
  exact (exists_good Point hCH).choose_spec

/-- Finite unions of supports and points are compact and cofinal among the compact subsets. -/
theorem compact_sets :
    (∀ s : Finset (Branch Point), ↑s ⊆ branches (X := Point) →
      ∀ F, IsCompact (carrier s F)) ∧
    (∀ K : Set Point, IsCompact K → Small branches K) :=
  ⟨fun _ hs ↦ compact_carrier hs, fun _ hK ↦ (good hCH).compact_small hK⟩

/-- The origin is isolated in each compact subspace containing it. -/
theorem compact_not_positive (K : Set Point) (hK : IsCompact K) :
    ¬Positive branches K :=
  ((good hCH).compact_small hK).not_positive

theorem not_coherentSpace : ¬CoherentSpace Point :=
  SplitBranch.not_coherentSpace (compact_not_positive hCH)

theorem not_kOne : ¬CompactlyCoherentSpace Point :=
  SplitBranch.not_kOne (compact_not_positive hCH)

theorem kRothberger : CoverGames.Wins .compact .one .sequence Point :=
  (good hCH).kRothberger

/-- The countable k-Rothberger counterexample to compact generation. -/
theorem counterexample :
    Countable Point ∧ T1Space Point ∧ CoreCompactSpace Point ∧
      ¬CompactlyCoherentSpace Point ∧ CoverGames.Wins .compact .one .sequence Point :=
  ⟨inferInstance, inferInstance, inferInstance, not_kOne hCH, kRothberger hCH⟩

end TopologyByExample.ServingRationals

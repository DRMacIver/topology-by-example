/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartOrdinal.Example
public import TopologyByExample.Theorems.ChartOrdinal.Lindelof
public import TopologyByExample.Spaces.GoodOrdinalLevels

/-!
# Cardinality, completeness and functions on the ordinal example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

open GoodDowker

variable (h : ClubGuessingStar)

/-- Good's ordinal space has cardinality ℵ₁. -/
theorem size : Cardinal.mk (OrdinalDowker h) = Cardinal.aleph 1 :=
  cardinality (Classical.choice h) stationaryLevels

/-- The cover by clopen initial segments witnesses failure of
weak Lindelöfness. -/
theorem not_weakly_lindelof : ¬ WeaklyLindelofSpace (OrdinalDowker h) :=
  not_weak (Classical.choice h) stationaryLevels

/-- The space admits no compatible complete uniformity. -/
theorem not_dieudonne : ¬ DieudonneCompleteSpace (OrdinalDowker h) := by
  have := uncountable (Classical.choice h) stationaryLevels
  have he := intersects (Classical.choice h) stationaryLevels
  exact fun _ ↦ (he.lindelof_iff.mp he.lindelof_of_dieudonne) (ordinal_locallyCountable h)

/-- Every continuous real function is constant beyond some
countable ordinal. -/
theorem eventually_constant (f : OrdinalDowker h → ℝ) (hf : Continuous f) :
    ∃ b : Index, ∃ y, ∀ x : OrdinalDowker h, b ≤ (x : Index) → f x = y := by
  have := uncountable (Classical.choice h) stationaryLevels
  obtain ⟨y,hy⟩ := (intersects (Classical.choice h) stationaryLevels).constant hf
  obtain ⟨b,hb⟩ := exists_bound_of_countable (show
    ({x : OrdinalDowker h | f x ≠ y} : Set Index).Countable from hy)
  exact ⟨b,y,fun x hx ↦ by_contra fun hn ↦ (show (x : Index) < b from hb hn).not_ge hx⟩

/-- All continuous real images are countable. -/
theorem functionally_countable : FunctionallyCountable (OrdinalDowker h) := by
  have := uncountable (Classical.choice h) stationaryLevels
  exact (intersects (Classical.choice h) stationaryLevels).functionally_countable

/-- The cozero sets are the open sets that are countable or cocountable. -/
theorem cozero_sets (U : Set (OrdinalDowker h)) :
    IsCozero U ↔ IsOpen U ∧ (U.Countable ∨ Uᶜ.Countable) := by
  have := uncountable (Classical.choice h) stationaryLevels
  exact (intersects (Classical.choice h) stationaryLevels).cozero_iff (clopen_cover _ _)

/-- Every cozero set has a disjoint cozero set with dense union. -/
theorem cozero : CozeroComplementedSpace (OrdinalDowker h) := by
  have := uncountable (Classical.choice h) stationaryLevels
  exact (intersects (Classical.choice h) stationaryLevels).cozero (clopen_cover _ _)

end TopologyByExample.ChartOrdinal

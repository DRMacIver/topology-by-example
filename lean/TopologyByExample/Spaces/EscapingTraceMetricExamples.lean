/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceMetric
public import TopologyByExample.Spaces.EscapingTraceBaire
public import TopologyByExample.Spaces.EscapingTraceStandard
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Theorems.SparseTwin012
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Complete metric examples and the rational obstruction

The discrete natural numbers, the real line and Baire space admit
complete developments. A countable perfect space such as the rationals
fails the necessary Baire condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X]

theorem completely_metrizable [IsCompletelyMetrizableSpace X] :
    ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G := by
  let := upgradeIsCompletelyMetrizable X
  exact metric_complete

theorem complete_nat : ∃ G : ℕ → Set (Set ℕ), IsCompleteDevelopment G :=
  completely_metrizable

theorem complete_real : ∃ G : ℕ → Set (Set ℝ), IsCompleteDevelopment G :=
  completely_metrizable

theorem complete_baire : ∃ G : ℕ → Set (Set (ℕ → ℕ)), IsCompleteDevelopment G :=
  completely_metrizable

theorem not_baire_rat : ¬ BaireSpace ℚ := by
  intro h
  exact notCountableOfIsOpen (fun x hx ↦ Rationals.not_hasIsolatedPoint ⟨x, hx⟩)
    isOpen_univ univ_nonempty (Set.to_countable univ)

theorem incomplete_rat : ¬∃ G : ℕ → Set (Set ℚ), IsCompleteDevelopment G := by
  rintro ⟨G, hg⟩
  exact not_baire_rat hg.baire

theorem not_countably_compact_of_not_compact [LindelofSpace X] (h : ¬ CompactSpace X) :
    ¬ CountablyCompactSpace X :=
  fun hc ↦ h ⟨isLindelof_univ.isCompact (isCountablyCompact_univ_iff.mpr hc)⟩

theorem nat_not_countably_compact : ¬ CountablyCompactSpace ℕ :=
  not_countably_compact_of_not_compact fun _ ↦
    Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ))

theorem real_not_countably_compact : ¬ CountablyCompactSpace ℝ :=
  not_countably_compact_of_not_compact (not_compactSpace_iff.mpr inferInstance)

theorem rat_not_countably_compact : ¬ CountablyCompactSpace ℚ :=
  not_countably_compact_of_not_compact fun _ ↦
    Rationals.not_weaklyLocallyCompactSpace inferInstance

theorem baire_not_countably_compact : ¬ CountablyCompactSpace (ℕ → ℕ) :=
  not_countably_compact_of_not_compact fun _ ↦
    BaireSpace.not_weaklyLocallyCompactSpace inferInstance

theorem baire_size : #(ℕ → ℕ) = 𝔠 := by
  rw [mk_arrow, mk_nat, lift_id, aleph0_power_aleph0]

end TopologyByExample.EscapingTraces

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionFan
public import TopologyByExample.Spaces.OrbitRepetitionCardinality

/-!
# Size of the cone and its repetition space

A positive slice contains the entire Cantor cube. For an infinite index
set that cube already has room for the interval and the countable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Cardinal
open scoped unitInterval

variable (J : Type)

/-- The cone on an infinite Cantor cube has the size of its base. -/
theorem fan_cardinality [Infinite J] : #(Fan J) = 2 ^ #J := by
  apply le_antisymm
  · have h := mk_le_of_surjective (CantorFan.surjective J false)
    simp only [mk_prod, mk_arrow, lift_uzero, mk_bool, mk_unitInterval] at h
    have hc : 𝔠 ≤ 2 ^ #J := by
      rw [← two_power_aleph0]
      exact power_le_power_left (by norm_num) (aleph0_le_mk J)
    exact h.trans ((mul_le_mul_right hc _).trans
      (mul_eq_self (aleph0_le_continuum.trans hc)).le)
  simpa only [mk_arrow, lift_uzero, mk_bool] using
    mk_le_of_injective (CantorFan.slice_injective J false (CantorFan.middle_ne false))

/-- Passing to repetitions does not increase that cardinality. -/
theorem fan_repetition_cardinality [Infinite J] : #(Space (Fan J)) = 2 ^ #J := by
  rw [cardinality, fan_cardinality, ← power_mul, mul_aleph0_eq (aleph0_le_mk J)]

theorem countable_fan_cardinality : #(Fan ℕ) ≤ 𝔠 := by
  rw [fan_cardinality, mk_nat, two_power_aleph0]

theorem continuum_fan_cardinality : #(Fan ℝ) = 2 ^ 𝔠 := by
  rw [fan_cardinality, mk_real]

theorem large_fan_cardinality : 2 ^ 𝔠 < #(Fan (Set ℝ)) := by
  rw [fan_cardinality, mk_set, mk_real]
  exact cantor _

end TopologyByExample.OrbitRepetition

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleWide

/-!
# Cardinalities of the powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open Cardinal CardinalCharacteristics

namespace Scale

variable (s : Scale) (I : Type)

/-- Nonempty finite powers still have size 𝔟. -/
theorem finite_card [Finite I] [Nonempty I] : #(s.Power I) = boundingNumber := by
  rw [Power, mk_arrow, lift_id, lift_id, s.cardinal]
  exact pow_eq (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingNumber)
    (Cardinal.one_le_iff_ne_zero.mpr (mk_ne_zero I)) (lt_aleph0_of_finite I)

/-- The size of the scale disappears from the infinite-power formula. -/
theorem infinite_card [Infinite I] : #(s.Power I) = 2 ^ #I := by
  rw [Power, mk_arrow, lift_id, lift_id, s.cardinal]
  have := s.nontrivial
  refine le_antisymm ((power_le_power_right boundingNumber_le_continuum).trans_eq ?_)
    (power_le_power_right ((two_le_iff.mpr (exists_pair_ne s.Space)).trans_eq s.cardinal))
  rw [← two_power_aleph0, ← power_mul, aleph0_mul_mk_eq]

theorem continuum [Countable I] [Infinite I] : #(s.Power I) = 𝔠 := by
  rw [s.infinite_card, mk_eq_aleph0, two_power_aleph0]

theorem upper [Countable I] [Nonempty I] : #(s.Power I) ≤ 𝔠 := by
  rcases finite_or_infinite I with h | h
  · exact (s.finite_card I).trans_le boundingNumber_le_continuum
  · exact (s.continuum I).le

theorem supercontinuum (hi : 𝔠 ≤ #I) : 𝔠 < #(s.Power I) := by
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans hi)
  rw [s.infinite_card]
  exact hi.trans_lt (cantor _)

theorem size_one [Finite I] [Nonempty I] (hb : boundingNumber = ℵ₁) :
    #(s.Power I) = ℵ₁ := (s.finite_card I).trans hb

theorem above_one [Finite I] [Nonempty I] (hb : ¬boundingNumber = ℵ₁) :
    ¬#(s.Power I) = ℵ₁ := by rwa [s.finite_card]

end Scale

end TopologyByExample.MichaelScale

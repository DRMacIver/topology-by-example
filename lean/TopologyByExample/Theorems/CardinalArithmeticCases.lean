/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne

/-!
# Conditional cardinal arithmetic for source representatives

The statements are hypotheses, not additional Lean axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.CardinalArithmeticCases

/-- The power of aleph one is at least the continuum. -/
theorem continuum_le_power_aleph_one : continuum.{0} ≤ 2 ^ (aleph 1 : Cardinal.{0}) := by
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero (aleph0_le_aleph _)

/-- Failure of the power equality means that the power is strictly larger. -/
theorem power_ne_iff_lt : 2 ^ (aleph 1 : Cardinal.{0}) ≠ continuum ↔
    continuum < 2 ^ (aleph 1 : Cardinal.{0}) :=
  ⟨fun h => lt_of_le_of_ne continuum_le_power_aleph_one h.symm, fun h => h.ne'⟩

/-- Continuum equal to the power of aleph one rules out CH. -/
theorem power_aleph_one_implies_not_ch (h : 2 ^ (aleph 1 : Cardinal.{0}) = continuum) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  exact (cantor (aleph 1 : Cardinal.{0})).ne' (h.trans hc)

/-- Continuum equal to aleph two rules out CH. -/
theorem aleph_two_implies_not_ch (h : continuum.{0} = aleph 2) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  have hlt : (aleph 1 : Cardinal.{0}) < aleph 2 := aleph_lt_aleph.mpr (by norm_num)
  exact hlt.ne (hc.symm.trans h)

/-- Continuum greater than aleph two rules out CH. -/
theorem above_aleph_two_implies_not_ch (h : (aleph 2 : Cardinal.{0}) < continuum) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  rw [hc] at h
  exact (not_lt_of_ge (aleph_le_aleph.mpr (by norm_num))) h

/-- Strictly exceeding aleph two excludes equality to aleph two. -/
theorem above_aleph_two_implies_not_eq (h : (aleph 2 : Cardinal.{0}) < continuum) :
    continuum.{0} ≠ aleph 2 := h.ne'

/-- The lexicographic ordinal integer power has continuum size under the power equality. -/
theorem lexicographic_continuum (h : 2 ^ (aleph 1 : Cardinal.{0}) = continuum) :
    CardinalityContinuum LexicographicIntegerOmegaOne :=
  LexicographicIntegerOmegaOne.cardinality_continuum_iff.mpr h

/-- The lexicographic ordinal integer power does not have continuum size otherwise. -/
theorem lexicographic_not_continuum (h : 2 ^ (aleph 1 : Cardinal.{0}) ≠ continuum) :
    ¬ CardinalityContinuum LexicographicIntegerOmegaOne :=
  fun hc => h (LexicographicIntegerOmegaOne.cardinality_continuum_iff.mp hc)

/-- The aleph-two Fortissimo space has continuum size when continuum is aleph two. -/
theorem fortissimo_continuum (h : continuum.{0} = aleph 2) :
    CardinalityContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  FortissimoCardinalities.alephTwo_continuum_iff.mpr h

/-- The aleph-two Fortissimo space does not have continuum size otherwise. -/
theorem fortissimo_not_continuum (h : continuum.{0} ≠ aleph 2) :
    ¬ CardinalityContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  fun hc => h (FortissimoCardinalities.alephTwo_continuum_iff.mp hc)

/-- The aleph-two Fortissimo space is smaller than continuum exactly under the strict comparison. -/
theorem fortissimo_less (h : (aleph 2 : Cardinal.{0}) < continuum) :
    CardinalityLessThanContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  FortissimoCardinalities.alephTwo_less_iff.mpr h

/-- The aleph-two Fortissimo space is not smaller than continuum when that comparison fails. -/
theorem fortissimo_not_less (h : ¬ (aleph 2 : Cardinal.{0}) < continuum) :
    ¬ CardinalityLessThanContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  fun hc => h (FortissimoCardinalities.alephTwo_less_iff.mp hc)

end TopologyByExample.CardinalArithmeticCases

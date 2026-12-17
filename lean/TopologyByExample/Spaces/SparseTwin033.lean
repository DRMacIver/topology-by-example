/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin046

/-!
# `TopologyByExample.Spaces.SparseTwin033`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.FortissimoCardinalities
section _Consolidated_001

/-!
# Fortissimo spaces of cardinality aleph one and aleph two

These representatives distinguish the two specified cardinalities from the
Fortissimo topology on the real numbers with a point added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Order
namespace TopologyByExample.FortissimoCardinalities

/-- A set of cardinality aleph one. -/
abbrev AlephOne := (Ordinal.omega (1 : Ordinal.{0})).ToType

/-- A set of cardinality aleph two. -/
abbrev AlephTwo := (Ordinal.omega (2 : Ordinal.{0})).ToType

/-- The first underlying set is uncountable. -/
theorem alephOne_uncountable : Uncountable AlephOne := by
  rw [← aleph0_lt_mk_iff, Cardinal.mk_toType, Ordinal.card_omega]
  exact aleph0_lt_aleph_one

/-- The second underlying set is uncountable. -/
theorem alephTwo_uncountable : Uncountable AlephTwo := by
  rw [← aleph0_lt_mk_iff, Cardinal.mk_toType, Ordinal.card_omega, ← aleph_zero, aleph_lt_aleph]
  norm_num

/-- Adding one point preserves the cardinality aleph one. -/
theorem alephOne_cardinal : #(Fortissimo AlephOne) = ℵ₁ := by
  change #(Option AlephOne) = ℵ₁
  rw [mk_option, mk_toType, Ordinal.card_omega, add_one_eq (aleph0_le_aleph _)]

/-- Adding one point preserves the cardinality aleph two. -/
theorem alephTwo_cardinal : #(Fortissimo AlephTwo) = aleph 2 := by
  change #(Option AlephTwo) = aleph 2
  rw [mk_option, mk_toType, Ordinal.card_omega, add_one_eq (aleph0_le_aleph _)]

/-- The first representative satisfies the upper chart bound. -/
theorem alephOne_atMost : CardinalityAtMostTwoToContinuum (Fortissimo AlephOne) := by
  unfold CardinalityAtMostTwoToContinuum
  rw [alephOne_cardinal]
  exact aleph_one_le_continuum.trans (cantor 𝔠).le

/-- The second representative satisfies the upper chart bound. -/
theorem alephTwo_atMost : CardinalityAtMostTwoToContinuum (Fortissimo AlephTwo) := by
  unfold CardinalityAtMostTwoToContinuum
  rw [alephTwo_cardinal]
  have h : succ (ℵ₁ : Cardinal) ≤ (2 : Cardinal) ^ 𝔠 :=
    succ_le_iff.mpr (aleph_one_le_continuum.trans_lt (cantor 𝔠))
  simpa only [succ_aleph, one_add_one_eq_two] using h

/-- Under CH the first representative has continuum cardinality. -/
theorem alephOne_continuum_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    CardinalityContinuum (Fortissimo AlephOne) := alephOne_cardinal.trans h.symm

/-- Without CH the first representative is smaller than continuum. -/
theorem alephOne_less_of_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    CardinalityLessThanContinuum (Fortissimo AlephOne) := by
  unfold CardinalityLessThanContinuum
  rw [alephOne_cardinal]
  exact lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)

/-- Under CH the first representative is not smaller than continuum. -/
theorem alephOne_not_less_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ CardinalityLessThanContinuum (Fortissimo AlephOne) :=
  cardinalityContinuum_not_less (alephOne_continuum_of_ch h)

/-- Without CH the first representative does not have continuum cardinality. -/
theorem alephOne_not_continuum_of_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    ¬ CardinalityContinuum (Fortissimo AlephOne) := by
  unfold CardinalityContinuum
  rw [alephOne_cardinal]
  exact Ne.symm h

/-- The second representative has continuum cardinality exactly when continuum is aleph two. -/
theorem alephTwo_continuum_iff : CardinalityContinuum (Fortissimo AlephTwo) ↔
    (𝔠 : Cardinal.{0}) = aleph 2 := by
  unfold CardinalityContinuum
  rw [alephTwo_cardinal, eq_comm]

/-- The second representative is smaller than continuum exactly when continuum exceeds aleph two. -/
theorem alephTwo_less_iff : CardinalityLessThanContinuum (Fortissimo AlephTwo) ↔
    aleph 2 < (𝔠 : Cardinal.{0}) := by
  unfold CardinalityLessThanContinuum
  rw [alephTwo_cardinal]

end TopologyByExample.FortissimoCardinalities

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.FortissimoTwoToC
section _Consolidated_002

/-!
# The fortissimo space of cardinality `2 ^ 𝔠`

The fortissimo space on the set of all subsets of the real line, a set of cardinality `2 ^ 𝔠`.
Adding the distinguished point does not change the cardinality, so the space is larger than the
continuum outright, where for the smaller fortissimo spaces this depends on the continuum
hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.FortissimoTwoToC

/-- The fortissimo space on the subsets of the real line has cardinality `2 ^ 𝔠`. -/
theorem cardinal : #(Fortissimo (Set ℝ)) = 2 ^ 𝔠 := by
  change #(Option (Set ℝ)) = 2 ^ 𝔠
  rw [mk_option, mk_set, mk_real]
  exact add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)

/-- The underlying set is uncountable. -/
theorem uncountable : Uncountable (Set ℝ) := by
  rw [← aleph0_lt_mk_iff, mk_set, mk_real]
  exact aleph0_lt_continuum.trans (cantor 𝔠)

/-- The space does not have cardinality `𝔠`. -/
theorem not_continuum : ¬ CardinalityContinuum (Fortissimo (Set ℝ)) := by
  unfold CardinalityContinuum
  rw [cardinal]
  exact (cantor 𝔠).ne'

/-- The space has cardinality strictly above `𝔠`, so not strictly below. -/
theorem not_less : ¬ CardinalityLessThanContinuum (Fortissimo (Set ℝ)) := by
  unfold CardinalityLessThanContinuum
  rw [cardinal]
  exact not_lt.2 (cantor 𝔠).le

/-- The space satisfies the upper chart bound `2 ^ 𝔠`. -/
theorem atMost : CardinalityAtMostTwoToContinuum (Fortissimo (Set ℝ)) := by
  unfold CardinalityAtMostTwoToContinuum
  rw [cardinal]

end TopologyByExample.FortissimoTwoToC

end
end _Consolidated_002

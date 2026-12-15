/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.ChartCardinality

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

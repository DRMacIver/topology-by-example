/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.ChartCardinality
public import Mathlib.Analysis.Real.Cardinality

/-!
# The line with two-to-continuum many origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.ManyOriginsCardinality

/-- The set indexing the origins is uncountable. -/
theorem uncountableOrigins : Uncountable (Set ℝ) := by
  rw [← aleph0_lt_mk_iff, mk_set, mk_real]
  exact aleph0_lt_continuum.trans (cantor 𝔠)

/-- The line with the power set of the reals as origins has cardinality two to continuum. -/
theorem cardinal : #(LineWithOrigins (Set ℝ)) = 2 ^ 𝔠 := by
  apply le_antisymm
  · have h := mk_le_of_surjective
      (Quotient.mk_surjective (s := WithOrigins.setoid ℝ 0 (Set ℝ)))
    have he : #(Σ _ : Set ℝ, ℝ) = 2 ^ 𝔠 := by
      rw [mk_congr (Equiv.sigmaEquivProd (Set ℝ) ℝ), mk_prod, lift_id, lift_id,
        mk_set, mk_real]
      exact mul_eq_left (aleph0_le_continuum.trans (cantor 𝔠).le) (cantor 𝔠).le
        continuum_ne_zero
    exact h.trans_eq he
  · simpa only [mk_set, mk_real] using mk_le_of_injective
      (WithOrigins.origin_injective (X := ℝ) (p := 0) (I := Set ℝ))

/-- This source representative is larger than continuum. -/
theorem not_continuum : ¬ CardinalityContinuum (LineWithOrigins (Set ℝ)) := by
  unfold CardinalityContinuum
  rw [cardinal]
  exact (cantor 𝔠).ne'

/-- This source representative is not smaller than continuum. -/
theorem not_less : ¬ CardinalityLessThanContinuum (LineWithOrigins (Set ℝ)) := by
  unfold CardinalityLessThanContinuum
  rw [cardinal]
  exact (cantor 𝔠).le.not_gt

/-- This source representative attains the power-set upper bound. -/
theorem atMost : CardinalityAtMostTwoToContinuum (LineWithOrigins (Set ℝ)) := cardinal.le

end TopologyByExample.ManyOriginsCardinality

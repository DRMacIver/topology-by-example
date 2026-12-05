/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.omega1_and_c_recalled: the continuum and ω₁ recalled

This item recalls, without proof, that four familiar sets have the cardinality of the continuum and that ω₁
can be identified with a set of order types of well-orderings of the rationals. The continuum is
`Cardinal.continuum`, which is `2 ^ ℵ₀`; ω₁ is `Cardinal.aleph 1`, and its ordinal form is
`(Cardinal.aleph 1).ord`. The four sets are the closed unit interval, the Cantor space `ℕ → Fin 2`, the Baire
space `ℕ → ℕ`, and the irrational numbers in the unit interval. Each claim is stated directly, with no
hypothesis; the results of the book that it refers back to are not used.

The book's order-type claim speaks of well-orderings of the rationals, which read literally is false: a
well-ordering of the whole of the rationals has infinite order type, while `0` lies below ω₁. The lemma the book
refers to embeds each countable ordinal, finite ones included, into the rationals with their usual order, so we
read the claim as: the ordinals below ω₁ are exactly the order types of the subsets of the rationals that the
usual order well-orders.

The background definitions in the opening sentence of the item are not restated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.S.omega1_and_c_recalled. The continuum equals `2 ^ ℵ₀`. -/
theorem continuum_eq_two_pow_aleph0 :
    Cardinal.continuum.{0} = (2 : Cardinal.{0}) ^ Cardinal.aleph0.{0} := by
  sorry

/-- Halbeisen 9.S.omega1_and_c_recalled. The closed unit interval of the reals has the cardinality of the
continuum. -/
theorem mk_unit_interval_eq_continuum :
    Cardinal.mk ↥(Set.Icc (0 : ℝ) 1) = Cardinal.continuum.{0} := by
  sorry

/-- Halbeisen 9.S.omega1_and_c_recalled. The space of all functions from the naturals to a two-element set has
the cardinality of the continuum. -/
theorem mk_cantor_space_eq_continuum :
    Cardinal.mk (ℕ → Fin 2) = Cardinal.continuum.{0} := by
  sorry

/-- Halbeisen 9.S.omega1_and_c_recalled. The space of all functions from the naturals to the naturals has the
cardinality of the continuum. -/
theorem mk_baire_space_eq_continuum :
    Cardinal.mk (ℕ → ℕ) = Cardinal.continuum.{0} := by
  sorry

/-- Halbeisen 9.S.omega1_and_c_recalled. The irrational numbers in the closed unit interval have the cardinality
of the continuum. -/
theorem mk_irrational_unit_interval_eq_continuum :
    Cardinal.mk ↥(Set.Icc (0 : ℝ) 1 \ Set.range (Rat.cast : ℚ → ℝ)) = Cardinal.continuum.{0} := by
  sorry

/-- Halbeisen 9.S.omega1_and_c_recalled. The ordinals below ω₁ are exactly the order types of the sets of
rationals that the usual order well-orders. The book's statement says well-orderings of the rationals; we assume
subsets of the rationals in their usual order, as in the lemma it refers to (see the module docstring). -/
theorem omega1_eq_set_of_rat_order_types :
    Set.Iio (Cardinal.aleph.{0} 1).ord =
      {o : Ordinal.{0} | ∃ (Q : Set ℚ) (h : IsWellOrder Q (· < ·)), @Ordinal.type Q (· < ·) h = o} := by
  sorry

end Halbeisen

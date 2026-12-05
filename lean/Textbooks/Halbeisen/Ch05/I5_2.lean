/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.2: sets with the same cardinality as the reals

This item lists several sets that have the same cardinality as the reals: a bounded interval, the
sets of binary and of natural-number sequences, the sequences of naturals and of reals, the plane,
the continuous real functions on the unit interval, and the transcendental numbers. The book's
chain of equalities is rendered as one theorem per pair, each comparing a set with `ℝ`, since
equality is transitive. The interval `[0, ε]` for `ε > 0` is `Set.Icc 0 ε`; the sequence spaces are
`ℕ → Fin 2`, `ℕ → ℕ` and `ℕ → ℝ`; the continuous functions from `[0, 1]` to `ℝ` are
`C(↥(Set.Icc 0 1), ℝ)`; and the transcendental numbers are the complement `algebraicNumbersᶜ` of the
algebraic numbers in `ℝ`. Nothing in the statement is deferred. The proof of the item is not
formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 5.2. For every positive real `ε`, the closed interval `[0, ε]` has the cardinality of
the reals. -/
theorem card_Icc_zero_eq_real (ε : ℝ) (hε : 0 < ε) :
    Cardinal.mk (Set.Icc (0 : ℝ) ε) = Cardinal.mk ℝ := by
  sorry

/-- Halbeisen 5.2. The space of functions from `ℕ` to `{0, 1}` has the cardinality of the reals. -/
theorem card_nat_two_eq_real : Cardinal.mk (ℕ → Fin 2) = Cardinal.mk ℝ := by
  sorry

/-- Halbeisen 5.2. The space of functions from `ℕ` to `ℕ` has the cardinality of the reals. -/
theorem card_nat_nat_eq_real : Cardinal.mk (ℕ → ℕ) = Cardinal.mk ℝ := by
  sorry

/-- Halbeisen 5.2. The plane `ℝ × ℝ` has the cardinality of the reals. -/
theorem card_real_prod_real_eq : Cardinal.mk (ℝ × ℝ) = Cardinal.mk ℝ := by
  sorry

/-- Halbeisen 5.2. The space of real sequences `ℕ → ℝ` has the cardinality of the reals. -/
theorem card_nat_real_eq : Cardinal.mk (ℕ → ℝ) = Cardinal.mk ℝ := by
  sorry

/-- Halbeisen 5.2. The continuous real-valued functions on the closed unit interval have the
cardinality of the reals. -/
theorem card_continuous_Icc_eq_real :
    Cardinal.mk C(↥(Set.Icc (0 : ℝ) 1), ℝ) = Cardinal.mk ℝ := by
  sorry

/-- Halbeisen 5.2. The transcendental numbers, that is the complement of the algebraic numbers in
`ℝ`, have the cardinality of the reals. -/
theorem card_compl_algebraicNumbers_eq_real :
    Cardinal.mk ↥(algebraicNumbersᶜ) = Cardinal.mk ℝ := by
  sorry

end Halbeisen

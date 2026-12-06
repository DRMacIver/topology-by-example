/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.ordinal_multiplication_noncommutative: multiplication of ordinals is not commutative

The item points out that ordinal multiplication does not always commute, and gives a pair of ordinals as the
example: multiplying `ω` by `2` on the left gives `ω`, while multiplying on the right gives `ω + ω`, which
differs from `ω`. The example is stated about the named ordinal `ω` (as `Ordinal.omega0`) and the ordinal `2`,
with the product and sum being Mathlib's `*` and `+` on `Ordinal.{0}`. The general claim that multiplication is
not commutative is stated together with the named pair that witnesses it: the pair `ω` and `2` has
`ω * 2 ≠ 2 * ω`, and it is not the case that `a * b = b * a` for all ordinals `a` and `b`.
This is the type level of the chapter (no sets are inspected), so the statements are not universe-polymorphic.

The example is a specific claim about the named pair, so it is stated for that pair. No degenerate-case
hypothesis is needed. The book omits the proof as obvious; here each part is proved from Mathlib's facts: that
`a * ω = ω` for `0 < a < ω`, that `a * 2 = a + a`, and that `ω < ω + ω`, which rules out `ω + ω = ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- `ω * 2 = ω + ω` and `ω + ω ≠ ω`, so `ω * 2 ≠ 2 * ω`. Stated in every universe, since the second theorem
below uses it in the universe of the statement. -/
private theorem omega0_mul_two_ne_two_mul_omega0 :
    (Ordinal.omega0 * 2 : Ordinal.{u}) ≠ 2 * Ordinal.omega0 := by
  rw [Ordinal.mul_two, Ordinal.mul_omega0 (by norm_num) (Ordinal.ofNat_lt_omega0 2)]
  intro h
  have hlt : (Ordinal.omega0 : Ordinal.{u}) < Ordinal.omega0 + Ordinal.omega0 :=
    lt_add_of_pos_right _ Ordinal.omega0_pos
  exact hlt.ne h.symm

/-- Halbeisen 3.S.ordinal_multiplication_noncommutative. Multiplying `ω` by `2` on the left gives `ω`, while
multiplying on the right gives `ω + ω`, and `ω + ω` is different from `ω`. -/
theorem ordinal_mul_noncommutative_example :
    (2 : Ordinal.{0}) * Ordinal.omega0 = Ordinal.omega0 ∧
      Ordinal.omega0 * 2 = Ordinal.omega0 + Ordinal.omega0 ∧
      Ordinal.omega0 + Ordinal.omega0 ≠ Ordinal.omega0 := by
  refine ⟨Ordinal.mul_omega0 (by norm_num) (Ordinal.ofNat_lt_omega0 2), Ordinal.mul_two _, ?_⟩
  intro h
  have hlt : Ordinal.omega0 < Ordinal.omega0 + Ordinal.omega0 :=
    lt_add_of_pos_right _ Ordinal.omega0_pos
  exact hlt.ne h.symm

/-- Halbeisen 3.S.ordinal_multiplication_noncommutative. Ordinal multiplication is not commutative: the named
pair `ω` and `2` has `ω * 2 ≠ 2 * ω`, so it is not the case that `a * b = b * a` for all ordinals `a` and `b`. -/
theorem not_forall_ordinal_mul_comm :
    Ordinal.omega0 * 2 ≠ 2 * Ordinal.omega0 ∧ ¬ ∀ a b : Ordinal.{0}, a * b = b * a := by
  exact ⟨omega0_mul_two_ne_two_mul_omega0, fun h => omega0_mul_two_ne_two_mul_omega0 (h _ _)⟩

end Halbeisen

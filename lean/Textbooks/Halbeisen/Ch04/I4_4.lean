/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.4: Schur's theorem

Corollary 4.4 (Schur's theorem): for every finite colouring of the positive integers there exist three
distinct positive integers of one colour, one of which is the sum of the other two.

A colouring with `r` colours is a function `ℕ → Fin r`; only its values on the positive integers enter
the statement, so the value at `0` plays no role. The degenerate case `r = 0` needs no extra hypothesis,
since no function `ℕ → Fin 0` exists and the statement is then vacuous. The statement is not generalised
and no hypothesis is added beyond the book's.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 4.4. If the positive integers are finitely coloured, there are three distinct positive
integers `x, y, z` of one colour with `x + y = z`. Schur's theorem. -/
theorem schur_monochromatic_sum (r : ℕ) (f : ℕ → Fin r) :
    ∃ x y z : ℕ, 0 < x ∧ 0 < y ∧ 0 < z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y = z ∧
      f x = f y ∧ f y = f z := by
  sorry

end Halbeisen

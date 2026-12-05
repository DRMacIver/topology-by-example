/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_formulas: closed formulas for the count of repetition-free lists

This file states three formulas for the number `n*` of repetition-free lists over an `n`-element
set, the function `Halbeisen.nStar` of the glossary. The first is a sum over the number `k` of
elements used, with binomial coefficients and factorials. The second is a sum of quotients of
factorials. The third says that, for every positive `n`, `n*` is the integer part of `e · n!`,
where `e` is Euler's number, written `Real.exp 1`. All three are stated for `nStar : ℕ → ℕ`, and
the book's sums are taken over `k, j ∈ {0, …, n}` as written. The second formula is stated in the
rationals, so that each quotient `n! / j!` is the real quotient the book writes; it is an integer
since `j ≤ n`, but no integer division is involved.

The item's claims are all stated here; none is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 5.S.n_star_formulas. The number `n*` of repetition-free lists over an `n`-element
set equals the sum, over `k` from `0` to `n`, of the binomial coefficient `n choose k` times `k!`. -/
theorem nStar_eq_sum_choose_mul_factorial (n : ℕ) :
    nStar n = ∑ k ∈ Finset.range (n + 1), n.choose k * k.factorial := by
  sorry

/-- Halbeisen 5.S.n_star_formulas. The number `n*` of repetition-free lists over an `n`-element
set equals the sum, over `j` from `0` to `n`, of `n! / j!`, computed in the rationals. -/
theorem nStar_eq_sum_factorial_div (n : ℕ) :
    (nStar n : ℚ) = ∑ j ∈ Finset.range (n + 1), (n.factorial : ℚ) / (j.factorial : ℚ) := by
  sorry

/-- Halbeisen 5.S.n_star_formulas. For every positive natural number `n`, `n*` is the integer part
of `e` times `n!`, where `e` is Euler's number. -/
theorem nStar_eq_floor_exp_one_mul_factorial (n : ℕ) (hn : 0 < n) :
    (nStar n : ℤ) = ⌊Real.exp 1 * (n.factorial : ℝ)⌋ := by
  sorry

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.23: countable powers of cardinals of uncountable cofinality

The item has two parts, both about countable powers of cardinals. Part (a) says that a cardinal `κ`
of cofinality above ω, such that every cardinal below `κ` has countable power at most `κ`, satisfies
`κ^ω = κ`. Part (b) says that if `ω_{α+1} = 2^{ω_α}` for some ordinal `α`, then `ω_{α+1}^ω = ω_{α+1}`.
Cardinals are the `Cardinal.{0}` values of the glossary, `cf(κ)` is `Ordinal.cof κ.ord`, and `ω_α` is
`Cardinal.aleph α`, as in the glossary's standing notation.

The book writes `cf(κ) > ω` for a cardinal `κ`, where `cf` is defined only for infinite cardinals. The
statement therefore assumes `ℵ₀ ≤ κ`. This hypothesis follows from the cofinality condition, since the
cofinality of a finite ordinal is below `ℵ₀`, so it adds nothing. In part (b) the book's phrase "for some
ordinal `α`" is read as a universal statement: for every ordinal `α` with `ω_{α+1} = 2^{ω_α}`, the power
`ω_{α+1}^ω` equals `ω_{α+1}`. The existential reading "some `α` satisfies both the equation and the
conclusion" is weaker and is not the book's claim, since the book's proof uses only the equation.

The book's proof is not formalized here; the proof stage supplies it. Nothing in this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 15.23(a). If `κ` is a cardinal of cofinality above `ω` and every cardinal `λ < κ`
satisfies `λ^ω ≤ κ`, then `κ^ω = κ`. -/
theorem cardinal_pow_aleph0_eq_self_of_cof_gt_aleph0 (κ : Cardinal.{0})
    (hκ : Cardinal.aleph0 ≤ κ) (hcf : Cardinal.aleph0 < Ordinal.cof κ.ord)
    (hpow : ∀ lam : Cardinal.{0}, lam < κ → lam ^ Cardinal.aleph0 ≤ κ) :
    κ ^ Cardinal.aleph0 = κ := by
  sorry

/-- Halbeisen 15.23(b). For every ordinal `α` with `ω_{α+1} = 2^{ω_α}`, the countable power of
`ω_{α+1}` equals `ω_{α+1}`. -/
theorem aleph_succ_pow_aleph0_eq_aleph_succ (α : Ordinal.{0})
    (h : Cardinal.aleph (α + 1) = (2 : Cardinal.{0}) ^ Cardinal.aleph α) :
    Cardinal.aleph (α + 1) ^ Cardinal.aleph0 = Cardinal.aleph (α + 1) := by
  sorry

end Halbeisen

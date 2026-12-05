/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.24: divisibility by a power of two of the counts `n*`

The item says that if `2^k` divides both `n*` and `(n + t)*` for natural numbers `k`, `n`, `t`, then
`2^k` divides `t`. Here `n*` is the glossary's `nStar n`, the number of repetition-free lists over an
`n`-element set, and the statement is one theorem about all natural numbers `k`, `n`, `t`. The
glossary gives `nStar` as a natural number, so divisibility is Mathlib's `∣` on `ℕ`.

The claim is read with `t` universally quantified: for all `k`, `n`, `t`, the two divisibility
hypotheses imply `2^k ∣ t`. The phrase "for some `t ∈ ω`" in the book is read this way, since the
proof argues for an arbitrary `t`. No degenerate-case hypothesis is added: the case `t = 0` holds
trivially, and the statement is not restricted in `k` or `n`.

Nothing from the item is deferred. The proof is a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.24. For natural numbers `k`, `n`, `t`, if `2^k` divides `n*` and `(n + t)*`, then
`2^k` divides `t`. -/
theorem two_pow_dvd_of_two_pow_dvd_nStar (k n t : ℕ)
    (h₁ : 2 ^ k ∣ nStar n) (h₂ : 2 ^ k ∣ nStar (n + t)) :
    2 ^ k ∣ t := by
  sorry

end Halbeisen

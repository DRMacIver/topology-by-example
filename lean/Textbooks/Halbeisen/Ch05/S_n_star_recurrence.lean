/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_recurrence: a recurrence for the count of repetition-free lists

The item records two elementary values of the counting function `n ↦ n*`: the value at zero is one, and for
positive `n` the value at `n` is `n` times the value at `n - 1`, plus one. Each fact becomes one theorem below,
stated about the glossary's `nStar` (the number of repetition-free lists over `Fin n`, as a natural number).

The recurrence is stated for positive `n` only. The book's expression `n - 1` needs `n ≥ 1` to lie in `ω`, so the
hypothesis `0 < n` is the book's own side condition and is not an added hypothesis. The Lean subtraction `n - 1`
is the natural-number subtraction, which agrees with the book's `n - 1` for `n ≥ 1`.

No degenerate-case hypothesis is added, and nothing from the item is deferred. The item carries no proof, so the
proofs here are a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.n_star_recurrence. The count `0*` of repetition-free sequences built from no objects is one. -/
theorem nStar_zero : nStar 0 = 1 := by
  sorry

/-- Halbeisen 5.S.n_star_recurrence. For positive `n`, the count `n*` equals `n · (n - 1)* + 1`. -/
theorem nStar_recurrence (n : ℕ) (hn : 0 < n) : nStar n = n * nStar (n - 1) + 1 := by
  sorry

end Halbeisen

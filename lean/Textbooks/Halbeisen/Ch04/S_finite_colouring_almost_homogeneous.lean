/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.finite_colouring_almost_homogeneous: one infinite set almost homogeneous for all sizes

The claim is that for every positive number `r` and every colouring of the finite subsets of `ω` with `r`
colours, there is one infinite set which is almost homogeneous for the restriction of the colouring to
`[ω]^n` for every `n` at once. The restriction `π_n` is not a separate object here: the colouring is the total
function `π : Finset ℕ → Fin r`, and `IsAlmostHomogeneous π n H` only looks at its values on `[ω]^n`. The book
answers the question affirmatively by Proposition 4.7, which is a later item of this chapter; the statement is
formalized directly and is not deduced from `Halbeisen.Ch04.I4_7`, so the proof stage may use that item.

Degenerate-case hypotheses: none were added.

Not formalized: nothing. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 4.S.finite_colouring_almost_homogeneous. For every positive number `r` and every colouring
of the finite subsets of `ω` with `r` colours, there is an infinite set `H ⊆ ω` which is almost homogeneous
for each of the restrictions of the colouring to `[ω]^n`, `n ∈ ω`, simultaneously. -/
theorem exists_infinite_almost_homogeneous_all_sizes (r : ℕ) (hr : 0 < r) (π : Finset ℕ → Fin r) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ n : ℕ, IsAlmostHomogeneous π n H := by
  sorry

end Halbeisen

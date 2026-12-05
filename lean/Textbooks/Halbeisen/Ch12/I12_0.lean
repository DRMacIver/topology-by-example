/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.0: van der Waerden's theorem

The item states van der Waerden's theorem: for positive numbers `r` and `n` there is a positive `N` such that
every `r`-colouring of `{0, …, N}` admits a progression of length `n` with positive common difference on which
the colouring is constant. The
colourings are total functions `ℕ → Fin r` and only their values on `{0, …, N}` enter, through the requirement
`A ⊆ Set.Iic N`. The progression is the glossary's `IsArithmeticProgression n A`, which requires a positive common
difference. Reading choice: the book's words "non-constant" could be taken to mean that the terms are not all equal,
which fails for `n = 1`; the statement follows the glossary's reading (positive common difference), which is the
one the book's combinatorial reduction uses. The book derives the item from its Ramsey-type Theorem 12.1, which is
not stated here. Mathlib has the homothetic-copy form of this theorem, `Combinatorics.exists_mono_homothetic_copy`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.0. For positive `r` and `n` there is a positive `N` such that for every colouring of `ℕ` with
`r` colours there is a non-constant arithmetic progression `A ⊆ {0, …, N}` of length `n` on which the colouring
is constant. -/
theorem exists_monochromatic_arithmeticProgression (r n : ℕ) (hr : 0 < r) (hn : 0 < n) :
    ∃ N : ℕ, 0 < N ∧ ∀ π : ℕ → Fin r, ∃ A : Set ℕ, A ⊆ Set.Iic N ∧ IsArithmeticProgression n A ∧
      ∃ c : Fin r, ∀ a ∈ A, π a = c := by
  sorry

end Halbeisen

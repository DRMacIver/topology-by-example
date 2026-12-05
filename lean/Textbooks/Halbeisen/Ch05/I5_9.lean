/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.9: embedding the countable ordinals into the rationals in (0, 1)

For every ordinal `α` below `ω₁` (the glossary's `omegaOne`, the least uncountable ordinal) there is a set `Q`
of rationals lying in the open interval `(0, 1)` and a bijection `h` from `α` onto `Q` such that, for all
`β, β' < α`, the ordinal `β` is below `β'` exactly when `h β < h β'`. Here membership of ordinals is the order
of Mathlib's `Ordinal.{0}`, and `α` as a set is `Set.Iio α`. The bijection is a total function `Ordinal.{0} → ℚ`
of which only its values on `Set.Iio α` matter, so the statement asks for `Set.BijOn h (Set.Iio α) Q`.

No hypothesis is added and nothing is dropped: the book's claim holds for every ordinal below `ω₁`, including
`0` (where `Q = ∅`) and the finite ordinals. The book's proof is by cases (finite and infinite `α`) and is left
to a later stage; its statement is a single existence claim over all `α` below `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.9. Each ordinal `α` below `ω₁` admits a subset `Q` of the rationals in the open unit
interval, and a function `h` mapping `α` bijectively onto `Q`, which turns the order of `α` into the
order of `ℚ`. -/
theorem exists_rat_set_bijection_lt_omegaOne :
    ∀ α ∈ Set.Iio omegaOne, ∃ (Q : Set ℚ) (h : Ordinal.{0} → ℚ),
      Q ⊆ Set.Ioo (0 : ℚ) 1 ∧ Set.BijOn h (Set.Iio α) Q ∧
        ∀ β ∈ Set.Iio α, ∀ β' ∈ Set.Iio α, β < β' ↔ h β < h β' := by
  sorry

end Halbeisen

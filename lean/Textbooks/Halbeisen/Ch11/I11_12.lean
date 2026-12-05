/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.12: a characterisation of P-points by tails of countable families

The item says that for a free ultrafilter `U` on `ω` the following are equivalent: `U` is a P-point; and for
every indexed family of members of `U` there is a member `x` of `U` such that, for infinitely many `n`, the set
`x` with its first `n` elements removed is contained in the `n`-th member of the family. The book presents the
second condition as seemingly stronger than the almost-inclusion characterisation of Fact 11.11.

The statement uses the glossary notions: `IsFreeUltrafilter` and `IsPPointUltrafilter` for the two conditions.
The book's set `n` is `Set.Iio n`, so the book's `x \ n` is `x \ Set.Iio n`, and "for infinitely many `n`" is
stated as the set of such indices being infinite. The family is a function `ℕ → Set ℕ` whose values all lie in `U`.

The book's proof uses Fact 11.11, which is not restated here; the proof is pending in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.12. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a P-point; and for
every indexed family `x` of members of `U` there is a member `y` of `U` such that the set of indices `n` with
`y \ n ⊆ x n` is infinite. -/
theorem isPPointUltrafilter_iff_family_infinitely_many_subset (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔
      ∀ x : ℕ → Set ℕ, (∀ n, x n ∈ U) →
        ∃ y ∈ U, {n : ℕ | y \ Set.Iio n ⊆ x n}.Infinite := by
  sorry

end Halbeisen

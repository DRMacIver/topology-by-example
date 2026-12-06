/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.10: a tail-splitting family indexed by ω₁ under CH

Under CH we index a splitting family of infinite subsets of ω by the ordinals below ω₁, written as a map
`Set.Iio omegaOne → Set ℕ`. The book's `[ω]^ω` is `infSubsets Set.univ`, its "`x_α` splits `y`" is
`Splits`, and `ω₁` is `omegaOne` from the Chapter 5 glossary.

Erratum. The book's main clause says that once `x_α` splits an infinite `y`, every later `x_β` splits
`y` too. Read literally this is refutable in ZFC: for `α < β`, `x_α` cannot split `x_β` (or `x_β` would
split itself), and from this one shows that no such family is splitting. The book's construction gives
instead that each infinite `y` is split by every `x_β` from some stage on (a tail-splitting family, in the
book's later terminology), and this is enough for the "in particular" clause because ω₁ is regular. We
state that reading: the book's statement says "whenever `x_α` splits `y`, every later member does"; we
assert "every `y` is split by all members beyond some stage".

Nothing in this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 27.10 (repaired reading, see the module docstring). Under CH there is a family `x` of
infinite subsets of ω indexed by the ordinals below ω₁ whose range is a splitting family, such that every
infinite `y` is split by all `x β` beyond some stage `γ < ω₁`, and such that every countable family
`{y i : i ∈ ω}` of infinite sets is split by a single member `x α`. -/
theorem splitting_family_tail_under_CH (hCH : CH) :
    ∃ x : Set.Iio omegaOne → Set ℕ, IsSplittingFamily (Set.range x) ∧
      (∀ y ∈ infSubsets (Set.univ : Set ℕ), ∃ γ : Set.Iio omegaOne,
        ∀ β : Set.Iio omegaOne, γ < β → Splits (x β) y) ∧
      ∀ y : ℕ → Set ℕ, (∀ i, y i ∈ infSubsets (Set.univ : Set ℕ)) →
        ∃ α : Set.Iio omegaOne, ∀ i, Splits (x α) (y i) := by
  sorry

end Halbeisen

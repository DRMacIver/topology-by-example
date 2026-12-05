/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen, Related Result 113: the consistency of `2^{ω_α} > ω_{α+1}`

This file records the claims of the Related Result on which values of `2^{ω_α}` can be forced for an
ordinal `α`. The book states two claims. The first is a relative-consistency claim, obtained by
adapting the forcing of Theorem 15.22: a poset with the `ω_{α+1}` chain condition, in place of the
countable chain condition, is used to realise any value `κ` of the continuum at `ω_α` whose cofinality
exceeds `ω_α`. The second is a remark that the condition `cf(κ) > ω_α` cannot be dropped, which the
book attributes to its Proposition 3.27. The remark is a statement about ZFC alone, so it is stated
here as a Lean proposition, with `ω_α` the cardinal `Cardinal.aleph α` and `cf(κ)` the cardinal
`κ.ord.cof` (the glossary's convention for an infinite cardinal). The hypothesis that `κ` is an infinite
cardinal needs no separate clause: `κ` is `2^{ℵ_α}`, which is infinite.

The consistency claim, and the generalisation by Easton's forcing that the book cites, are statements
about models of ZFC. The glossary has no notion of consistency and Lean has no model theory of ZFC here,
so they are not stated. They are recorded as deferred parts of this item.

Nothing in this file is proved. The Related Result is a cited claim of the book.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 113 (necessity of the cofinality condition). For every ordinal `α` and every
cardinal `κ` with `2^{ℵ_α} = κ`, the cofinality of `κ` is greater than `ℵ_α`. This is König's theorem
in the form the book quotes as Proposition 3.27. -/
def RelatedResult.cof_gt_aleph_of_two_pow_aleph_eq : Prop :=
  ∀ (α : Ordinal.{u}) (κ : Cardinal.{u}), (2 : Cardinal.{u}) ^ Cardinal.aleph α = κ →
    Cardinal.aleph α < κ.ord.cof

end Halbeisen

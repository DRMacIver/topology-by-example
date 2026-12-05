/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.26: powers and finite sequences of an infinite cardinal

The item lists three facts about an infinite cardinal `κ`: the power of `κ` to any successor
exponent `n + 1` with `n` a natural number is `κ`; the set of finite sequences with terms in a set
of size `κ` again has size `κ`; and `κ ^ κ = 2 ^ κ`. The book's `κ` is an initial ordinal read as a
set, and its `seq(κ)` is the set of finite sequences over that set. Here `κ` is a Mathlib cardinal
and the sequences are taken over an arbitrary set `A` with `#A = κ`; this is the same claim up to
bijection, so the statement is at the type level of the chapter. Infinity is the glossary's
`IsInfiniteCardinal`, cardinal powers are Mathlib's on `Cardinal`, and `seq(A)` is the glossary's
`finiteSeqs A`. The item's proof rests on the Chapter 3 product theorem, which is not restated here,
and the statements below do not depend on it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.26(a). For an infinite cardinal `κ` and every natural number `n`, the cardinal
power of `κ` to the exponent `n + 1` is `κ`. -/
theorem cardinal_pow_succ_nat_eq {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) (n : ℕ) :
    κ ^ ((n + 1 : ℕ) : Cardinal.{u}) = κ := by
  sorry

/-- Halbeisen 3.26(b). For an infinite cardinal `κ` and any set `A` of cardinality `κ`, the set of
finite sequences with terms in `A` has cardinality `κ`. The book's `seq(κ)` is the case of a set
`κ` of that size. -/
theorem card_finiteSeqs_eq {α : Type u} {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ)
    (A : Set α) (hA : Cardinal.mk A = κ) :
    Cardinal.mk (finiteSeqs A) = κ := by
  sorry

/-- Halbeisen 3.26(c). For an infinite cardinal `κ`, the cardinal power `κ ^ κ` equals `2 ^ κ`. -/
theorem cardinal_pow_self_eq_two_pow {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    κ ^ κ = (2 : Cardinal.{u}) ^ κ := by
  sorry

end Halbeisen

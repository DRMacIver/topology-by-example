/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.boolean_self_inverse: every element is its own unique inverse for the symmetric sum

The item observes that, in a Boolean algebra, the operation `⊕` (the book's Boolean symmetric sum, which the glossary
renders as Mathlib's `symmDiff`) sends every element `u` to the zero `0` when applied to `u` and `u`. Consequently,
with respect to `⊕`, every element is its own inverse, and this inverse is unique. The first claim is one theorem;
uniqueness is stated as: whenever `u ⊕ v = 0`, the element `v` equals `u`. The two claims are separate theorems.

The zero of the book is the bottom element `⊥` of the Boolean algebra. The item carries no degenerate-case
hypothesis and drops no condition of a glossary notion. The ring structure given by `⊕` and the meet is a
separate item (6.S.boolean_ring) and is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_self_inverse. For every element `u` of a Boolean algebra, the symmetric sum of `u`
with itself is the zero element. -/
theorem boolean_sym_diff_self {B : Type u} [BooleanAlgebra B] (u : B) :
    symmDiff u u = (⊥ : B) :=
  symmDiff_self u

/-- Halbeisen 6.S.boolean_self_inverse. Uniqueness of the inverse: in a Boolean algebra, if the symmetric sum of
`u` and `v` is the zero element, then `v` equals `u`. -/
theorem boolean_sym_diff_eq_self_of_eq_bot {B : Type u} [BooleanAlgebra B] (u v : B)
    (h : symmDiff u v = (⊥ : B)) :
    v = u :=
  (symmDiff_eq_bot.mp h).symm

end Halbeisen

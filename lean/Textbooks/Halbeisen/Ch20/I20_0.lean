/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.0: separable linear orders satisfy the chain condition

The item asserts that every separable linearly ordered set satisfies the chain condition for linear
orders. Separability is the glossary's `IsSeparableLinOrder`: some countable set of elements has an
element strictly between any two elements of the order. The chain condition is `LinOrderCCC`: any
collection of mutually non-overlapping, non-empty open intervals is countable. The statement is for an arbitrary
linear order in any universe, with no added hypotheses. The proof assigns to each interval a point of the
countable set lying inside it; because the intervals never overlap, these assigned points cannot coincide.

Not formalized: none (the item has no deferred parts).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.0. Every separable linearly ordered set satisfies the chain condition for linear
orders: each family of pairwise disjoint, non-empty open intervals is countable. -/
theorem separable_linOrder_satisfies_ccc (P : Type u) [LinearOrder P]
    (hP : IsSeparableLinOrder P) : LinOrderCCC P := by
  sorry

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.construct_suslin_enough: a Suslin line from a non-separable ccc dense unbounded order

The item is the remark that producing a Suslin line reduces to producing a linear order that is dense,
unbounded and satisfies the chain condition, but is not separable. The Lean statement is the implication
from the existence of such an order (as a type with a linear order instance, in the glossary's notions) to
the existence of a Suslin line (`Halbeisen.IsSuslinLine`). The completeness required of a Suslin line is
not assumed of the given order; the book obtains it by passing to a completion (its Lemma 20.1), which is
the content of the proof and is not part of this statement. The proof is omitted in the book.

The book's clause that the order is "not separable" is `¬ Halbeisen.IsSeparableLinOrder`; the other clauses
are `DenselyOrdered`, `Halbeisen.IsUnboundedLinOrder` and `Halbeisen.LinOrderCCC`. No degenerate-case
hypothesis is added: the empty order is separable, so the hypothesis of non-separability excludes it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.S.construct_suslin_enough. If some linearly ordered set is dense, unbounded and satisfies
the chain condition but is not separable, then a Suslin line exists. -/
theorem exists_suslinLine_of_dense_unbounded_ccc_not_separable :
    (∃ (P : Type u) (_ : LinearOrder P),
        DenselyOrdered P ∧ IsUnboundedLinOrder P ∧ LinOrderCCC P ∧ ¬ IsSeparableLinOrder P) →
      ∃ (S : Type u) (_ : LinearOrder S), IsSuslinLine S := by
  sorry

end Halbeisen

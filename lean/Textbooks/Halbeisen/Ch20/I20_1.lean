/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.1: completing a dense unbounded linear order

The item says that every dense, unbounded linearly ordered set can be embedded, as an order-isomorphic
copy of itself, into a complete, dense, unbounded linearly ordered set in which the copy is dense. The
statements are for an arbitrary linear order in universe `u`, with the completion `P` also in `Type u`.
The completion is existential, as in the book: the proof builds it from the Dedekind cuts, but that
construction is not part of the statement. Density of the order is Mathlib's `DenselyOrdered`, the
dense subset is the glossary's `IsOrderDenseSubset`, and completeness is `IsCompleteLinOrder`.

The second theorem is the item's furthermore clause. It says that the same completion, under the same
hypotheses, also has the chain condition and is not separable when the original order has the chain
condition and is not separable. Its statement reads "the completion" as the one from the first part,
so the two conclusions are asserted for one and the same `P` (flagged as a reading choice).

Not formalized: none (the item has no deferred parts).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.1. Every dense, unbounded linearly ordered set `Q` is order-isomorphic to a dense
subset of a complete, dense, unbounded linearly ordered set `P`. -/
theorem exists_complete_dense_unbounded_extension (Q : Type u) [LinearOrder Q]
    (hQ : DenselyOrdered Q) (hQu : IsUnboundedLinOrder Q) :
    ∃ (P : Type u) (_ : LinearOrder P), IsCompleteLinOrder P ∧ DenselyOrdered P ∧
      IsUnboundedLinOrder P ∧
      ∃ Q' : Set P, Nonempty (Q ≃o Q') ∧ IsOrderDenseSubset Q' := by
  sorry

/-- Halbeisen 20.1 (furthermore clause). If a dense, unbounded linearly ordered set `Q` satisfies the
chain condition and is not separable, then it has a completion as in the first part, with a dense
copy of `Q`, that also satisfies the chain condition and is not separable. -/
theorem exists_complete_dense_unbounded_extension_ccc_nonseparable (Q : Type u) [LinearOrder Q]
    (hQ : DenselyOrdered Q) (hQu : IsUnboundedLinOrder Q) (hccc : LinOrderCCC Q)
    (hns : ¬ IsSeparableLinOrder Q) :
    ∃ (P : Type u) (_ : LinearOrder P), IsCompleteLinOrder P ∧ DenselyOrdered P ∧
      IsUnboundedLinOrder P ∧
      (∃ Q' : Set P, Nonempty (Q ≃o Q') ∧ IsOrderDenseSubset Q') ∧
      LinOrderCCC P ∧ ¬ IsSeparableLinOrder P := by
  sorry

end Halbeisen

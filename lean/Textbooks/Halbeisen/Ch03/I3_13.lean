/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.13: an intermediate set of the same cardinality

Halbeisen 3.13. Given three sets with `A₀ ⊆ A₁ ⊆ A`, if `A` and `A₀` have the same cardinality, then `A`
and `A₁` have the same cardinality. The sets are subsets of one type `α`, and the cardinality of a set is
Mathlib's `Cardinal.mk` on its coercion to a type, so equality of cardinalities is `Cardinal.mk A = Cardinal.mk A₀`
and its conclusion is the analogous equality with `A₁`. The statement is the book's, with no hypothesis added:
the sets are arbitrary, so the result is stated at universe `u`. The book's proof is left to the proof stage.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.13. If `A₀ ⊆ A₁ ⊆ A` and `A` has the same cardinality as `A₀`, then `A` has the same
cardinality as `A₁`. -/
theorem mk_eq_of_mk_eq_of_subset_subset {α : Type u} (A₀ A₁ A : Set α)
    (h₀₁ : A₀ ⊆ A₁) (h₁A : A₁ ⊆ A) (h : Cardinal.mk A = Cardinal.mk A₀) :
    Cardinal.mk A = Cardinal.mk A₁ := by
  sorry

end Halbeisen

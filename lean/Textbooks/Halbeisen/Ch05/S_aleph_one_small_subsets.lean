/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.aleph_one_small_subsets: an uncountable well-orderable subset of ℵ₁ whose small subsets are countable

The item asserts that the set ℵ₁ has an uncountable well-orderable subset A with the following property: each
subset B of A whose cardinal is below the cardinal of A is itself countable. The set ℵ₁ is rendered as the set of ordinals below the
initial ordinal ω₁ (Basic's convention for an ordinal used as a set), and the subsets are Set Ordinal.{0}.
Well-orderability is Chapter 3's `IsWellOrderableSet`, uncountability is the negation of `Set.Countable`, and
cardinalities are `Cardinal.mk`. The statement is an existential, with the set A not named; the book's
"say A" introduces only a name for the witness. No hypothesis is added, and no claim is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 5.S.aleph_one_small_subsets. There is a well-orderable, uncountable subset `A` of ℵ₁ such that
every subset of `A` of strictly smaller cardinality is countable. -/
theorem exists_uncountable_wellorderable_subset_aleph_one_small_countable :
    ∃ A : Set Ordinal.{0}, A ⊆ Set.Iio omegaOne ∧ IsWellOrderableSet A ∧ ¬ A.Countable ∧
      ∀ B : Set Ordinal.{0}, B ⊆ A → Cardinal.mk B < Cardinal.mk A → B.Countable := by
  sorry

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.almost_contained_examples: two examples of almost containment

This item gives two illustrative facts about almost containment `x ⊆* y` on subsets of `ω`, both stated for
arbitrary sets of the stated shape rather than for particular ones. First, every finite subset of `ω` is almost
contained in the empty set. Second, `ω` itself is almost contained in every co-finite subset `y` of `ω`, that is,
in every `y` whose complement in `ω` is finite. Both are stated with the glossary's `AlmostSubset` on `Set ℕ`,
with `ω` as `Set.univ`. Neither claim is deferred, and the item adds no hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.almost_contained_examples. Every finite set of natural numbers is almost contained in the
empty set, since the difference between it and the empty set is the set itself. -/
theorem finite_almostSubset_empty : ∀ x : Set ℕ, x.Finite → AlmostSubset x ∅ := by
  intro x hx
  unfold AlmostSubset
  rw [sdiff_empty]
  exact hx

/-- Halbeisen 9.S.almost_contained_examples. The whole set of natural numbers is almost contained in every
co-finite set of natural numbers: whenever the complement of `y` is finite, the difference between `univ` and `y`
is finite. -/
theorem univ_almostSubset_of_cofinite : ∀ y : Set ℕ, (univ \ y).Finite → AlmostSubset univ y := by
  intro y hy
  unfold AlmostSubset
  exact hy

end Halbeisen

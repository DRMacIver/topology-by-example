/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.free_family_no_finite: members of a free family

The item makes two remarks about a free family `E` of subsets of `ω`: every member of `E` is infinite, and `E` is
closed under taking supersets. Both are stated for the glossary predicate `IsFreeFamily`, which says that `E` is the
family of positive sets of a free filter, and the membership and superset relations are the ones of `Set ℕ`.
The book's standing condition that the filter lies in `[ω]^ω` is part of `IsFreeFamily` through
`IsFreeFilter`, so no condition is added. No deferred parts are formalized, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.free_family_no_finite. Every member of a free family is an infinite subset of `ω`, that is,
a free family contains no finite set. -/
theorem free_family_member_infinite {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    ∀ x ∈ E, x.Infinite := by
  sorry

/-- Halbeisen 11.S.free_family_no_finite. A free family is closed under supersets: if a set belongs to the
family, so does every superset of it inside `ω`. -/
theorem free_family_superset_closed {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    ∀ x ∈ E, ∀ y : Set ℕ, x ⊆ y → y ∈ E := by
  sorry

end Halbeisen

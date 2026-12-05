/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.4: nowhere dense, meagre and Baire sets of the Ellentuck space

Item 10.4 compares three topological notions for a family `A` of infinite subsets of `ω`, taken in the
Ellentuck topology: being nowhere dense, being meagre, and having the Baire property. It says that the
first is equivalent to being completely Ramsey-null, the second to being nowhere dense, and the third to
being completely Ramsey. Each family is viewed as a subset of the Ellentuck space by `ellentuckSet`, and
the three equivalences are stated as three theorems. The standing hypothesis `A ⊆ [ω]^ω` of the book is
an explicit hypothesis of each theorem, because the glossary predicates for completely Ramsey and
completely Ramsey-null sets do not require it. The side conditions of basic open sets are carried by the
glossary predicates themselves. The item's proofs are not part of this file's statements, and no part
of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.4(a). For a family `A` of infinite subsets of `ω`, `A` is nowhere dense in the Ellentuck
topology exactly when it is completely Ramsey-null. -/
theorem isNowhereDenseSet_ellentuckSet_iff_isCompletelyRamseyNull (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    IsNowhereDenseSet (ellentuckSet A) ↔ IsCompletelyRamseyNull A := by
  sorry

/-- Halbeisen 10.4(b). For a family `A` of infinite subsets of `ω`, `A` is meagre in the Ellentuck topology
exactly when it is nowhere dense there. -/
theorem isMeagreSet_ellentuckSet_iff_isNowhereDenseSet (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    IsMeagreSet (ellentuckSet A) ↔ IsNowhereDenseSet (ellentuckSet A) := by
  sorry

/-- Halbeisen 10.4(c). For a family `A` of infinite subsets of `ω`, `A` has the Baire property in the
Ellentuck topology exactly when it is completely Ramsey. -/
theorem hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    HasBaireProperty (ellentuckSet A) ↔ IsCompletelyRamsey A := by
  sorry

end Halbeisen

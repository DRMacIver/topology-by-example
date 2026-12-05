/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.6: the meagre union of the basic sets in which a family is meagre

Item 10.6 fixes a family `A` of infinite subsets of `ω` and the union `M` of all basic open sets of the
Ellentuck topology in which `A` is meagre. It states three facts: `A` is meagre in every basic open set
contained in `M`; the intersection of `M` with `A` is meagre; and `A` together with the complement of `M`
in the infinite subsets of `ω` has the Baire property. Each fact is one theorem here. The set `M` is the
glossary set `meagreUnion A`, a basic open set is a pair `(s, x)` with `IsBasicPair s x`, and meagreness of
`A` inside a basic open set is the glossary predicate `IsMeagreIn`. The standing hypothesis `A ⊆ [ω]^ω`
of the book is an explicit hypothesis of each theorem, and the side condition of each basic open set is
an explicit hypothesis of the first theorem. Nothing in the item is deferred. The proofs are not part of
this file's statements.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.6(a). For a family `A` of infinite subsets of `ω`, if a basic open set `[s, x]^ω` lies
inside `M`, then `A` is meagre in that basic open set. -/
theorem isMeagreIn_of_basicOpen_subset_meagreUnion (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) (s : Finset ℕ) (x : Set ℕ) (hsx : IsBasicPair s x)
    (hsub : basicOpen s x ⊆ meagreUnion A) :
    IsMeagreIn A s x := by
  sorry

/-- Halbeisen 10.6(b). For a family `A` of infinite subsets of `ω`, the intersection of `M` with `A` is
meagre in the Ellentuck topology. -/
theorem isMeagreSet_ellentuckSet_meagreUnion_inter (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    IsMeagreSet (ellentuckSet (meagreUnion A ∩ A)) := by
  sorry

/-- Halbeisen 10.6(c). For a family `A` of infinite subsets of `ω`, the union of `A` with the complement
of `M` in the infinite subsets of `ω` has the Baire property in the Ellentuck topology. -/
theorem hasBaireProperty_ellentuckSet_union_compl_meagreUnion (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    HasBaireProperty (ellentuckSet (A ∪ (infSubsets (univ : Set ℕ) \ meagreUnion A))) := by
  sorry

end Halbeisen

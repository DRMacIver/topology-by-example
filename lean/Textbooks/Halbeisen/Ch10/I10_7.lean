/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.7: a Baire superset of a family of infinite sets

Item 10.7 says that every family `A` of infinite subsets of `ω` is contained in a set `C` of infinite
subsets of `ω` that has the Baire property in the Ellentuck topology, and that every subset of `C` outside
`A` which has the Baire property is meagre. The proof names the set explicitly: `C` is `A` together with
the infinite sets outside the union `M` of the basic open sets in which `A` is meagre. The item therefore
states that named set `baireSupersetOf A` (a construction of the proof, marked as a local definition) and
the properties claimed for it, and then the existence statement derived from them. The standing hypothesis
`A ⊆ [ω]^ω` is an explicit hypothesis, and the conclusion includes `C ⊆ [ω]^ω`, as the glossary's
convention for completely Ramsey predicates requires. The Ellentuck topology is the instance on
`EllentuckSpace`, and sets of subsets of `ω` enter it through `ellentuckSet`. The union `M` is Lemma
10.6's set and is `meagreUnion A` in the glossary. The item's proof, which uses Lemma 10.6, is not part of
this file's statements. No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 10.7 (construction in the proof). For a family `A` of infinite subsets of `ω`, the family
`A` together with those infinite subsets of `ω` that lie outside the union `meagreUnion A` of the basic
open sets in which `A` is meagre. new. -/
def baireSupersetOf (A : Set (Set ℕ)) : Set (Set ℕ) :=
  A ∪ (infSubsets (univ : Set ℕ) \ meagreUnion A)

/-- Halbeisen 10.7. For a family `A` of infinite subsets of `ω`, the set `baireSupersetOf A` contains `A`,
consists of infinite subsets of `ω`, has the Baire property in the Ellentuck topology, and every subset of
it outside `A` that has the Baire property there is meagre there. -/
theorem baireSupersetOf_spec (A : Set (Set ℕ)) (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    A ⊆ baireSupersetOf A ∧ baireSupersetOf A ⊆ infSubsets (univ : Set ℕ) ∧
      HasBaireProperty (ellentuckSet (baireSupersetOf A)) ∧
      ∀ Z : Set (Set ℕ), Z ⊆ baireSupersetOf A \ A → HasBaireProperty (ellentuckSet Z) →
        IsMeagreSet (ellentuckSet Z) := by
  sorry

/-- Halbeisen 10.7 (existence). For every family `A` of infinite subsets of `ω` there is a set `C` of
infinite subsets of `ω` containing `A` which has the Baire property in the Ellentuck topology, and whose
subsets outside `A` that have the Baire property there are meagre there. This is derived from the named
set `baireSupersetOf A`. -/
theorem exists_superset_baireProperty_of_subset (A : Set (Set ℕ)) (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    ∃ C : Set (Set ℕ), A ⊆ C ∧ C ⊆ infSubsets (univ : Set ℕ) ∧ HasBaireProperty (ellentuckSet C) ∧
      ∀ Z : Set (Set ℕ), Z ⊆ C \ A → HasBaireProperty (ellentuckSet Z) →
        IsMeagreSet (ellentuckSet Z) := by
  sorry

end Halbeisen

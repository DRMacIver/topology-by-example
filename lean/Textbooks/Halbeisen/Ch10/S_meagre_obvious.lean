/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.meagre_obvious: Baire property of meagre and open sets, and meagre countable unions

The item is a remark about an arbitrary topological space, which the book leaves as obvious. It makes three claims:
each meagre set and each open set has the Baire property, and a countable union of meagre sets is meagre.
Each of the three claims is a separate theorem about a general type `X` with a `TopologicalSpace` instance,
using the glossary's `IsMeagreSet` and `HasBaireProperty`. "Countable" is `Set.Countable` (finite or countably
infinite), as the conventions of the book require. The item has no deferred parts. No hypothesis is added: the statements
hold as written, including for the empty family. The first two claims follow from the glossary's basic
API for the Baire property. The third is proved through Mathlib's countable unions of meagre sets, after
transferring the glossary's definition to Mathlib's `IsMeagre`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 10.S.meagre_obvious. Every meagre subset of a topological space has the Baire property. -/
theorem isMeagreSet_hasBaireProperty {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsMeagreSet A) : HasBaireProperty A :=
  hasBaireProperty_of_isMeagreSet hA

/-- Halbeisen 10.S.meagre_obvious. Every open subset of a topological space has the Baire property. -/
theorem isOpen_hasBaireProperty {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsOpen A) : HasBaireProperty A :=
  hasBaireProperty_of_isOpen hA

/-- Halbeisen 10.S.meagre_obvious. A countable family of meagre subsets of a topological space has a meagre
union. -/
theorem isMeagreSet_sUnion_of_countable {X : Type u} [TopologicalSpace X] {S : Set (Set X)}
    (hS : S.Countable) (hmeagre : ∀ A ∈ S, IsMeagreSet A) : IsMeagreSet (⋃₀ S) := by
  rw [isMeagreSet_iff, Set.sUnion_eq_biUnion]
  exact isMeagre_biUnion hS fun A hA => (isMeagreSet_iff A).1 (hmeagre A hA)

end Halbeisen

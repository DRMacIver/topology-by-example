/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen, Related Result 12: finiteness in the sense of von Neumann

The related result recalls a definition of finiteness that does not mention the natural numbers, due to von
Neumann: a set is finite when no nonempty family of its subsets has the property that each member is matched
with a member of strictly larger cardinality. The Lean rendering is `Halbeisen.vonNeumannFinite`, a local notion
of this item, which quantifies over `Set (Set E)` and compares cardinalities with `Cardinal.mk`. The item makes
three claims: a set is infinite in this sense exactly when it has an `n`-element subset for every natural number
`n`; a set is finite in this sense exactly when it is in bijection with some natural number; and the power set of
a finite set is finite. The remaining remarks of the item (pointers to the literature and a historical comment on
von Neumann's method) have no formal content and are not stated.

The claims are about arbitrary types, so they are universe-polymorphic. The bijection with a natural number is
taken with `ULift.{u} (Fin n)`, which lives in the universe of the set. "Infinite" is read as the negation of the
finiteness notion, the only reading the item supports.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 12 (local notion, von Neumann finiteness). A type `E` is von Neumann finite when
there is no nonempty family `K` of subsets of `E` such that each member of `K` has a member of `K` of strictly
larger cardinality. -/
def vonNeumannFinite (E : Type u) : Prop :=
  ¬ ∃ K : Set (Set E), K.Nonempty ∧ ∀ x ∈ K, ∃ y ∈ K, Cardinal.mk x < Cardinal.mk y

/-- Halbeisen, Related Result 12. A set is infinite in von Neumann's sense (not finite in that sense) exactly
when, for every natural number `n`, it has a subset with exactly `n` elements. -/
def RelatedResult.infinite_iff_subsets_of_every_size : Prop :=
  ∀ I : Type u, ¬ vonNeumannFinite I ↔ ∀ n : ℕ, ∃ s : Set I, Cardinal.mk s = (n : Cardinal.{u})

/-- Halbeisen, Related Result 12. A set is finite in von Neumann's sense exactly when there is a bijection between
it and some natural number `n`, the natural number being viewed in the universe of the set via `ULift`. -/
def RelatedResult.finite_iff_bijection_with_natural : Prop :=
  ∀ E : Type u, vonNeumannFinite E ↔ ∃ n : ℕ, Nonempty (E ≃ ULift.{u} (Fin n))

/-- Halbeisen, Related Result 12. The power set of a von Neumann finite set is von Neumann finite. -/
def RelatedResult.powerset_of_finite_is_finite : Prop :=
  ∀ E : Type u, vonNeumannFinite E → vonNeumannFinite (Set E)

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch08

/-!
# Halbeisen 8.30: a countable model with many copies of each finite model

The statement asserts the existence of a model of the theory `T` on a countable domain with three
properties: each non-empty member of the set `K` of representatives occurs as infinitely many
substructures of the model, and every isomorphism between two finite substructures extends to an
automorphism of the model. The set `K` is a parameter satisfying `IsKRepresentatives`, as in the
book, where `K` is taken as given. The signature, the theory `T` and the representatives are the
glossary notions of `Halbeisen.Ch8`; a submodel is a Mathlib substructure, and "non-empty" means
that the domain of the finite model is non-empty. Each of the three clauses is a conjunct of one
existential statement, since the book asserts them of a single model.

Convention (not a degenerate-case hypothesis): `K` is a parameter with the predicate
`IsKRepresentatives K`, following the glossary's convention for the representatives.

The proof is not formalized in this file. The statement is proved by a construction by induction
on the natural numbers, and the extension of isomorphisms to automorphisms is a back-and-forth
argument. Neither is stated here as a separate claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal
open FirstOrder FirstOrder.Language FirstOrder.Language.Structure
open scoped FirstOrder
open Ch8

/-- Halbeisen 8.30. There is a model of the theory `T` whose domain is countably infinite, in
which every non-empty member of `K` is realised by infinitely many substructures, and in which
every isomorphism between two finite substructures extends to an automorphism. -/
theorem exists_countable_model_infinitely_many_copies_and_extending_automorphisms
    (K : Set FiniteModel) (hK : IsKRepresentatives K) :
    ∃ (M : Type) (_ : signature.Structure M), M ⊨ theoryT ∧ Cardinal.mk M = Cardinal.aleph0 ∧
      (∀ N ∈ K, N.dom.Nonempty →
        Set.Infinite {S : signature.Substructure M | Nonempty (S ≃[signature] N)}) ∧
      (∀ (A B : signature.Substructure M), Finite A → Finite B → ∀ f : A ≃[signature] B,
        ∃ g : M ≃[signature] M, ∀ x : A, g (x : M) = ((f x : B) : M)) := by
  sorry

end Halbeisen

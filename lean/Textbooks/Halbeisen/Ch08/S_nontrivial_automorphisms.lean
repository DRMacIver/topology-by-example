/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch08

/-!
# Halbeisen 8.S.nontrivial_automorphisms: copies of finite models and automorphisms of the Fraïssé limit

The item records three facts about the Fraïssé limit `M` of the class of finite models of `T`, which the book uses
later: for each member `N` of the set `K` of representatives, `M` has infinitely many submodels isomorphic to `N`;
finite partial isomorphisms between submodels of `M` can always be pushed to automorphisms of the whole of `M`;
and `M` has a non-trivial automorphism, which follows from that extension property. Each is stated as its own theorem about a model `M` given by
the glossary's Fraïssé-limit predicate `IsFraisseLimit Ch8.finiteModelClass M`, with `[Countable M]` as the glossary
requires. The set `K` is a parameter satisfying `Ch8.IsKRepresentatives`, the book's standing representatives.
The book's proof of the extension fact is not part of the item, and nothing here is proved yet.

Two additions are made, both recorded for review. First, the first claim takes `N.dom.Nonempty`. The item says
"for each `N ∈ K`", but the sentence just before it in the book restricts to non-empty `N`, and for the empty model
the literal claim is false: its only submodel is the empty one. Second, the standing description of `M` as a model of
`T` is carried as the hypothesis `M ⊨ Ch8.theoryT`, since the book constructs `M` as a model of `T`; the item itself
does not restate it. The book's domain `ω` for `M` is not required, because the glossary's notion of Fraïssé limit
does not include it and the item's claims are invariant under isomorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open FirstOrder FirstOrder.Language
open scoped FirstOrder

/-- Halbeisen 8.S.nontrivial_automorphisms. For each non-empty finite model `N` in the set `K` of representatives
of `K̄`, the Fraïssé limit `M` has infinitely many submodels isomorphic to `N`. -/
theorem fraisse_limit_infinitely_many_submodels_iso
    (K : Set Ch8.FiniteModel) (hK : Ch8.IsKRepresentatives K)
    (M : Type) [Ch8.signature.Structure M] [Countable M]
    (hM : M ⊨ Ch8.theoryT) (hfr : IsFraisseLimit Ch8.finiteModelClass M)
    (N : Ch8.FiniteModel) (hNK : N ∈ K) (hN : N.dom.Nonempty) :
    {S : Ch8.signature.Substructure M | Nonempty (S ≃[Ch8.signature] N)}.Infinite := by
  sorry

/-- Halbeisen 8.S.nontrivial_automorphisms. In the Fraïssé limit `M`, every isomorphism between two finite
submodels extends to an automorphism of `M`. -/
theorem fraisse_limit_finite_isomorphism_extends
    (M : Type) [Ch8.signature.Structure M] [Countable M]
    (hM : M ⊨ Ch8.theoryT) (hfr : IsFraisseLimit Ch8.finiteModelClass M)
    (A B : Ch8.signature.Substructure M) (hA : (A : Set M).Finite) (hB : (B : Set M).Finite)
    (f : A ≃[Ch8.signature] B) :
    ∃ g : M ≃[Ch8.signature] M, ∀ x : A, g (x : M) = ((f x : B) : M) := by
  sorry

/-- Halbeisen 8.S.nontrivial_automorphisms. The Fraïssé limit `M` has an automorphism other than the identity. -/
theorem fraisse_limit_exists_nontrivial_automorphism
    (M : Type) [Ch8.signature.Structure M] [Countable M]
    (hM : M ⊨ Ch8.theoryT) (hfr : IsFraisseLimit Ch8.finiteModelClass M) :
    ∃ g : M ≃[Ch8.signature] M, g ≠ FirstOrder.Language.Equiv.refl Ch8.signature M := by
  sorry

end Halbeisen

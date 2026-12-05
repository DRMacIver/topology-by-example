/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen 16.4: countable extensional set models are isomorphic to countable transitive sets

Corollary 16.4 says that a countable extensional set model is isomorphic to a countable transitive set.
Here the set model is a countable set `M` of the set level with its membership relation, extensional in
the sense of `Halbeisen.IsExtensionalSetModel`, and the transitive set is a countable `N` with
`Halbeisen.IsomorphicSetModels M N`. The book obtains it from Mostowski's Collapsing Theorem 16.3
(not imported here, since its statement is a separate item). "Countable" is `M.card ≤ ℵ₀`.

The book's hypotheses that the ambient model satisfies ZFC and that the finite fragment ZFC* contains the
Axiom of Extensionality, with `M` a model of ZFC*, enter the proof only through the extensionality of `M`.
The statement therefore takes extensionality of `M` as its hypothesis (a reading choice, following the
book's proof). The ambient universe is the set level itself, so `N` lies in it automatically.

Not formalized (deferred meta claims, the class given in brackets): that `M` satisfies a finite fragment
ZFC* of ZFC, and that the isomorphic transitive set `N` satisfies ZFC* (the satisfaction relation of
finite fragments of ZFC, `DEFERRED_META`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 16.4. A countable extensional set model `M` is isomorphic to a countable transitive set
`N`. -/
theorem exists_countable_transitive_isomorphic_of_extensional (M : ZFSet.{u})
    (hM : IsExtensionalSetModel M) (hcount : M.card ≤ Cardinal.aleph0) :
    ∃ N : ZFSet.{u}, N.IsTransitive ∧ N.card ≤ Cardinal.aleph0 ∧ IsomorphicSetModels M N := by
  sorry

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch08

/-!
# Halbeisen 8.S.fraisse_unique: the Fraïssé limit is unique up to isomorphism

The item says that the Fraïssé limit `M` of Lemma 8.30 is unique up to isomorphism. The Lean statement takes
two countable structures `M` and `N` for the signature `Ch8.signature`, each a Fraïssé limit of the class
`Ch8.finiteModelClass` in Mathlib's sense (`FirstOrder.Language.IsFraisseLimit`), and concludes that they are
isomorphic. The class is the glossary's class of finite models of `T`, which is `K̄` up to isomorphism, and the
notion of Fraïssé limit is Mathlib's. The statement is therefore about the book's `M` and any other structure
that is a Fraïssé limit of the same class. It does not require the domain of `M` to be `ω`; Mathlib's notion
requires only countability, and the book's `M` satisfies both.

Reading choice: the book's phrase admits the reading "unique among Fraïssé limits of `K̄`" (taken here) and the
narrower reading "unique among those whose domain is `ω`". The first implies the second, so the statement
given is the stronger of the two.

No degenerate-case hypothesis is added, and no part of the item is deferred. The proof is the standard
back-and-forth argument: any two countable Fraïssé limits of the same class are isomorphic. It is taken from
Mathlib's `FirstOrder.Language.IsFraisseLimit.nonempty_equiv`, which builds the isomorphism by alternating
extensions of finitely generated partial isomorphisms between the two structures.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open FirstOrder FirstOrder.Language
open scoped FirstOrder

/-- Halbeisen 8.S.fraisse_unique. Any two countable Fraïssé limits of the class of finite models of the
theory `T` are isomorphic, so the Fraïssé limit `M` is unique up to isomorphism. -/
theorem fraisse_limit_unique (M N : Type) [Ch8.signature.Structure M] [Ch8.signature.Structure N]
    [Countable M] [Countable N] (hM : IsFraisseLimit Ch8.finiteModelClass M)
    (hN : IsFraisseLimit Ch8.finiteModelClass N) :
    Nonempty (M ≃[Ch8.signature] N) :=
  IsFraisseLimit.nonempty_equiv hM hN

end Halbeisen

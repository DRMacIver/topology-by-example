/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.5: a weak Halpern–Läuchli theorem

The item says that for every positive `d` and every colouring with finitely many colours of the union, over all
lengths `l`, of the `d`-tuples of binary sequences of length `l`, one can find a product of perfect trees
`T 0 × … × T (d-1)` together with an infinite set `H` of lengths. Collecting, over `l ∈ H`, the tuples of that
product at height `l` gives a set on which the colouring is constant. The domain of the colouring is written as
`⋃ l, productTreeLevel (fun _ => seqTwo) l`, which is the set of such tuples; the colouring is a total function
on all `d`-tuples of finite sequences, and only its values on that domain are used.

The book's word "tree" is restored explicitly for each factor, since the glossary's `IsPerfectTree` and
`productTreeLevel` do not require it. Each factor is also required to be nonempty: the empty set is vacuously
perfect, so without this the existence claim would be trivial. This is the degenerate-case hypothesis of the
standing conventions, flagged for review. `H` is required to be infinite, as the book's infinite set.

The book's proof uses the Partition Ramsey Theorem 12.3; the statement itself needs no cited proposition as a
hypothesis. The proof is not formalized yet.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 12.5. For every positive `d` and every colouring with finitely many colours of the union over
`l` of the level-`l` tuples of binary sequences, there are perfect trees `T i`, each nonempty and a tree, and an
infinite set `H` of lengths such that the union over `l ∈ H` of the level-`l` parts of their product is
monochromatic. -/
theorem weak_halpern_lauchli_theorem (d : ℕ) (hd : 0 < d) (r : ℕ)
    (π : (Fin d → List (Fin 2)) → Fin r) :
    ∃ T : Fin d → Set (List (Fin 2)),
      (∀ i, IsTree (T i) ∧ IsPerfectTree (T i) ∧ (T i).Nonempty) ∧
      ∃ H : Set ℕ, H.Infinite ∧ ∃ c : Fin r, ∀ f ∈ ⋃ l ∈ H, productTreeLevel T l, π f = c := by
  sorry

end Halbeisen

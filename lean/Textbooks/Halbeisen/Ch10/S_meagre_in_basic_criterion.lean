/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.meagre_in_basic_criterion: a sufficient condition for meagreness inside a basic open set

The item is a remark, stated without proof, that follows from parts (a) and (b) of Theorem 10.4. It gives a
sufficient condition for a family `A ⊆ [ω]^ω` to be meagre in a basic open set `[s, x]^ω`: whenever every basic
open subset `[t, y]^ω` of `[s, x]^ω` contains a basic open set `[t, y']^ω`, with `y'` an infinite subset of `y`,
that misses `A`, the family `A` is meagre in `[s, x]^ω`. The statement uses the glossary's `IsMeagreIn`,
`basicOpen` and `IsBasicPair`. The pair `(s, x)` is required to be admissible, since the book's `[s, x]^ω` is a
basic open set, and the quantified pairs `(t, y)` are required to be admissible, as the notation `[t, y]^ω`
requires. The standing hypothesis `A ⊆ [ω]^ω` of the surrounding section is restored; Theorem 10.4 is stated for
such `A`. No result of the book is assumed as a hypothesis: the statement is the criterion itself, and the use of
Theorem 10.4 belongs to its proof stage. Nothing is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.meagre_in_basic_criterion. Let `A ⊆ [ω]^ω`, and let `(s, x)` be an admissible pair. If every
basic open set `[t, y]^ω` inside `[s, x]^ω` contains a basic open set `[t, y']^ω` (with `y'` an infinite subset of
`y`) that misses `A`, then `A` is meagre in `[s, x]^ω`. -/
theorem isMeagreIn_of_forall_exists_disjoint (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (Set.univ : Set ℕ)) (s : Finset ℕ) (x : Set ℕ) (hsx : IsBasicPair s x)
    (h : ∀ t : Finset ℕ, ∀ y : Set ℕ, IsBasicPair t y → basicOpen t y ⊆ basicOpen s x →
      ∃ y' ∈ infSubsets y, A ∩ basicOpen t y' = ∅) :
    IsMeagreIn A s x := by
  sorry

end Halbeisen

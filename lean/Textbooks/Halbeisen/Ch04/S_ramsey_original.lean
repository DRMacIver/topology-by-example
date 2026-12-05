/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4 (unnumbered: ramsey_original): Ramsey's original theorem

This item states Ramsey's original theorem, in which the set being coloured is an arbitrary infinite set `A`
rather than a subset of `ω`: for every `n`, every positive number `r` of colours and every `r`-colouring of the
`n`-element subsets of `A`, there is an infinite `H ⊆ A` whose `n`-element subsets all have one colour. The
statement is universe-polymorphic in the type of `A`, and the colouring is a total function on finite sets whose
values on `[A]^n` alone matter, as in the chapter glossary. The infinite set `H` is written out as `H ⊆ A` with
`H.Infinite`, because the glossary's `infSubsets` requires countability, which the book's statement does not.
No degenerate-case hypothesis is added: for `n = 0` every set is homogeneous, and the statement holds as written.

The second theorem records the book's remark that, under the Axiom of Choice, every infinite set has a countably
infinite subset, so that Ramsey's theorem for subsets of `ω` (Halbeisen 4.0) implies the original version. Lean
works with classical logic and choice throughout, so the first result is what the choice remark gives; the
second is stated with the countable case as an explicit hypothesis. The remark that the original theorem cannot
be proved without some choice principle is a metamathematical claim (the book's Proposition 8.9 is cited there)
and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 4.S.ramsey_original. Ramsey's original theorem: for any infinite set `A`, any number `n`,
any positive number `r` of colours and any colouring of the `n`-element subsets of `A` with `r` colours,
there is an infinite `H ⊆ A` on which the colouring is constant on the `n`-element subsets of `H`. -/
theorem ramsey_original {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ) (hr : 0 < r)
    (π : Finset α → Fin r) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  sorry

/-- Halbeisen 4.S.ramsey_original (choice remark). Under the Axiom of Choice every infinite set has a
countably infinite subset; the choice principle used is Lean's classical choice. -/
theorem exists_countably_infinite_subset {α : Type u} (A : Set α) (hA : A.Infinite) :
    ∃ B : Set α, B ⊆ A ∧ B.Infinite ∧ B.Countable := by
  sorry

/-- Halbeisen 4.S.ramsey_original (choice remark). Assuming Ramsey's theorem for subsets of `ω` in the
form of Halbeisen 4.0 (the hypothesis `hR`), Ramsey's original theorem holds for every infinite set `A`: a
countably infinite subset of `A` is coloured, and the countable case gives the required infinite set. -/
theorem ramsey_original_of_countable_ramsey
    (hR : ∀ (n r : ℕ), 0 < r → ∀ S : Set ℕ, S ∈ infSubsets (Set.univ : Set ℕ) →
      ∀ π : Finset ℕ → Fin r, ∃ H ∈ infSubsets S, IsHomogeneous π n H)
    {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ) (hr : 0 < r) (π : Finset α → Fin r) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  sorry

end Halbeisen

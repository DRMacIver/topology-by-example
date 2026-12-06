/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch04.I4_0

/-!
# Halbeisen 9.S.ramsey_homogeneous_set: an infinite homogeneous set for every two-colouring of pairs

This item records a consequence of Ramsey's theorem for pairs with two colours: for every colouring of the
two-element subsets of `ω` with two colours there is an infinite set `x ⊆ ω` on which the colouring is constant
on pairs. The book gives no proof and cites its Theorem 4.0. The proof here is the case `n = 2`, `r = 2` of the
Chapter 4 theorem `Halbeisen.exists_infSubset_homogeneous`, taking the ambient set to be all of `ω`; the file
imports that Chapter 4 item file. The colouring is a total function `Finset ℕ → Fin 2`; only its values on the pairs matter. The glossary's
`IsHomogeneous` has no size condition, so the infiniteness of `x` is stated separately, as the glossary requires
for the book's word "homogeneous" applied to an element of `[ω]^ω`. The item has no deferred parts and adds no
degenerate-case hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.S.ramsey_homogeneous_set. For every colouring of the two-element finite sets of natural
numbers with two colours, there is an infinite set of natural numbers on which the colouring is constant on
pairs. -/
theorem exists_infinite_homogeneous_pairs (π : Finset ℕ → Fin 2) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), IsHomogeneous π 2 x := by
  -- Ramsey's theorem for pairs, with the ambient infinite set taken to be all of `ω`.
  have huniv : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat Set.univ Set.univ).2 ⟨subset_rfl, Set.infinite_univ⟩
  exact exists_infSubset_homogeneous 2 2 (by norm_num) Set.univ huniv π

end Halbeisen

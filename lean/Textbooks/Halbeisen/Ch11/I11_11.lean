/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.11: two further characterisations of P-points

The item gives two conditions on a free ultrafilter, each a property of families of its members, and says they
are equivalent to being a P-point. The first asks for a single member almost contained in every member of a
countable family; the second asks for a function and a member of the ultrafilter whose complement-type
truncations lie inside the family's members. The three conditions are stated together as a list of propositions
with `List.TFAE`. A family `{x_n : n ∈ ω}` is a sequence `ℕ → Set ℕ`, and the book's `x ⊆* x_n` is
`AlmostSubset x (x_fam n)`. The book's `x ∖ f(n)`, where `f(n)` stands for the set `{0, …, f(n) - 1}`, is
`x \ Set.Iio (f n)`. The P-point condition is the glossary predicate `IsPPointUltrafilter`, which already
includes freeness; the freeness of `U` is the book's standing hypothesis for this item.

The book leaves the proof to the reader; the proof is pending in this formalization. No degenerate-case
hypothesis is added and no reading choice is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.11. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a P-point; for every
sequence of members of `U` there is a member `x` of `U` that is almost contained in each term of the sequence;
and for every sequence of members of `U` there are a function `f : ℕ → ℕ` and a member `x` of `U` such that
`x` minus the initial segment of length `f n` is contained in the `n`-th term, for every `n`. -/
theorem isPPointUltrafilter_tfae_family (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    List.TFAE
      [ IsPPointUltrafilter U,
        ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
          ∃ x ∈ U, ∀ n, AlmostSubset x (x_fam n),
        ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
          ∃ f : ℕ → ℕ, ∃ x ∈ U, ∀ n, x \ Set.Iio (f n) ⊆ x_fam n ] := by
  sorry

end Halbeisen

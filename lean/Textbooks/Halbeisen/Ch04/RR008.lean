/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 8: Sums and products

The related result states two claims about finite colourings of the natural numbers and sums and
products of sequences. The first says that, for every finite colouring, there are infinite sequences
of positive integers whose pairwise sums and whose pairwise products, respectively, are each
monochromatic; the two monochromatic sets may have different colours. The second says that some finite
colouring of the positive integers admits no infinite sequence whose pairwise sums together with its
pairwise products are monochromatic. Colourings are total functions `ℕ → Fin r`, and the sequences are
injective functions `ℕ → ℕ` whose values are positive. The book does not say explicitly that the terms of
an infinite sequence are distinct, but it must be meant: the constant sequence with value `2` has all its
pairwise sums and pairwise products equal to `4`, so without distinct terms the second claim would fail
for every colouring (and the first would be trivial). We read "infinite sequence" as an injective
sequence in both claims.

Both claims are stated as propositions, not proved. The first is presented in the book as a consequence
of Ramsey's theorem, and the second is cited by the book to Hindman and Strauss.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 8. For every finite colouring `c` of the natural numbers there are infinite
injective sequences `x` and `y` of positive integers such that the sums `x i + x j` for `i < j` form a monochromatic
set, and the products `y i * y j` for `i < j` form a monochromatic set, the two colours possibly differing. -/
def RelatedResult.sums_and_products_monochromatic : Prop :=
  ∀ (r : ℕ) (c : ℕ → Fin r), ∃ x y : ℕ → ℕ,
    Function.Injective x ∧ Function.Injective y ∧ (∀ i, 0 < x i) ∧ (∀ i, 0 < y i) ∧
      (∃ κ : Fin r, ∀ i j, i < j → c (x i + x j) = κ) ∧
      (∃ κ : Fin r, ∀ i j, i < j → c (y i * y j) = κ)

/-- Halbeisen, Related Result 8 (cited in the book to Hindman and Strauss). There is a finite colouring `c`
of the positive integers such that no injective sequence `x` of positive integers has the set of its
pairwise sums together with its pairwise products monochromatic. The book's statement omits that the
terms are distinct; we assume it, since a constant sequence with value `2` would otherwise be a
monochromatic witness for every colouring. -/
def RelatedResult.finite_colouring_no_monochromatic_sums_and_products : Prop :=
  ∃ (r : ℕ) (c : ℕ → Fin r), ∀ x : ℕ → ℕ, Function.Injective x → (∀ i, 0 < x i) →
    ¬ ∃ κ : Fin r, ∀ i j, i < j → c (x i + x j) = κ ∧ c (x i * x j) = κ

end Halbeisen

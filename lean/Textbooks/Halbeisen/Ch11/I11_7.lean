/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.7: Ramsey ultrafilters and homogeneous colourings

The item says that, for a free ultrafilter `U`, three conditions are equivalent: (a) every colouring of the
pairs of naturals with two colours has a homogeneous set in `U`; (b) for every arity `n` and every number of
colours `r > 0`, every colouring of the `n`-element sets with `r` colours has a homogeneous set in `U`; (c) for
every countable sequence of arities and colour numbers, all positive, and every sequence of colourings of
those arities with those numbers of colours, some set in `U` is almost homogeneous for every colouring of the
sequence.

The statement is split into two equivalences: `(a) ↔ (b)` and `(b) ↔ (c)`, which together give the
three-way equivalence. The conditions are written out in the statements, with the book's quantifiers.
Each colouring is a total function on `Finset ℕ`, and only its values on the book's domain matter. The
book's homogeneous sets are infinite. The glossary predicate `IsHomogeneous` has no size condition, so the
infiniteness of the homogeneous set in `U` is stated explicitly as a conjunct of the conclusion. The
almost homogeneous condition of the glossary already includes infiniteness.

Each sequence of positive numbers in (c) is indexed by all naturals, so repeated values cover the book's
possibly finite sets of values. The case `n = 0` in (b) is covered as written, since `[H]^0` is always
monochromatic. No hypothesis is added. The freeness of `U` is the standing hypothesis of the item. The proof
is deferred to the proof stage.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.7 (a) and (b). For a free ultrafilter `U`, every colouring of the pairs with two colours has a
homogeneous set in `U` if and only if every colouring of the `n`-element sets with any positive number of
colours has a homogeneous set in `U`. -/
theorem free_ultrafilter_ramsey_iff_homogeneous_all_arities (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    (∀ π : Finset ℕ → Fin 2, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π 2 x) ↔
      ∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x := by
  sorry

/-- Halbeisen 11.7 (b) and (c). For a free ultrafilter `U`, the statement that every colouring of the `n`-element
sets with any positive number of colours has a homogeneous set in `U` holds if and only if, for all sequences of
positive arities and colour numbers and every sequence of colourings of those arities with those numbers of
colours, some set in `U` is almost homogeneous for every colouring of the sequence. -/
theorem free_ultrafilter_homogeneous_all_arities_iff_almost_homogeneous (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    (∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x) ↔
      ∀ r n : ℕ → ℕ, (∀ k, 0 < r k) → (∀ k, 0 < n k) →
        ∀ π : ∀ k, Finset ℕ → Fin (r k), ∃ x ∈ U, ∀ k, IsAlmostHomogeneous (π k) (n k) x := by
  sorry

end Halbeisen

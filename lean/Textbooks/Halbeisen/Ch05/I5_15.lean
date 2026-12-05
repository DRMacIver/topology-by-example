/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.15: Cantor's normal form theorem

This item says that every positive ordinal can be written, in exactly one way, as a finite sum of
terms `ω^e · k` in which the exponents strictly decrease, the first exponent is at most the ordinal,
and each coefficient `k` is a positive integer. A representation is rendered as a finite list of
pairs `(e, k)` with `e : Ordinal` and `k : ℕ`, listed in the book's order, so the first pair is the
leading term; the length of the list is the number of terms `n + 1`. The condition
`α ≥ α₀ > α₁ > … > αₙ ≥ 0` becomes four clauses on that list: the list is non-empty, its exponents
strictly decrease, the first exponent is at most `α`, and every exponent is non-negative. The sum is
the right fold of `ω^e · k` with ordinal addition. Ordinal addition is associative, so the grouping of
the book's sum does not matter.

The representation is given by the local predicate `CantorNormalFormOf`; the book's uniqueness claim
is that exactly one list satisfies it. The statement is the glossary's `Halbeisen.cnf` with its
positivity and integrality conditions made explicit. Nothing in this item is deferred. The proof of
the item is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 5.15 (local). The list `l` of pairs `(αᵢ, kᵢ)` is a representation of `α` in the
form `ω^{α₀} · k₀ + … + ω^{αₙ} · kₙ` of the theorem: the list is non-empty, the exponents strictly
decrease, the first exponent is at most `α`, the exponents are non-negative, the coefficients are
positive natural numbers, and the sum of the terms `ω^e · k` is `α`. -/
def CantorNormalFormOf (α : Ordinal.{u}) (l : List (Ordinal.{u} × ℕ)) : Prop :=
  l ≠ [] ∧
  (l.map Prod.fst).Pairwise (· > ·) ∧
  (∀ p ∈ l.head?, p.1 ≤ α) ∧
  (∀ p ∈ l, 0 ≤ p.1) ∧
  (∀ p ∈ l, 0 < p.2) ∧
  l.foldr (fun p r => Ordinal.omega0 ^ p.1 * (p.2 : Ordinal.{u}) + r) 0 = α

/-- Halbeisen 5.15. Every positive ordinal `α` has exactly one representation as a finite sum of
terms `ω^e · k` with strictly decreasing exponents, the leading exponent at most `α`, and positive
integer coefficients. -/
theorem cantorNormalForm_existsUnique (α : Ordinal.{u}) (hα : 0 < α) :
    ∃! l : List (Ordinal.{u} × ℕ), CantorNormalFormOf α l := by
  sorry

end Halbeisen

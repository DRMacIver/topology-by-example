/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cantor_products: Cantor's expansion of real numbers greater than one

The item states, without proof and attributing the result to Cantor, that every real number `r > 1` has
exactly one expansion as an infinite product `∏ (1 + 1/q_n)` over the natural numbers, where every `q_n` is a
positive integer and `q_{n+1} ≥ q_n²`. The two sentences of the item (the product, and the uniqueness of the
sequence) are one claim, stated once as a single unproved proposition. The product is read as the limit of
its partial products over `range N`, which is the book's ordered product. A sequence with these properties
is called a Cantor product of `r`; the local definition `IsCantorProduct` names this. The book's proof is not
given, so nothing here is proved.

The item has no deferred parts. The statement is about real numbers and natural numbers only, so it uses
Mathlib's `ℝ`, `ℕ` and filters directly and no glossary notion.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- A sequence `q` of natural numbers is a Cantor product of the real number `r` when every term is
positive, each term is at least the square of its predecessor, and the partial products of
`∏ (1 + 1/q_n)` converge to `r`. -/
def IsCantorProduct (q : ℕ → ℕ) (r : ℝ) : Prop :=
  (∀ n, 0 < q n) ∧
    (∀ n, (q n) ^ 2 ≤ q (n + 1)) ∧
    Filter.Tendsto (fun N : ℕ => ∏ n ∈ Finset.range N, (1 + 1 / (q n : ℝ))) Filter.atTop
      (nhds r)

/-- Halbeisen 3.S.cantor_products (cited, not proved in the book). Every real number `r > 1` admits
exactly one Cantor product: a sequence of positive integers `q` with `q_{n+1} ≥ q_n²` whose infinite
product `∏ (1 + 1/q_n)` equals `r`. -/
def Cited.cantor_product_expansion : Prop :=
  ∀ r : ℝ, 1 < r → ∃! q : ℕ → ℕ, IsCantorProduct q r

end Halbeisen

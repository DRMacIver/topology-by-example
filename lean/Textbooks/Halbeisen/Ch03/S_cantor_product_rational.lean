/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03
import Halbeisen.Ch03.S_cantor_products

/-!
# Halbeisen 3.S.cantor_product_rational: rationality of Cantor products

The item states, without proof and attributing the result to Cantor, a criterion for rationality of the value of
a Cantor product: for a Cantor product `q` of a real number `r`, the number `r` is rational exactly when there is
an index `m` from which on every term satisfies `q (n + 1) = q n ^ 2`. The claim is stated once, as the unproved
proposition `Halbeisen.Cited.cantor_product_rational`, quantifying over all Cantor products. The notion of a
Cantor product is the local definition `IsCantorProduct` of the item 3.S.cantor_products, imported from that
file; it is not redefined here.

The reading chosen quantifies over Cantor products in the sense of that item (positive terms, `q (n+1) ≥ q n ^ 2`,
partial products converging to `r`), since the book's `q_n` are such sequences. This is flagged as a reading
choice in the statement report.

The item's last clause says that Cantor also gave representations of square roots of some small natural numbers.
That clause names no specific objects and no specific representations, so it is not formalized here. The concrete
example that the book gives after it, the representation of `√2`, is the separate item 3.S.cantor_product_sqrt2.

The book gives no proof, so nothing here is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 3.S.cantor_product_rational (cited, not proved in the book). Given a Cantor product `q` of a
real number `r`, the number `r` is rational precisely when, beyond some index `m`, each term `q (n + 1)` is the
square of its predecessor `q n`. -/
def Cited.cantor_product_rational : Prop :=
  ∀ (q : ℕ → ℕ) (r : ℝ), IsCantorProduct q r →
    ((∃ a : ℚ, (a : ℝ) = r) ↔ ∃ m : ℕ, ∀ n : ℕ, m ≤ n → q (n + 1) = q n ^ 2)

end Halbeisen

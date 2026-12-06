/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03
import Halbeisen.Ch03.S_cantor_products

/-!
# Halbeisen 3.S.cantor_product_sqrt2: the Cantor product of the square root of two

The item gives, as an example and without proof, the terms of the sequence in the Cantor product of the square
root of two: the first term is `3`, and each later term is twice the square of its predecessor minus one. The
sequence is the local definition `cantorSqrt2Seq`. The claim is that it is a Cantor product of `√2` in the sense
of item 3.S.cantor_products, where `IsCantorProduct` (defined in that item's file and imported here) names the
notion. The claim is cited and not proved here.

Reading choice: the book speaks of "the" representation of `√2`. Read literally, that presupposes the uniqueness
of the representation, which is the cited claim of 3.S.cantor_products. This item states only that the sequence is
a Cantor product of `√2`, and does not restate uniqueness.

The notion of Cantor product is not in the chapter glossary; it is the local definition of 3.S.cantor_products.
No glossary notion is dropped by this item. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The sequence `q` with `q 0 = 3` and `q (n + 1) = 2 * (q n)² - 1`, the terms of the book's example for the
square root of two. -/
def cantorSqrt2Seq : ℕ → ℕ
  | 0 => 3
  | n + 1 => 2 * cantorSqrt2Seq n ^ 2 - 1

/-- Halbeisen 3.S.cantor_product_sqrt2 (cited, not proved in the book). The sequence `cantorSqrt2Seq` is a
Cantor product of the real number `√2`. -/
def Cited.cantor_product_sqrt2 : Prop :=
  IsCantorProduct cantorSqrt2Seq (Real.sqrt 2)

end Halbeisen

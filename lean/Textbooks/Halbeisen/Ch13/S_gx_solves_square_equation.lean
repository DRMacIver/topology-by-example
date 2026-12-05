/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# Halbeisen 13.S.gx_solves_square_equation: the extension G[X] makes the square-root sentence true

The item concludes the toy example of extending the group `G = (ℚ⁺, ·)` to `G[X]`. In the extended
structure the product of the formal symbol `1X` with itself is the plain element `2`, so the sentence
`φ ≡ ∃x (x · x = 2)`, which fails in `G`, holds in `G[X]`, witnessed by `1X`. The item also says that
`G[X]` is a model of the group axioms; this is the book's exercise 13.S.gx_is_group_exercise and is
stated here as the conjunct of the conclusion, as the book writes it.

The statements are:

* the computation `1X * 1X = 2` in `G[X]` (the book exhibits the witness `1X` explicitly, so the
  computation is stated about that element);
* the existential `φ` holds in `G[X]` at the numeral `2`, derived from that computation;
* the item's conclusion as one statement: `G[X]` is a model of GT and `φ` holds in it.

The claim that `φ` fails in `G` is the item 13.S.group_example_no_square_root and is not restated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 13.S.gx_solves_square_equation. In `G[X]`, the product of the symbol `1X` with itself
is the plain element `2`. -/
theorem gx_one_X_mul_one_X_eq_two :
    PosRatX.marked (1 : PosRat) * PosRatX.marked (1 : PosRat) = PosRatX.plain PosRat.two := by
  sorry

/-- Halbeisen 13.S.gx_solves_square_equation. The sentence `∃x (x · x = 2)` holds in `G[X]` at the
numeral `2`, with the witness `1X`. -/
theorem gx_sqrtTwoSentence_holds_in_extension :
    SqrtTwoSentence (M := PosRatX) (PosRatX.plain PosRat.two) := by
  sorry

/-- Halbeisen 13.S.gx_solves_square_equation. The extended structure `G[X]` is a model of the group
axioms, and the sentence `∃x (x · x = 2)` holds in it. -/
theorem gx_isGTModel_and_sqrtTwoSentence_holds :
    IsGTModel (· * ·) (1 : PosRatX) ∧ SqrtTwoSentence (M := PosRatX) (PosRatX.plain PosRat.two) := by
  sorry

end Halbeisen

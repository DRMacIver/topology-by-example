/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# Halbeisen 13.S.group_example_no_square_root: the positive rationals have no square root of two

The item takes the group `G` of positive rationals under multiplication, which is the glossary's `PosRat`
with its `CommGroup` instance, and the sentence `∃x (x · x = 2)`. It says that `G` is a model of group
theory and that the sentence fails in `G`. The Lean renders "`G ⊨ GT`" as `IsGTModel` for the group
operation and the unit, which holds for every Mathlib group, and "`G ⊭ φ`" as the negation of
`SqrtTwoSentence` at the element `PosRat.two`. The book's remark that the domain of `G` is the set of
positive rationals is the definition of `PosRat`, so it is not stated separately. The book's word
"obviously" marks an omitted proof; the statement is kept as the claim it makes.

No part of the item is deferred.
The first claim is the group-axiom bridge `isGTModel_of_group`. The second reduces a square root of two among
positive rationals to the irrationality of `√2` in the reals.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 13.S.group_example_no_square_root. The positive rationals under multiplication form a
model of the axioms of group theory: the group `G` satisfies GT. -/
theorem posRat_isGTModel : IsGTModel (· * ·) (1 : PosRat) :=
  isGTModel_of_group PosRat

/-- Halbeisen 13.S.group_example_no_square_root. In the group `G` of positive rationals, the sentence
`∃x (x · x = 2)` fails: no positive rational has square equal to two. -/
theorem posRat_not_sqrtTwoSentence : ¬ SqrtTwoSentence PosRat.two := by
  rintro ⟨x, hx⟩
  have h : x.val * x.val = 2 := congrArg PosRat.val hx
  have hsq : (x.val : ℝ) ^ 2 = 2 := by
    rw [sq, ← Rat.cast_mul, h]
    norm_num
  have hnonneg : (0 : ℝ) ≤ (x.val : ℝ) := by
    exact_mod_cast x.pos.le
  have heq : (x.val : ℝ) = √2 := by
    rw [← hsq, Real.sqrt_sq hnonneg]
  exact irrational_sqrt_two ⟨x.val, heq⟩

end Halbeisen

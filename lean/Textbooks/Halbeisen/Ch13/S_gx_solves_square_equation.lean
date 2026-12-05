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

The proofs use the glossary's computation `1X * 1X = 2` for the first two statements. The group
axioms of `G[X]` are checked by hand in private lemmas below, one case for each shape of the
elements, so this file does not depend on the exercise's own file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- In `G`, the product of the positive rational `2` and the positive rational `1/2` is `1`. This
is the fact that makes the left inverse of a marked element work. -/
private theorem sqEq_two_mul_half : PosRat.two * PosRat.half = 1 :=
  PosRat.ext (by
    simp only [PosRat.val_mul, PosRat.two_val, PosRat.half_val, PosRat.val_one]
    norm_num)

/-- In `G[X]` the operation is associative. The eight shapes of the arguments are checked by
cases; each side reduces to the same plain or marked element after reordering the factors. -/
private theorem sqEq_mul_assoc (x y z : PosRatX) : x * (y * z) = x * y * z := by
  rcases x with p | p <;> rcases y with q | q <;> rcases z with r | r <;>
    simp only [PosRatX.plain_mul_plain, PosRatX.plain_mul_marked, PosRatX.marked_mul_plain,
      PosRatX.marked_mul_marked, PosRatX.plain.injEq, PosRatX.marked.injEq] <;>
    simp only [mul_comm, mul_left_comm]

/-- The plain element `1` is a left unit for `G[X]`. -/
private theorem sqEq_one_mul (x : PosRatX) : PosRatX.plain 1 * x = x := by
  rcases x with q | q
  · simp only [PosRatX.plain_mul_plain, one_mul]
  · simp only [PosRatX.plain_mul_marked, one_mul]

/-- Every plain element has a left inverse `p⁻¹` in `G[X]`, the inverse computed in `G`. -/
private theorem sqEq_plain_inv_mul (p : PosRat) : PosRatX.plain p⁻¹ * PosRatX.plain p = PosRatX.plain 1 := by
  simp only [PosRatX.plain_mul_plain, inv_mul_cancel]

/-- Every marked element `pX` has the left inverse `(1/2 · p⁻¹)X`: the product is `2 · (1/2) · p⁻¹ · p`
which is `1`. -/
private theorem sqEq_marked_inv_mul (p : PosRat) :
    PosRatX.marked (PosRat.half * p⁻¹) * PosRatX.marked p = PosRatX.plain 1 := by
  rw [PosRatX.marked_mul_marked]
  congr 1
  rw [show PosRat.two * (PosRat.half * p⁻¹) * p = (PosRat.two * PosRat.half) * (p⁻¹ * p) by
    simp only [mul_assoc, mul_comm, mul_left_comm], sqEq_two_mul_half, one_mul, inv_mul_cancel]

/-- The extended structure `G[X]` is a model of the group axioms, with the operation `*` and the
unit `plain 1`. The three axioms are checked in turn: associativity, the left unit, and the left
inverse of each element. -/
private theorem sqEq_isGTModel : IsGTModel (· * ·) (1 : PosRatX) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y z
    exact sqEq_mul_assoc x y z
  · intro x
    exact sqEq_one_mul x
  · intro x
    rcases x with p | p
    · exact ⟨PosRatX.plain p⁻¹, sqEq_plain_inv_mul p⟩
    · exact ⟨PosRatX.marked (PosRat.half * p⁻¹), sqEq_marked_inv_mul p⟩

/-- Halbeisen 13.S.gx_solves_square_equation. In `G[X]`, the product of the symbol `1X` with itself
is the plain element `2`. -/
theorem gx_one_X_mul_one_X_eq_two :
    PosRatX.marked (1 : PosRat) * PosRatX.marked (1 : PosRat) = PosRatX.plain PosRat.two := by
  exact PosRatX.one_X_mul_one_X

/-- Halbeisen 13.S.gx_solves_square_equation. The sentence `∃x (x · x = 2)` holds in `G[X]` at the
numeral `2`, with the witness `1X`. -/
theorem gx_sqrtTwoSentence_holds_in_extension :
    SqrtTwoSentence (M := PosRatX) (PosRatX.plain PosRat.two) := by
  unfold SqrtTwoSentence
  exact ⟨PosRatX.marked (1 : PosRat), gx_one_X_mul_one_X_eq_two⟩

/-- Halbeisen 13.S.gx_solves_square_equation. The extended structure `G[X]` is a model of the group
axioms, and the sentence `∃x (x · x = 2)` holds in it. -/
theorem gx_isGTModel_and_sqrtTwoSentence_holds :
    IsGTModel (· * ·) (1 : PosRatX) ∧ SqrtTwoSentence (M := PosRatX) (PosRatX.plain PosRat.two) :=
  ⟨sqEq_isGTModel, gx_sqrtTwoSentence_holds_in_extension⟩

end Halbeisen

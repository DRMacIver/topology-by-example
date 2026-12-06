/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# `Halbeisen.Ch13`

This module consolidates 5 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch13.S_group_example_no_square_root`: Halbeisen 13.S.group_example_no_square_root: the positive rationals have no square root of two
* `Halbeisen.Ch13.S_gx_is_group_exercise`: Halbeisen 13.S.gx_is_group_exercise: the extended structure G[X] satisfies the group axioms
* `Halbeisen.Ch13.S_gx_solves_square_equation`: Halbeisen 13.S.gx_solves_square_equation: the extension G[X] makes the square-root sentence true
* `Halbeisen.Ch13.S_no_natural_half_of_one`: Halbeisen 13.S.no_natural_half_of_one: the sentence `∃x (x + x = 1)` fails in the naturals
* `Halbeisen.Ch13.S_sqrt2_extension_subgroup`: Halbeisen 13.S.sqrt2_extension_subgroup: the group G and its extension G[√2] inside Ḡ

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_group_example_no_square_root

/-!
## Halbeisen 13.S.group_example_no_square_root: the positive rationals have no square root of two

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

end S_group_example_no_square_root

section S_gx_is_group_exercise

/-!
## Halbeisen 13.S.gx_is_group_exercise: the extended structure G[X] satisfies the group axioms

This file states the claim, left to the reader in the chapter, that the extended structure `G[X]` on
the set `ℚ⁺[X]` is a model of the axioms of group theory, with the operation `*` of `G[X]` and the
unit `plain 1` as the constant `e`. The glossary of the chapter deliberately gives `G[X]` no `Group`
instance, so the claim is stated directly as `IsGTModel (· * ·) (1 : PosRatX)`. Nothing in the
statement depends on a degenerate case, and no hypothesis is added.

The chapter's statement that `G[X]` also satisfies the sentence `1X * 1X = 2` and therefore the
sentence `∃x (x · x = 2)` is a separate claim, not part of this item.
-/

namespace Halbeisen

/-- Halbeisen 13.S.gx_is_group_exercise. The extended structure `G[X]`, with its operation `*` and
the unit `plain 1` interpreting the constant `e`, is a model of the three axioms of group theory. -/
theorem posRatX_isGTModel_mul : IsGTModel (· * ·) (1 : PosRatX) := by
  refine ⟨?_, ?_, ?_⟩
  · -- Associativity: a case split on the eight placements of plain and marked elements; each case
    -- is an identity of rationals.
    intro x y z
    rcases x with p | p <;> rcases y with q | q <;> rcases z with r | r <;>
      simp only [PosRatX.plain_mul_plain, PosRatX.plain_mul_marked, PosRatX.marked_mul_plain, PosRatX.marked_mul_marked,
        PosRatX.plain.injEq, PosRatX.marked.injEq, PosRat.ext_iff, PosRat.val_mul,
        PosRat.two_val] <;>
      ring
  · -- The unit is a left unit: multiplying by plain 1 leaves the element unchanged.
    show ∀ x : PosRatX, (1 : PosRatX) * x = x
    intro x
    rcases x with q | q
    · rw [PosRatX.one_def, PosRatX.plain_mul_plain]
      exact congrArg PosRatX.plain (one_mul q)
    · rw [PosRatX.one_def, PosRatX.plain_mul_marked]
      exact congrArg PosRatX.marked (one_mul q)
  · -- Every element has a left inverse: `p⁻¹` for plain `p`, and `(1/2 · p⁻¹)X` for `pX`, whose
    -- product with `pX` is the plain element `2 · (1/2 · p⁻¹) · p = 1`.
    show ∀ x : PosRatX, ∃ y : PosRatX, y * x = 1
    intro x
    rcases x with p | p
    · refine ⟨PosRatX.plain p⁻¹, ?_⟩
      rw [PosRatX.one_def, PosRatX.plain_mul_plain]
      exact congrArg PosRatX.plain (inv_mul_cancel p)
    · refine ⟨PosRatX.marked (PosRat.half * p⁻¹), ?_⟩
      rw [PosRatX.one_def, PosRatX.marked_mul_marked]
      congr 1
      apply PosRat.ext
      have hp : p.val ≠ 0 := p.pos.ne'
      simp only [PosRat.val_mul, PosRat.val_one, PosRat.two_val, PosRat.half_val, PosRat.val_inv]
      field_simp

end Halbeisen

end S_gx_is_group_exercise

section S_gx_solves_square_equation

/-!
## Halbeisen 13.S.gx_solves_square_equation: the extension G[X] makes the square-root sentence true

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

end S_gx_solves_square_equation

section S_no_natural_half_of_one

/-!
## Halbeisen 13.S.no_natural_half_of_one: the sentence `∃x (x + x = 1)` fails in the naturals

The item takes the sentence `ψ ≡ ∃x (x + x = 1)`, where the numeral `1 := s(0)` is the number one, and
says that it fails in the standard model `N = (ℕ, 0, s, +, ·)`. The glossary's `HalfOfOneSentence`
renders the sentence, read in a structure with addition and with an element interpreting the numeral 1,
and the standard model is rendered by the addition of `ℕ` with `(1 : ℕ)` as the interpretation of the
numeral. The claim "`N ⊭ ψ`" is the negation of that proposition. The book's word "obviously" marks an
omitted proof; the statement is kept as the claim it makes. The book's definition of the model `N` as
a structure with zero and successor is not restated: the item only uses its addition.

No part of the item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 13.S.no_natural_half_of_one. In the standard model of arithmetic on the natural
numbers, the sentence `∃x (x + x = 1)` fails: no natural number `n` satisfies `n + n = 1`. -/
theorem not_halfOfOneSentence_nat : ¬ HalfOfOneSentence (1 : ℕ) := by
  rintro ⟨n, hn⟩
  omega

end Halbeisen

end S_no_natural_half_of_one

section S_sqrt2_extension_subgroup

/-!
## Halbeisen 13.S.sqrt2_extension_subgroup: the group G and its extension G[√2] inside Ḡ

This item is the chapter's second toy example. It works inside the group Ḡ = (ℝ⁺, ·) of positive reals and
records three facts: the group G = (ℚ⁺, ·) is a subgroup of Ḡ, the set G[√2] of positive reals of the form
p or p · √2 with p ∈ ℚ⁺ is a subgroup of Ḡ, and G[√2] extends G (its domain contains the copy of G). The
glossary renders Ḡ as `PosReal`, the copy of G as the range of `PosRat.toPosReal`, and G[√2] as
`sqrtTwoExtension`. Each claim is a theorem about that named object; "is a subgroup" is the existence of a
`Subgroup PosReal` with the given carrier. No degenerate-case hypothesis or reading choice is needed.

Not formalized: none. The item has no deferred parts.
-/

namespace Halbeisen

/-- Membership in `G[√2]`, read off the underlying real: a positive real lies in the set exactly when
its value is a positive rational `q`, or the product of such a `q` with `√2`. -/
private theorem mem_sqrtTwoExtension_iff (x : PosReal) :
    x ∈ sqrtTwoExtension ↔ ∃ q : ℚ, 0 < q ∧ (x.val = (q : ℝ) ∨ x.val = (q : ℝ) * Real.sqrt 2) := by
  constructor
  · rintro (⟨p, rfl⟩ | ⟨p, rfl⟩)
    · exact ⟨p.val, p.pos, Or.inl (by simp [PosRat.toPosReal_val])⟩
    · exact ⟨p.val, p.pos, Or.inr (by simp [PosReal.val_mul, PosRat.toPosReal_val, PosReal.sqrtTwo_val])⟩
  · rintro ⟨q, hq, h | h⟩
    · exact Set.mem_union_left _ ⟨⟨q, hq⟩, PosReal.ext (by simp [PosRat.toPosReal_val, h])⟩
    · refine Set.mem_union_right _ ⟨⟨q, hq⟩, PosReal.ext ?_⟩
      simp [PosReal.val_mul, PosRat.toPosReal_val, PosReal.sqrtTwo_val, h]

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The image of the group G = (ℚ⁺, ·) under the inclusion
into Ḡ = (ℝ⁺, ·) is a subgroup of Ḡ. -/
theorem posRat_toPosReal_range_isSubgroup :
    ∃ H : Subgroup PosReal, (H : Set PosReal) = Set.range PosRat.toPosReal :=
  ⟨MonoidHom.range PosRat.toPosReal, MonoidHom.coe_range _⟩

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The set G[√2] inside Ḡ is a subgroup of Ḡ. -/
theorem sqrtTwoExtension_isSubgroup :
    ∃ H : Subgroup PosReal, (H : Set PosReal) = sqrtTwoExtension := by
  refine ⟨{ carrier := sqrtTwoExtension, mul_mem' := ?_, one_mem' := ?_, inv_mem' := ?_ }, rfl⟩
  · intro x y hx hy
    rw [mem_sqrtTwoExtension_iff] at hx hy ⊢
    obtain ⟨q, hq, hx⟩ := hx
    obtain ⟨r, hr, hy⟩ := hy
    have hs : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    rw [PosReal.val_mul]
    rcases hx with hx | hx <;> rcases hy with hy | hy <;> rw [hx, hy]
    · exact ⟨q * r, mul_pos hq hr, Or.inl (by push_cast; ring)⟩
    · exact ⟨q * r, mul_pos hq hr, Or.inr (by push_cast; ring)⟩
    · exact ⟨q * r, mul_pos hq hr, Or.inr (by push_cast; ring)⟩
    · exact ⟨2 * q * r, mul_pos (mul_pos two_pos hq) hr,
        Or.inl (by push_cast; linear_combination ((q : ℝ) * r) * hs)⟩
  · exact (mem_sqrtTwoExtension_iff 1).2 ⟨1, one_pos, Or.inl (by simp)⟩
  · intro x hx
    rw [mem_sqrtTwoExtension_iff] at hx ⊢
    obtain ⟨q, hq, hx | hx⟩ := hx
    · refine ⟨q⁻¹, inv_pos.2 hq, Or.inl ?_⟩
      simp [PosReal.val_inv, hx]
    · refine ⟨(2 * q)⁻¹, inv_pos.2 (mul_pos two_pos hq), Or.inr ?_⟩
      have hq0 : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
      have hs : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
      have key : ((q : ℝ) * Real.sqrt 2)⁻¹ = (2 * (q : ℝ))⁻¹ * Real.sqrt 2 := by
        apply inv_eq_of_mul_eq_one_right
        calc (q : ℝ) * Real.sqrt 2 * ((2 * (q : ℝ))⁻¹ * Real.sqrt 2)
            = (Real.sqrt 2 * Real.sqrt 2) * ((q : ℝ) * (2 * (q : ℝ))⁻¹) := by ring
          _ = 1 := by rw [hs]; field_simp
      rw [PosReal.val_inv, hx]
      push_cast
      exact key

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The extension G[√2] contains the copy of G inside Ḡ,
so it extends G. -/
theorem range_toPosReal_subset_sqrtTwoExtension :
    Set.range PosRat.toPosReal ⊆ sqrtTwoExtension := by
  rintro _ ⟨p, rfl⟩
  exact Set.mem_union_left _ ⟨p, rfl⟩

end Halbeisen

end S_sqrt2_extension_subgroup

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch02

/-!
# Halbeisen glossary, Chapter 13: The Idea of Forcing

This file gives the glossary of Chapter 13 for the statements of the chapter's two toy examples of
extending a model. The one definition of the chapter that needs a Lean object is the extension `G[X]`
of the group `G = (ℚ⁺, ·)` by formal symbols `pX`. The file also gives the named objects of the
examples: the group `G`, the group `Ḡ = (ℝ⁺, ·)` with the copy of `G` inside it and the extension
`G[√2]`, and the sentences `∃x (x · x = 2)` and `∃x (x + x = 1)`. The axioms of group theory are those
of the Chapter 2 glossary.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ℕ` is the set of natural numbers ω, and `N = (ℕ, 0, s, +, ·)` is the standard model. The numeral
  `1 := s(0)` is `(1 : ℕ)`.
* `ℚ⁺` and `ℝ⁺` (positive rationals and reals) are the structures `Halbeisen.PosRat` and
  `Halbeisen.PosReal`, each with its multiplicative `CommGroup` instance; these instances are the groups
  `G` and `Ḡ`, which the book introduces as groups. Each is identified with Mathlib's group of positive
  elements `{x // 0 < x}` by a multiplicative equivalence.
* "`𝐌 ⊨ GT`" for a structure with neutral element `e` and operation `∘` is the Chapter 2 glossary's
  `Halbeisen.IsGTModel (∘) e`: the three axioms of group theory of the book (associativity, `e` is a left
  unit, every element has a left inverse). For a Mathlib `Group` it holds with `∘ = *` and `e = 1`
  (`Halbeisen.isGTModel_of_group`).
* A sentence is a Lean predicate on a carrier and the constant the sentence mentions:
  `SqrtTwoSentence` for `∃x (x · x = 2)` and `HalfOfOneSentence` for `∃x (x + x = 1)`. "`𝐌 ⊨ φ`" is that
  proposition, and "`𝐌 ⊭ φ`" its negation.
* `ℚ⁺[X]` is the disjoint union of `ℚ⁺` and the formal symbols: the element `p` of `ℚ⁺` is
  `Halbeisen.PosRatX.plain p` and the symbol `pX` is `Halbeisen.PosRatX.marked p`.
* The operation `*` of `G[X]` is the book's table, and `(pX)⁻¹` is `(1/2 · p⁻¹)X`. On plain elements
  the inverse and the unit are those of `G`, which `G[X]` extends. The unit `plain 1` interprets the
  constant `e` of group theory in `G[X]`.
* `G[X]` carries `Mul`, `One` and `Inv` instances but deliberately no `Group` instance: that `G[X]` is a
  model of group theory is the book's exercise, stated as `IsGTModel (· * ·) (1 : PosRatX)`.
* `ℚ⁺` sits inside `ℝ⁺` through the injective homomorphism `Halbeisen.PosRat.toPosReal`. `G[√2]` is the
  set `Halbeisen.sqrtTwoExtension` of positive reals of the form `p` or `p · √2` with `p ∈ ℚ⁺`. That it,
  and the image of `G`, are subgroups of `Ḡ` are statements, not parts of the definitions.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 13.D.extended_group_gx. The positive rationals ℚ⁺, as a structure with a rational
value and a proof that the value is positive. variant (bridge: `PosRat.mulEquivPositive`). -/
@[ext]
structure PosRat where
  /-- The underlying rational number. -/
  val : ℚ
  /-- The number is positive. -/
  pos : 0 < val

namespace PosRat

/-- Halbeisen 13.D.extended_group_gx. The product of positive rationals, the operation of `G`.
variant. -/
instance : Mul PosRat := ⟨fun p q => ⟨p.val * q.val, mul_pos p.pos q.pos⟩⟩

/-- Halbeisen 13.D.extended_group_gx. The unit of `G`, the positive rational 1. variant. -/
instance : One PosRat := ⟨⟨1, one_pos⟩⟩

/-- Halbeisen 13.D.extended_group_gx. The inverse in `G`, the reciprocal of a positive rational.
variant. -/
instance : Inv PosRat := ⟨fun p => ⟨p.val⁻¹, inv_pos.2 p.pos⟩⟩

/-- Halbeisen 13.D.extended_group_gx. The positive rational 2, the constant of the sentence
`∃x (x · x = 2)` in `G`. new. -/
def two : PosRat := ⟨2, by norm_num⟩

/-- Halbeisen 13.D.extended_group_gx. The positive rational 1/2, used in the inverse of `pX` in
`G[X]`. new. -/
def half : PosRat := ⟨1 / 2, by norm_num⟩

/-- Halbeisen 13.D.extended_group_gx. The underlying rational of a product is the product of the
underlying rationals. variant. -/
@[simp] theorem val_mul (p q : PosRat) : (p * q).val = p.val * q.val := rfl

/-- Halbeisen 13.D.extended_group_gx. The underlying rational of the unit is 1. variant. -/
@[simp] theorem val_one : (1 : PosRat).val = 1 := rfl

/-- Halbeisen 13.D.extended_group_gx. The underlying rational of an inverse is the reciprocal of the
underlying rational. variant. -/
@[simp] theorem val_inv (p : PosRat) : p⁻¹.val = p.val⁻¹ := rfl

/-- Halbeisen 13.D.extended_group_gx. The underlying rational of 2 is 2. new. -/
@[simp] theorem two_val : two.val = 2 := rfl

/-- Halbeisen 13.D.extended_group_gx. The underlying rational of 1/2 is 1/2. new. -/
@[simp] theorem half_val : half.val = 1 / 2 := rfl

/-- Halbeisen 13.D.extended_group_gx. The positive rationals form a commutative group under
multiplication: this is the group `G = (ℚ⁺, ·)`. variant (bridge: `PosRat.mulEquivPositive`). -/
instance : CommGroup PosRat where
  mul_assoc a b c := PosRat.ext (by simp only [val_mul, mul_assoc])
  one_mul a := PosRat.ext (by simp only [val_mul, val_one, one_mul])
  mul_one a := PosRat.ext (by simp only [val_mul, val_one, mul_one])
  inv_mul_cancel a := PosRat.ext (by
    simp only [val_mul, val_inv, val_one]
    exact inv_mul_cancel₀ a.pos.ne')
  mul_comm a b := PosRat.ext (by simp only [val_mul, mul_comm])

/-- Halbeisen 13.D.extended_group_gx. Bridge: the group `G` is Mathlib's multiplicative group of
positive rationals `{x : ℚ // 0 < x}`, by the equivalence sending `p` to its value. variant. -/
def mulEquivPositive : PosRat ≃* {x : ℚ // 0 < x} where
  toFun p := ⟨p.val, p.pos⟩
  invFun x := ⟨x.1, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl

end PosRat

/-- Halbeisen 13.D.extended_group_gx. The set ℚ⁺[X], the disjoint union of the positive rationals
(`plain p` is `p`) and their formal symbols (`marked p` is `pX`). new. -/
inductive PosRatX where
  /-- The element `p` of `ℚ⁺`. -/
  | plain : PosRat → PosRatX
  /-- The formal symbol `pX`. -/
  | marked : PosRat → PosRatX

namespace PosRatX

/-- Halbeisen 13.D.extended_group_gx. The operation `*` of `G[X]`: `p * q = p·q`, `p * qX = (p·q)X`,
`pX * q = (p·q)X` and `pX * qX = 2·p·q`. new. -/
instance : Mul PosRatX where
  mul a b := match a, b with
    | plain p, plain q => plain (p * q)
    | plain p, marked q => marked (p * q)
    | marked p, plain q => marked (p * q)
    | marked p, marked q => plain (PosRat.two * p * q)

/-- Halbeisen 13.D.extended_group_gx. The inverse in `G[X]`: `(pX)⁻¹ = (1/2 · p⁻¹)X`, and on a plain
element the inverse of `G`. new. -/
instance : Inv PosRatX where
  inv a := match a with
    | plain p => plain p⁻¹
    | marked p => marked (PosRat.half * p⁻¹)

/-- Halbeisen 13.D.extended_group_gx. The unit of `G[X]` is the plain element 1, the unit of `G`. new. -/
instance : One PosRatX := ⟨plain 1⟩

/-- Halbeisen 13.D.extended_group_gx. The product of two plain elements is plain. new. -/
@[simp] theorem plain_mul_plain (p q : PosRat) : plain p * plain q = plain (p * q) := rfl

/-- Halbeisen 13.D.extended_group_gx. The product `p * qX` is `(p·q)X`. new. -/
@[simp] theorem plain_mul_marked (p q : PosRat) : plain p * marked q = marked (p * q) := rfl

/-- Halbeisen 13.D.extended_group_gx. The product `pX * q` is `(p·q)X`. new. -/
@[simp] theorem marked_mul_plain (p q : PosRat) : marked p * plain q = marked (p * q) := rfl

/-- Halbeisen 13.D.extended_group_gx. The product `pX * qX` is the plain element `2·p·q`. new. -/
@[simp] theorem marked_mul_marked (p q : PosRat) :
    marked p * marked q = plain (PosRat.two * p * q) := rfl

/-- Halbeisen 13.D.extended_group_gx. The inverse of a plain element is its inverse in `ℚ⁺`. new. -/
@[simp] theorem inv_plain (p : PosRat) : (plain p)⁻¹ = plain p⁻¹ := rfl

/-- Halbeisen 13.D.extended_group_gx. The inverse of `pX` is `(1/2 · p⁻¹)X`. new. -/
@[simp] theorem inv_marked (p : PosRat) : (marked p)⁻¹ = marked (PosRat.half * p⁻¹) := rfl

/-- Halbeisen 13.D.extended_group_gx. The unit of `G[X]` is the plain element 1. new. -/
@[simp] theorem one_def : (1 : PosRatX) = plain 1 := rfl

/-- Halbeisen 13.D.extended_group_gx. The embedding of `ℚ⁺` into `ℚ⁺[X]` is injective. new. -/
theorem plain_injective : Function.Injective plain := fun _ _ h => PosRatX.plain.inj h

/-- Halbeisen 13.D.extended_group_gx. The map `p ↦ pX` is injective. new. -/
theorem marked_injective : Function.Injective marked := fun _ _ h => PosRatX.marked.inj h

/-- Halbeisen 13.D.extended_group_gx. No element of `ℚ⁺` equals a formal symbol `qX`. new. -/
theorem plain_ne_marked (p q : PosRat) : plain p ≠ marked q := fun h => by cases h

/-- Halbeisen 13.D.extended_group_gx. The product `1X * 1X` is the plain element 2. new. -/
theorem one_X_mul_one_X : marked (1 : PosRat) * marked (1 : PosRat) = plain PosRat.two := by
  simp only [marked_mul_marked, plain.injEq]
  apply PosRat.ext
  simp only [PosRat.two_val, mul_one]

end PosRatX

/-- Halbeisen 13.D.extended_group_gx. The sentence `φ ≡ ∃x (x · x = 2)`, read in a structure with
multiplication on `M` and with the element `two` interpreting the numeral 2. new. -/
def SqrtTwoSentence {M : Type u} [Mul M] (two : M) : Prop := ∃ x : M, x * x = two

/-- Halbeisen 13.D.extended_group_gx. The sentence `ψ ≡ ∃x (x + x = 1)`, read in a structure with
addition on `M` and with the element `one` interpreting the numeral 1. new. -/
def HalfOfOneSentence {M : Type u} [Add M] (one : M) : Prop := ∃ x : M, x + x = one

/-- Halbeisen 13.D.extended_group_gx. The positive reals ℝ⁺, as a structure with a real value and a
proof that the value is positive. variant (bridge: `PosReal.mulEquivPositive`). -/
@[ext]
structure PosReal where
  /-- The underlying real number. -/
  val : ℝ
  /-- The number is positive. -/
  pos : 0 < val

namespace PosReal

/-- Halbeisen 13.D.extended_group_gx. The product of positive reals, the operation of `Ḡ`.
variant. -/
instance : Mul PosReal := ⟨fun x y => ⟨x.val * y.val, mul_pos x.pos y.pos⟩⟩

/-- Halbeisen 13.D.extended_group_gx. The unit of `Ḡ`, the positive real 1. variant. -/
instance : One PosReal := ⟨⟨1, one_pos⟩⟩

/-- Halbeisen 13.D.extended_group_gx. The inverse in `Ḡ`, the reciprocal of a positive real.
variant. -/
noncomputable instance : Inv PosReal := ⟨fun x => ⟨x.val⁻¹, inv_pos.2 x.pos⟩⟩

/-- Halbeisen 13.D.extended_group_gx. The underlying real of a product is the product of the
underlying reals. variant. -/
@[simp] theorem val_mul (x y : PosReal) : (x * y).val = x.val * y.val := rfl

/-- Halbeisen 13.D.extended_group_gx. The underlying real of the unit is 1. variant. -/
@[simp] theorem val_one : (1 : PosReal).val = 1 := rfl

/-- Halbeisen 13.D.extended_group_gx. The underlying real of an inverse is the reciprocal of the
underlying real. variant. -/
@[simp] theorem val_inv (x : PosReal) : x⁻¹.val = x.val⁻¹ := rfl

/-- Halbeisen 13.D.extended_group_gx. The positive reals form a commutative group under
multiplication: this is the group `Ḡ = (ℝ⁺, ·)`. variant (bridge: `PosReal.mulEquivPositive`). -/
noncomputable instance : CommGroup PosReal where
  mul_assoc a b c := PosReal.ext (by simp only [val_mul, mul_assoc])
  one_mul a := PosReal.ext (by simp only [val_mul, val_one, one_mul])
  mul_one a := PosReal.ext (by simp only [val_mul, val_one, mul_one])
  inv_mul_cancel a := PosReal.ext (by
    simp only [val_mul, val_inv, val_one]
    exact inv_mul_cancel₀ a.pos.ne')
  mul_comm a b := PosReal.ext (by simp only [val_mul, mul_comm])

/-- Halbeisen 13.D.extended_group_gx. Bridge: the group `Ḡ` is Mathlib's multiplicative group of
positive reals `{x : ℝ // 0 < x}`, by the equivalence sending `x` to its value. variant. -/
noncomputable def mulEquivPositive : PosReal ≃* {x : ℝ // 0 < x} where
  toFun x := ⟨x.val, x.pos⟩
  invFun x := ⟨x.1, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl

/-- Halbeisen 13.D.extended_group_gx. The positive real `√2`. new. -/
noncomputable def sqrtTwo : PosReal := ⟨Real.sqrt 2, Real.sqrt_pos.2 (by norm_num)⟩

/-- Halbeisen 13.D.extended_group_gx. The underlying real of `√2` is `√2`. new. -/
@[simp] theorem sqrtTwo_val : sqrtTwo.val = Real.sqrt 2 := rfl

end PosReal

/-- Halbeisen 13.D.extended_group_gx. The inclusion of `ℚ⁺` into `ℝ⁺`, a group homomorphism from `G`
to `Ḡ`; its image is the copy of `G` inside `Ḡ`. new. -/
def PosRat.toPosReal : PosRat →* PosReal where
  toFun p := ⟨(p.val : ℝ), Rat.cast_pos.2 p.pos⟩
  map_one' := PosReal.ext (by simp only [PosReal.val_one, PosRat.val_one, Rat.cast_one])
  map_mul' p q := PosReal.ext (by simp only [PosReal.val_mul, PosRat.val_mul, Rat.cast_mul])

/-- Halbeisen 13.D.extended_group_gx. The underlying real of the image of `p` is the value of `p`
cast to `ℝ`. new. -/
@[simp] theorem PosRat.toPosReal_val (p : PosRat) : (PosRat.toPosReal p).val = (p.val : ℝ) := rfl

/-- Halbeisen 13.D.extended_group_gx. The inclusion of `ℚ⁺` into `ℝ⁺` is injective. new. -/
theorem PosRat.toPosReal_injective : Function.Injective PosRat.toPosReal := by
  intro p q h
  have h' := congrArg PosReal.val h
  simp only [PosRat.toPosReal_val, Rat.cast_inj] at h'
  exact PosRat.ext h'

/-- Halbeisen 13.D.extended_group_gx. The set `G[√2]` inside `Ḡ = (ℝ⁺, ·)`, with domain
`ℚ⁺ ∪ {p·√2 : p ∈ ℚ⁺}`: the images of positive rationals together with their products by `√2`.
new. -/
noncomputable def sqrtTwoExtension : Set PosReal :=
  Set.range PosRat.toPosReal ∪ Set.range fun p : PosRat => PosRat.toPosReal p * PosReal.sqrtTwo

end Halbeisen

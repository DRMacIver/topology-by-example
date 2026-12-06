/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.6: images of sets under class functions

The item says that for a class function `F` and a set `A`, the collection of all values `F x` with
`x` a member of `A` is itself a set. Class functions are total maps `ZFSet.{u} → ZFSet.{u}` (glossary
convention, R18), and the claim is stated on pure sets for every such map and every set. The book's
proof obtains a set containing the image by Replacement and then cuts it down by Separation; the
statement here is the image-is-a-set form, with the existence of the set `B` whose members are exactly
the values. Mathlib's `ZFSet.image` only covers definable functions, so the proof works on the
underlying pre-sets: each class function is replaced by a pre-set-level function that picks a
representative of its value, and Mathlib's pre-set image of a representative of `A` is taken as `B`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- A pre-set representing the value of `F` at the set represented by `p`, chosen by `Quotient.out`.
It is the function that Replacement is applied to, so it must respect the equivalence of pre-sets. -/
private noncomputable def imgPSet (F : ZFSet.{u} → ZFSet.{u}) (p : PSet.{u}) : PSet.{u} :=
  (F (ZFSet.mk p)).out

/-- Two pre-sets are equivalent exactly when their classes in `ZFSet` coincide. -/
private theorem mk_eq_iff_equiv (q p : PSet.{u}) : ZFSet.mk q = ZFSet.mk p ↔ PSet.Equiv q p :=
  Quotient.eq_iff_equiv

/-- Equivalent pre-sets have equivalent images under `imgPSet F`. -/
private theorem imgPSet_respects (F : ZFSet.{u} → ZFSet.{u}) (x y : PSet.{u})
    (h : PSet.Equiv x y) : PSet.Equiv (imgPSet F x) (imgPSet F y) := by
  have hxy : ZFSet.mk x = ZFSet.mk y := (mk_eq_iff_equiv x y).mpr h
  have e : imgPSet F x = imgPSet F y := by
    unfold imgPSet
    rw [hxy]
  exact e ▸ Setoid.refl (imgPSet F y)

/-- The membership of a pre-set `q` in the image `imgPSet F` of `z` says exactly that `F` sends
the set of `z` to the set of `q`. -/
private theorem equiv_imgPSet_iff (F : ZFSet.{u} → ZFSet.{u}) (q z : PSet.{u}) :
    PSet.Equiv q (imgPSet F z) ↔ ZFSet.mk q = F (ZFSet.mk z) := by
  rw [← mk_eq_iff_equiv]
  unfold imgPSet
  rw [ZFSet.mk_out]

/-- Halbeisen 3.6. For every class function `F` and every set `A`, there is a set whose members are
exactly the values `F x` for `x` a member of `A`. -/
theorem image_of_set_under_classFunction_is_set (F : ZFSet.{u} → ZFSet.{u}) (A : ZFSet.{u}) :
    ∃ B : ZFSet.{u}, ∀ y : ZFSet.{u}, y ∈ B ↔ ∃ x ∈ A, F x = y := by
  obtain ⟨a, rfl⟩ : ∃ a : PSet.{u}, ZFSet.mk a = A := ⟨A.out, ZFSet.mk_out A⟩
  refine ⟨ZFSet.mk (PSet.image (imgPSet F) a), fun y => ?_⟩
  obtain ⟨q, rfl⟩ : ∃ q : PSet.{u}, ZFSet.mk q = y := ⟨y.out, ZFSet.mk_out y⟩
  rw [ZFSet.mk_mem_iff, PSet.mem_image (imgPSet_respects F)]
  constructor
  · rintro ⟨z, hz, hq⟩
    exact ⟨ZFSet.mk z, ZFSet.mk_mem_iff.mpr hz, ((equiv_imgPSet_iff F q z).mp hq).symm⟩
  · rintro ⟨x, hx, hF⟩
    obtain ⟨z, rfl⟩ : ∃ z : PSet.{u}, ZFSet.mk z = x := ⟨x.out, ZFSet.mk_out x⟩
    exact ⟨z, ZFSet.mk_mem_iff.mp hx, (equiv_imgPSet_iff F q z).mpr hF.symm⟩

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Permutation

/-!
# A two-sheeted permutation lift of the first pair

Doubling the letters, let the first involution interchange the copies
of just two fixed letters. The two flips occur on the same cycle of
the product. This gives a permutation representation of the first
triangle group and a sign on the stabilizer of one letter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

open Letters Signature

/-- The two lifts of each of the seventeen letters. -/
abbrev Double := Fin 17 × Bool

/-- Flip the bit at two fixed letters of the involution. -/
@[expose] def flipped (p : Double) : Double :=
  (a p.1, if p.1 = 1 ∨ p.1 = 2 then !p.2 else p.2)

/-- The lifted first generator. -/
@[expose] def firstFlip : Perm Double where
  toFun := flipped
  invFun := flipped
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The lifted seventeen-cycle. -/
@[expose] def secondFlip : Perm Double where
  toFun p := (b p.1, p.2)
  invFun p := (b⁻¹ p.1, p.2)
  left_inv := by decide +kernel
  right_inv := by decide +kernel

theorem exists_flip : ∃ f : first.D →* Perm Double,
    f (first.rot 0) = firstFlip ∧ f (first.rot 1) = secondFlip := by
  apply first.exists_hom
  · change firstFlip ^ 2 = 1
    apply Equiv.ext
    decide +kernel
  · change secondFlip ^ 17 = 1
    apply Equiv.ext
    decide +kernel
  · change (firstFlip * secondFlip) ^ 55 = 1
    apply Equiv.ext
    decide +kernel

/-- The lifted permutation homomorphism. -/
def flipLabel := exists_flip.choose

theorem flip_left : flipLabel (first.rot 0) = firstFlip := exists_flip.choose_spec.1

theorem flip_right : flipLabel (first.rot 1) = secondFlip := exists_flip.choose_spec.2

theorem forget (x : first.D) (p : Double) :
    (flipLabel x p).1 = first_realizes.hom x p.1 := by
  let H : Subgroup first.D := {
    carrier := {z | ∀ q : Double, (flipLabel z q).1 = first_realizes.hom z q.1}
    one_mem' := by simp
    mul_mem' := by
      intro u v hu hv q
      rw [map_mul, map_mul, Perm.mul_apply, Perm.mul_apply, hu, hv]
    inv_mem' := by
      intro u hu q
      rw [map_inv, map_inv, eq_comm, Perm.inv_eq_iff_eq, ← hu]
      simp }
  have h₀ : first.rot 0 ∈ H := by
    intro q
    rw [flip_left, Realizes.left]
    rfl
  have h₁ : first.rot 1 ∈ H := by
    intro q
    rw [flip_right, Realizes.right]
    rfl
  exact (show x ∈ H by rw [first.generated h₀ h₁]; exact mem_top _) p

/-- The first projection on the fibre product, restricted to K. -/
@[expose] def firstCoord : K →* first.D :=
  (fibre.left first_realizes.hom second_realizes.hom).comp K.subtype

theorem over_one (x : K) (b : Bool) : (flipLabel (firstCoord x) (1, b)).1 = 1 :=
  (forget _ _).trans x.property

/-- The sign recording whether the two lifts of letter one are exchanged. -/
@[expose] def signValue (x : K) : ℤˣ :=
  if (flipLabel (firstCoord x) (1, false)).2 then -1 else 1

private theorem bit (x : K) (b : Bool) :
    (if (flipLabel (firstCoord x) (1, b)).2 then (-1 : ℤˣ) else 1) =
      signValue x * (if b then -1 else 1) := by
  cases b
  · exact (mul_one _).symm
  · have he : (flipLabel (firstCoord x) (1, true)).2 ≠
        (flipLabel (firstCoord x) (1, false)).2 := by
      intro eq
      have hs := (flipLabel (firstCoord x)).injective
        (Prod.ext ((over_one _ _).trans (over_one _ _).symm) eq)
      exact (by decide : true ≠ false) (congrArg Prod.snd hs)
    unfold signValue
    revert he
    generalize (flipLabel (firstCoord x) (1, true)).2 = r
    generalize (flipLabel (firstCoord x) (1, false)).2 = s
    revert r s
    decide

/-- The double cover character of the stabilizer. -/
@[expose] def character : K →* ℤˣ where
  toFun := signValue
  map_one' := by simp [signValue]
  map_mul' x y := by
    unfold signValue
    rw [map_mul, map_mul, Perm.mul_apply]
    have hh : flipLabel (firstCoord y) (1, false) =
        (1, (flipLabel (firstCoord y) (1, false)).2) := Prod.ext (over_one y _) rfl
    conv_lhs => rw [hh]
    exact bit _ _

theorem character_apply (x : K) : character x = signValue x := rfl

end PermutedPower

end TopologyByExample.TriangleGroups

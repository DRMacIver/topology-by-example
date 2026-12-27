/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Coefficients
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.NormNum

/-!
# The dyadic rationals modulo the integers

Doubling on the dyadic rationals is bijective. Modulo the
integers it is surjective and every element is eventually
killed by repeated doubling.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace DyadicQuotient

/-- The rationals with a power of two as a denominator. -/
def dyadics : AddSubgroup ℚ where
  carrier := {x | ∃ n : ℕ, ∃ z : ℤ, (2 : ℚ) ^ n * x = z}
  zero_mem' := ⟨0, 0, by simp⟩
  add_mem' := by
    rintro x y ⟨n, z, hz⟩ ⟨m, w, hw⟩
    refine ⟨n + m, 2 ^ m * z + 2 ^ n * w, ?_⟩
    rw [pow_add, mul_add, mul_assoc _ _ y, hw, mul_comm ((2 : ℚ) ^ n) (2 ^ m),
      mul_assoc, hz]
    simp
  neg_mem' := by
    rintro x ⟨n, z, hz⟩
    exact ⟨n, -z, by rw [mul_neg, hz, Int.cast_neg]⟩

/-- The intermediate group. -/
abbrev Middle := ↥dyadics

/-- Integer inclusion. -/
def integral : ℤ →+ Middle where
  toFun z := ⟨z, 0, z, by simp⟩
  map_zero' := Subtype.ext Int.cast_zero
  map_add' _ _ := Subtype.ext (Int.cast_add _ _)

/-- The dyadic torsion group. -/
abbrev Torsion := Middle ⧸ integral.range

/-- Reduction modulo integers. -/
def reduce : Middle →+ Torsion := QuotientAddGroup.mk' integral.range

theorem sequence : Coefficients integral reduce where
  inj _ _ h := Int.cast_injective (α := ℚ) (congrArg Subtype.val h)
  onto := QuotientAddGroup.mk'_surjective _
  kernel x := QuotientAddGroup.eq_zero_iff x

theorem doubling : Bijective (fun x : Middle ↦ x + x) := by
  have h (x : Middle) : (2 : ℚ) * x.val = (x + x).val := two_mul _
  constructor
  · intro x y e
    apply Subtype.ext
    apply mul_left_cancel₀ (show (2 : ℚ) ≠ 0 by norm_num)
    rw [h, h]
    exact congrArg Subtype.val e
  · intro x
    obtain ⟨n, z, hz⟩ := x.property
    have hd : (2 : ℚ) * (x.val / 2) = x.val := mul_div_cancel₀ _ (by norm_num)
    let y : Middle := ⟨x.val / 2, n + 1, z, by rw [pow_succ, mul_assoc, hd, hz]⟩
    exact ⟨y, Subtype.ext ((h y).symm.trans hd)⟩

theorem double_onto : Surjective (fun x : Torsion ↦ x + x) := by
  intro x
  obtain ⟨y, rfl⟩ := sequence.onto x
  obtain ⟨z, rfl⟩ := doubling.surjective y
  exact ⟨reduce z, (map_add reduce _ _).symm⟩

theorem bounded (x : Torsion) : ∃ n : ℕ, (2 : ℕ) ^ n • x = 0 := by
  obtain ⟨y, rfl⟩ := sequence.onto x
  obtain ⟨n, z, hz⟩ := y.property
  have he : (2 : ℕ) ^ n • y = integral z := by
    apply Subtype.ext
    change (2 : ℕ) ^ n • y.val = (z : ℚ)
    rw [nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat, hz]
  exact ⟨n, by rw [← map_nsmul, he, sequence.zero]⟩

end DyadicQuotient

end TopologyByExample.CellLike

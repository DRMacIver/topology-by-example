/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Ring.Rat
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Tactic.Ring

/-!
# The dyadic affine group of the rationals

The maps `x ↦ 2 ^ k * x + q` of `ℚ`, for `k : ℤ` and `q : ℚ`, form a group under composition
(`TopologyByExample.BSAspherical.Aff`). It receives the Baumslag–Solitar group `BS(1, 2)`
(`t ↦ (x ↦ 2x)`, `a ↦ (x ↦ x + 1)`), and, unlike a presented group, it has decidable
equality that the kernel can evaluate, so edge labellings with values in it can be checked by
computation. A nonzero translation has infinite order (`Aff.not_isOfFinOrder_translation`).

The powers of two are computed by `TopologyByExample.BSAspherical.pow2`, which agrees with
`zpow` (`pow2_eq_zpow`) but evaluates in the kernel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.BSAspherical

/-- `2 ^ k` in `ℚ`, by cases on the sign of `k`. -/
def pow2 : ℤ → ℚ
  | .ofNat n => ((2 ^ n : ℕ) : ℚ)
  | .negSucc n => mkRat 1 (2 ^ (n + 1))

theorem pow2_eq_zpow (k : ℤ) : pow2 k = (2 : ℚ) ^ k := by
  cases k with
  | ofNat n => simp [pow2]
  | negSucc n =>
    rw [pow2, zpow_negSucc, Rat.mkRat_eq_div]
    push_cast
    ring

theorem pow2_add (a b : ℤ) : pow2 (a + b) = pow2 a * pow2 b := by
  simp only [pow2_eq_zpow]
  exact zpow_add₀ two_ne_zero a b

theorem pow2_zero : pow2 0 = 1 := by simp [pow2_eq_zpow]

/-- The affine map `x ↦ 2 ^ k * x + q` of `ℚ`. -/
@[ext]
structure Aff where
  /-- The exponent of the dilation factor. -/
  k : ℤ
  /-- The translation part. -/
  q : ℚ
  deriving DecidableEq

namespace Aff

instance : Mul Aff := ⟨fun a b ↦ ⟨a.k + b.k, a.q + pow2 a.k * b.q⟩⟩

instance : One Aff := ⟨⟨0, 0⟩⟩

instance : Inv Aff := ⟨fun a ↦ ⟨-a.k, -(pow2 (-a.k) * a.q)⟩⟩

theorem mul_def (a b : Aff) : a * b = ⟨a.k + b.k, a.q + pow2 a.k * b.q⟩ := rfl

theorem one_def : (1 : Aff) = ⟨0, 0⟩ := rfl

theorem inv_def (a : Aff) : a⁻¹ = ⟨-a.k, -(pow2 (-a.k) * a.q)⟩ := rfl

instance : Group Aff where
  mul_assoc a b c := by
    simp only [mul_def, Aff.mk.injEq, pow2_add]
    constructor <;> ring
  one_mul a := by simp [mul_def, one_def, pow2_zero]
  mul_one a := by simp [mul_def, one_def]
  inv_mul_cancel a := by
    simp only [mul_def, inv_def, one_def, Aff.mk.injEq]
    constructor
    · ring
    · ring

/-- The translation `x ↦ x + q`. -/
def translation (q : ℚ) : Aff := ⟨0, q⟩

theorem translation_pow (q : ℚ) (n : ℕ) : translation q ^ n = translation (n * q) := by
  induction n with
  | zero => simp [translation, one_def]
  | succ n ih =>
    rw [pow_succ, ih, translation, translation, translation, mul_def]
    simp [pow2_zero]
    ring

/-- A nonzero translation has infinite order. -/
theorem not_isOfFinOrder_translation {q : ℚ} (hq : q ≠ 0) : ¬ IsOfFinOrder (translation q) := by
  rw [isOfFinOrder_iff_pow_eq_one]
  rintro ⟨n, hn, h⟩
  rw [translation_pow, translation, one_def, Aff.mk.injEq] at h
  have : (n : ℚ) * q = 0 := h.2
  rcases mul_eq_zero.mp this with h0 | h0
  · exact (Nat.cast_ne_zero.mpr hn.ne') h0
  · exact hq h0

end Aff

end TopologyByExample.BSAspherical

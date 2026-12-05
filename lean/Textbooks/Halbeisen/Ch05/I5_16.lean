/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.16: absorption of a lower power of omega into a higher one

For ordinals `α₀ > α₁` and ordinals `k₀`, `k₁` lying strictly between `0` and `ω`, the sum
`ω^α₁ · k₁ + ω^α₀ · k₀` equals `ω^α₀ · k₀`. The exponentiation is Mathlib's ordinal power
`Ordinal.omega0 ^ _`, whose base `ω` is non-zero, so the convention for base `0` recorded in the
chapter's dropped conditions does not arise. The coefficients `k₀`, `k₁` are kept as ordinals, as in
the book's statement, rather than being replaced by natural numbers. Nothing is dropped and no
hypothesis is added.

The proof writes `α₀` as `α₁ + γ` with `γ = α₀ - α₁ ≠ 0`, so that `ω^α₀ = ω^α₁ · ω^γ`. Distributivity
then reduces the claim to `k₁ + ω^γ · k₀ = ω^γ · k₀`, which holds because `k₁` is below `ω^γ`, and
`ω^γ · k₀` is at least `ω^γ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.16. If `α₁ < α₀` and `k₀`, `k₁` are ordinals with `0 < k < ω`, then
`ω^α₁ · k₁ + ω^α₀ · k₀ = ω^α₀ · k₀`. -/
theorem omega_pow_mul_add_eq_of_lt {α₀ α₁ k₀ k₁ : Ordinal.{u}} (hα : α₁ < α₀)
    (hk₀ : 0 < k₀ ∧ k₀ < Ordinal.omega0) (hk₁ : 0 < k₁ ∧ k₁ < Ordinal.omega0) :
    Ordinal.omega0 ^ α₁ * k₁ + Ordinal.omega0 ^ α₀ * k₀ = Ordinal.omega0 ^ α₀ * k₀ := by
  have hle : α₁ ≤ α₀ := hα.le
  have hsplit : Ordinal.omega0 ^ α₀ = Ordinal.omega0 ^ α₁ * Ordinal.omega0 ^ (α₀ - α₁) := by
    rw [← Ordinal.opow_add, Ordinal.add_sub_cancel_of_le hle]
  have hγ : α₀ - α₁ ≠ 0 := by
    intro h
    have h' := Ordinal.add_sub_cancel_of_le hle
    rw [h, add_zero] at h'
    exact (ne_of_lt hα) h'
  have hω : Ordinal.omega0 ≤ Ordinal.omega0 ^ (α₀ - α₁) := by
    calc Ordinal.omega0 = Ordinal.omega0 ^ (1 : Ordinal.{u}) := (Ordinal.opow_one _).symm
      _ ≤ Ordinal.omega0 ^ (α₀ - α₁) :=
        Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.one_le_iff_ne_zero.2 hγ)
  have hk₁ω : k₁ < Ordinal.omega0 ^ (α₀ - α₁) := lt_of_lt_of_le hk₁.2 hω
  have hpow : Ordinal.omega0 ^ (α₀ - α₁) ≤ Ordinal.omega0 ^ (α₀ - α₁) * k₀ := by
    exact Ordinal.le_mul_left _ hk₀.1
  have habs : k₁ + Ordinal.omega0 ^ (α₀ - α₁) * k₀ = Ordinal.omega0 ^ (α₀ - α₁) * k₀ :=
    Ordinal.add_of_omega0_opow_le hk₁ω hpow
  rw [hsplit, mul_assoc, ← mul_add, habs]

end Halbeisen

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

The book's proof uses distributivity and the fact that `k₁ + ω = ω`; it is not formalized here and
the proof is deferred to a later stage.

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
  sorry

end Halbeisen

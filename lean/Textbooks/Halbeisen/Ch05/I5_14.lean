/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.14: the leading decomposition of an infinite ordinal

Every ordinal `α ≥ ω` can be written as `ω ^ α₀ · k + α'`, where `k` is a positive natural number and
the remainder `α'` is below `ω ^ α₀`. The two theorems below state this existence claim and the
claim that the exponent, the coefficient and the remainder are determined by `α`. Ordinal
exponentiation and multiplication are Mathlib's, with base `Ordinal.omega0`; the coefficient `k` is
a natural number cast to an ordinal, as in the book. The book's hypothesis `α ≥ ω` is carried by
both theorems.

Nothing is dropped and no hypothesis is added. The book's proof rests on its Lemma 5.13, which is
not formalized here; the statements do not depend on it. The uniqueness claim is stated in full,
although the book leaves its verification to the reader.

No claim is deferred from this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.14. Every ordinal `α ≥ ω` is `ω ^ α₀ · k + α'` for some positive natural number `k`
and some ordinals `α₀` and `α'` with `α' < ω ^ α₀`. -/
theorem exists_omega_pow_mul_add_of_omega_le {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    ∃ (k : ℕ) (α₀ α' : Ordinal.{u}), 0 < k ∧ α' < Ordinal.omega0 ^ α₀ ∧
      α = Ordinal.omega0 ^ α₀ * (k : Ordinal.{u}) + α' := by
  sorry

/-- Halbeisen 5.14. For an ordinal `α ≥ ω`, the positive natural number `k`, the ordinal `α₀` and
the remainder `α'` in a decomposition `α = ω ^ α₀ · k + α'` with `α' < ω ^ α₀` are determined by
`α`: any two such decompositions agree in all three. -/
theorem omega_pow_mul_add_decomposition_unique {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α)
    {k₁ k₂ : ℕ} {α₁ α₂ β₁ β₂ : Ordinal.{u}} (hk₁ : 0 < k₁) (hk₂ : 0 < k₂)
    (hβ₁ : β₁ < Ordinal.omega0 ^ α₁) (hβ₂ : β₂ < Ordinal.omega0 ^ α₂)
    (h₁ : α = Ordinal.omega0 ^ α₁ * (k₁ : Ordinal.{u}) + β₁)
    (h₂ : α = Ordinal.omega0 ^ α₂ * (k₂ : Ordinal.{u}) + β₂) :
    k₁ = k₂ ∧ α₁ = α₂ ∧ β₁ = β₂ := by
  sorry

end Halbeisen

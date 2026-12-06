/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05
import Halbeisen.Ch05.I5_13

/-!
# Halbeisen 5.14: the leading decomposition of an infinite ordinal

Every ordinal `α ≥ ω` can be written as `ω ^ α₀ · k + α'`, where `k` is a positive natural number and
the remainder `α'` is below `ω ^ α₀`. The two theorems below state this existence claim and the
claim that the exponent, the coefficient and the remainder are determined by `α`. Ordinal
exponentiation and multiplication are Mathlib's, with base `Ordinal.omega0`; the coefficient `k` is
a natural number cast to an ordinal, as in the book. The book's hypothesis `α ≥ ω` is carried by
both theorems.

Nothing is dropped and no hypothesis is added. The exponent `α₀` is the one given by Halbeisen 5.13
(`Halbeisen.Ch05.I5_13`), which the proofs use. The uniqueness claim is stated in full, and its
verification is given here as well.

No claim is deferred from this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- In a decomposition `α = ω ^ e · k + β` with `k ≥ 1` and `β < ω ^ e`, the exponent `e` is the
one of Halbeisen 5.13: `ω ^ e ≤ α < ω ^ (e + 1)`. -/
private theorem decomp_bounds {α e β : Ordinal.{u}} {k : ℕ} (hk : 0 < k)
    (hβ : β < Ordinal.omega0 ^ e) (h : α = Ordinal.omega0 ^ e * (k : Ordinal.{u}) + β) :
    Ordinal.omega0 ^ e ≤ α ∧ α < Ordinal.omega0 ^ (e + 1) := by
  constructor
  · have h1 : Ordinal.omega0 ^ e * 1 ≤ Ordinal.omega0 ^ e * (k : Ordinal.{u}) :=
      mul_le_mul_right (Nat.one_le_cast.2 hk) _
    rw [mul_one] at h1
    rw [h]
    exact h1.trans (le_add_of_nonneg_right zero_le)
  · have hk1 : (k : Ordinal.{u}) + 1 ≤ Ordinal.omega0 := by
      rw [← Nat.cast_succ]
      exact (Ordinal.natCast_lt_omega0 _).le
    have hle : Ordinal.omega0 ^ e * ((k : Ordinal.{u}) + 1) ≤
        Ordinal.omega0 ^ e * Ordinal.omega0 := mul_le_mul_right hk1 _
    have hw : Ordinal.omega0 ^ e * Ordinal.omega0 = Ordinal.omega0 ^ (e + 1) :=
      (Ordinal.opow_add_one _ _).symm
    calc α = Ordinal.omega0 ^ e * (k : Ordinal.{u}) + β := h
      _ < Ordinal.omega0 ^ e * (k : Ordinal.{u}) + Ordinal.omega0 ^ e :=
          (add_lt_add_iff_left _).2 hβ
      _ = Ordinal.omega0 ^ e * ((k : Ordinal.{u}) + 1) := (mul_add_one _ _).symm
      _ ≤ Ordinal.omega0 ^ e * Ordinal.omega0 := hle
      _ = Ordinal.omega0 ^ (e + 1) := hw

/-- If `β₂ < b` and `b · k₁ + β₁ = b · k₂ + β₂`, then `k₁ ≤ k₂`. -/
private theorem nat_le_of_decomp {b β₁ β₂ : Ordinal.{u}} {k₁ k₂ : ℕ} (hβ : β₂ < b)
    (h : b * (k₁ : Ordinal.{u}) + β₁ = b * (k₂ : Ordinal.{u}) + β₂) : k₁ ≤ k₂ := by
  by_contra hlt
  have h1 : (k₂ : Ordinal.{u}) + 1 ≤ (k₁ : Ordinal.{u}) := by
    rw [← Nat.cast_succ]
    exact_mod_cast Nat.succ_le_of_lt (not_le.1 hlt)
  have h2 : b * ((k₂ : Ordinal.{u}) + 1) ≤ b * (k₁ : Ordinal.{u}) := mul_le_mul_right h1 _
  have h3 : b * (k₂ : Ordinal.{u}) + β₂ < b * ((k₂ : Ordinal.{u}) + 1) := by
    rw [mul_add_one]
    exact (add_lt_add_iff_left _).2 hβ
  have h4 : b * (k₁ : Ordinal.{u}) ≤ b * (k₁ : Ordinal.{u}) + β₁ :=
    le_add_of_nonneg_right zero_le
  exact lt_irrefl _ (h3.trans_le (h2.trans (h4.trans_eq h)))

/-- Halbeisen 5.14. Every ordinal `α ≥ ω` is `ω ^ α₀ · k + α'` for some positive natural number `k`
and some ordinals `α₀` and `α'` with `α' < ω ^ α₀`. -/
theorem exists_omega_pow_mul_add_of_omega_le {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    ∃ (k : ℕ) (α₀ α' : Ordinal.{u}), 0 < k ∧ α' < Ordinal.omega0 ^ α₀ ∧
      α = Ordinal.omega0 ^ α₀ * (k : Ordinal.{u}) + α' := by
  have hpos : 0 < α := lt_of_lt_of_le Ordinal.omega0_pos hα
  obtain ⟨α₀, ⟨h1, h2⟩, -⟩ := exists_unique_omega_exponent_of_pos hpos
  have hb0 : Ordinal.omega0 ^ α₀ ≠ 0 := (Ordinal.opow_pos α₀ Ordinal.omega0_pos).ne'
  have hdm := Ordinal.div_add_mod α (Ordinal.omega0 ^ α₀)
  have hrb := Ordinal.mod_lt α hb0
  have hq : α / Ordinal.omega0 ^ α₀ < Ordinal.omega0 := by
    by_contra hq
    have hq' : Ordinal.omega0 ≤ α / Ordinal.omega0 ^ α₀ := not_lt.1 hq
    have h3 : Ordinal.omega0 ^ α₀ * Ordinal.omega0 ≤
        Ordinal.omega0 ^ α₀ * (α / Ordinal.omega0 ^ α₀) := mul_le_mul_right hq' _
    have h5 : Ordinal.omega0 ^ α₀ * Ordinal.omega0 = Ordinal.omega0 ^ (α₀ + 1) :=
      (Ordinal.opow_add_one _ _).symm
    have h4 : Ordinal.omega0 ^ (α₀ + 1) ≤ α :=
      (h5 ▸ h3).trans ((le_add_of_nonneg_right zero_le).trans_eq hdm)
    exact lt_irrefl α (h2.trans_le h4)
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 hq
  have hn0 : 0 < n := by
    by_contra hzero
    have hn' : n = 0 := Nat.eq_zero_of_not_pos hzero
    subst hn'
    rw [hn, Nat.cast_zero, mul_zero, zero_add] at hdm
    rw [hdm] at hrb
    exact absurd h1 (not_le.2 hrb)
  refine ⟨n, α₀, α % Ordinal.omega0 ^ α₀, hn0, hrb, ?_⟩
  rw [hn] at hdm
  exact hdm.symm

/-- Halbeisen 5.14. For an ordinal `α ≥ ω`, the positive natural number `k`, the ordinal `α₀` and
the remainder `α'` in a decomposition `α = ω ^ α₀ · k + α'` with `α' < ω ^ α₀` are determined by
`α`: any two such decompositions agree in all three. -/
theorem omega_pow_mul_add_decomposition_unique {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α)
    {k₁ k₂ : ℕ} {α₁ α₂ β₁ β₂ : Ordinal.{u}} (hk₁ : 0 < k₁) (hk₂ : 0 < k₂)
    (hβ₁ : β₁ < Ordinal.omega0 ^ α₁) (hβ₂ : β₂ < Ordinal.omega0 ^ α₂)
    (h₁ : α = Ordinal.omega0 ^ α₁ * (k₁ : Ordinal.{u}) + β₁)
    (h₂ : α = Ordinal.omega0 ^ α₂ * (k₂ : Ordinal.{u}) + β₂) :
    k₁ = k₂ ∧ α₁ = α₂ ∧ β₁ = β₂ := by
  have hpos : 0 < α := lt_of_lt_of_le Ordinal.omega0_pos hα
  obtain ⟨e, -, huniq⟩ := exists_unique_omega_exponent_of_pos hpos
  have he₁ := huniq α₁ (decomp_bounds hk₁ hβ₁ h₁)
  have he₂ := huniq α₂ (decomp_bounds hk₂ hβ₂ h₂)
  have hα12 : α₁ = α₂ := he₁.trans he₂.symm
  subst hα12
  have hk : k₁ ≤ k₂ := nat_le_of_decomp hβ₂ (h₁.symm.trans h₂)
  have hk' : k₂ ≤ k₁ := nat_le_of_decomp hβ₁ (h₂.symm.trans h₁)
  have hkeq : k₁ = k₂ := le_antisymm hk hk'
  subst hkeq
  exact ⟨rfl, rfl, add_left_cancel (h₁.symm.trans h₂)⟩

end Halbeisen

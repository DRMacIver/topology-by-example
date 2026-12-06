/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.13: the unique exponent of ω below a positive ordinal

For every positive ordinal `α` there is exactly one ordinal `α₀` such that `ω ^ α₀ ≤ α` and
`α < ω ^ (α₀ + 1)`. Here `ω` is `Ordinal.omega0` and the power is Mathlib's ordinal exponentiation,
whose base is non-zero, so no convention at base zero is involved. The positivity hypothesis is the
book's `α > 0`; it cannot be dropped, since `ω ^ α₀ ≤ 0` is impossible.

The item has a single claim, which is stated here in full; nothing is deferred from it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.13. For every positive ordinal `α` there is a unique ordinal `α₀` with
`ω ^ α₀ ≤ α` and `α < ω ^ (α₀ + 1)`. -/
theorem exists_unique_omega_exponent_of_pos {α : Ordinal.{u}} (hα : 0 < α) :
    ∃! α₀ : Ordinal.{u}, Ordinal.omega0 ^ α₀ ≤ α ∧ α < Ordinal.omega0 ^ (α₀ + 1) := by
  -- The set of exponents `β` with `α < ω ^ β` is nonempty, since `α < α + 1 ≤ ω ^ (α + 1)`.
  -- Its least element `β` satisfies `ω ^ γ ≤ α` for every `γ < β`, and `β` cannot be `0`
  -- (that would give `α < 1`) nor a limit (then `ω ^ β` would be the supremum of the
  -- smaller powers, all `≤ α`). So `β = γ + 1`, and `γ` is the required exponent.
  -- Uniqueness follows from strict monotonicity of `ω ^ ·`: two distinct candidates `δ < γ`
  -- or `γ < δ` would make `α < ω ^ (δ + 1) ≤ ω ^ γ ≤ α` or the symmetric contradiction.
  have hne : {β : Ordinal.{u} | α < Ordinal.omega0 ^ β}.Nonempty :=
    ⟨α + 1, lt_of_lt_of_le (lt_add_one α) (Ordinal.right_le_opow _ Ordinal.one_lt_omega0)⟩
  have hmem : α < Ordinal.omega0 ^ sInf {β : Ordinal.{u} | α < Ordinal.omega0 ^ β} :=
    csInf_mem hne
  have hmin : ∀ γ < sInf {β : Ordinal.{u} | α < Ordinal.omega0 ^ β},
      Ordinal.omega0 ^ γ ≤ α := fun γ hγ =>
    not_lt.1 (notMem_of_lt_csInf' hγ)
  have hex : ∃ α₀ : Ordinal.{u}, Ordinal.omega0 ^ α₀ ≤ α ∧ α < Ordinal.omega0 ^ (α₀ + 1) := by
    generalize hβ : sInf {β : Ordinal.{u} | α < Ordinal.omega0 ^ β} = β at hmem hmin
    rcases Ordinal.zero_or_succ_or_isSuccLimit β with h0 | ⟨γ, hγ⟩ | hl
    · exfalso
      rw [h0, Ordinal.opow_zero] at hmem
      exact hα.ne' (Order.lt_one_iff.1 hmem)
    · have hlt : γ < β := hγ ▸ Order.lt_succ γ
      refine ⟨γ, hmin γ hlt, ?_⟩
      rw [← hγ, Order.succ_eq_add_one] at hmem
      exact hmem
    · exfalso
      have hle : Ordinal.omega0 ^ β ≤ α :=
        (Ordinal.opow_le_of_isSuccLimit Ordinal.omega0_pos.ne' hl).2 hmin
      exact absurd hmem (not_lt.2 hle)
  obtain ⟨γ, hγ1, hγ2⟩ := hex
  refine ⟨γ, ⟨hγ1, hγ2⟩, ?_⟩
  rintro δ ⟨h1, h2⟩
  rcases lt_trichotomy δ γ with h | h | h
  · exfalso
    have : Ordinal.omega0 ^ (δ + 1) ≤ Ordinal.omega0 ^ γ :=
      Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.add_one_le_of_lt h)
    exact absurd (lt_of_lt_of_le h2 (this.trans hγ1)) (lt_irrefl α)
  · exact h
  · exfalso
    have : Ordinal.omega0 ^ (γ + 1) ≤ Ordinal.omega0 ^ δ :=
      Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.add_one_le_of_lt h)
    exact absurd (lt_of_lt_of_le hγ2 (this.trans h1)) (lt_irrefl α)

end Halbeisen

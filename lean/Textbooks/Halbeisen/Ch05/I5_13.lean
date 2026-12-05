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
  sorry

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.ordinal_addition_noncommutative: addition of ordinals is not commutative

The item points out that ordinal addition fails to be commutative, and gives a pair of ordinals as the example:
adding one to `ω` on the left gives `ω`, while adding it on the right gives a different ordinal. Both claims are
about Mathlib's `Ordinal.{0}`, with `ω` as `Ordinal.omega0`, and the sum is Mathlib's `+`. This is the type level
of the chapter (no sets are inspected), so the statements are not universe-polymorphic. The example is stated
about the named ordinal `ω` and the ordinal `1`; the general claim that addition is not commutative is stated as
its consequence, that not every pair of ordinals commutes.

No degenerate-case hypothesis is needed. The proofs are short: the first conjunct is Mathlib's computation of
`1 + ω`, the second is an order comparison showing `ω < ω + 1`, and the general claim reduces to the example.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 3.S.ordinal_addition_noncommutative. Adding `1` to `ω` on the left gives `ω`, while adding
`1` on the right gives an ordinal different from `ω`. -/
theorem ordinal_add_noncommutative_example :
    (1 : Ordinal.{0}) + Ordinal.omega0 = Ordinal.omega0 ∧ Ordinal.omega0 + 1 ≠ Ordinal.omega0 := by
  refine ⟨Ordinal.one_add_omega0, fun h => ?_⟩
  have hlt : Ordinal.omega0 < Ordinal.omega0 + 1 := lt_add_one _
  exact hlt.ne h.symm

/-- Halbeisen 3.S.ordinal_addition_noncommutative. Ordinal addition is not commutative: it is not the case
that `a + b = b + a` for all ordinals `a` and `b`, as witnessed by the pair in the example above. -/
theorem not_forall_ordinal_add_comm : ¬ ∀ a b : Ordinal.{0}, a + b = b + a := by
  intro h
  have h1 := h 1 Ordinal.omega0
  rw [Ordinal.one_add_omega0] at h1
  exact (ordinal_add_noncommutative_example.2) h1.symm

end Halbeisen

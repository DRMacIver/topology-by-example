/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cardinal_examples: ordinals that are, and are not, their own cardinalities

The item gives examples of the ordinal-valued cardinality `|A|` (the glossary's `(Cardinal.mk A).ord`, here
applied to an ordinal `α` read as a type through Mathlib's `Ordinal.card`). A natural number `n` has cardinality
`n`, and `ω` has cardinality `ω`. In general an ordinal `α` need not satisfy `|α| = α`: the ordinal `ω + 1` has
cardinality `ω`, which differs from `ω + 1`. Some other ordinals beyond `ω` do satisfy `|α| = α`; the item
records this and then leads to a definition, which is not a claim of the item and is not stated here.

The statements are at the type level of the chapter (table A, cardinal and ordinal arithmetic), on Mathlib's
`Ordinal.{u}` with `ω` as `Ordinal.omega0` and the sum as Mathlib's ordinal addition. The universe is `u`.

Nothing in the item is deferred, and no degenerate-case hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cardinal_examples. For every natural number `n`, the cardinality of the ordinal `n` is `n`. -/
theorem card_ord_natCast_eq (n : ℕ) :
    (Ordinal.card (n : Ordinal.{u})).ord = (n : Ordinal.{u}) := by
  rw [Ordinal.card_nat, Cardinal.ord_natCast]

/-- Halbeisen 3.S.cardinal_examples. The cardinality of the ordinal `ω` is `ω`. -/
theorem card_ord_omega0_eq :
    (Ordinal.card (Ordinal.omega0.{u})).ord = Ordinal.omega0.{u} := by
  rw [Ordinal.card_omega0, Cardinal.ord_aleph0]

/-- Halbeisen 3.S.cardinal_examples. The ordinal `ω + 1` has cardinality `ω`. -/
theorem card_ord_omega0_add_one_eq_omega0 :
    (Ordinal.card (Ordinal.omega0.{u} + 1)).ord = Ordinal.omega0.{u} := by
  rw [Ordinal.card_add, Ordinal.card_omega0, Ordinal.card_one, Cardinal.add_one_of_aleph0_le le_rfl,
    Cardinal.ord_aleph0]

/-- Halbeisen 3.S.cardinal_examples. The cardinality of the ordinal `ω + 1` is not `ω + 1` itself. -/
theorem card_ord_omega0_add_one_ne_self :
    (Ordinal.card (Ordinal.omega0.{u} + 1)).ord ≠ Ordinal.omega0.{u} + 1 := by
  rw [card_ord_omega0_add_one_eq_omega0]
  exact (lt_add_one Ordinal.omega0.{u}).ne

/-- Halbeisen 3.S.cardinal_examples. It is not the case that every ordinal is equal to its own cardinality. -/
theorem not_forall_card_ord_eq_self :
    ¬ ∀ α : Ordinal.{u}, (Ordinal.card α).ord = α := by
  intro h
  exact card_ord_omega0_add_one_ne_self (h _)

/-- Halbeisen 3.S.cardinal_examples. Some ordinal other than `ω` and other than every natural number is equal
to its own cardinality. -/
theorem exists_card_ord_eq_self_ne_omega0_ne_natCast :
    ∃ α : Ordinal.{u}, α ≠ Ordinal.omega0.{u} ∧ (∀ n : ℕ, α ≠ (n : Ordinal.{u})) ∧
      (Ordinal.card α).ord = α := by
  refine ⟨Ordinal.omega 1, Ordinal.omega0_lt_omega_one.ne', fun n hn => ?_, ?_⟩
  · exact ((Ordinal.natCast_lt_omega0 n).trans Ordinal.omega0_lt_omega_one).ne' hn
  · rw [Ordinal.card_omega, Cardinal.ord_aleph]

end Halbeisen

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.omega_plus_omega_cardinality: the ordinal `ω + ω` has the cardinality of `ω`

The item is a worked example: the set of ordinals below `ω + ω` is equinumerous with `ω`. The claim is stated at
the type level of the chapter (table A, cardinal and ordinal arithmetic) on Mathlib's `Ordinal.{0}`, with `ω` as
`Ordinal.omega0` and the sum as Mathlib's ordinal addition. The cardinality `|ω + ω|` is Mathlib's `Ordinal.card`,
the cardinality of the ordinal read as a type, which is the cardinality of the set of ordinals below it. The
ordinals live on `ω`, so the statement is in universe `0` (DECISIONS U1).

The book's proof exhibits an explicit bijection from `ω + ω` onto `ω`. The formal proof instead uses the additivity
of Mathlib's cardinal of an ordinal, the cardinality of `ω` being `ℵ₀`, and the identity `ℵ₀ + ℵ₀ = ℵ₀`; this
establishes the same equality of cardinalities that the item asserts. Nothing in the item is deferred.

No degenerate-case hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 3.S.omega_plus_omega_cardinality. The ordinal `ω + ω` has the same cardinality as `ω`. -/
theorem omega_plus_omega_card_eq_omega_card :
    (Ordinal.omega0 + Ordinal.omega0 : Ordinal.{0}).card = (Ordinal.omega0 : Ordinal.{0}).card := by
  rw [Ordinal.card_add, Ordinal.card_omega0]
  exact Cardinal.aleph0_add_aleph0

end Halbeisen

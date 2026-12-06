/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.27: cofinalities of powers of infinite cardinals

The item makes three claims. For an infinite cardinal `κ`, the cardinal power `κ ^ cf(κ)` strictly
exceeds `κ`; for the same `κ`, the cofinality of `2 ^ κ` strictly exceeds `κ`; and in particular the
cofinality of the continuum `𝔠 = 2 ^ ω` strictly exceeds `ω`. Here `κ` is a Mathlib cardinal, the
cofinality `cf(κ)` of the infinite cardinal `κ` is `κ.ord.cof` (the cofinality of its initial
ordinal, a cardinal), and "infinite" is the glossary's `IsInfiniteCardinal`. The book's cofinality is
defined for infinite limit ordinals only; the infinitude hypothesis on `κ` supplies this, and the
ordinal `(2 ^ κ).ord` is an infinite limit ordinal because `2 ^ κ` is an infinite cardinal under the
same hypothesis, so the statements below are the book's claims with no extra hypothesis. The third
claim is stated as its own theorem about the named continuum `Cardinal.continuum`, which is at
universe `0`. This item is type level (Basic's cardinals and Mathlib's ordinal cofinality); no
hypothesis is added and no claim is left out.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.27 (first claim). For an infinite cardinal `κ`, the cardinal power `κ ^ cf(κ)` is
strictly larger than `κ`. -/
theorem lt_pow_cof {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    κ < κ ^ κ.ord.cof := by
  exact Cardinal.lt_power_cof_ord ((isInfiniteCardinal_iff κ).1 hκ)

/-- Halbeisen 3.27 (second claim). For an infinite cardinal `κ`, the cofinality of `2 ^ κ` is
strictly larger than `κ`. -/
theorem lt_cof_two_pow {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    κ < ((2 : Cardinal.{u}) ^ κ).ord.cof := by
  exact Cardinal.lt_cof_ord_power ((isInfiniteCardinal_iff κ).1 hκ) Cardinal.one_lt_two

/-- Halbeisen 3.27 (in particular). The cofinality of the continuum `𝔠` is strictly larger than
`ω = ℵ₀`. -/
theorem aleph0_lt_cof_continuum :
    Cardinal.aleph0 < Cardinal.continuum.ord.cof := by
  rw [← Cardinal.two_power_aleph0]
  exact Cardinal.lt_cof_ord_power le_rfl Cardinal.one_lt_two

end Halbeisen

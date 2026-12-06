/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.aleph_all_infinite: the alephs are exactly the infinite cardinals

The item says that the alephs `ω_α`, for ordinals `α`, are the class of all infinite cardinals: every
infinite cardinal is some `ω_α`. Here the aleph `ω_α` is `Cardinal.aleph α` (Mathlib's `ℵ_`), and "infinite
cardinal" is the glossary notion `IsInfiniteCardinal`, which is "not finite" and is bridged to `ℵ₀ ≤ κ`.
The statement "is the class of all infinite cardinals" has two inclusions. The book spells out the one
that every infinite cardinal is an aleph, and we state it as the main theorem; the converse inclusion,
that every aleph is an infinite cardinal, is stated as a separate theorem. Both are type-level statements
about `Cardinal.{u}` and `Ordinal.{u}`, so they are universe-polymorphic.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.aleph_all_infinite. Every infinite cardinal `κ` equals `ω_α` (that is `Cardinal.aleph α`)
for some ordinal `α`. -/
theorem exists_aleph_eq_of_isInfiniteCardinal (κ : Cardinal.{u}) (hκ : IsInfiniteCardinal κ) :
    ∃ α : Ordinal.{u}, κ = Cardinal.aleph α :=
  (isAleph_iff κ).2 hκ

/-- Halbeisen 3.S.aleph_all_infinite (converse inclusion of "is the class of all infinite cardinals").
Every aleph `ω_α` is an infinite cardinal. -/
theorem isInfiniteCardinal_aleph (α : Ordinal.{u}) :
    IsInfiniteCardinal (Cardinal.aleph α) :=
  (isAleph_iff _).1 ⟨α, rfl⟩

end Halbeisen

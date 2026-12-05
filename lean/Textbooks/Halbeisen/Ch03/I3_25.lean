/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.25: arithmetic of the alephs

For all ordinals `α` and `β`, the cardinal sum and the cardinal product of `ℵ_α` and `ℵ_β` agree, and both equal
the aleph whose index is the larger of `α` and `β`, which is also the larger of the two cardinals. As a
consequence, every infinite cardinal `κ` satisfies `κ * κ = κ`.

The book's `ω_α` is the aleph `Cardinal.aleph α`, and the sum and product in the statement are cardinal
operations. Read as ordinal operations the claim would be false: the ordinal sum of `ω_1` with itself is not `ω_1`.
The union `α ∪ β` of two ordinals is their maximum, so the index `α ∪ β` is written `max α β`. The book's
infinite cardinals are the infinite cardinals of the glossary (`IsInfiniteCardinal`). The statement uses Mathlib's
cardinal arithmetic. The proofs are short reductions to Mathlib's theorems `Cardinal.aleph_add_aleph`,
`Cardinal.aleph_mul_aleph`, `Cardinal.aleph_max` and `Cardinal.mul_eq_self`, which carry the book's minimal
counterexample argument for `κ * κ = κ`. The book's "easily verified" chain of equalities is the composition of
the first two of these. Nothing is omitted: the item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.25. For ordinals `α` and `β`, the cardinal sum `ℵ_α + ℵ_β` equals the cardinal product
`ℵ_α * ℵ_β`. -/
theorem aleph_add_aleph_eq_aleph_mul (α β : Ordinal.{u}) :
    Cardinal.aleph α + Cardinal.aleph β = Cardinal.aleph α * Cardinal.aleph β := by
  rw [Cardinal.aleph_add_aleph, Cardinal.aleph_mul_aleph]

/-- Halbeisen 3.25. For ordinals `α` and `β`, the cardinal product `ℵ_α * ℵ_β` equals the aleph whose index
is the maximum of `α` and `β`. -/
theorem aleph_mul_aleph_eq_aleph_max (α β : Ordinal.{u}) :
    Cardinal.aleph α * Cardinal.aleph β = Cardinal.aleph (max α β) :=
  Cardinal.aleph_mul_aleph α β

/-- Halbeisen 3.25. For ordinals `α` and `β`, the aleph indexed by the maximum of `α` and `β` is the
maximum of `ℵ_α` and `ℵ_β`. -/
theorem aleph_max_eq_max_aleph (α β : Ordinal.{u}) :
    Cardinal.aleph (max α β) = max (Cardinal.aleph α) (Cardinal.aleph β) :=
  Cardinal.aleph_max α β

/-- Halbeisen 3.25, in particular clause. For every infinite cardinal `κ`, the cardinal product `κ * κ` equals
`κ`. -/
theorem mul_self_eq_self_of_isInfiniteCardinal (κ : Cardinal.{u}) (hκ : IsInfiniteCardinal κ) :
    κ * κ = κ :=
  Cardinal.mul_eq_self ((isInfiniteCardinal_iff κ).1 hκ)

end Halbeisen

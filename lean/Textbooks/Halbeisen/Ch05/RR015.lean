/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen, Related Result 15: division with remainder for ordinals

This file states the claim of Related Result 15 that ordinals admit a division with remainder: for ordinals
`α` and `δ` with `δ ≠ 0` there is exactly one pair of ordinals `β`, `ρ` with `α = δ * β + ρ` and `ρ < δ`.
The sum and product are Mathlib's ordinal operations, and the statement uses them directly, so no division
operation is defined here. The sentences of the item that point to the literature on ordinal arithmetic are
not stated. Nothing here is proved: the item is a Related Result.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 15 (ordinal division with remainder). For all ordinals `α` and `δ` with
`δ ≠ 0`, there is exactly one pair `(β, ρ)` of ordinals with `α = δ * β + ρ` and `ρ < δ`. Not proved
here. -/
def RelatedResult.ordinal_division_with_remainder : Prop :=
  ∀ α δ : Ordinal.{u}, δ ≠ 0 →
    ∃! p : Ordinal.{u} × Ordinal.{u}, α = δ * p.1 + p.2 ∧ p.2 < δ

end Halbeisen

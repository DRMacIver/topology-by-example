/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.19: ordinals related by an order-preserving bijection are equal

The item concerns two ordinals `α` and `β`, both members of the class `Ω` of all ordinals, and a bijection
`f : α → β` that preserves the membership order: whenever `γ₁ ∈ γ₂` for members `γ₁, γ₂` of `α`, the image
`f γ₁` is a member of the image `f γ₂`. The conclusion is that `α = β`.

Ordinals are pure sets, so the statement is made on `ZFSet`. Each ordinal is a set satisfying
`ZFSet.IsOrdinal`, and the bijection is a Lean equivalence between the member types `↥α` and `↥β`, as the
glossary convention for bijections between sets prescribes. The order-preservation hypothesis is the one
the book states, in its forward direction only; no hypothesis is added.

The book's proof is not formalized here; it is left for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.19. Let `α` and `β` be ordinals and `f : α → β` a bijection that preserves the membership
order (if `γ₁ ∈ γ₂` for members of `α`, then `f γ₁ ∈ f γ₂`). Then `α = β`. -/
theorem eq_of_order_preserving_equiv (α β : ZFSet.{u}) (hα : α.IsOrdinal) (hβ : β.IsOrdinal)
    (f : ↥α ≃ ↥β) (hf : ∀ γ₁ γ₂ : ↥α, γ₁.1 ∈ γ₂.1 → (f γ₁).1 ∈ (f γ₂).1) :
    α = β := by
  sorry

end Halbeisen

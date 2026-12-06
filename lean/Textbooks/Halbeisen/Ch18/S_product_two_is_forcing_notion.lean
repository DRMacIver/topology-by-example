/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.product_two_is_forcing_notion: the product of two forcing notions is a forcing notion

The item asserts, as an exercise left to the reader, that the product of two forcing notions
`(P₀, ≤₀, 𝟎₀)` and `(P₁, ≤₁, 𝟎₁)` is again a forcing notion. The product carries the coordinatewise
order and has the pair `(𝟎₀, 𝟎₁)` as its smallest condition. The statement is rendered with the
chapter glossary's `ForcingNotion` (a preorder with a smallest condition, without the requirement
of incompatible extensions used in Chapter 15). The conclusion has two parts: the existence of a
forcing notion on `P₀ × P₁` whose smallest condition is the pair of the smallest conditions, and
the description of the order of the product as the coordinatewise order. The witness is the pair
of the smallest conditions, and its minimality is checked coordinatewise from the two given
forcing notions; the order is Mathlib's product order, which is the coordinatewise order.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v

/-- Halbeisen 18.S.product_two_is_forcing_notion. The product of two forcing notions carries a
forcing notion structure whose smallest condition is the pair of the smallest conditions, and its
order is the coordinatewise order. -/
theorem product_two_is_forcing_notion {P0 : Type u} {P1 : Type v} [Preorder P0] [Preorder P1]
    (hP0 : ForcingNotion P0) (hP1 : ForcingNotion P1) :
    (∃ h : ForcingNotion (P0 × P1), h.zero = (hP0.zero, hP1.zero)) ∧
      ∀ p q : P0 × P1, p ≤ q ↔ p.1 ≤ q.1 ∧ p.2 ≤ q.2 := by
  refine ⟨⟨⟨(hP0.zero, hP1.zero), fun p => ⟨hP0.zero_le p.1, hP1.zero_le p.2⟩⟩, rfl⟩, ?_⟩
  intro p q
  exact Iff.rfl

end Halbeisen

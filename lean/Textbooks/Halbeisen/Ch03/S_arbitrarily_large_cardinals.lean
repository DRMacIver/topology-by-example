/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.arbitrarily_large_cardinals: there is no largest cardinal

The item observes that Cantor's theorem yields cardinals of unbounded size: for every cardinal there is a
strictly larger one. The Lean statement takes cardinals at Mathlib's `Cardinal.{u}` (the type level of the
glossary, DECISIONS R6), so the claim is universe-polymorphic. It is a single claim with no deferred parts
and no added hypothesis. The formal proof goes through Mathlib's form of Cantor's theorem, `κ < 2 ^ κ`,
which is the book's Theorem 3.18, taken from Mathlib rather than reproved here. The witness is the power
set cardinal `2 ^ κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.arbitrarily_large_cardinals. For every cardinal there is a strictly larger cardinal. -/
theorem exists_gt_cardinal : ∀ κ : Cardinal.{u}, ∃ μ : Cardinal.{u}, κ < μ := fun κ =>
  ⟨2 ^ κ, Cardinal.cantor κ⟩

end Halbeisen

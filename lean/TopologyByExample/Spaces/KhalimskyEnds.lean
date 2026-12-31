/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Theorems.DenseSets

/-!
# The T₁⁄₂ axiom for Khalimsky ordinal spaces

The countable odd ordinals are isolated. Each remaining singleton
is closed, including the top point when it is present.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

namespace KhalimskyOmegaOne

/-- Every singleton in the Khalimsky topology on ω₁ + 1 is open or closed. -/
theorem tHalf : THalfSpace KhalimskyOmegaOne := by
  rintro ⟨v⟩
  cases v with
  | top => exact Or.inr isClosed_singleton_top
  | coe α =>
    by_cases h : isOdd α
    · exact Or.inl (isOpen_singleton_of_isOdd h)
    exact Or.inr (isClosed_singleton_of_not_isOdd h)

end KhalimskyOmegaOne

/-- Deleting the top point preserves the T₁⁄₂ axiom. -/
theorem KhalimskyOmegaOneOpen.tHalf : THalfSpace KhalimskyOmegaOneOpen :=
  THalfSpace.of_injective KhalimskyOmegaOneOpen.isOpenEmbedding_toX.injective
    KhalimskyOmegaOneOpen.isOpenEmbedding_toX.continuous KhalimskyOmegaOne.tHalf

end TopologyByExample

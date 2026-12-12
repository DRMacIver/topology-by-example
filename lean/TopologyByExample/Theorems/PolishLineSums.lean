/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderNoMax

/-!
# Disjoint sums of noncompact linearly orderable spaces

Give the first summand an order without a greatest element and the second an
order without a least element. Concatenation then leaves both summands open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PolishSpaces

/-- A disjoint sum of two noncompact linearly orderable spaces is linearly orderable. -/
theorem sum_linearlyOrderable_of_noncompact {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hnX : ¬ CompactSpace X) (hnY : ¬ CompactSpace Y)
    (hX : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hY : ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) :
    ∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder := by
  obtain ⟨oX, htX, hmX⟩ := exists_order_noMax_of_noncompact hnX hX
  obtain ⟨oY, htY, hmY⟩ := exists_order_noMax_of_noncompact hnY hY
  obtain ⟨o, ho, _⟩ := sum_lex_orderTopology (A := X) (B := Yᵒᵈ) (Or.inr ⟨hmX, hmY⟩)
  exact ⟨o, ho⟩

end TopologyByExample.PolishSpaces

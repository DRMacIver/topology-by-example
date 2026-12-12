/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceOrder

/-!
# Nonorderable sums with the interlaced intervals

Adding Baire space, with or without an isolated point, preserves the
obstruction to a compatible linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PolishInterlace

/-- Adding Baire space gives a nonorderable sum. -/
theorem not_orderable_baire :
    ¬∃ o : LinearOrder (Space ⊕ (ℕ → ℕ)), @OrderTopology (Space ⊕ (ℕ → ℕ)) _ o.toPreorder :=
  sum_not_linearlyOrderable zero_lt_one hneg hK hc ho hk hq hl hr

/-- The sum is still nonorderable after adding an isolated point. -/
theorem not_orderable_point :
    ¬∃ o : LinearOrder ((Space ⊕ (ℕ → ℕ)) ⊕ Unit),
      @OrderTopology ((Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder := by
  intro h
  exact sum_not_linearlyOrderable zero_lt_one hneg hK hc ho hk hq hl hr
    ((Homeomorph.linearlyOrderable_iff (Homeomorph.sumAssoc Space (ℕ → ℕ) Unit)).mp h)

end TopologyByExample.PolishInterlace

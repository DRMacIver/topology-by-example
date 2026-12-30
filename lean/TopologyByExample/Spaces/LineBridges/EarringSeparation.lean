/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Earring
public import TopologyByExample.Theorems.LineBridges.Closures

/-!
# The bridged Hawaiian earring is not anti-Urysohn

Choose two short disjoint intervals in one circle.
No bridge uses both of its marks on that circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

theorem not_anti : ¬ AntiUrysohnSpace Space := by
  apply row.not_anti (coord_open.comp (line_open 0))
  rintro ⟨⟨⟩, n⟩ ⟨t, ht⟩ ⟨s, hs⟩
  change coord (0, t) = chart n 0 at ht
  change coord (0, s) = chart (n + 1) 0 at hs
  rw [chart_zero] at ht hs
  have hl : 0 = circle n := congrArg Prod.fst (coord_open.injective ht)
  have hr : 0 = circle (n + 1) := congrArg Prod.fst (coord_open.injective hs)
  exact separate n (hl.symm.trans hr)

end BridgedEarring

end TopologyByExample.LineBridges

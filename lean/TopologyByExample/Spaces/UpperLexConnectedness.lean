/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperLexSegment
public import TopologyByExample.Theorems.SmallClasses

/-!
# Hereditary connectedness of the upper lexicographic segment

All open sets in the upper topology are upper sets in a common linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UpperLexSegment

/-- The open sets form a chain. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace Space := by
  refine hereditarilyConnectedSpace_iff_isChain_isOpen.mpr ?_
  intro U hu V hv _
  by_cases hs : U ⊆ V
  · exact .inl hs
  obtain ⟨x, hx, hn⟩ := not_subset.mp hs
  refine .inr fun y hy ↦ ?_
  obtain ⟨a, ha, has⟩ := hu x hx
  obtain ⟨b, hb, hbs⟩ := hv y hy
  have hbx : x.val ≤ b := le_of_not_gt fun h ↦ hn (hbs h)
  exact has (lt_trans (lt_of_lt_of_le ha hbx) hb)

end TopologyByExample.UpperLexSegment

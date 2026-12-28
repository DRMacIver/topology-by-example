/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CountableSpread

/-!
# The local countable chain condition in Gδ-spaces

A Lindelöf neighbourhood in a Gδ-space has countable spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GDeltaSpace

/-- Every Lindelöf neighbourhood in a Gδ-space is hereditarily Lindelöf,
so it satisfies the countable chain condition. -/
theorem locallyCCC {X : Type*} [TopologicalSpace X] [GDeltaSpace X]
    [h : LocallyLindelofSpace X] : LocallyCCCSpace X := by
  refine h.mono fun S hs ↦ ?_
  have : GDeltaSpace S := of_isInducing (f := (Subtype.val : S → X)) .subtypeVal
  have := isLindelof_iff_lindelofSpace.mp hs
  have : HereditarilyLindelofSpace S := hereditarilyLindelof
  have : CountableSpread S := countableSpread_of_hereditarilyLindelof
  exact ccc_of_countableSpread

end TopologyByExample.GDeltaSpace

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerOrderTopology
public import TopologyByExample.Spaces.SplitPowerSize
import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Perfect normality of the one-factor member

A compact first-countable orderable space is hereditarily
paracompact. In the present separable setting this gives perfect
normality and isolates the transition from the line to the square.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open CompactHausdorff

namespace SplitSet

variable (A : SplitSet) (I : Type) [Nonempty I] [Countable I]

theorem single_perfect (h : Subsingleton I) : PerfectlyNormalSpace (I → A.Point) := by
  have := A.first I
  have := A.separable I
  have := compact_linearlyOrderable_firstCountable_hereditarilyParacompact
    (A.orderable_single I h)
  exact hereditarilyParacompact_ccc_normal_t1_perfectlyNormal
    countableChainCondition_of_separableSpace

end SplitSet

end TopologyByExample.SplitPower

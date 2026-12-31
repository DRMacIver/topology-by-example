/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.ArmCharts
public import TopologyByExample.Theorems.BranchHedgehog.ChoquetGlue

/-!
# Strong Choquet strategies from the compact arms

Every nonempty subspace has a nonempty relatively open part
in one compact arm. The ambient space is strongly Choquet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

theorem strongly_choquet : StronglyChoquetSpace Space := by
  apply Choquet.glue
  intro A _ ha
  obtain ⟨U, hu, hm, w, hs⟩ := meets_arm ha
  have := isCompact_iff_compactSpace.mp (isCompact_range (continuous_arm w))
  exact ⟨U, hu, hm, _, StronglyChoquetSpace.weak, hs⟩

end TopologyByExample.BranchHedgehog

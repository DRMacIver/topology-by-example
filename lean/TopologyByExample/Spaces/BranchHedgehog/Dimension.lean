/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.ArmCharts
public import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Countable dimension from the compact arms

Each arm is homeomorphic to the unit interval, so the arm
cover also proves countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem countable_dimension : CountableDimensionalSpace Space := by
  have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  exact PolishSpaces.countableDimensional_of_countable_cover _ cover fun w ↦
    (Homeomorph.countableDimensionalSpace_iff (arm_embedding w).toHomeomorph).mp
      PolishSpaces.embeddableInRealLine_countableDimensional

end TopologyByExample.BranchHedgehog

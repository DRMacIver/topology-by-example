/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensity.Bounds
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.Cardinals.Inequalities

/-!
# An exact formula for the hereditary density of a nodec space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal Cardinals

variable {X : Type*} [TopologicalSpace X]

/-- Hereditary density in a nodec space is precisely the larger of
spread and tightness, without separation assumptions. -/
theorem hereditary (hn : NodecSpace X) :
    hereditaryDensity X = max (spread X) (tightness X) := by
  refine le_antisymm ?_ (max_le (spread_le_hereditaryDensity X) (tightness_le_hereditaryDensity X))
  have hk : ℵ₀ ≤ max (spread X) (tightness X) := (aleph0_le_spread X).trans (le_max_left _ _)
  refine (hereditaryDensity_le_iff hk).mpr fun A ↦ ?_
  have he : IsEmbedding (Subtype.val : A → X) := .subtypeVal
  exact (density_bound (hn.of_isEmbedding he)).trans
    (max_le_max ((cellularity_le_spread A).trans (spread_le_of_isEmbedding he))
      (tightness_le_of_isEmbedding he))

theorem hereditary_separable [CountablyTightSpace X] [CountableSpread X] (hn : NodecSpace X) :
    HereditarilySeparableSpace X := by
  rw [← hereditaryDensity_countable_iff, hereditary hn, spread_eq_aleph0_iff.mpr inferInstance,
    tightness_eq_aleph0_iff.mpr inferInstance, max_self]

end TopologyByExample.NodecDensity

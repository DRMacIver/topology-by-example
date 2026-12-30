/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalThreshold
public import TopologyByExample.Theorems.DenseSets

/-!
# Dense sets in the ordinal threshold space

The thresholds constrain only the inclusion of isolated points. Thus
every dense set is open, although no strategy wins the Menger game for
the second player.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OrdinalThreshold

/-- The isolated ordinals belong to every dense set, making it open. -/
theorem submaximal : SubmaximalSpace OrdinalThreshold := by
  intro U hu n _
  refine ⟨⊥, fun β _ _ _ _ ↦ hu.mem_of_isOpen_singleton ?_⟩
  intro m hm
  cases (show level m = isolated β from hm)

end TopologyByExample.OrdinalThreshold

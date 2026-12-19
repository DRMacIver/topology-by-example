/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishPath
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Local path connectedness for Polish spaces admitting a group structure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.PolishGroup

/-- Path connected Polish spaces with a compatible group operation are locally
path connected. The group structure witnesses nonemptiness. -/
theorem locallyPathConnectedSpace_of_admitsGroup {X : Type*} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [PathPreconnectedSpace X]
    [AdmitsTopologicalGroupStructure X] : LocallyPathConnectedSpace X := by
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact locallyPathConnectedSpace

end TopologyByExample.PolishGroup

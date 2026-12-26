/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionActions
public import TopologyByExample.Spaces.OrbitRepetitionApex
public import TopologyByExample.Spaces.OrbitRepetitionContractions

/-!
# Homogeneous contractible spaces which are not locally connected

Repeating the orbits of the cone on any infinite Cantor cube gives such a space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

/-- Repeating the orbits of the fan witnesses this combination of local properties. -/
theorem fan_witness (J : Type) [Infinite J] :
    ¬LocallyConnectedSpace (Space (Fan J)) ∧ OpenOrbitsSpace (Space (Fan J)) ∧
      LocalHomotopy.SemiContractible (Space (Fan J)) :=
  ⟨fun h ↦ fan_not_locallyConnected J (locallyConnected_of h), openOrbits _,
    semi_iff.mpr (fan_contractible J)⟩

end TopologyByExample.OrbitRepetition

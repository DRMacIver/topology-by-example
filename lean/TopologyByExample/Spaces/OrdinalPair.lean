/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPairCategory
public import TopologyByExample.Theorems.SequentialNetwork
public import TopologyByExample.Theorems.CoherentMultiplicity
import all TopologyByExample.Theorems.WeakBaseLimits
public import TopologyByExample.Theorems.CompactTestSpecialisations

/-!
# Sharpness of uniqueness for countable networks

The ordinal pair has a sequence with two limits. This is as small
an exception to uniqueness as possible, and also precludes coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OrdinalPair


/-- There is a sequence with two distinct limits. -/
theorem not_unique : ¬UniqueSequentialLimitsSpace Space := by
  intro h
  have := network
  have : SigmaLocallyFiniteNetwork Space := SigmaLocallyFiniteNetwork.of_countable
  have := compactlyGenerated
  have : WellFilteredSpace Space := SequentialNetwork.filtered_network
  exact not_sequential CompactRadialLayers.sequential_network_of_wellFiltered_r0

/-- In the coherent case two limits would force arbitrarily many. -/
theorem not_coherent : ¬CoherentSpace Space := by
  intro h
  have hb : WeakLimits.Bounded Space := ⟨3, at_most_two⟩
  exact not_unique hb.unique

end TopologyByExample.OrdinalPair

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.LocalGDelta
import TopologyByExample.Theorems.LocalVolterra

/-!
# Countable pseudocharacter from local networks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A Hausdorff chart and a countable network near each point suffice
for countable pseudocharacter. -/
theorem LocallyCountableNetwork.gdeltaPoints {X : Type*} [TopologicalSpace X]
    [LocallyHausdorffSpace X] [h : LocallyCountableNetwork X] (x : X) :
    IsGδ ({x} : Set X) := by
  obtain ⟨S, hx, hs⟩ := h.out x
  have : CountableNetwork (interior S) :=
    CountableNetwork.of_isInducing (IsEmbedding.inclusion interior_subset).isInducing
  have := CountableNetwork.hereditarilyLindelof (X := interior S)
  have : LocallyHausdorffSpace (interior S) := LocallyHausdorffSpace.of_embedding
    IsEmbedding.subtypeVal
  let y : interior S := ⟨x, mem_interior_iff_mem_nhds.mpr hx⟩
  have hy := Cardinals.gdelta_points_of_locallyHausdorff y
  have him := VolterraSpace.image_isGδ isOpen_interior.isOpenEmbedding_subtypeVal hy
  rw [image_singleton] at him
  exact him

end TopologyByExample

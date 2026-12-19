/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.UniformConeTransfers
import TopologyByExample.Theorems.UniformConeCompact

/-!
# Homogeneity forces local connectedness of a uniform cone

The apex has a neighbourhood basis of connected strips. Homogeneity transports
this basis to each point, and the positive part projects openly onto the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- A homogeneous uniform-height cone has locally connected base. -/
public theorem locallyConnectedSpace_of_homogeneous [HomogeneousSpace (UniformCone X)] :
    LocallyConnectedSpace X := by
  suffices LocallyConnectedSpace (UniformCone X) from locallyConnectedSpace_of
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro z U hU
  obtain ⟨g, hg⟩ := HomogeneousSpace.out apex z
  have h : g ⁻¹' U ∈ 𝓝 apex := g.continuous.continuousAt.preimage_mem_nhds (hg.symm ▸ hU)
  obtain ⟨ε, hε, hs⟩ := exists_strip_subset h
  let V := {u : UniformCone X | height u < ε}
  have : InjectivelyPathConnectedSpace V := injectivelyPathConnectedSpace_strip
  have : Nonempty V := ⟨⟨apex, hε⟩⟩
  have : PathConnectedSpace V := PathPreconnectedSpace.pathConnectedSpace
  have hc : IsPreconnected V := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  refine ⟨g '' V, ?_, hc.image g g.continuous.continuousOn, image_subset_iff.mpr hs⟩
  rw [← hg]
  exact g.isOpenMap.image_mem_nhds (strip_mem_nhds hε)

end TopologyByExample.UniformCone

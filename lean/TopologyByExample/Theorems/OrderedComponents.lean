/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedNeighbourhoodBases
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# Components of locally orderable spaces

Orderable neighbourhoods restrict to open subspaces by shrinking to convex
sets first. This permits a separate analysis of singleton components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.LocallyOrderableSpace

variable {X : Type*} [TopologicalSpace X] [LocallyOrderableSpace X]

/-- Every open subspace is locally orderable. A subinterval of a chart supplies
an orderable neighbourhood that lies wholly in the subspace. -/
theorem of_open {U : Set X} (hu : IsOpen U) : LocallyOrderableSpace U := by
  constructor
  intro x
  obtain ⟨V, hv, o, ht⟩ := out x.val
  let y : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨a, b, -, hi, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((continuous_subtypeVal.tendsto y) (hu.mem_nhds x.property))
  let W := Subtype.val '' Icc a b
  have hw : W ∈ 𝓝 x.val := by
    rw [← nhdsWithin_eq_nhds.mpr hv, ← map_nhds_subtypeVal y]
    exact image_mem_map hi
  have hs' : W ⊆ range ((↑) : U → X) := by
    rw [Subtype.range_val]
    exact image_subset_iff.mpr hs
  refine ⟨Subtype.val ⁻¹' W, continuous_subtypeVal.continuousAt.preimage_mem_nhds hw, ?_⟩
  apply (Homeomorph.linearlyOrderable_iff (IsEmbedding.subtypeVal.homeomorphImage _)).mpr
  rw [image_preimage_eq_of_subset hs']
  exact (Homeomorph.linearlyOrderable_iff (IsEmbedding.subtypeVal.homeomorphImage
    (Icc a b))).mp ⟨inferInstance, inferInstance⟩

/-- In a regular locally orderable space, openness of the components is enough
for local connectedness. -/
theorem locallyConnected_of_openComponents [RegularSpace X] (h : LocalHomotopy.OpenComponents X) :
    LocallyConnectedSpace X := by
  apply h.locallyConnected
  intro x
  have := of_open (LocalHomotopy.components_iff.mp h x)
  have := Subtype.preconnectedSpace (isConnected_connectedComponent (x := x)).isPreconnected
  exact connectedLocal

/-- An isolated component has dimension zero. All other components admit
charts in the closed half-line. -/
theorem variableHalfSpace [LocallyPathConnectedSpace X] : LocalModels.Variable true X := by
  constructor
  intro x
  have ho : IsOpen (connectedComponent x) := isOpen_connectedComponent
  let y : connectedComponent x := ⟨x, mem_connectedComponent⟩
  have := of_open ho
  have := ho.locallyPathConnectedSpace
  have := Subtype.preconnectedSpace (isConnected_connectedComponent (x := x)).isPreconnected
  have : LocallyHausdorffSpace X := locally_hausdorff
  have : T1Space X := LocallyHausdorffSpace.t1
  by_cases h : HasIsolatedPoint (connectedComponent x)
  · obtain ⟨z, hz⟩ := h.exists_isOpen_singleton
    have he := IsClopen.eq_univ ⟨isClosed_singleton, hz⟩ (singleton_nonempty z)
    have hz' (u : connectedComponent x) : u = z := show u ∈ ({z} : Set _) from he ▸ mem_univ _
    let : Unique (connectedComponent x) := ⟨⟨z⟩, hz'⟩
    exact ⟨0, ((LocalModels.self y).change
      (_root_.Homeomorph.homeomorphOfUnique _ (Fin 0 → ℝ))).push ho.isOpenEmbedding_subtypeVal⟩
  exact ⟨1, (((pathHalfLine h).out y).push ho.isOpenEmbedding_subtypeVal).change
    (_root_.Homeomorph.uniqueProd (Fin 0 → ℝ) (Ici (0 : ℝ))).symm⟩

end TopologyByExample.LocallyOrderableSpace

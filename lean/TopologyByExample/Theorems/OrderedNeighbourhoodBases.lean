/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Tactic.TypeStar

/-!
# Neighbourhood bases in generalized ordered spaces

Connected and compact subspaces recover the order topology. A local chain
condition can instead be applied to an open subspace with a convex basis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Lift local connectedness from the open components. -/
theorem LocalHomotopy.OpenComponents.locallyConnected (h : LocalHomotopy.OpenComponents X)
    (hc : ∀ x : X, LocallyConnectedSpace (connectedComponent x)) :
    LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hu
  let y : connectedComponent x := ⟨x, mem_connectedComponent⟩
  have ho := LocalHomotopy.components_iff.mp h x
  obtain ⟨V, hv, hV, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp (hc x) y _
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, ho.isOpenEmbedding_subtypeVal.image_mem_nhds.mpr hv,
    hV.image _ continuous_subtypeVal.continuousOn, image_subset_iff.mpr hs⟩

namespace GeneralizedOrderedSpace

/-- Connected components inherit a compatible order. If open, they give connected bases. -/
theorem locallyConnected_of_openComponents [GeneralizedOrderedSpace X]
    (h : LocalHomotopy.OpenComponents X) : LocallyConnectedSpace X := by
  apply h.locallyConnected
  intro x
  have : GeneralizedOrderedSpace (connectedComponent x) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have := Subtype.preconnectedSpace (isConnected_connectedComponent (x := x)).isPreconnected
  exact locallyConnectedSpace_of_exists_linearOrder orderable_of_connected

/-- Path components are orderable, so open path components give path connected bases. -/
theorem locallyPathConnected_of_openPathComponents [GeneralizedOrderedSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [hasBasis_self]
  intro U hu
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have ho := LocalHomotopy.paths_iff.mp h x
  have : GeneralizedOrderedSpace (pathComponent x) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have : LocallyPathConnectedSpace (pathComponent x) :=
    locallyPathConnectedSpace_of_exists_linearOrder orderable_of_connected
  obtain ⟨V, ⟨hv, hp⟩, hs⟩ := (path_connected_basis y).mem_iff.mp
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, ho.isOpenEmbedding_subtypeVal.image_mem_nhds.mpr hv,
    hp.image continuous_subtypeVal, image_subset_iff.mpr hs⟩

/-- A compact neighbourhood carries the topology of the restricted order. -/
theorem locallyOrderable_of_weaklyLocallyCompact [GeneralizedOrderedSpace X]
    [WeaklyLocallyCompactSpace X] : LocallyOrderableSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  have : GeneralizedOrderedSpace K := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have := isCompact_iff_compactSpace.mp hk
  exact ⟨K, hn, orderable_of_compact⟩

section ChainCondition

variable [c : LocallyCCCSpace X]

private theorem refine_ccc (x : X) {S : Set X} (hs : S ∈ 𝓝 x)
    [GeneralizedOrderedSpace S] :
    ∃ V ∈ 𝓝 x, FirstCountableTopology V ∧ IsLindelof V := by
  obtain ⟨U, hu, hc⟩ := c.out x
  let V := interior (U ∩ S)
  have ho : IsOpen V := isOpen_interior
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_embedding
    (IsEmbedding.inclusion (show V ⊆ S from interior_subset.trans inter_subset_right))
  have h : HasCountableChainCondition V := ccc_of_isOpenEmbedding
    (IsOpenEmbedding.inclusion (show V ⊆ U from interior_subset.trans inter_subset_left)
      (ho.preimage continuous_subtypeVal)) hc
  have := hereditarilyLindelof h
  exact ⟨V, interior_mem_nhds.mpr (inter_mem hu hs), first_of_ccc h, IsLindelof.of_coe⟩

private theorem local_ccc (h : ∀ x : X, ∃ S ∈ 𝓝 x, GeneralizedOrderedSpace S) :
    FirstCountableTopology X ∧ LocallyLindelofSpace X := by
  have aux (x : X) : ∃ V ∈ 𝓝 x, FirstCountableTopology V ∧ IsLindelof V := by
    obtain ⟨S, hs, hS⟩ := h x
    exact refine_ccc x hs
  constructor
  · constructor
    intro x
    obtain ⟨V, hv, hV, -⟩ := aux x
    let y : V := ⟨x, mem_of_mem_nhds hv⟩
    have e : Filter.map ((↑) : V → X) (𝓝 y) = 𝓝 x :=
      (map_nhds_subtypeVal y).trans (nhdsWithin_eq_nhds.mpr hv)
    rw [← e]
    infer_instance
  · constructor
    intro x
    obtain ⟨V, hv, -, hV⟩ := aux x
    exact ⟨V, hv, hV⟩

private theorem global_order [GeneralizedOrderedSpace X] :
    FirstCountableTopology X ∧ LocallyLindelofSpace X :=
  local_ccc fun _ ↦ ⟨univ, univ_mem, generalizedOrdered_of_embedding IsEmbedding.subtypeVal⟩

private theorem local_order [LocallyOrderableSpace X] :
    FirstCountableTopology X ∧ LocallyLindelofSpace X := by
  apply local_ccc
  intro x
  obtain ⟨S, hs, ho⟩ := LocallyOrderableSpace.out x
  exact ⟨S, hs, generalizedOrdered_of_orderable ho⟩

/-- The chain condition need only hold near each point to give countable local bases. -/
theorem first_of_locallyCCC [GeneralizedOrderedSpace X] : FirstCountableTopology X :=
  global_order.1

/-- Open neighbourhoods satisfying the chain condition are Lindelöf. -/
theorem locallyLindelof_of_locallyCCC [GeneralizedOrderedSpace X] : LocallyLindelofSpace X :=
  global_order.2

/-- The order used to find a countable local basis can depend on the point. -/
theorem _root_.TopologyByExample.LocallyOrderableSpace.first_of_locallyCCC
    [LocallyOrderableSpace X] : FirstCountableTopology X :=
  local_order.1

/-- Intersect the orderable and chain-condition neighbourhoods before taking interiors. -/
theorem _root_.TopologyByExample.LocallyOrderableSpace.locallyLindelof_of_locallyCCC
    [LocallyOrderableSpace X] : LocallyLindelofSpace X :=
  local_order.2

end ChainCondition
end GeneralizedOrderedSpace
end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Charts on the half-line

Small intervals in a chart give the local order and the local path components.
A common model is preserved and reflected by disjoint sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y M : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace M]

/-- The arc argument needs Hausdorffness only in a neighbourhood of the point. -/
theorem EmbeddedArcs.of_local_hausdorff_path [LocallyHausdorffSpace X]
    [LocallyPathConnectedSpace X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨W, hw, ht⟩ := LocallyHausdorffSpace.out x
  let V := pathComponentIn (U ∩ interior W) x
  have h : x ∈ U ∩ interior W := ⟨hx, mem_interior_iff_mem_nhds.mpr hw⟩
  have hv : V ⊆ W := pathComponentIn_subset.trans (inter_subset_right.trans interior_subset)
  have : T2Space V := (IsEmbedding.inclusion hv).t2Space
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_pathComponentIn h)
  have : InjectivelyPathConnectedSpace V := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ⟨V, (hu.inter isOpen_interior).pathComponentIn x, mem_pathComponentIn_self h,
    pathComponentIn_subset.trans inter_subset_left, EmbeddedArcs.of_arc⟩

namespace LocalModels

/-- The chart condition is vacuous on an empty domain. -/
theorem charts_empty [IsEmpty X] : Charts X M :=
  ⟨fun x ↦ isEmptyElim x⟩

/-- The two summands are open subspaces. -/
theorem charts_sum_iff : Charts (X ⊕ Y) M ↔ Charts X M ∧ Charts Y M := by
  constructor
  · intro h
    exact ⟨⟨fun x ↦ At.pull .inl (h.out (.inl x))⟩, ⟨fun y ↦ At.pull .inr (h.out (.inr y))⟩⟩
  · rintro ⟨hx, hy⟩
    constructor
    rintro (x | y)
    · exact (hx.out x).push .inl
    · exact (hy.out y).push .inr

/-- Compact neighbourhoods can be taken inside a chart. -/
theorem Charts.locally_compact (h : Charts X M) [LocallyCompactSpace M] :
    LocallyCompactSpace X := by
  constructor
  intro x U hu
  obtain ⟨e, hx⟩ := h.out x
  have hy := e.map_source hx
  have hh : e.symm ⁻¹' U ∈ 𝓝 (e x) := by
    rw [← mem_map, e.symm.map_nhds_eq hy, e.left_inv hx]
    exact hu
  obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds _ _
    (inter_mem (e.open_target.mem_nhds hy) hh)
  refine ⟨e.symm '' K, ?_, image_subset_iff.mpr (hs.trans inter_subset_right),
    hc.image_of_continuousOn (e.continuousOn_symm.mono (hs.trans inter_subset_left))⟩
  have hm := image_mem_map (m := e.symm) hk
  rwa [e.symm.map_nhds_eq hy, e.left_inv hx] at hm

/-- Pull back path-connected neighbourhoods of the model point. -/
theorem Charts.locally_path_connected (h : Charts X M) [LocallyPathConnectedSpace M] :
    LocallyPathConnectedSpace X := by
  constructor
  intro x
  obtain ⟨e, hx⟩ := h.out x
  have hy := e.map_source hx
  rw [hasBasis_self]
  intro U hu
  have hh : e.symm ⁻¹' U ∈ 𝓝 (e x) := by
    rw [← mem_map, e.symm.map_nhds_eq hy, e.left_inv hx]
    exact hu
  obtain ⟨K, ⟨hk, hc⟩, hs⟩ := (path_connected_basis _).mem_iff.mp
    (inter_mem (e.open_target.mem_nhds hy) hh)
  change K ⊆ _ at hs
  refine ⟨e.symm '' K, ?_, hc.image' (e.continuousOn_symm.mono
    (hs.trans inter_subset_left)), image_subset_iff.mpr (hs.trans inter_subset_right)⟩
  have hm := image_mem_map (m := e.symm) hk
  rwa [e.symm.map_nhds_eq hy, e.left_inv hx] at hm

/-- Local compactness includes points on the boundary. -/
theorem half_compact (h : Charts X (Ici (0 : ℝ))) : LocallyCompactSpace X := by
  have : LocallyCompactSpace (Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
  exact h.locally_compact

/-- The half-line is convex. -/
theorem half_path (h : Charts X (Ici (0 : ℝ))) : LocallyPathConnectedSpace X := by
  have : LocallyPathConnectedSpace (Ici (0 : ℝ)) := (convex_Ici (0 : ℝ)).locallyPathConnectedSpace
  exact h.locally_path_connected

/-- Pull the order back from a connected neighbourhood in the chart. -/
theorem half_order (h : Charts X (Ici (0 : ℝ))) : LocallyOrderableSpace X := by
  have : LocallyPathConnectedSpace (Ici (0 : ℝ)) := (convex_Ici (0 : ℝ)).locallyPathConnectedSpace
  constructor
  intro x
  obtain ⟨e, hx⟩ := h.out x
  have hy := e.map_source hx
  let V := pathComponentIn e.target (e x)
  have hv : V ⊆ e.target := pathComponentIn_subset
  have : OrdConnected V :=
    (isPathConnected_pathComponentIn hy).isConnected.isPreconnected.ordConnected
  have hv' : V ∈ 𝓝 (e x) := (e.open_target.pathComponentIn _).mem_nhds
    (mem_pathComponentIn_self hy)
  have hm := image_mem_map (m := e.symm) hv'
  rw [e.symm.map_nhds_eq hy, e.left_inv hx] at hm
  exact ⟨e.symm '' V, hm, (Homeomorph.linearlyOrderable_iff
    (e.symm.homeomorphOfImageSubsetSource hv rfl)).mp ⟨inferInstance, inferInstance⟩⟩

/-- The half-line has no isolated points, including its endpoint. -/
theorem half_no_isolated (h : Charts X (Ici (0 : ℝ))) : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  obtain ⟨e, he⟩ := h.out x
  have ho := e.isOpen_image_of_subset_source hx (singleton_subset_iff.mpr he)
  rw [image_singleton] at ho
  exact not_isOpen_singleton _ ho

end LocalModels

end TopologyByExample

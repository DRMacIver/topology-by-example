/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Compact connected sets joining pairs of points

In a locally connected space where each point has a compact neighbourhood,
two points belong to the same component precisely when some compact connected
set contains them. This requires no separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x y : X} {S : Set X}

/-- A component of a compact set is compact, including the empty case
when the designated point is outside the set. -/
theorem isCompact_connectedComponentIn (hs : IsCompact S) (x : X) :
    IsCompact (connectedComponentIn S x) := by
  by_cases h : x ∈ S
  · have : CompactSpace S := isCompact_iff_compactSpace.mp hs
    rw [connectedComponentIn_eq_image h]
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  · rw [connectedComponentIn_eq_empty h]
    exact isCompact_empty

/-- In a locally connected space with compact neighbourhoods, connectedness
of a pair is witnessed by one compact connected set. -/
theorem mem_connectedComponent_iff_exists_compact_connected [LocallyConnectedSpace X]
    [WeaklyLocallyCompactSpace X] :
    y ∈ connectedComponent x ↔ ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ x ∈ K ∧ y ∈ K := by
  refine ⟨fun h ↦ ?_, fun ⟨_, _, hc, hx, hy⟩ ↦ hc.isPreconnected.subset_connectedComponent hx hy⟩
  let T := {z : X | ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ x ∈ K ∧ z ∈ K}
  have hT (z : X) : ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K ∈ 𝓝 z := by
    obtain ⟨S, hs, hz⟩ := exists_compact_mem_nhds z
    exact ⟨_, isCompact_connectedComponentIn hs z,
      isConnected_connectedComponentIn_iff.mpr (mem_of_mem_nhds hz),
      connectedComponentIn_mem_nhds hz⟩
  have hK {K : Set X} (hk : IsCompact K) (hc : IsConnected K) {z : X}
      (hz : z ∈ K) (ht : z ∈ T) : K ⊆ T := by
    obtain ⟨L, hl, hp, hx, hz'⟩ := ht
    exact fun w hw ↦ ⟨L ∪ K, hl.union hk, hp.union ⟨z, hz', hz⟩ hc,
      Or.inl hx, Or.inr hw⟩
  have ht : IsClopen T := by
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro z hz
      obtain ⟨K, hk, hc, hKz⟩ := hT z
      exact Filter.mem_of_superset hKz fun _ hw hw' ↦
        hz (hK hk hc hw hw' (mem_of_mem_nhds hKz))
    · rw [isOpen_iff_mem_nhds]
      intro z hz
      obtain ⟨K, hk, hc, hKz⟩ := hT z
      exact Filter.mem_of_superset hKz (hK hk hc (mem_of_mem_nhds hKz) hz)
  have hx : x ∈ T := ⟨{x}, isCompact_singleton, isConnected_singleton, rfl, rfl⟩
  exact isPreconnected_connectedComponent.subset_isClopen ht
    ⟨x, mem_connectedComponent, hx⟩ h

/-- A locally connected, weakly locally compact, preconnected subspace is
connected by compact connected subsets of the ambient space. -/
theorem exists_compact_connected_subset_of_isPreconnected [LocallyConnectedSpace S]
    [WeaklyLocallyCompactSpace S] (hs : IsPreconnected S) (hx : x ∈ S) (hy : y ∈ S) :
    ∃ K ⊆ S, IsCompact K ∧ IsConnected K ∧ x ∈ K ∧ y ∈ K := by
  have := isPreconnected_iff_preconnectedSpace.mp hs
  have h : (⟨y, hy⟩ : S) ∈ connectedComponent (⟨x, hx⟩ : S) := by
    rw [PreconnectedSpace.connectedComponent_eq_univ]
    exact mem_univ _
  obtain ⟨K, hk, hc, hx', hy'⟩ := mem_connectedComponent_iff_exists_compact_connected.mp h
  exact ⟨Subtype.val '' K, image_subset_iff.mpr fun z _ ↦ z.property,
    hk.image continuous_subtypeVal, hc.image _ continuous_subtypeVal.continuousOn,
    ⟨_, hx', rfl⟩, ⟨_, hy', rfl⟩⟩

end TopologyByExample

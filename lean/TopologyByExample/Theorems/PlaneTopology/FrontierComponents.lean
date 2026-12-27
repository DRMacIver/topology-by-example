/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComponentInclusions
public import TopologyByExample.Theorems.PlaneTopology.FrontierFilling
import TopologyByExample.Theorems.PlaneTopology.FrontierLocal
import TauCetiPlane.Analysis.Normed.Module.DiamFrontier

/-!
# The components of a full compact set and its frontier

Each component meets the frontier in a single component of the
frontier. Inclusion thus gives a homeomorphism of component spaces.
In normed spaces the corresponding components have equal diameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Metric Bornology

namespace TopologyByExample

section Frontier

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]
  [LocallyPathConnectedSpace X] [SimplyConnectedSpace X] {K : Set X} {x : X}

/-- A component of a set with connected complement has connected frontier. -/
theorem isConnected_frontier_component_of_isConnected_compl (hu : IsConnected Kᶜ) (hx : x ∈ K) :
    IsConnected (frontier (connectedComponentIn K x)) := by
  simpa only [compl_compl] using
    isConnected_frontier_connectedComponentIn_compl hu (show x ∉ Kᶜ from not_not.mpr hx)

/-- Taking a frontier commutes with taking the component at a boundary point
of a closed set with connected complement. -/
theorem connectedComponentIn_frontier_eq (hk : IsClosed K) (hu : IsConnected Kᶜ)
    (hx : x ∈ frontier K) :
    connectedComponentIn (frontier K) x = frontier (connectedComponentIn K x) := by
  refine Subset.antisymm ?_ ?_
  · rw [frontier_connectedComponentIn_eq_inter_frontier hk]
    exact subset_inter (connectedComponentIn_mono x hk.frontier_subset)
      (connectedComponentIn_subset _ _)
  apply (isConnected_frontier_component_of_isConnected_compl hu
    (hk.frontier_subset hx)).isPreconnected.subset_connectedComponentIn
  · rw [frontier_connectedComponentIn_eq_inter_frontier hk]
    exact ⟨mem_connectedComponentIn (hk.frontier_subset hx), hx⟩
  exact frontier_connectedComponentIn_subset_frontier _ _

variable [T2Space X]

/-- For a compact set with connected complement, inclusion of its frontier
is a homeomorphism on the quotients by connected components. -/
theorem isHomeomorph_connectedComponentsMap_frontier (hk : IsCompact K) (hu : IsConnected Kᶜ) :
    IsHomeomorph (continuous_inclusion hk.isClosed.frontier_subset).connectedComponentsMap := by
  rw [isHomeomorph_connectedComponentsMap_inclusion_iff
    (hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset) hk]
  intro y hy
  rw [← frontier_connectedComponentIn_eq_inter_frontier hk.isClosed]
  exact isConnected_frontier_component_of_isConnected_compl hu hy

end Frontier

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {K : Set E} {x : E}

/-- Corresponding components have equal diameter. -/
theorem diam_connectedComponentIn_frontier (hk : IsCompact K) (hu : IsConnected Kᶜ)
    (hx : x ∈ frontier K) :
    diam (connectedComponentIn (frontier K) x) = diam (connectedComponentIn K x) := by
  rw [connectedComponentIn_frontier_eq hk.isClosed hu hx]
  exact TauCeti.diam_frontier (hk.isBounded.subset (connectedComponentIn_subset _ _))

/-- A bounded closed subset of a normed space with connected complement
is totally disconnected iff its frontier is. -/
theorem isTotallyDisconnected_frontier_iff_of_isConnected_compl (hk : IsClosed K)
    (hb : IsBounded K) (hu : IsConnected Kᶜ) :
    IsTotallyDisconnected (frontier K) ↔ IsTotallyDisconnected K := by
  refine ⟨fun ht A hs ha ↦ ?_, fun ht A hs ↦ ht A (hs.trans hk.frontier_subset)⟩
  rcases A.subsingleton_or_nontrivial with h | h
  · exact h
  obtain ⟨y, hy⟩ := h.nonempty
  have hd := diam_pos (h.mono (ha.subset_connectedComponentIn hy hs))
    (hb.subset (connectedComponentIn_subset _ _))
  have hcon := isConnected_frontier_component_of_isConnected_compl hu (hs hy)
  have he := diam_subsingleton (ht _ (frontier_connectedComponentIn_subset_frontier _ _)
    hcon.isPreconnected)
  rw [TauCeti.diam_frontier (hb.subset (connectedComponentIn_subset _ _))] at he
  exact (hd.ne' he).elim

end TopologyByExample

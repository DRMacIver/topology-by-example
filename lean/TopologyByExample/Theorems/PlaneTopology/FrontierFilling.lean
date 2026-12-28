/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.PlaneTopology.FrontierComplementary
public import TopologyByExample.Theorems.PlaneTopology.FrontierCover
public import TauCetiPlane.Topology.FilledHull
public import TauCetiPlane.Topology.ConnectedComponents
import TauCetiPlane.Topology.Frontier

/-!
# Filling complementary components

Taking the complement of a single complementary domain, or filling all
bounded complementary domains, preserves local connectedness of a closed
set. For preconnected sets in a preconnected ambient space it also
preserves preconnectedness. In a simply connected, locally path connected
normal space, unicoherence then gives connectedness of the boundary of
each complementary domain of a connected set, without assuming that
the set is compact or locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Set TauCeti

namespace TopologyByExample

section Components

variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] {S : Set X}

/-- The complement of any complementary domain of a closed locally
connected set is locally connected. -/
theorem locallyConnectedSpace_compl_connectedComponentIn_compl
    (hs : IsClosed S) [LocallyConnectedSpace S] (x : X) :
    LocallyConnectedSpace ↥((connectedComponentIn Sᶜ x)ᶜ) := by
  refine locallyConnectedSpace_of_frontier_subset (B := S) ?_ ?_
  · rw [frontier_compl]
    simpa only [compl_compl] using frontier_connectedComponentIn_subset_compl hs.isOpen_compl x
  · exact fun _ hy h ↦ connectedComponentIn_subset _ _ h hy

/-- The frontier of a component is contained in the frontier of the set. -/
theorem frontier_connectedComponentIn_subset_frontier (S : Set X) (x : X) :
    frontier (connectedComponentIn S x) ⊆ frontier S :=
  fun _ h ↦ ⟨closure_mono (connectedComponentIn_subset _ _) h.1,
    frontier_connectedComponentIn_subset_compl_interior x h⟩

variable [Bornology X]

/-- Filling the bounded complementary domains adds no boundary points. -/
theorem frontier_filledHull_subset_frontier (hs : IsClosed S) :
    frontier (filledHull S) ⊆ frontier S := by
  intro x hx
  have h : x ∈ S := by
    by_contra hno
    exact hx.2 (hs.isOpen_filledHull_sdiff.subset_interior_iff.mpr sdiff_subset
      ⟨hs.isClosed_filledHull.frontier_subset hx, hno⟩)
  exact ⟨subset_closure h, fun hi ↦ hx.2 (interior_mono subset_filledHull hi)⟩

/-- Filling preserves preconnectedness of a closed set. -/
theorem isPreconnected_filledHull [PreconnectedSpace X] (hs : IsClosed S)
    (hc : IsPreconnected S) : IsPreconnected (filledHull S) :=
  isPreconnected_of_frontier_subset hc
    ((frontier_filledHull_subset_frontier hs).trans hs.frontier_subset) subset_filledHull

/-- Filling preserves local connectedness of a closed set. -/
theorem locallyConnectedSpace_filledHull (hs : IsClosed S) [LocallyConnectedSpace S] :
    LocallyConnectedSpace (filledHull S) :=
  locallyConnectedSpace_of_frontier_subset
    ((frontier_filledHull_subset_frontier hs).trans hs.frontier_subset) subset_filledHull

end Components

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]
  [LocallyPathConnectedSpace X] [SimplyConnectedSpace X] {K : Set X}

/-- In a simply connected, locally path connected normal space, the
frontier of every complementary component of a connected set is
connected. The set itself need not be locally connected. -/
theorem isConnected_frontier_connectedComponentIn_compl
    (hc : IsConnected K) {x : X} (hx : x ∉ K) :
    IsConnected (frontier (connectedComponentIn Kᶜ x)) := by
  have hx' := mem_connectedComponentIn (show x ∈ Kᶜ from hx)
  obtain ⟨y, hy⟩ := hc.nonempty
  have hy' : y ∉ connectedComponentIn Kᶜ x := fun h ↦ connectedComponentIn_subset _ _ h hy
  obtain ⟨z, -, hz⟩ := isPreconnected_univ.inter_frontier_nonempty
    ⟨x, mem_univ _, hx'⟩ ⟨y, mem_univ _, hy'⟩
  exact ⟨⟨z, hz⟩, (isPreconnected_frontier_iff_closures _).mpr
    ⟨isPreconnected_connectedComponentIn.closure,
      (isPreconnected_compl_connectedComponentIn_compl hc.isPreconnected hx).closure⟩⟩

end TopologyByExample

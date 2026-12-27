/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Topology.FilledHull
public import Mathlib.Topology.Connected.LocallyConnected
import TauCetiPlane.Topology.ConnectedComponents

/-!
# Filling connected sets and components

In a locally connected connected space the closure of any complementary
component of a nonempty set meets the closure of the set. It follows
that filling in the bounded components preserves connectedness and
that components of a set without bounded complementary components
have the same property. No compatibility between the topology and
the bornology is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] [PreconnectedSpace X]
  {S : Set X} {x y : X}

/-- The closure of each complementary component of a nonempty set touches
the closure of the original set. -/
theorem closure_inter_closure_component_compl (hs : S.Nonempty) (hy : y ∉ S) :
    (closure S ∩ closure (connectedComponentIn Sᶜ y)).Nonempty := by
  obtain ⟨x, hx⟩ := hs
  have hn : connectedComponentIn Sᶜ y ≠ univ :=
    (ne_univ_iff_exists_notMem _).mpr
      ⟨x, fun h ↦ connectedComponentIn_subset _ _ h hx⟩
  obtain ⟨z, hz⟩ := nonempty_frontier_iff.mpr
    ⟨⟨y, mem_connectedComponentIn hy⟩, hn⟩
  have h := frontier_connectedComponentIn_subset_compl_interior y hz
  rw [← closure_compl, compl_compl] at h
  exact ⟨z, h, hz.1⟩

variable [Bornology X]

omit [LocallyConnectedSpace X] [PreconnectedSpace X] in
/-- Bounded complementary components have their entire closure in the
filled hull, even when the original set is not closed. -/
theorem closure_component_subset_filledHull (hy : y ∈ filledHull S) :
    closure (connectedComponentIn Sᶜ y) ⊆ filledHull S := by
  intro z hz
  by_cases h : z ∈ S
  · exact subset_filledHull h
  have hz' : z ∈ connectedComponentIn Sᶜ y := by
    rw [← closure_connectedComponentIn_inter_self]
    exact ⟨hz, h⟩
  exact (mem_filledHull_iff_of_mem_connectedComponentIn hz').mpr hy

/-- Filling preserves connectedness. -/
theorem isConnected_filledHull (hs : IsConnected S) : IsConnected (filledHull S) := by
  obtain ⟨x, hx⟩ := hs.nonempty
  have h : connectedComponentIn (filledHull S) x = filledHull S := by
    refine Subset.antisymm (connectedComponentIn_subset _ _) ?_
    intro y hy
    by_cases hy' : y ∈ S
    · exact hs.isPreconnected.subset_connectedComponentIn hx subset_filledHull hy'
    obtain ⟨z, hz, hz'⟩ := closure_inter_closure_component_compl hs.nonempty hy'
    have hD := closure_component_subset_filledHull hy
    have hi : IsPreconnected (insert z S) := hs.isPreconnected.subset_closure
      (subset_insert _ _) (insert_subset hz subset_closure)
    have hu := hi.union z (mem_insert _ _) hz' isPreconnected_connectedComponentIn.closure
    exact hu.subset_connectedComponentIn (mem_union_left _ (mem_insert_of_mem _ hx))
      (union_subset (insert_subset (hD hz') subset_filledHull) hD)
      (mem_union_right _ (subset_closure (mem_connectedComponentIn hy')))
  exact h ▸ isConnected_connectedComponentIn_iff.mpr (subset_filledHull hx)

/-- Any component of a set which contains its filled hull also contains
its own filled hull. -/
theorem filledHull_connectedComponentIn (hs : filledHull S ⊆ S) (hx : x ∈ S) :
    filledHull (connectedComponentIn S x) = connectedComponentIn S x := by
  have hc := isConnected_connectedComponentIn_iff.mpr hx
  exact Subset.antisymm ((isConnected_filledHull hc).isPreconnected.subset_connectedComponentIn
    (subset_filledHull (mem_connectedComponentIn hx))
    ((filledHull_mono (connectedComponentIn_subset S x)).trans hs)) subset_filledHull

end TopologyByExample

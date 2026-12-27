/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
import TauCetiPlane.Topology.Frontier

/-!
# Approximating a frontier by component frontiers

A neighbourhood of a boundary point contains a connected neighbourhood
meeting both a set and its complement. The smaller neighbourhood must
therefore meet the frontier of some component of the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] {U A : Set X}

/-- A neighbourhood of a boundary point meets the frontier of a
component of the set which meets the same neighbourhood. -/
theorem exists_mem_frontier_component {x : X} (hx : x ∈ frontier U)
    {V : Set X} (hv : V ∈ 𝓝 x) :
    ∃ y ∈ U ∩ V, (V ∩ frontier (connectedComponentIn U y)).Nonempty := by
  rw [frontier_eq_closure_inter_closure] at hx
  have hc := connectedComponentIn_mem_nhds hv
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx.1 _ hc
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp hx.2 _ hc
  obtain ⟨w, hw, hw'⟩ := isPreconnected_connectedComponentIn.inter_frontier_nonempty
    ⟨y, hy, mem_connectedComponentIn hy'⟩
    ⟨z, hz, fun he ↦ hz' (connectedComponentIn_subset _ _ he)⟩
  exact ⟨y, ⟨hy', connectedComponentIn_subset _ _ hy⟩,
    w, connectedComponentIn_subset _ _ hw, hw'⟩

/-- Approximability on component frontiers implies approximability on
the entire frontier. -/
theorem frontier_subset_closure_of_component_frontiers
    (h : ∀ y ∈ U, frontier (connectedComponentIn U y) ⊆ closure A) :
    frontier U ⊆ closure A := by
  intro x hx
  rw [← closure_closure (s := A)]
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨y, hy, z, hz, hz'⟩ := exists_mem_frontier_component hx hv
  exact ⟨z, hz, h _ hy.1 hz'⟩

end TopologyByExample

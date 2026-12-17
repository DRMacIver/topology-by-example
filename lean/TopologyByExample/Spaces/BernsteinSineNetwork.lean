/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BernsteinGraphCategory
public import TopologyByExample.Theorems.BernsteinGraphPaths
public import TopologyByExample.Spaces.SineContinuumNetwork

/-!
# The sine continuum network with a Bernstein graph

The graph meets every dense Gδ densely. Its vertical fibres have size at most
one, preserving a countable dispersion set for the union. All compact subsets
of the graph are countable, so the union still has only constant paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BernsteinSineNetwork

open SineContinuumNetwork (net E)

/-- The second coordinate of the ambient vector space. -/
abbrev Y := C(SineInsertionConstruction.Space, ℝ)

/-- Add the whole partial Bernstein graph to the sine continuum network. -/
def carrier : Set E := net.carrier ∪ BernsteinGraph.graph Y

/-- The subspace of the ambient vector space obtained by adding the graph. -/
abbrev Space := ↥carrier

instance : Nontrivial Space := net.nontrivial subset_union_left

instance : PreconnectedSpace Space := net.connected subset_union_left

instance : LocallyConnectedSpace Space := net.locallyConnected subset_union_left

instance : TotallyPathDisconnectedSpace Space := BernsteinGraph.pathless net subset_rfl

instance : BaireSpace Space := BernsteinGraph.baire subset_union_right

/-- The first projection has at most one added point per level. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Space := by
  apply SineContinuumNetwork.dispersion _ subset_union_left
  intro t
  apply Set.Subsingleton.countable
  intro x hx y hy
  exact BernsteinGraph.graph_injOn (hx.1.resolve_left hx.2.1) (hy.1.resolve_left hy.2.1)
    (hx.2.2.trans hy.2.2.symm)

end TopologyByExample.BernsteinSineNetwork

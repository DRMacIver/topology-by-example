/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphConnected
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphCoordinates
public import TopologyByExample.Theorems.RealVectorSubspaces
import TopologyByExample.Theorems.ComplexDynamics.QuadraticGraph
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Parameter and dynamical pairs for the quadratic family

The Julia and filled Julia graphs are connected subspaces of
complex two-space. The escaping pairs form an open path connected
manifold. All three spaces have sections near infinity for projection
to the second coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The space of pairs of a parameter and one of its Julia points. -/
abbrev QuadraticJuliaGraph := ↥quadraticJuliaGraph

/-- The space of pairs with bounded forward orbit. -/
abbrev QuadraticFilledJuliaGraph := ↥quadraticFilledJuliaGraph

/-- The space of pairs with escaping forward orbit. -/
abbrev QuadraticEscapePairs := ↥(quadraticFilledJuliaGraphᶜ)

namespace QuadraticJuliaGraph

/-- The Julia graph has a point over every parameter. -/
theorem nonempty : Nonempty QuadraticJuliaGraph :=
  nonempty_coe_sort.mpr isConnected_quadraticJuliaGraph.nonempty

/-- The Julia graph is connected. -/
theorem connectedSpace : ConnectedSpace QuadraticJuliaGraph :=
  isConnected_iff_connectedSpace.mp isConnected_quadraticJuliaGraph

/-- A compatible complete metric exists, even though the subspace
metric need not be complete. -/
theorem polish :
    SeparableSpace QuadraticJuliaGraph ∧ IsCompletelyMetrizableSpace QuadraticJuliaGraph := by
  have := polishSpace_quadraticJuliaGraph
  exact ⟨inferInstance, inferInstance⟩

/-- Projection to the dynamical coordinate admits a section near infinity. -/
theorem exteriorSection : HasExteriorSection (fun p : QuadraticJuliaGraph ↦ p.val.2) :=
  hasExteriorSection_of_quadraticJuliaGraph_subset Subset.rfl

end QuadraticJuliaGraph

namespace QuadraticFilledJuliaGraph

/-- The filled graph contains the Julia graph. -/
theorem nonempty : Nonempty QuadraticFilledJuliaGraph :=
  nonempty_coe_sort.mpr isConnected_quadraticFilledJuliaGraph.nonempty

/-- The filled graph is connected. -/
theorem connectedSpace : ConnectedSpace QuadraticFilledJuliaGraph :=
  isConnected_iff_connectedSpace.mp isConnected_quadraticFilledJuliaGraph

/-- The filled graph is closed in complex two-space. -/
theorem locallyCompactSpace : LocallyCompactSpace QuadraticFilledJuliaGraph :=
  isClosed_graph_filledJuliaSet.isClosedEmbedding_subtypeVal.locallyCompactSpace

/-- The exterior section of the Julia graph also lies in the filled graph. -/
theorem exteriorSection : HasExteriorSection (fun p : QuadraticFilledJuliaGraph ↦ p.val.2) :=
  hasExteriorSection_of_quadraticJuliaGraph_subset quadraticJuliaGraph_subset

end QuadraticFilledJuliaGraph

namespace QuadraticEscapePairs

/-- Some pairs escape. -/
theorem nonempty : Nonempty QuadraticEscapePairs :=
  nonempty_coe_sort.mpr isPathConnected_compl_quadraticFilledJuliaGraph.nonempty

/-- Escaping pairs form a single path component. -/
theorem pathConnectedSpace : PathConnectedSpace QuadraticEscapePairs :=
  isPathConnected_iff_pathConnectedSpace.mp isPathConnected_compl_quadraticFilledJuliaGraph

/-- The escaping pairs form a manifold without boundary. -/
theorem manifold : LocalModels.Manifold false QuadraticEscapePairs :=
  LocalModels.manifold_of_isOpen_normed isClosed_graph_filledJuliaSet.isOpen_compl

end QuadraticEscapePairs

end TopologyByExample

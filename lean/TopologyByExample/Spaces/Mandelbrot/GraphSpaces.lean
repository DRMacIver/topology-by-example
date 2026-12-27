/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.QuadraticGraphs
public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphCategory
public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphLocalConnectivity
public import TopologyByExample.Spaces.Mandelbrot.BoundaryGraphLoops
import TopologyByExample.Spaces.Mandelbrot.BoundaryCircle
import TopologyByExample.Theorems.FixedPointRetractions
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Julia graphs associated to the bifurcation locus

The closure of the Julia graph adds the filled fibres precisely
over the Mandelbrot boundary. Restriction of the Julia graph or
the filled graph to those parameters still gives a connected
space, with the boundary as a retract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The frontier of the filled graph, equivalently the closure of
the Julia graph. -/
abbrev JuliaGraphClosure := ↥(frontier quadraticFilledJuliaGraph)

/-- The graph of the Julia sets on the Mandelbrot boundary. -/
abbrev BoundaryJuliaGraph := ↥boundaryJuliaGraph

/-- The graph of the filled Julia sets on the Mandelbrot boundary. -/
abbrev BoundaryFilledJuliaGraph := ↥boundaryFilledJuliaGraph

namespace JuliaGraphClosure

/-- The closure contains every Julia fibre. -/
theorem nonempty : Nonempty JuliaGraphClosure :=
  nonempty_coe_sort.mpr isConnected_frontier_quadraticFilledJuliaGraph.nonempty

/-- The closure of a connected space remains connected. -/
theorem connectedSpace : ConnectedSpace JuliaGraphClosure :=
  isConnected_iff_connectedSpace.mp isConnected_frontier_quadraticFilledJuliaGraph

/-- The closure is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace JuliaGraphClosure :=
  isClosed_frontier.isClosedEmbedding_subtypeVal.locallyCompactSpace

/-- The Julia section near infinity persists in the closure. -/
theorem exteriorSection : HasExteriorSection (fun p : JuliaGraphClosure ↦ p.val.2) :=
  hasExteriorSection_of_quadraticJuliaGraph_subset quadraticJuliaGraph_subset_frontier

end JuliaGraphClosure

namespace BoundaryJuliaGraph

/-- There are Julia points over the Mandelbrot boundary. -/
theorem nonempty : Nonempty BoundaryJuliaGraph :=
  nonempty_coe_sort.mpr isConnected_boundaryJuliaGraph.nonempty

/-- Connectedness persists upon restriction to the Mandelbrot boundary. -/
theorem connectedSpace : ConnectedSpace BoundaryJuliaGraph :=
  isConnected_iff_connectedSpace.mp isConnected_boundaryJuliaGraph

/-- A compatible complete metric exists. -/
theorem polish :
    SeparableSpace BoundaryJuliaGraph ∧ IsCompletelyMetrizableSpace BoundaryJuliaGraph := by
  have := polishSpace_boundaryJuliaGraph
  exact ⟨inferInstance, inferInstance⟩

end BoundaryJuliaGraph

/-- The filled graph over the Mandelbrot boundary is connected. -/
theorem isConnected_boundaryFilledJuliaGraph : IsConnected boundaryFilledJuliaGraph :=
  isConnected_quadraticFilledJuliaGraph_inter_fst isConnected_frontier_mandelbrotSet
    isCompact_mandelbrotSet.isClosed.frontier_subset

namespace BoundaryFilledJuliaGraph

/-- The restricted filled graph is nonempty. -/
theorem nonempty : Nonempty BoundaryFilledJuliaGraph :=
  nonempty_coe_sort.mpr isConnected_boundaryFilledJuliaGraph.nonempty

/-- The restricted filled graph is connected. -/
theorem connectedSpace : ConnectedSpace BoundaryFilledJuliaGraph :=
  isConnected_iff_connectedSpace.mp isConnected_boundaryFilledJuliaGraph

/-- Properness of the parameter projection gives compactness over
the compact boundary. -/
theorem compactSpace : CompactSpace BoundaryFilledJuliaGraph :=
  isCompact_iff_compactSpace.mp isCompact_boundaryFilledJuliaGraph

end BoundaryFilledJuliaGraph

/-- A graph over the boundary containing the Julia sets fails
the fixed-point property as the boundary is a retract. -/
theorem overMandelbrotBoundary.not_fixedPointProperty {R : Set (ℂ × ℂ)}
    (hr : quadraticJuliaGraph ⊆ R) : ¬FixedPointProperty (overMandelbrotBoundary R) := by
  obtain ⟨i, r, h, -⟩ := overMandelbrotBoundary.retract hr
  intro
  exact MandelbrotBoundary.not_fixedPointProperty (FixedPointProperty.of_retraction r i h)

end TopologyByExample

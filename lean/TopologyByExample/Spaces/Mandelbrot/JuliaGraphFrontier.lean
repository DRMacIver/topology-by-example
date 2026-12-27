/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import TopologyByExample.Spaces.Mandelbrot.Hyperbolicity
import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphConnected
import TopologyByExample.Theorems.ComplexDynamics.JuliaSections
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTrapping

/-!
# The boundary of the total space of filled Julia sets

Over the Mandelbrot boundary a whole filled Julia set lies on the
boundary of the filled graph. Elsewhere just the Julia set does.
The parameter perturbations used at the boundary can keep the
dynamical coordinate fixed throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {c z : ℂ}

/-- A fibrewise boundary point lies on the total boundary. -/
theorem quadraticJuliaGraph_subset_frontier :
    quadraticJuliaGraph ⊆ frontier quadraticFilledJuliaGraph := by
  rintro ⟨c, z⟩ hz
  have hf : Continuous (Prod.mk c : ℂ → ℂ × ℂ) := continuous_const.prodMk continuous_id
  exact hf.frontier_preimage_subset quadraticFilledJuliaGraph hz

/-- Over the Mandelbrot boundary the closure of the Julia graph
contains the entire filled fibre. -/
theorem mem_closure_quadraticJuliaGraph_of_mem_frontier (hc : c ∈ frontier mandelbrotSet)
    (hz : z ∈ filledJuliaSet c) : (c, z) ∈ closure quadraticJuliaGraph := by
  have hf : Continuous (fun b : ℂ ↦ (b, z)) := continuous_id.prodMk continuous_const
  exact hf.closure_preimage_subset quadraticJuliaGraph
    (mem_closure_setOf_mem_juliaSet_of_mem_frontier hc hz)

/-- The total boundary agrees with the Julia graph away from the
Mandelbrot boundary and has filled fibres there. -/
theorem mem_frontier_quadraticFilledJuliaGraph_iff :
    (c, z) ∈ frontier quadraticFilledJuliaGraph ↔
      z ∈ juliaSet c ∨ c ∈ frontier mandelbrotSet ∧ z ∈ filledJuliaSet c := by
  constructor
  · intro h
    have hz : z ∈ filledJuliaSet c := isClosed_graph_filledJuliaSet.frontier_subset h
    by_cases hc : c ∈ frontier mandelbrotSet
    · exact .inr ⟨hc, hz⟩
    · exact .inl ⟨subset_closure hz,
        fun hi ↦ h.2 ((isExpandingQuadratic_iff_notMem_frontier.mpr hc).mem_interior_family hi)⟩
  · rintro (hz | ⟨hc, hz⟩)
    · exact quadraticJuliaGraph_subset_frontier hz
    · exact closure_minimal quadraticJuliaGraph_subset_frontier isClosed_frontier
        (mem_closure_quadraticJuliaGraph_of_mem_frontier hc hz)

/-- The Julia graph is dense in the boundary of the filled graph. -/
theorem closure_quadraticJuliaGraph :
    closure quadraticJuliaGraph = frontier quadraticFilledJuliaGraph := by
  refine (closure_minimal quadraticJuliaGraph_subset_frontier isClosed_frontier).antisymm ?_
  rintro ⟨c, z⟩ h
  rcases mem_frontier_quadraticFilledJuliaGraph_iff.mp h with hz | ⟨hc, hz⟩
  · exact subset_closure hz
  · exact mem_closure_quadraticJuliaGraph_of_mem_frontier hc hz

/-- Joint stability of boundedness requires a parameter off the
Mandelbrot boundary and an interior point of the filled fibre. -/
theorem mem_interior_quadraticFilledJuliaGraph_iff :
    (c, z) ∈ interior quadraticFilledJuliaGraph ↔
      c ∉ frontier mandelbrotSet ∧ z ∈ interior (filledJuliaSet c) := by
  constructor
  · intro h
    have hn : (c, z) ∉ frontier quadraticFilledJuliaGraph := fun hf ↦ hf.2 h
    have hz : z ∈ filledJuliaSet c :=
      (show (c, z) ∈ quadraticFilledJuliaGraph from interior_subset h)
    rw [mem_frontier_quadraticFilledJuliaGraph_iff] at hn
    exact ⟨fun hc ↦ hn (.inr ⟨hc, hz⟩),
      by_contra fun hi ↦ hn (.inl ⟨subset_closure hz, hi⟩)⟩
  · exact fun h ↦ (isExpandingQuadratic_iff_notMem_frontier.mpr h.1).mem_interior_family h.2

/-- Connectedness of the total boundary follows by density. -/
theorem isConnected_frontier_quadraticFilledJuliaGraph :
    IsConnected (frontier quadraticFilledJuliaGraph) :=
  closure_quadraticJuliaGraph ▸ isConnected_quadraticJuliaGraph.closure

end TopologyByExample

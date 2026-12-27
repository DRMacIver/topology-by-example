/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaStablePaths
public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphBoundaryFibres
import TopologyByExample.Spaces.Mandelbrot.BoundaryGroups
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import TopologyByExample.Theorems.ComplexDynamics.QuadraticGraph

/-!
# Dense path components in four Julia graphs

The stable part is dense in every graph between the Julia graph
and the filled graph. For either of these and the frontier of the
filled graph, the complement of one path component is nowhere dense.
Even over boundary parameters alone the Julia graph has a component
dense in every fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The graph over the Mandelbrot boundary has a path component
which meets each of its Julia fibres densely. -/
theorem juliaSet_subset_closure_pathComponent_boundary {c : ℂ} (hc : c ∈ frontier mandelbrotSet) :
    juliaSet c ⊆ closure (Prod.mk c ⁻¹' pathComponentIn boundaryJuliaGraph (-2, 0)) :=
  juliaSet_subset_closure_pathComponent
    (isPathConnected_iff_pathConnectedSpace.mpr MandelbrotBoundary.pathConnectedSpace)
    isCompact_mandelbrotSet.isClosed.frontier_subset
    real_endpoints_mem_frontier_mandelbrotSet.1 (fun _ h _ hz ↦ ⟨hz, h⟩) hc

/-- Density of the path component of the critical point at
minus two, within the Julia graph over the boundary. -/
theorem boundaryJuliaGraph_subset_closure_pathComponent :
    boundaryJuliaGraph ⊆ closure (pathComponentIn boundaryJuliaGraph (-2, 0)) := by
  rintro ⟨c, z⟩ ⟨hz, hc⟩
  have hf : Continuous (Prod.mk c : ℂ → ℂ × ℂ) := continuous_const.prodMk continuous_id
  exact hf.closure_preimage_subset _ (juliaSet_subset_closure_pathComponent_boundary hc hz)

/-- In any intermediate graph the boundary fibres together form
a closed nowhere dense subspace. -/
theorem nowhereDense_boundaryFibres {G : Set (ℂ × ℂ)} (hj : quadraticJuliaGraph ⊆ G)
    (hk : G ⊆ quadraticFilledJuliaGraph) :
    IsClosed {p : G | p.val.1 ∈ frontier mandelbrotSet} ∧
    IsNowhereDense {p : G | p.val.1 ∈ frontier mandelbrotSet} := by
  have hd : Dense (frontier mandelbrotSet)ᶜ :=
    interior_eq_empty_iff_dense_compl.mp (interior_frontier isCompact_mandelbrotSet.isClosed)
  have hd' := Subtype.dense_iff.mp (hd.preimage isOpenMap_fst_quadraticJuliaGraph)
  refine isClosed_isNowhereDense_iff_compl.mpr ⟨isClosed_frontier.isOpen_compl.preimage
    (continuous_fst.comp continuous_subtypeVal), Subtype.dense_iff.mpr ?_⟩
  rintro ⟨c, z⟩ hz
  by_cases hc : c ∈ frontier mandelbrotSet
  · refine closure_minimal (hd'.trans (closure_mono ?_)) isClosed_closure
      (mem_closure_quadraticJuliaGraph_of_mem_frontier hc (hk hz))
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨⟨p.val, hj p.property⟩, hp, rfl⟩
  · exact subset_closure ⟨⟨(c, z), hz⟩, hc, rfl⟩

/-- A single path component contains a dense open subset of the
Julia graph. -/
theorem nowhereDense_compl_pathComponent_quadraticJuliaGraph :
    IsNowhereDense {p : quadraticJuliaGraph |
      p.val ∉ pathComponentIn quadraticJuliaGraph (-2, 0)} := by
  apply (nowhereDense_boundaryFibres Subset.rfl quadraticJuliaGraph_subset).2.mono
  exact fun p hp ↦ Classical.byContradiction fun h ↦ hp
    (mem_pathComponent_quadraticJuliaGraph_of_stable h p.property)

/-- A single path component contains a dense open subset of the
graph of bounded orbits. -/
theorem nowhereDense_compl_pathComponent_quadraticFilledJuliaGraph :
    IsNowhereDense {p : quadraticFilledJuliaGraph |
      p.val ∉ pathComponentIn quadraticFilledJuliaGraph (-2, 0)} := by
  apply (nowhereDense_boundaryFibres quadraticJuliaGraph_subset Subset.rfl).2.mono
  exact fun p hp ↦ Classical.byContradiction fun h ↦ hp
    (mem_pathComponent_quadraticFilledJuliaGraph_of_stable h p.property)

/-- A single path component contains a dense open subset of the
frontier of the graph of bounded orbits. -/
theorem nowhereDense_compl_pathComponent_juliaGraphClosure :
    IsNowhereDense {p : frontier quadraticFilledJuliaGraph |
      p.val ∉ pathComponentIn (frontier quadraticFilledJuliaGraph) (-2, 0)} := by
  apply (nowhereDense_boundaryFibres quadraticJuliaGraph_subset_frontier
    isClosed_graph_filledJuliaSet.frontier_subset).2.mono
  intro p hp
  by_contra hc
  have hz := (mem_frontier_quadraticFilledJuliaGraph_iff.mp p.property).resolve_right
    (fun h ↦ hc h.1)
  exact hp (pathComponentIn_mono quadraticJuliaGraph_subset_frontier
    (mem_pathComponent_quadraticJuliaGraph_of_stable hc hz))

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphFrontier
public import TopologyByExample.Spaces.Mandelbrot.JuliaDiscontinuities
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLocalTopology
import TopologyByExample.Theorems.CompactNeighbourhoods
import TopologyByExample.Theorems.ConnectedRelations
import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphConnected
import TopologyByExample.Spaces.MandelbrotBoundary
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Boundary fibres of the Julia graph

Over the Mandelbrot boundary, every Julia point lies in the closure
of the interiors of the filled fibres. This detects the points of
the Julia graph admitting compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

/-- Julia sets over boundary parameters. -/
noncomputable def boundaryJuliaGraph : Set (ℂ × ℂ) :=
  quadraticJuliaGraph ∩ Prod.fst ⁻¹' frontier mandelbrotSet

/-- Filled Julia sets over boundary parameters. -/
noncomputable def boundaryFilledJuliaGraph : Set (ℂ × ℂ) :=
  quadraticFilledJuliaGraph ∩ Prod.fst ⁻¹' frontier mandelbrotSet

/-- These filled fibres have compact total space. -/
theorem isCompact_boundaryFilledJuliaGraph : IsCompact boundaryFilledJuliaGraph :=
  isCompact_quadraticFilledJuliaGraph_inter_fst (isCompact_mandelbrotSet.of_isClosed_subset
    isClosed_frontier isCompact_mandelbrotSet.isClosed.frontier_subset)

/-- The Julia graph over the boundary is connected. -/
theorem isConnected_boundaryJuliaGraph : IsConnected boundaryJuliaGraph :=
  isConnected_quadraticJuliaGraph_inter_fst isConnected_frontier_mandelbrotSet
    isCompact_mandelbrotSet.isClosed.frontier_subset

/-- The Julia graph over the boundary is Polish. -/
theorem polishSpace_boundaryJuliaGraph : PolishSpace boundaryJuliaGraph :=
  (isGδ_quadraticJuliaGraph.inter
    (isClosed_frontier.preimage continuous_fst).isGδ).polishSpace

/-- To approximate the graph over the boundary it suffices to
approximate the Julia sets at parabolic parameters. -/
theorem boundaryJuliaGraph_subset_closure_of_parabolic {S : Set (ℂ × ℂ)}
    (h : ∀ b ∈ quadraticParabolicSet, juliaSet b ⊆ Prod.mk b ⁻¹' closure S) :
    boundaryJuliaGraph ⊆ closure S := by
  rintro ⟨c, z⟩ ⟨hz, hc⟩
  apply mem_closure_iff.mpr
  intro U hu huz
  have ho := isOpen_fst_image_of_open_hits (fun _ ↦ isOpen_setOf_juliaSet_inter_nonempty) hu
  have hcl : c ∈ closure quadraticParabolicSet := by rw [closure_quadraticParabolicSet]; exact hc
  obtain ⟨b, ⟨⟨b, w⟩, ⟨hw, hwu⟩, rfl⟩, hb⟩ :=
    mem_closure_iff.mp hcl _ ho ⟨(c, z), ⟨hz, huz⟩, rfl⟩
  exact mem_closure_iff.mp (h b hb hw) U hu hwu

/-- Every point of a Julia set over a boundary parameter is
approximated by interior points of filled sets over parabolic
parameters, with both coordinates allowed to vary. -/
theorem boundaryJuliaGraph_subset_closure_sdiff :
    boundaryJuliaGraph ⊆ closure (boundaryFilledJuliaGraph \ boundaryJuliaGraph) := by
  apply boundaryJuliaGraph_subset_closure_of_parabolic
  intro b hb w hw
  have hn : (interior (filledJuliaSet b)).Nonempty :=
    ⟨0, zero_mem_interior_filledJuliaSet_of_parabolic hb⟩
  have hcw : w ∈ closure (interior (filledJuliaSet b)) := by
    rw [closure_interior_filledJuliaSet hn]
    exact juliaSet_subset_filledJuliaSet b hw
  have hf : Continuous (Prod.mk b : ℂ → ℂ × ℂ) := continuous_const.prodMk continuous_id
  apply mem_closure_iff.mpr
  intro U hu hwu
  obtain ⟨v, hv, hvi⟩ := mem_closure_iff.mp hcw _ (hu.preimage hf) hwu
  exact ⟨(b, v), hv, ⟨show v ∈ filledJuliaSet b from interior_subset hvi,
    quadraticParabolicSet_subset_frontier hb⟩, fun h ↦ h.1.2 hvi⟩

/-- The missing points of the Julia graph are precisely the
missing points of its restriction to the boundary, relative to
the filled fibres there. -/
theorem closure_quadraticJuliaGraph_sdiff :
    closure quadraticJuliaGraph \ quadraticJuliaGraph =
      boundaryFilledJuliaGraph \ boundaryJuliaGraph := by
  rw [closure_quadraticJuliaGraph]
  ext ⟨c, z⟩
  change ((c, z) ∈ frontier quadraticFilledJuliaGraph ∧ z ∉ juliaSet c) ↔
    (z ∈ filledJuliaSet c ∧ c ∈ frontier mandelbrotSet) ∧
      ¬ (z ∈ juliaSet c ∧ c ∈ frontier mandelbrotSet)
  rw [mem_frontier_quadraticFilledJuliaGraph_iff]
  tauto

/-- The closure of the missing points consists of all filled
fibres over the Mandelbrot boundary. -/
theorem closure_sdiff_quadraticJuliaGraph :
    closure (closure quadraticJuliaGraph \ quadraticJuliaGraph) = boundaryFilledJuliaGraph := by
  rw [closure_quadraticJuliaGraph_sdiff]
  refine (closure_minimal sdiff_subset isCompact_boundaryFilledJuliaGraph.isClosed).antisymm ?_
  intro p hp
  by_cases h : p ∈ boundaryJuliaGraph
  · exact boundaryJuliaGraph_subset_closure_sdiff h
  · exact subset_closure ⟨hp, h⟩

/-- A point of the Julia graph admits a compact neighbourhood
exactly when its parameter is off the Mandelbrot boundary. -/
theorem exists_compact_mem_nhds_quadraticJuliaGraph_iff (p : quadraticJuliaGraph) :
    (∃ K ∈ 𝓝 p, IsCompact K) ↔ p.val.1 ∉ frontier mandelbrotSet := by
  rw [exists_compact_mem_nhds_subtype_iff, closure_sdiff_quadraticJuliaGraph]
  exact not_congr ⟨fun h ↦ h.2, fun h ↦ ⟨quadraticJuliaGraph_subset p.property, h⟩⟩

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphBoundaryFibres
public import TopologyByExample.Theorems.BaireCompactNeighbourhoods
import TopologyByExample.Theorems.ComplexDynamics.QuadraticSkew
import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczAccumulation
import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczInterior
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# The graph over the Mandelbrot boundary is nowhere locally compact

Even when perturbations are restricted to the Mandelbrot boundary,
a Julia point can be approached by missing points of the closure.
At a parabolic parameter the critical point can be approximated via
Misiurewicz parameters. Openness of the skew product propagates this
to its entire backward orbit. The Baire property now obstructs
σ-compactness of the graph over the boundary and over the plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The critical line over the Mandelbrot boundary belongs to the
closure of the Julia graph restricted to that same boundary. -/
theorem mem_closure_boundaryJuliaGraph_zero {c : ℂ} (hc : c ∈ frontier mandelbrotSet) :
    (c, (0 : ℂ)) ∈ closure boundaryJuliaGraph := by
  have hf : Continuous (fun b : ℂ ↦ (b, (0 : ℂ))) := continuous_id.prodMk continuous_const
  refine hf.closure_preimage_subset boundaryJuliaGraph (closure_mono
    (s := quadraticMisiurewiczSet) ?_ (closure_quadraticMisiurewiczSet.symm ▸ hc))
  intro b hb
  refine ⟨?_, quadraticMisiurewiczSet_subset_frontier hb⟩
  change (0 : ℂ) ∈ juliaSet b
  rw [juliaSet_eq_filledJuliaSet_of_misiurewicz hb]
  exact isCompact_mandelbrotSet.isClosed.frontier_subset
    (quadraticMisiurewiczSet_subset_frontier hb)

/-- The missing points of the closure of the restricted graph are
dense in that closure. -/
theorem boundaryJuliaGraph_subset_closure_missing :
    boundaryJuliaGraph ⊆ closure (closure boundaryJuliaGraph \ boundaryJuliaGraph) := by
  apply boundaryJuliaGraph_subset_closure_of_parabolic
  intro b hb
  have h := quadraticParabolicSet_subset_frontier hb
  have ht : quadraticSkew ⁻¹' boundaryJuliaGraph = boundaryJuliaGraph :=
    preimage_quadraticSkew_juliaGraph_inter_fst _
  refine juliaSet_subset_closure_of_preimage_quadraticSkew ?_
    (fun he ↦ h.2 (he.symm ▸ zero_mem_interior_mandelbrotSet))
    ⟨mem_closure_boundaryJuliaGraph_zero h,
      fun hn ↦ hn.1.2 (zero_mem_interior_filledJuliaSet_of_parabolic hb)⟩
  rw [preimage_sdiff, preimage_quadraticSkew_closure ht, ht]

/-- No point of the restricted Julia graph has a compact
neighbourhood, even relative to that graph. -/
theorem not_exists_compact_mem_nhds_boundaryJuliaGraph (p : boundaryJuliaGraph) :
    ¬ ∃ K ∈ 𝓝 p, IsCompact K := by
  intro h
  exact isLocallyClosedAt_iff_notMem_closure_sdiff.mp
    (isLocallyClosedAt_of_exists_compact_mem_nhds h)
    (boundaryJuliaGraph_subset_closure_missing p.property)

/-- The graph over the boundary is Polish and fails to be a
countable union of compact sets. -/
theorem not_sigmaCompactSpace_boundaryJuliaGraph : ¬ SigmaCompactSpace boundaryJuliaGraph := by
  have := polishSpace_boundaryJuliaGraph
  exact not_sigmaCompactSpace_of_subset_closure_sdiff isConnected_boundaryJuliaGraph.nonempty
    boundaryJuliaGraph_subset_closure_missing

/-- The full Julia graph contains the preceding closed subspace. -/
theorem not_sigmaCompactSpace_quadraticJuliaGraph : ¬ SigmaCompactSpace quadraticJuliaGraph :=
  not_sigmaCompactSpace_of_inter_isClosed (isClosed_frontier.preimage continuous_fst)
    not_sigmaCompactSpace_boundaryJuliaGraph

end TopologyByExample

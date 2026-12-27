/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.CremerBoundaries
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCremerLocus
import TopologyByExample.Spaces.Mandelbrot.Hyperbolicity
import TopologyByExample.Spaces.MandelbrotBoundary
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotAccumulation
import TopologyByExample.Theorems.ComplexDynamics.QuadraticConnectivity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.PlaneTopology.DenseFrontiers

/-!
# Two descriptions of the Mandelbrot boundary by Julia sets

The boundary is the closure of the Cremer parameters and also the
closure of the parameters with a connected but non-locally connected
Julia set. The closure of the locus of local connectedness
of Julia sets is the whole Mandelbrot set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Cremer parameters are boundary parameters. -/
theorem quadraticCremerSet_subset_frontier :
    quadraticCremerSet ⊆ frontier mandelbrotSet := by
  intro c hc
  by_contra he
  exact not_isExpandingQuadratic_of_cremer hc (isExpandingQuadratic_iff_notMem_frontier.mpr he)

/-- Every point of the Mandelbrot boundary can be approximated by
parameters with a Cremer cycle. -/
theorem closure_quadraticCremerSet :
    closure quadraticCremerSet = frontier mandelbrotSet := by
  refine Subset.antisymm (closure_minimal quadraticCremerSet_subset_frontier
    isClosed_frontier) ?_
  have h : frontier mandelbrotSet ⊆ frontier (interior mandelbrotSet) :=
    (congrArg frontier closure_interior_mandelbrotSet).ge.trans frontier_closure_subset
  refine h.trans (frontier_subset_closure_of_component_frontiers fun c hc y hy ↦ ?_)
  have hd := MandelbrotInterior.dense_cremer_frontier_component hc
  refine closure_mono ?_ (closure_subtype.mp (hd ⟨y, hy⟩))
  rintro _ ⟨a, ha, rfl⟩
  exact ha

/-- A connected quadratic Julia set can fail local connectedness only
on the boundary of the Mandelbrot set. -/
theorem mem_frontier_of_connected_not_locallyConnected_juliaSet {c : ℂ}
    (hc : IsConnected (juliaSet c)) (hn : ¬ LocallyConnectedSpace (juliaSet c)) :
    c ∈ frontier mandelbrotSet :=
  ⟨subset_closure (isConnected_juliaSet_iff.mp hc), fun hi ↦
    hn (locallyConnectedSpace_juliaSet_of_attracting
      (interior_mandelbrotSet_eq_quadraticAttractors ▸ hi))⟩

/-- The closure of the parameters with connected, non-locally
connected Julia set is exactly the Mandelbrot boundary. -/
theorem closure_connected_not_locallyConnected_juliaSet :
    closure {c | IsConnected (juliaSet c) ∧ ¬ LocallyConnectedSpace (juliaSet c)} =
      frontier mandelbrotSet := by
  refine Subset.antisymm (closure_minimal (fun _ h ↦
    mem_frontier_of_connected_not_locallyConnected_juliaSet h.1 h.2) isClosed_frontier) ?_
  rw [← closure_quadraticCremerSet]
  exact closure_mono fun _ hc ↦
    ⟨isConnected_juliaSet_of_cremer hc, not_locallyConnectedSpace_juliaSet_of_cremer hc⟩

/-- The closure of the local connectedness locus for quadratic Julia
sets is the Mandelbrot set. -/
theorem closure_locallyConnected_juliaSet :
    closure {c | LocallyConnectedSpace (juliaSet c)} = mandelbrotSet := by
  refine Subset.antisymm (closure_minimal (fun _ hc ↦
    @mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet _ hc) isCompact_mandelbrotSet.isClosed) ?_
  rw [← closure_interior_mandelbrotSet]
  exact closure_mono fun _ hi ↦ locallyConnectedSpace_juliaSet_of_attracting
    (interior_mandelbrotSet_eq_quadraticAttractors ▸ hi)

/-- There exist quadratic polynomials with a Cremer cycle. -/
theorem nonempty_quadraticCremerSet : quadraticCremerSet.Nonempty := by
  rw [← closure_nonempty_iff, closure_quadraticCremerSet]
  exact isConnected_frontier_mandelbrotSet.nonempty

end TopologyByExample

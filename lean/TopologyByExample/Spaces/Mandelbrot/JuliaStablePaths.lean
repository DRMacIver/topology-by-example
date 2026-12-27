/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaExteriorPaths
public import TopologyByExample.Theorems.ComplexDynamics.JuliaPathComponents
import TopologyByExample.Spaces.Mandelbrot.Retractions
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.CompleteMetricArcs

/-!
# Stable fibres in a single path component

The local connectedness of the Mandelbrot set lets us lift
backwards orbits over the whole connectedness locus. In both
Julia graphs the component of the critical point at minus two
contains all stable fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {c z : ℂ}

/-- The connectedness locus is path connected as a subset of
the parameter plane. -/
theorem isPathConnected_mandelbrotSet : IsPathConnected mandelbrotSet := by
  have := MandelbrotSet.connectedSpace
  have := MandelbrotSet.locallyPathConnectedSpace
  exact isPathConnected_iff_pathConnectedSpace.mpr .of_locallyPathConnectedSpace

private theorem neg_two_mem : (-2 : ℂ) ∈ mandelbrotSet :=
  isCompact_mandelbrotSet.isClosed.frontier_subset real_endpoints_mem_frontier_mandelbrotSet.1

/-- Any Julia fibre over the Mandelbrot set is approximated within
itself by the component of the interval. -/
theorem juliaSet_subset_closure_pathComponent_of_mem (hc : c ∈ mandelbrotSet) :
    juliaSet c ⊆ closure (Prod.mk c ⁻¹' pathComponentIn quadraticJuliaGraph (-2, 0)) :=
  juliaSet_subset_closure_pathComponent isPathConnected_mandelbrotSet (Subset.rfl)
    neg_two_mem (fun _ _ _ h ↦ h) hc

/-- A path connected Julia fibre over the Mandelbrot set is
contained in the component of the interval. -/
theorem mem_pathComponent_quadraticJuliaGraph (hc : c ∈ mandelbrotSet)
    (hp : IsPathConnected (juliaSet c)) (hz : z ∈ juliaSet c) :
    (c, z) ∈ pathComponentIn quadraticJuliaGraph (-2, 0) :=
  mem_pathComponent_of_isPathConnected isPathConnected_mandelbrotSet Subset.rfl neg_two_mem
    (fun _ _ _ h ↦ h) hc hp Subset.rfl (fun _ h ↦ h) hz

/-- A path connected filled Julia fibre over the Mandelbrot set
is contained in the component of the interval. -/
theorem mem_pathComponent_quadraticFilledJuliaGraph (hc : c ∈ mandelbrotSet)
    (hp : IsPathConnected (filledJuliaSet c)) (hz : z ∈ filledJuliaSet c) :
    (c, z) ∈ pathComponentIn quadraticFilledJuliaGraph (-2, 0) :=
  mem_pathComponent_of_isPathConnected isPathConnected_mandelbrotSet Subset.rfl neg_two_mem
    (fun a _ _ h ↦ juliaSet_subset_filledJuliaSet a h) hc hp
    (juliaSet_subset_filledJuliaSet c) (fun _ h ↦ h) hz

private theorem paths {S : Set ℂ} (hs : IsCompact S) (hc : IsConnected S)
    (hl : LocallyConnectedSpace S) : IsPathConnected S := by
  have := isCompact_iff_compactSpace.mp hs
  have := isConnected_iff_connectedSpace.mp hc
  have := locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected (Y := S)
  exact isPathConnected_iff_pathConnectedSpace.mpr .of_locallyPathConnectedSpace

/-- Every stable Julia point can reach the interval. -/
theorem mem_pathComponent_quadraticJuliaGraph_of_stable (hc : c ∉ frontier mandelbrotSet)
    (hz : z ∈ juliaSet c) : (c, z) ∈ pathComponentIn quadraticJuliaGraph (-2, 0) := by
  by_cases h : c ∈ mandelbrotSet
  · have hi : c ∈ interior mandelbrotSet :=
      Classical.byContradiction fun hn ↦ hc ⟨subset_closure h, hn⟩
    rw [interior_mandelbrotSet_eq_quadraticAttractors] at hi
    exact mem_pathComponent_quadraticJuliaGraph h
      (paths (isCompact_juliaSet c) (isConnected_juliaSet_of_mem h)
        (locallyConnectedSpace_juliaSet_of_attracting hi)) hz
  · exact isPathConnected_juliaGraph_insert_neg_two.subset_pathComponentIn
      (show ((-2, 0) : ℂ × ℂ) ∈ _ from ⟨by
        change (0 : ℂ) ∈ juliaSet (-2)
        simp [juliaSet_neg_two], Or.inl rfl⟩)
      inter_subset_left ⟨hz, Or.inr h⟩

/-- Every stable bounded orbit can reach the interval. -/
theorem mem_pathComponent_quadraticFilledJuliaGraph_of_stable (hc : c ∉ frontier mandelbrotSet)
    (hz : z ∈ filledJuliaSet c) : (c, z) ∈ pathComponentIn quadraticFilledJuliaGraph (-2, 0) := by
  by_cases h : c ∈ mandelbrotSet
  · have hi : c ∈ interior mandelbrotSet :=
      Classical.byContradiction fun hn ↦ hc ⟨subset_closure h, hn⟩
    rw [interior_mandelbrotSet_eq_quadraticAttractors] at hi
    exact mem_pathComponent_quadraticFilledJuliaGraph h
      (paths (isCompact_filledJuliaSet c) (isConnected_filledJuliaSet_of_mem h)
        (locallyConnectedSpace_filledJuliaSet_of_attracting hi)) hz
  · rw [← juliaSet_eq_filledJuliaSet_of_notMem h] at hz
    exact pathComponentIn_mono quadraticJuliaGraph_subset
      (mem_pathComponent_quadraticJuliaGraph_of_stable hc hz)

end TopologyByExample

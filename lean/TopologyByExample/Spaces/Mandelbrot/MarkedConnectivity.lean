/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedPatches
public import TopologyByExample.Theorems.ComplexDynamics.MarkedComparison
public import TopologyByExample.Theorems.ComplexDynamics.MarkedLanding
import TopologyByExample.Spaces.Mandelbrot.BoundaryTopology
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity

/-!
# Local connectivity detects the critical mark

Rigidity forces every nonzero mark to have a boundary parameter
outside the Mandelbrot set. Clopen Cantor patches there obstruct
both connectivity and local connectivity, including on the frontier.
The converse for the critical point uses local connectivity of the
Mandelbrot set and its boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {z : ℂ}

/-- The frontier of a marked set is perfect. -/
theorem perfect_frontier_markedMandelbrotSet (z : ℂ) :
    Perfect (frontier (markedMandelbrotSet z)) :=
  perfect_frontier_quadraticSectionLocus (differentiable_const z)

/-- A marked set lies inside the ordinary Mandelbrot set only
for the critical mark. -/
theorem markedMandelbrotSet_subset_mandelbrotSet_iff :
    markedMandelbrotSet z ⊆ mandelbrotSet ↔ z = 0 := by
  rw [← markedMandelbrotSet_zero, markedMandelbrotSet_subset_iff]
  simp

/-- The same criterion tests the frontier alone. -/
theorem frontier_markedMandelbrotSet_subset_mandelbrotSet_iff :
    frontier (markedMandelbrotSet z) ⊆ mandelbrotSet ↔ z = 0 := by
  rw [← markedMandelbrotSet_zero, frontier_markedMandelbrotSet_subset_iff]
  simp

/-- Among the constant marks, only zero gives a connected locus. -/
theorem isConnected_markedMandelbrotSet_iff :
    IsConnected (markedMandelbrotSet z) ↔ z = 0 := by
  refine ⟨fun h ↦ markedMandelbrotSet_subset_mandelbrotSet_iff.mp ?_, ?_⟩
  · exact subset_mandelbrotSet_of_isConnected_of_quadraticSectionLocus
      (differentiable_const z) Subset.rfl (perfect_markedMandelbrotSet z).preperfect h
  rintro rfl
  exact isConnected_mandelbrotSet

/-- Among the constant marks, only zero gives a locally connected locus. -/
theorem locallyConnectedSpace_markedMandelbrotSet_iff :
    LocallyConnectedSpace (markedMandelbrotSet z) ↔ z = 0 := by
  refine ⟨fun h ↦ markedMandelbrotSet_subset_mandelbrotSet_iff.mp ?_, ?_⟩
  · exact subset_mandelbrotSet_of_locallyConnectedSpace_of_quadraticSectionLocus
      (differentiable_const z) Subset.rfl (perfect_markedMandelbrotSet z).preperfect h
  rintro rfl
  exact locallyConnectedSpace_mandelbrotSet

/-- The marked locus has connected boundary exactly at the critical mark. -/
theorem isConnected_frontier_markedMandelbrotSet_iff :
    IsConnected (frontier (markedMandelbrotSet z)) ↔ z = 0 := by
  refine ⟨fun h ↦ frontier_markedMandelbrotSet_subset_mandelbrotSet_iff.mp ?_, ?_⟩
  · exact subset_mandelbrotSet_of_isConnected_of_quadraticSectionLocus (differentiable_const z)
      (isClosed_markedMandelbrotSet z).frontier_subset
      (perfect_frontier_markedMandelbrotSet z).preperfect h
  rintro rfl
  exact isConnected_frontier_mandelbrotSet

/-- The marked locus has locally connected boundary exactly at the critical mark. -/
theorem locallyConnectedSpace_frontier_markedMandelbrotSet_iff :
    LocallyConnectedSpace (frontier (markedMandelbrotSet z)) ↔ z = 0 := by
  refine ⟨fun h ↦ frontier_markedMandelbrotSet_subset_mandelbrotSet_iff.mp ?_, ?_⟩
  · exact subset_mandelbrotSet_of_locallyConnectedSpace_of_quadraticSectionLocus
      (differentiable_const z) (isClosed_markedMandelbrotSet z).frontier_subset
      (perfect_frontier_markedMandelbrotSet z).preperfect h
  rintro rfl
  exact MandelbrotBoundary.locallyConnectedSpace

end TopologyByExample

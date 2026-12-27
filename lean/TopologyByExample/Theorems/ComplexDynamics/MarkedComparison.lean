/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedParameters
public import TopologyByExample.Theorems.ComplexDynamics.UnicriticalComparison

/-!
# Rigidity of marked Mandelbrot sets and filled Julia sets

A single inclusion, even just on the frontier, detects the square
of the marked point or the constant term of a monic quadratic.
The two kinds of loci can never contain each other's boundaries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {z w c b : ℂ}

/-- Inclusion of marked parameter sets holds precisely up to sign. -/
theorem markedMandelbrotSet_subset_iff :
    markedMandelbrotSet z ⊆ markedMandelbrotSet w ↔ z = w ∨ z = -w :=
  (Unicritical.markedLocus_subset_iff (d := 2) (z := z) (w := w) (by decide)).trans
    sq_eq_sq_iff_eq_or_eq_neg

/-- The frontier already detects the marked point up to sign. -/
theorem frontier_markedMandelbrotSet_subset_iff :
    frontier (markedMandelbrotSet z) ⊆ markedMandelbrotSet w ↔ z = w ∨ z = -w :=
  (Unicritical.frontier_markedLocus_subset_iff (d := 2) (z := z) (w := w) (by decide)).trans
    sq_eq_sq_iff_eq_or_eq_neg

/-- Every nonzero mark gives boundary points outside the Mandelbrot set. -/
theorem exists_exterior_frontier_markedMandelbrotSet (hz : z ≠ 0) :
    ∃ c ∈ frontier (markedMandelbrotSet z), c ∉ mandelbrotSet := by
  rw [← Set.not_subset, ← markedMandelbrotSet_zero, frontier_markedMandelbrotSet_subset_iff]
  simp [hz]

/-- For every nonzero point some quadratic on the Mandelbrot boundary makes it escape. -/
theorem exists_frontier_mandelbrotSet_escape (hz : z ≠ 0) :
    ∃ c ∈ frontier mandelbrotSet, z ∉ filledJuliaSet c := by
  change ∃ c ∈ frontier (markedMandelbrotSet 0), c ∉ markedMandelbrotSet z
  rw [← Set.not_subset, frontier_markedMandelbrotSet_subset_iff]
  simp [eq_comm, hz]

/-- Only the critical point stays bounded for all parameters on the boundary. -/
theorem iInter_filledJuliaSet_frontier_mandelbrotSet :
    ⋂ c ∈ frontier mandelbrotSet, filledJuliaSet c = {0} := by
  ext z
  simp only [mem_iInter, mem_singleton_iff]
  change frontier (markedMandelbrotSet 0) ⊆ markedMandelbrotSet z ↔ z = 0
  rw [frontier_markedMandelbrotSet_subset_iff]
  simp [eq_comm]

/-- The common part of all connected filled Julia sets. -/
theorem iInter_filledJuliaSet_mandelbrotSet :
    ⋂ c ∈ mandelbrotSet, filledJuliaSet c = {0} := by
  ext z
  simp only [mem_iInter, mem_singleton_iff]
  change markedMandelbrotSet 0 ⊆ markedMandelbrotSet z ↔ z = 0
  rw [markedMandelbrotSet_subset_iff]
  simp [eq_comm]

/-- The filled Julia sets of distinct quadratic parameters are incomparable. -/
theorem filledJuliaSet_subset_iff : filledJuliaSet c ⊆ filledJuliaSet b ↔ c = b :=
  Unicritical.filledSet_subset_iff (d := 2) (by decide)

/-- A Julia set inside a filled Julia set determines the parameter. -/
theorem juliaSet_subset_filledJuliaSet_iff : juliaSet c ⊆ filledJuliaSet b ↔ c = b :=
  Unicritical.frontier_filledSet_subset_iff (d := 2) (by decide)

/-- No filled Julia set covers a marked parameter boundary. -/
theorem frontier_markedMandelbrotSet_not_subset_filledJuliaSet (z c : ℂ) :
    ¬frontier (markedMandelbrotSet z) ⊆ filledJuliaSet c :=
  Unicritical.frontier_markedLocus_not_subset_filledSet (d := 2) (by decide) z c

/-- No marked parameter set covers a Julia set. -/
theorem juliaSet_not_subset_markedMandelbrotSet (c z : ℂ) :
    ¬juliaSet c ⊆ markedMandelbrotSet z :=
  Unicritical.frontier_filledSet_not_subset_markedLocus (d := 2) (by decide) c z

end TopologyByExample

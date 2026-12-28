/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedSemicontinuity
public import TopologyByExample.Spaces.Mandelbrot.MarkedInteriorCriterion
public import TopologyByExample.Spaces.Mandelbrot.MarkedReal
import TopologyByExample.Spaces.Mandelbrot.JuliaGraphFrontier
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion

/-!
# Hausdorff limits of disconnected marked sets at the critical point

The Mandelbrot set and its frontier are simultaneously Hausdorff
limits of their marked versions as the starting point tends to zero.
Local connectivity of the limit is compatible with clopen Cantor
patches in all the approximants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {z : ℂ}

/-- The critical point lies in the interior of the filled graph at every
parameter in the interior of the Mandelbrot set. -/
theorem mem_interior_quadraticFilledJuliaGraph_zero_iff {c : ℂ} :
    (c, 0) ∈ interior quadraticFilledJuliaGraph ↔ c ∈ interior mandelbrotSet := by
  refine ⟨fun h ↦ ?_, fun hc ↦ ?_⟩
  · exact preimage_interior_subset_interior_preimage (t := quadraticFilledJuliaGraph)
      (continuous_id.prodMk continuous_const) h
  apply mem_interior_quadraticFilledJuliaGraph_iff.mpr
  refine ⟨fun hf ↦ hf.2 hc, zero_mem_interior_filledJuliaSet ?_⟩
  rwa [← interior_mandelbrotSet_eq_quadraticAttractors]

/-- The marked sets and their frontiers converge simultaneously in
the Hausdorff metric as the mark tends to zero. -/
theorem continuousAt_markedCompacts_zero :
    ContinuousAt markedBoundaryCompact 0 ∧ ContinuousAt markedMandelbrotCompact 0 :=
  continuousAt_markedCompacts_of_stable_interior fun _ hc ↦
    mem_interior_quadraticFilledJuliaGraph_zero_iff.mpr hc

/-- Both marked compacta vary continuously at every mark on or outside
the circle of radius two. -/
theorem continuousAt_markedCompacts_of_two_le_norm (hz : 2 ≤ ‖z‖) :
    ContinuousAt markedBoundaryCompact z ∧ ContinuousAt markedMandelbrotCompact z :=
  continuousAt_markedCompacts_of_empty_interior
    (interior_eq_empty_of_isTotallyDisconnected (isTotallyDisconnected_markedMandelbrotSet hz))

/-- Any compact subset of the ordinary interior lies in the interior
of every sufficiently small marked set. -/
theorem eventually_subset_interior_markedMandelbrotSet {K : Set ℂ} (hk : IsCompact K)
    (hs : K ⊆ interior mandelbrotSet) :
    ∀ᶠ z in 𝓝 (0 : ℂ), K ⊆ interior (markedMandelbrotSet z) := by
  have h : K ×ˢ ({0} : Set ℂ) ⊆ interior quadraticFilledJuliaGraph := by
    rintro ⟨c, z⟩ ⟨hc, rfl : z = 0⟩
    exact mem_interior_quadraticFilledJuliaGraph_zero_iff.mpr (hs hc)
  obtain ⟨U, V, -, hv, hu, hz, ht⟩ := generalized_tube_lemma hk isCompact_singleton
    isOpen_interior h
  filter_upwards [hv.mem_nhds (hz rfl)] with z hz c hc
  exact preimage_interior_subset_interior_preimage (t := quadraticFilledJuliaGraph)
    (continuous_id.prodMk continuous_const) (ht ⟨hu hc, hz⟩)

end TopologyByExample

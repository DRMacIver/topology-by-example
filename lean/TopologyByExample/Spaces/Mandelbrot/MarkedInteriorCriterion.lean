/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedInteriors
public import TopologyByExample.Spaces.Mandelbrot.MarkedComponents
import TopologyByExample.Spaces.Mandelbrot.JuliaGraphFrontier
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples

/-!
# When does a marked parameter set contain an open disc?

A bounded orbit anywhere over the interior of the Mandelbrot set
suffices. Indeed, the attracting cycle guarantees a stable open
region of bounded pairs over every such parameter. Conversely,
every open set of bounded marked orbits lies in this interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {g : ℂ → ℂ} {z c : ℂ}

/-- Over the interior of the Mandelbrot set, a marked boundedness
locus is locally the closure of its interior. -/
theorem mem_closure_interior_quadraticSectionLocus (hg : Differentiable ℂ g)
    (hc : c ∈ quadraticSectionLocus g) (hm : c ∈ interior mandelbrotSet) :
    c ∈ closure (interior (quadraticSectionLocus g)) := by
  have hn : c ∉ frontier mandelbrotSet := fun h ↦ h.2 hm
  rw [interior_mandelbrotSet_eq_quadraticAttractors] at hm
  exact mem_closure_interior_quadraticSectionLocus_of_graph hg hc
    (mem_interior_quadraticFilledJuliaGraph_iff.mpr ⟨hn, zero_mem_interior_filledJuliaSet hm⟩)

/-- A marked locus contains an open disc iff it meets the ordinary interior. -/
theorem nonempty_interior_quadraticSectionLocus_iff (hg : Differentiable ℂ g) :
    (interior (quadraticSectionLocus g)).Nonempty ↔
      (quadraticSectionLocus g ∩ interior mandelbrotSet).Nonempty := by
  refine ⟨fun h ↦ h.mono (subset_inter interior_subset
    (interior_quadraticSectionLocus_subset hg)), ?_⟩
  rintro ⟨c, hc, hm⟩
  exact closure_nonempty_iff.mp ⟨c, mem_closure_interior_quadraticSectionLocus hg hc hm⟩

/-- The marks with interior are the union of the filled Julia sets
of all interior parameters. -/
theorem nonempty_interior_markedMandelbrotSet_iff :
    (interior (markedMandelbrotSet z)).Nonempty ↔
      z ∈ ⋃ c ∈ interior mandelbrotSet, filledJuliaSet c := by
  rw [← quadraticSectionLocus_const, nonempty_interior_quadraticSectionLocus_iff
    (differentiable_const z)]
  simp only [mem_iUnion, Set.Nonempty, mem_inter_iff, quadraticSectionLocus, mem_ofPred_eq,
    and_comm, exists_prop]

/-- In particular every mark of modulus at most one gives interior. -/
theorem nonempty_interior_markedMandelbrotSet_of_norm_le_one (hz : ‖z‖ ≤ 1) :
    (interior (markedMandelbrotSet z)).Nonempty := by
  apply nonempty_interior_markedMandelbrotSet_iff.mpr
  refine mem_iUnion₂.mpr ⟨0, zero_mem_interior_mandelbrotSet, ?_⟩
  rwa [filledJuliaSet_zero, mem_closedBall_zero_iff]

end TopologyByExample

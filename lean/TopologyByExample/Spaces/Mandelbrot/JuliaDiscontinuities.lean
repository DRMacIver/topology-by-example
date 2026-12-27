/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaContinuity
public import TopologyByExample.Spaces.Mandelbrot.CremerBoundaries
public import TopologyByExample.Theorems.ComplexDynamics.ParabolicBasins
import TopologyByExample.Spaces.Mandelbrot.BoundaryDensity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCremerLocus
import TopologyByExample.Theorems.ResidualCircle
import Mathlib.Analysis.Normed.Ring.Finite

/-!
# Discontinuities are dense on the Mandelbrot boundary

Roots of unity are dense on the multiplier circle of every
component. The corresponding parameters have an open parabolic
basin and force discontinuity of the Julia-set map. Thus its
discontinuities, though meagre on the boundary, are dense there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

/-- The entire parabolic locus belongs to the boundary. -/
theorem quadraticParabolicSet_subset_frontier :
    quadraticParabolicSet ⊆ frontier mandelbrotSet := by
  rintro c ⟨p, hp, z, hz, hd⟩
  by_contra h
  have he := isExpandingQuadratic_iff_notMem_frontier.mpr h
  exact hd.norm_eq_one.not_gt (he.one_lt_norm_deriv_of_periodic hp hz
    (mem_juliaSet_of_isOfFinOrder_deriv hp hz hd))

/-- Parabolic parameters are dense on the boundary of every
individual component of the interior. -/
theorem MandelbrotInterior.dense_parabolic_frontier_component {c : ℂ}
    (hc : c ∈ interior mandelbrotSet) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    Dense {a : frontier U | a.val ∈ quadraticParabolicSet} := by
  obtain ⟨p, hp, e, he⟩ := exists_homeomorph_multiplier hc
  refine (e.surjective.denseRange.dense_image e.continuous dense_isOfFinOrder_sphere).mono ?_
  rintro _ ⟨μ, hμ, rfl⟩
  obtain ⟨z, hz, hm⟩ := he μ
  exact ⟨p, hp, z, hz, by rw [hm]; exact hμ⟩

/-- The parabolic locus has the whole boundary as closure. -/
theorem closure_quadraticParabolicSet :
    closure quadraticParabolicSet = frontier mandelbrotSet :=
  (closure_minimal quadraticParabolicSet_subset_frontier isClosed_frontier).antisymm
    (frontier_mandelbrotSet_subset_closure_of_dense_components
      fun _ hc ↦ MandelbrotInterior.dense_parabolic_frontier_component hc)

/-- Each parabolic cycle forces a discontinuity of the Julia-set map. -/
theorem not_continuousAt_quadraticJuliaCompact_of_parabolic {c : ℂ}
    (hc : c ∈ quadraticParabolicSet) : ¬ ContinuousAt quadraticJuliaCompact c := by
  rw [continuousAt_quadraticJuliaCompact_iff]
  exact not_or.mpr ⟨not_not.mpr (quadraticParabolicSet_subset_frontier hc),
    (show (interior (filledJuliaSet c)).Nonempty from
      ⟨0, zero_mem_interior_filledJuliaSet_of_parabolic hc⟩).ne_empty⟩

/-- The discontinuities of the Julia-set map have the Mandelbrot
boundary as their closure. -/
theorem closure_not_continuousAt_quadraticJuliaCompact :
    closure {c | ¬ ContinuousAt quadraticJuliaCompact c} = frontier mandelbrotSet := by
  refine Subset.antisymm (closure_minimal ?_ isClosed_frontier) ?_
  · exact fun _ h ↦ by_contra fun hn ↦ h (continuousAt_juliaSets_of_notMem_frontier hn).1
  · exact closure_quadraticParabolicSet.ge.trans (closure_mono
      fun _ h ↦ not_continuousAt_quadraticJuliaCompact_of_parabolic h)

/-- Even relative to the boundary, the discontinuity locus is meagre. -/
theorem MandelbrotBoundary.isMeagre_not_continuousAt_quadraticJuliaCompact :
    IsMeagre {c : MandelbrotBoundary | ¬ ContinuousAt quadraticJuliaCompact c.val} :=
  residual_continuousAt_juliaSets.mono fun _ h hn ↦ hn h.1

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPotential
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTrapping
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotAccumulation
import TopologyByExample.Theorems.ComplexDynamics.AttractorComponents
import MLC.Main

/-!
# The hyperbolic locus of the quadratic family

Outside the Mandelbrot set the critical point escapes, and in the
interior it is attracted to a periodic orbit. These alternatives
describe exactly the open dense set of parameters for which an
iterate is expanding on the Julia set. On the boundary the closed
critical orbit meets the Julia set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Metric Topology

namespace TopologyByExample

variable {c : ℂ}

/-- Every interior component contains precisely one parameter at
which the critical point itself is periodic. -/
theorem existsUnique_centre_of_mem_interior_mandelbrotSet (hc : c ∈ interior mandelbrotSet) :
    ∃! a, a ∈ connectedComponentIn (interior mandelbrotSet) c ∧ a ∈ quadraticCentres :=
  existsUnique_centre_of_attracting MLC.Fbr.base.charts
    (interior_mandelbrotSet_eq_quadraticAttractors ▸ hc)

/-- In the interior the orbit of the critical point tends to an
attracting periodic orbit. We specify the phase of one point. -/
theorem exists_attracting_cycle_of_mem_interior_mandelbrotSet (hc : c ∈ interior mandelbrotSet) :
    ∃ p : ℕ, 0 < p ∧ ∃ z : ℂ, (quadraticMap c)^[p] z = z ∧
      ‖deriv ((quadraticMap c)^[p]) z‖ < 1 ∧
      ∃ j : ℕ, Tendsto (fun n ↦ (quadraticMap c)^[p * n + j] 0) atTop (𝓝 z) := by
  rw [interior_mandelbrotSet_eq_quadraticAttractors] at hc
  obtain ⟨p, z, m, h, hm⟩ := mem_quadraticAttractors_iff.mp hc
  have : NeZero p := ⟨h.pos.ne'⟩
  obtain ⟨B, _, hB, _⟩ := MLC.SatRoot.cycle_of_isCycle h
  have hd : ‖B.mult‖ < 1 := by rwa [hB]
  refine ⟨p, h.pos, B.b 0, B.iterate_period 0, ?_, MLC.Quad.attracts B hd⟩
  rwa [(B.hasDerivAt_return 0).deriv]

/-- Attracting parameters are dense in the Mandelbrot set. -/
theorem closure_quadraticAttractors : closure quadraticAttractors = mandelbrotSet := by
  rw [← interior_mandelbrotSet_eq_quadraticAttractors, closure_interior_mandelbrotSet]

/-- The Julia set is expanding precisely off the Mandelbrot boundary. -/
theorem isExpandingQuadratic_iff_notMem_frontier :
    IsExpandingQuadratic c ↔ c ∉ frontier mandelbrotSet := by
  refine ⟨fun he hf ↦ not_isExpandingQuadratic_of_mem_frontier hf he, fun hn ↦ ?_⟩
  by_cases hm : c ∈ mandelbrotSet
  · have hi : c ∈ interior mandelbrotSet := by
      by_contra h
      exact hn ⟨subset_closure hm, h⟩
    exact isExpandingQuadratic_of_attracting
      (interior_mandelbrotSet_eq_quadraticAttractors ▸ hi)
  exact isExpandingQuadratic_of_notMem hm

/-- Expansion is equivalent to the Julia set missing the closed
forward orbit of the critical point. -/
theorem isExpandingQuadratic_iff_disjoint :
    IsExpandingQuadratic c ↔ Disjoint (juliaSet c) (quadraticCriticalClosure c) := by
  refine ⟨fun h ↦ ?_, isExpandingQuadratic_of_disjoint⟩
  by_cases hc : c ∈ mandelbrotSet
  · have ha := h.mem_interior hc
    rw [interior_mandelbrotSet_eq_quadraticAttractors] at ha
    exact disjoint_left.mpr fun _ hz hm ↦ hz.2 (quadraticCriticalClosure_subset_interior ha hm)
  exact (disjoint_filledJuliaSet_quadraticCriticalClosure hc).mono_left
    (isCompact_filledJuliaSet c).isClosed.frontier_subset

/-- A parameter lies on the boundary if and only if the critical
orbit comes arbitrarily close to some point of the Julia set. -/
theorem mem_frontier_mandelbrotSet_iff_intersects :
    c ∈ frontier mandelbrotSet ↔ (juliaSet c ∩ quadraticCriticalClosure c).Nonempty := by
  rw [← not_disjoint_iff_nonempty_inter, ← isExpandingQuadratic_iff_disjoint,
    isExpandingQuadratic_iff_notMem_frontier, not_not]

/-- A quadratic is expanding on its Julia set exactly when it has
a finite attracting cycle or its critical orbit tends to infinity. -/
theorem isExpandingQuadratic_iff_attracting_or_escape :
    IsExpandingQuadratic c ↔ c ∈ quadraticAttractors ∨
      Tendsto (fun n : ℕ ↦ (quadraticMap c)^[n] 0) atTop (Bornology.cobounded ℂ) := by
  rw [isExpandingQuadratic_iff_notMem_frontier,
    isCompact_mandelbrotSet.isClosed.frontier_eq, tendsto_quadraticMap_cobounded_iff,
    ← interior_mandelbrotSet_eq_quadraticAttractors]
  change ¬(c ∈ mandelbrotSet ∧ c ∉ interior mandelbrotSet) ↔
    c ∈ interior mandelbrotSet ∨ c ∉ mandelbrotSet
  tauto

/-- The locus of expansion is the complement of the boundary. -/
theorem expanding_locus_eq :
    {c | IsExpandingQuadratic c} = (frontier mandelbrotSet)ᶜ :=
  Set.ext fun _ ↦ isExpandingQuadratic_iff_notMem_frontier

/-- The hyperbolic parameters form an open set. -/
theorem isOpen_isExpandingQuadratic : IsOpen {c | IsExpandingQuadratic c} := by
  rw [expanding_locus_eq]
  exact isClosed_frontier.isOpen_compl

/-- Density of hyperbolicity for the quadratic family. -/
theorem dense_isExpandingQuadratic : Dense {c | IsExpandingQuadratic c} := by
  rw [expanding_locus_eq]
  exact interior_eq_empty_iff_dense_compl.mp (interior_frontier isCompact_mandelbrotSet.isClosed)

/-- Density in terms of the quadratic polynomial alone. -/
theorem dense_quadratic_attracting_or_escape :
    Dense {c : ℂ | (∃ p : ℕ, 0 < p ∧ ∃ z, (fun w : ℂ ↦ w ^ 2 + c)^[p] z = z ∧
      ‖deriv ((fun w : ℂ ↦ w ^ 2 + c)^[p]) z‖ < 1) ∨
      Tendsto (fun n : ℕ ↦ (fun w : ℂ ↦ w ^ 2 + c)^[n] 0) atTop (Bornology.cobounded ℂ)} := by
  exact dense_isExpandingQuadratic.mono fun _ h ↦ isExpandingQuadratic_iff_attracting_or_escape.mp h

end TopologyByExample

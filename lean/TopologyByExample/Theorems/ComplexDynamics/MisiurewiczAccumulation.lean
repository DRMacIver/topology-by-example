/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczBoundary
public import TopologyByExample.Spaces.MandelbrotBoundary
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFixedLanding
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotAccumulation
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.PerfectApproximation
import MLC.CriticalPolynomials

/-!
# Approximating the Mandelbrot boundary by strictly preperiodic parameters

Near a boundary parameter other than the cusp, critical orbits
cannot miss both a moving fixed point and its negative. This gives
a countable dense subset of the boundary, even if we insist that
the eventual period be one and the preperiod be arbitrarily long.
The cusp is recovered from perfectness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample

/-- The parameters for which a strictly preperiodic critical orbit ends
at a fixed point are dense in the whole boundary. -/
theorem closure_quadraticFixedLanding :
    closure quadraticFixedLanding = frontier mandelbrotSet := by
  refine Subset.antisymm (closure_minimal (quadraticFixedLanding_subset_misiurewicz.trans
    quadraticMisiurewiczSet_subset_frontier) isClosed_frontier)
    (subset_closure_of_preperfect perfect_frontier_mandelbrotSet.preperfect
      (finite_singleton (1 / 4 : ℂ)) ?_)
  rintro c ⟨hc, hn⟩
  have h₀ : c ≠ 0 := fun h ↦ hc.2 (h.symm ▸ zero_mem_interior_mandelbrotSet)
  obtain ⟨U, hu, a, ha, h⟩ := exists_quadratic_fixed_targets h₀ hn
  exact mem_closure_of_frontier_boundedLocus (F := fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] 0)
    plane_schottky hu (fun n ↦ (differentiable_quadraticMap_parameter 0 n).differentiableOn)
    ha ha.neg (fun _ hb ↦ (h _ hb).2.2)
    (fun _ hb _ ↦ mem_quadraticFixedLanding_of_hit (h _ hb).1 (h _ hb).2.1)
    (isCompact_mandelbrotSet.isClosed.frontier_subset hc) hc

/-- The boundary is the derived set even with eventual period one. -/
theorem derivedSet_quadraticFixedLanding :
    derivedSet quadraticFixedLanding = frontier mandelbrotSet :=
  derivedSet_eq_of_perfect perfect_frontier_mandelbrotSet closure_quadraticFixedLanding

/-- The Misiurewicz parameters are dense in the Mandelbrot boundary. -/
theorem closure_quadraticMisiurewiczSet :
    closure quadraticMisiurewiczSet = frontier mandelbrotSet :=
  Subset.antisymm (closure_minimal quadraticMisiurewiczSet_subset_frontier isClosed_frontier)
    (closure_quadraticFixedLanding ▸ closure_mono quadraticFixedLanding_subset_misiurewicz)

/-- Accumulation points of strictly preperiodic parameters. -/
theorem derivedSet_quadraticMisiurewiczSet :
    derivedSet quadraticMisiurewiczSet = frontier mandelbrotSet :=
  derivedSet_eq_of_perfect perfect_frontier_mandelbrotSet closure_quadraticMisiurewiczSet

/-- In every neighbourhood of a boundary parameter there are infinitely
many parameters with eventual period one that have not reached that
cycle by any prescribed time. -/
theorem infinite_fixedLanding_of_mem_frontier {c : ℂ} (hc : c ∈ frontier mandelbrotSet)
    {V : Set ℂ} (hv : V ∈ 𝓝 c) (m : ℕ) :
    {b ∈ quadraticFixedLanding ∩ V | ¬IsFixedPt (quadraticMap b)
      ((quadraticMap b)^[m] 0)}.Infinite := by
  rw [← derivedSet_quadraticFixedLanding] at hc
  apply ((infinite_inter_of_mem_derivedSet hc hv).sdiff
    (MLC.critical_coincidences_finite (Nat.lt_succ_self m))).mono
  rintro b ⟨hb, h⟩
  refine ⟨hb, fun he ↦ h ?_⟩
  exact (iterate_succ_apply' (quadraticMap b) m 0).trans he.eq

/-- The two kinds of finite critical orbit have the same accumulation
set, even though just one of them lies on the boundary. -/
theorem derivedSet_finite_quadraticPostcriticalSet :
    derivedSet {c : ℂ | (quadraticPostcriticalSet c).Finite} = frontier mandelbrotSet := by
  have he : {c : ℂ | (quadraticPostcriticalSet c).Finite} =
      quadraticCentres ∪ quadraticMisiurewiczSet :=
    Set.ext fun _ ↦ finite_quadraticPostcriticalSet_iff_centre_or_misiurewicz
  rw [he, derivedSet_union, derivedSet_quadraticCentres,
    derivedSet_quadraticMisiurewiczSet, union_self]

end TopologyByExample

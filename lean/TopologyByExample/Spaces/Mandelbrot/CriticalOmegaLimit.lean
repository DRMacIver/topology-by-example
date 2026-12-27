/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.DenseCriticalOrbits
public import TopologyByExample.Theorems.PerfectOrbitClosure
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps

/-!
# Omega limits of the critical point on the Mandelbrot boundary

Generically the orbit of zero accumulates at every point of the
Julia set, which is also the entire filled set. In particular it
returns arbitrarily close to zero without ever repeating.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter Topology

namespace TopologyByExample

/-- At any parameter in the Mandelbrot set the filled Julia set
is a nondegenerate continuum and hence perfect. -/
theorem perfect_filledJuliaSet_of_mem {c : ℂ} (hc : c ∈ mandelbrotSet) :
    Perfect (filledJuliaSet c) :=
  ⟨(isCompact_filledJuliaSet c).isClosed,
    (isConnected_filledJuliaSet_of_mem hc).isPreconnected.preperfect_of_nontrivial
      (nontrivial_filledJuliaSet c)⟩

namespace MandelbrotBoundary

/-- The omega limit of zero at a generic boundary parameter is
the entire filled Julia set. -/
theorem residual_omegaLimit :
    ∀ᶠ c : MandelbrotBoundary in residual _,
      omegaLimit atTop (fun n : ℕ ↦ (quadraticMap c)^[n]) {0} = filledJuliaSet c := by
  filter_upwards [residual_dense_critical_orbit] with c hc
  exact omegaLimit_eq_of_perfect_closure (perfect_filledJuliaSet_of_mem
    (isCompact_mandelbrotSet.isClosed.frontier_subset c.property)) hc

/-- The critical point returns arbitrarily close to itself at
arbitrarily large times and no two iterates agree. -/
theorem residual_recurrent_injective :
    ∀ᶠ c : MandelbrotBoundary in residual _,
      Injective (fun n : ℕ ↦ (quadraticMap c)^[n] 0) ∧
        MapClusterPt 0 atTop (fun n : ℕ ↦ (quadraticMap c)^[n] 0) := by
  filter_upwards [residual_injective_orbit, residual_omegaLimit] with c hi hh
  have hz : 0 ∈ filledJuliaSet c := isCompact_mandelbrotSet.isClosed.frontier_subset c.property
  exact ⟨hi, (mem_omegaLimit_singleton_iff_mapClusterPt
    atTop (fun n : ℕ ↦ (quadraticMap c)^[n]) 0 0).mp (hh.symm ▸ hz)⟩

/-- Even the strict postcritical orbit is generically dense in the Julia set. -/
theorem residual_postcritical_closure :
    ∀ᶠ c : MandelbrotBoundary in residual _, closure (quadraticPostcriticalSet c) = juliaSet c := by
  filter_upwards [residual_dense_critical_orbit, residual_juliaSet_eq_filledJuliaSet]
    with c hd he
  have hp := perfect_filledJuliaSet_of_mem
    (isCompact_mandelbrotSet.isClosed.frontier_subset c.property)
  have hr : (fun n : ℕ ↦ (quadraticMap c)^[n] 0) '' Ici 1 = quadraticPostcriticalSet c := by
    have hs (n : ℕ) : (quadraticMap c)^[n + 1] 0 = (quadraticMap c)^[n] c.val := by
      rw [iterate_succ_apply, show quadraticMap c 0 = c.val by simp [quadraticMap, MLC.f]]
    ext x
    constructor
    · rintro ⟨_ | n, h, rfl⟩
      · exact False.elim (Nat.not_succ_le_zero _ h)
      · exact ⟨n, (hs n).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨n + 1, Nat.succ_pos _, hs n⟩
  rw [he, ← hr]
  exact closure_image_eq_of_perfect_of_finite_compl hp hd (by rw [compl_Ici]; exact finite_Iio _)

end TopologyByExample.MandelbrotBoundary

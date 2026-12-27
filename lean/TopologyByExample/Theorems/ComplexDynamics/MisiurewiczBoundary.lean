/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticRepulsion
import TopologyByExample.Theorems.ExpandingFamilies
import TopologyByExample.Theorems.FiniteOrbits
import TauCetiPlane.Analysis.Complex.Conformal.NormalFamilies

/-!
# Strictly preperiodic parameters on the Mandelbrot boundary

If the critical point lands on a repelling cycle, equicontinuity
would force the same orbit relation at all nearby parameters. But
the critical orbit has no repetitions on a dense set. This gives
boundary membership independently of local connectedness in the
parameter plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- Throughout the interior of the Mandelbrot set, the critical orbit
depends equicontinuously on the parameter, uniformly in the time. -/
theorem equicontinuousAt_quadraticOrbit (hc : c ∈ interior mandelbrotSet) :
    EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] 0) c := by
  have h : IsLocallyBoundedOn (fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] 0)
      (interior mandelbrotSet) :=
    isLocallyBoundedOn_of_forall_norm_le (C := 2) fun n _ hb ↦
      mem_mandelbrotSet_iff.mp (interior_subset hb) n
  have hh := h.equicontinuousOn isOpen_interior
    (fun n ↦ (differentiable_quadraticMap_parameter 0 n).differentiableOn) c hc
  rwa [EquicontinuousWithinAt, nhdsWithin_eq_nhds.mpr (isOpen_interior.mem_nhds hc)] at hh

/-- A critical point landing on a repelling cycle precludes
equicontinuity of its orbit in the parameter. -/
theorem not_equicontinuousAt_quadraticOrbit_of_repelling {m p : ℕ} (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p ((quadraticMap c)^[m] 0))
    (hd : 1 < ‖deriv ((quadraticMap c)^[p]) ((quadraticMap c)^[m] 0)‖) :
    ¬EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] 0) c := by
  intro he
  let x (b : ℂ) := (quadraticMap b)^[m] 0
  let F (b : ℂ) := (quadraticMap b)^[p]
  rw [(hasDerivAt_quadraticSlope c _ p).deriv] at hd
  obtain ⟨q, hq, hq'⟩ := exists_between hd
  have hE : ∀ᶠ t : ℂ × ℂ × ℂ in 𝓝 (c, x c, x c),
      q * dist t.2.1 t.2.2 ≤ dist (F t.1 t.2.1) (F t.1 t.2.2) := by
    have h := (continuous_quadraticSlope p).norm.continuousAt (x := (c, x c, x c))
    filter_upwards [h.eventually (lt_mem_nhds hq')] with t ht
    simp only [F, dist_eq_norm, sub_iterate_quadraticMap, norm_mul]
    exact mul_le_mul_of_nonneg_right (le_of_lt ht) (norm_nonneg _)
  have hC : EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (F b)^[n] (x b)) c := by
    refine Metric.equicontinuousAt_iff_right.mpr fun ε hε ↦ ?_
    filter_upwards [Metric.equicontinuousAt_iff_right.mp he ε hε] with b hb n
    simpa only [F, x, iterate_add_apply, iterate_mul] using hb (p * n + m)
  have hf := eventually_fixed_of_equicontinuousAt (F := F) (x := x) (a := c)
    hq hz hE hC
  obtain ⟨b, hb, hbx⟩ := dense_injective_quadraticOrbit.inter_nhds_nonempty hf
  have : p + m = m := hb (show (quadraticMap b)^[p + m] 0 = (quadraticMap b)^[m] 0 by
    rw [iterate_add_apply]
    exact hbx)
  omega

/-- Every Misiurewicz parameter belongs to the boundary of the Mandelbrot set. -/
theorem quadraticMisiurewiczSet_subset_frontier :
    quadraticMisiurewiczSet ⊆ frontier mandelbrotSet := by
  intro c hc
  obtain ⟨m, p, hp, hz⟩ :=
    not_injective_iterate_iff.mp (finite_quadraticPostcriticalSet_iff.mp hc.1)
  exact ⟨subset_closure (quadraticMisiurewiczSet_subset_mandelbrotSet hc), fun hi ↦
    not_equicontinuousAt_quadraticOrbit_of_repelling hp hz
      (one_lt_norm_deriv_of_misiurewicz hc hp hz) (equicontinuousAt_quadraticOrbit hi)⟩

end TopologyByExample

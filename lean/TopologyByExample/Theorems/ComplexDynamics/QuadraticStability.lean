/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSlopes
public import TopologyByExample.Theorems.ComplexDynamics.PeriodicStability
import TopologyByExample.Theorems.ContractionFamilies
import Mathlib.Topology.Connected.LocallyConnected

/-!
# Stability of centres in the quadratic family

A continuous divided difference for the return map gives a uniform
contraction estimate at a critical cycle. The resulting convergence
persists on an open neighbourhood and propagates across an interior
component by Vitali's theorem. Two centres in that component must
therefore have equal periods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function TauCeti
open scoped NNReal

namespace TopologyByExample

variable {a b : ℂ} {p q : ℕ}

/-- Near a parameter where the critical point returns in positive time
`p`, the critical orbit converges along multiples of `p`. -/
theorem eventually_tendsto_quadratic_return (hp : 0 < p)
    (ha : IsPeriodicPt (quadraticMap a) p 0) :
    ∀ᶠ c in 𝓝 a, ∃ y,
      Tendsto (fun n : ℕ ↦ ((quadraticMap c)^[p])^[n] 0) atTop (𝓝 y) := by
  let F := fun c ↦ (quadraticMap c)^[p]
  have h₀ := quadraticSlope_zero a hp
  have hc : ContinuousAt (fun c ↦ F c 0) a :=
    (differentiable_quadraticMap_parameter 0 p).continuous.continuousAt
  have hd : ∀ᶠ t : ℂ × ℂ × ℂ in 𝓝 (a, 0, 0),
      dist (F t.1 t.2.1) (F t.1 t.2.2) ≤ (1 / 2 : ℝ) * dist t.2.1 t.2.2 := by
    have h := (continuous_quadraticSlope p).norm.continuousAt (x := (a, 0, 0))
    filter_upwards [h.eventually (gt_mem_nhds (show ‖quadraticSlope a 0 0 p‖ < 1 / 2 by
      rw [h₀, norm_zero]; norm_num))] with t ht
    simp only [F, dist_eq_norm, sub_iterate_quadraticMap, norm_mul]
    exact mul_le_mul_of_nonneg_right (le_of_lt ht) (norm_nonneg _)
  have h := eventually_tendsto_iterate_of_contraction (F := F)
    (q := ⟨1 / 2, by norm_num⟩) (by change (1 / 2 : ℝ) < 1; norm_num) ha hc hd
  exact h.mono fun _ ⟨y, _, hy⟩ ↦ ⟨y, hy⟩

/-- Any parameter for which zero is periodic lies in the interior. -/
theorem mem_interior_mandelbrotSet_of_periodic (hp : 0 < p)
    (ha : IsPeriodicPt (quadraticMap a) p 0) : a ∈ interior mandelbrotSet := by
  apply mem_interior_iff_mem_nhds.mpr
  filter_upwards [eventually_tendsto_quadratic_return hp ha] with c hc
  obtain ⟨y, hy⟩ := hc
  exact mem_boundedOrbitSet_of_tendsto_iterate (continuous_quadraticMap c) hp hy

/-- In an open connected region of bounded critical orbits, a positive
critical return time at one parameter is a critical return time at every
other parameter whose critical point is periodic. -/
theorem isPeriodicPt_of_quadratic_domain {U : Set ℂ}
    (ho : IsOpen U) (hu : IsPreconnected U) (hm : U ⊆ mandelbrotSet)
    (ha : a ∈ U) (hb : b ∈ U) (hp : 0 < p) (hpa : IsPeriodicPt (quadraticMap a) p 0)
    (hq : 0 < q) (hqb : IsPeriodicPt (quadraticMap b) q 0) :
    IsPeriodicPt (quadraticMap b) p 0 :=
  isPeriodicPt_of_vitali (f := quadraticMap) (x := fun _ ↦ 0) ho hu ha hb
    (fun n ↦ (differentiable_quadraticMap_parameter 0 n).differentiableOn)
    (isLocallyBoundedOn_of_forall_norm_le (C := 2)
      fun n _ hz ↦ mem_mandelbrotSet_iff.mp (hm hz) n)
    (eventually_tendsto_quadratic_return hp hpa) hq hqb

/-- Centres in one component of the interior have the same exact period. -/
theorem minimalPeriod_eq_of_same_component
    (ha : 0 < minimalPeriod (quadraticMap a) 0) (hb : 0 < minimalPeriod (quadraticMap b) 0)
    (h : b ∈ connectedComponentIn (interior mandelbrotSet) a) :
    minimalPeriod (quadraticMap a) 0 = minimalPeriod (quadraticMap b) 0 := by
  have ha' := mem_connectedComponentIn
    (mem_interior_mandelbrotSet_of_periodic ha (isPeriodicPt_minimalPeriod _ _))
  have hm := (connectedComponentIn_subset (interior mandelbrotSet) a).trans interior_subset
  have H := (isOpen_interior (s := mandelbrotSet)).connectedComponentIn (x := a)
  exact dvd_antisymm
    (isPeriodicPt_of_quadratic_domain H isPreconnected_connectedComponentIn hm h ha'
      hb (isPeriodicPt_minimalPeriod _ _) ha (isPeriodicPt_minimalPeriod _ _)).minimalPeriod_dvd
    (isPeriodicPt_of_quadratic_domain H isPreconnected_connectedComponentIn hm ha' h
      ha (isPeriodicPt_minimalPeriod _ _) hb (isPeriodicPt_minimalPeriod _ _)).minimalPeriod_dvd

end TopologyByExample

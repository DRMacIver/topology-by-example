/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MultiplierBoundaries
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
public import MLC.Chart
import TopologyByExample.Theorems.PlaneTopology.FrontierFilling

/-!
# Multiplier charts of periods one and two

The main cardioid and the round component centred at −1 can be
identified purely from their cycle equations and the global
characterisation of components by multiplier charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Function Metric MLC MLC.FinOrb MLC.Quad

namespace TopologyByExample

/-- Parameter of the fixed point of multiplier `l`. -/
abbrev mainCardioidMap : ℂ → ℂ := MLC.Chart.cardioid

/-- Parameter of the two-cycle of multiplier `l` when `l ≠ 1`. -/
def periodTwoMap (l : ℂ) : ℂ := -1 + l / 4

/-- The fixed point of the prescribed multiplier is half that multiplier. -/
theorem isCycle_mainCardioidMap (l : ℂ) :
    IsCycle (mainCardioidMap l) 1 (l / 2) l := by
  refine ⟨one_pos, minimalPeriod_eq_one_iff_isFixedPt.mpr ?_, ?_⟩
  · change (l / 2) ^ 2 + (l / 2 - l ^ 2 / 4) = l / 2
    ring
  · rw [iterate_one, (hasDerivAt_quadraticMap _ _).deriv]
    ring

/-- The two points of a cycle of exact period two are exchanged
by `z ↦ -1 - z`. They coincide only at multiplier one. -/
theorem exists_isCycle_periodTwoMap {l : ℂ} (hl : l ≠ 1) :
    ∃ z, IsCycle (periodTwoMap l) 2 z l := by
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_pow_nat_eq (1 - l) (n := 2) two_pos
  let z := (-1 + a) / 2
  let w := (-1 - a) / 2
  let c := periodTwoMap l
  have hz : quadraticMap c z = w := by
    change z ^ 2 + c = w
    dsimp [c, periodTwoMap, z, w]
    linear_combination ha / 4
  have hw : quadraticMap c w = z := by
    change w ^ 2 + c = z
    dsimp [c, periodTwoMap, z, w]
    linear_combination ha / 4
  refine ⟨z, two_pos, ?_, ?_⟩
  · have h : IsPeriodicPt (quadraticMap c) 2 z := by
      change quadraticMap c (quadraticMap c z) = z
      rw [hz, hw]
    refine ((Nat.dvd_prime Nat.prime_two).mp h.minimalPeriod_dvd).resolve_left fun h1 ↦ ?_
    have he : w = z := hz.symm.trans (minimalPeriod_eq_one_iff_isFixedPt.mp h1)
    have he' : a = 0 := by
      dsimp [w, z] at he
      linear_combination -he
    apply hl
    rw [he'] at ha
    linear_combination ha
  · change deriv (quadraticMap c ∘ quadraticMap c) z = l
    rw [deriv_comp z (differentiable_quadraticMap c _) (differentiable_quadraticMap c _),
      hz, (hasDerivAt_quadraticMap _ _).deriv, (hasDerivAt_quadraticMap _ _).deriv]
    dsimp [z, w]
    linear_combination -ha

/-- A global multiplier chart for the main cardioid. -/
theorem multChart_mainCardioidMap : MultChart 1 mainCardioidMap :=
  multChart_of_exact MLC.Chart.cardioid_diff.differentiableOn
    (fun l _ ↦ ⟨_, isCycle_mainCardioidMap l⟩)

/-- A global multiplier chart for the period-two component. -/
theorem multChart_periodTwoMap : MultChart 2 periodTwoMap := by
  apply multChart_of_exact (by unfold periodTwoMap; fun_prop)
  intro l hl
  apply exists_isCycle_periodTwoMap
  rintro rfl
  simpa using mem_ball_zero_iff.mp hl

/-- The component of zero is exactly the open main cardioid. -/
theorem connectedComponentIn_interior_mandelbrotSet_zero :
    connectedComponentIn (interior mandelbrotSet) 0 = mainCardioidMap '' ball 0 1 := by
  rw [multChart_image multChart_mainCardioidMap]
  simp [mainCardioidMap, Chart.cardioid]

/-- Boundary of the main cardioid, parametrised including the cusp. -/
theorem frontier_mainCardioid :
    frontier (connectedComponentIn (interior mandelbrotSet) 0) =
      mainCardioidMap '' sphere 0 1 := by
  rw [image_sphere_multChart multChart_mainCardioidMap Chart.cardioid_diff.continuous.continuousOn]
  simp [mainCardioidMap, Chart.cardioid]

/-- The whole cardioid curve lies on the frontier of the Mandelbrot set. -/
theorem mapsTo_mainCardioidMap_frontier :
    MapsTo mainCardioidMap (sphere 0 1) (frontier mandelbrotSet) :=
  mapsTo_frontier_multChart multChart_mainCardioidMap Chart.cardioid_diff.continuous.continuousOn

/-- The open period-two component, written as the image of a disc. -/
theorem image_periodTwoMap_ball :
    periodTwoMap '' ball 0 1 = ball (-1) (1 / 4) := by
  ext c
  constructor
  · rintro ⟨l, hl, rfl⟩
    rw [mem_ball, dist_eq_norm, periodTwoMap, add_sub_cancel_left, norm_div]
    norm_num
    exact div_lt_div_of_pos_right (mem_ball_zero_iff.mp hl) (by norm_num)
  · intro hc
    refine ⟨(c - -1) * 4, ?_, by unfold periodTwoMap; ring⟩
    rw [mem_ball_zero_iff, norm_mul]
    rw [mem_ball, dist_eq_norm] at hc
    norm_num at hc ⊢
    linarith

/-- The component of −1 is an open disc of exact radius one quarter. -/
theorem connectedComponentIn_interior_mandelbrotSet_neg_one :
    connectedComponentIn (interior mandelbrotSet) (-1) = ball (-1) (1 / 4) := by
  rw [← image_periodTwoMap_ball, multChart_image multChart_periodTwoMap]
  simp [periodTwoMap]

/-- The entire round disc consists of attracting parameters. -/
theorem ball_neg_one_subset_quadraticAttractors :
    ball (-1) (1 / 4) ⊆ quadraticAttractors := by
  rw [← image_periodTwoMap_ball]
  exact (image_multChart_subset multChart_periodTwoMap).trans inter_subset_left

/-- The whole circle bounding the period-two component lies on the
Mandelbrot boundary. -/
theorem sphere_neg_one_subset_frontier_mandelbrotSet :
    sphere (-1) (1 / 4) ⊆ frontier mandelbrotSet := by
  rw [← frontier_ball _ (by norm_num : (1 / 4 : ℝ) ≠ 0),
    ← connectedComponentIn_interior_mandelbrotSet_neg_one]
  exact (frontier_connectedComponentIn_subset_frontier _ _).trans frontier_interior_subset

/-- The junction of the first two components is on the Mandelbrot boundary. -/
theorem neg_three_quarters_mem_frontier_mandelbrotSet :
    (-3 / 4 : ℂ) ∈ frontier mandelbrotSet := by
  apply sphere_neg_one_subset_frontier_mandelbrotSet
  rw [mem_sphere, dist_eq_norm, show (-3 / 4 : ℂ) - -1 = 1 / 4 by ring, norm_div]
  norm_num

end TopologyByExample

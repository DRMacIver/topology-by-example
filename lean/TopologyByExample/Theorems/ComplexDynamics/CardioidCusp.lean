/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticBulbs
public import TopologyByExample.Theorems.PlaneTopology.ReflectedDistances
import TopologyByExample.Theorems.BoundedTurningClosure
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Failure of bounded turning at the main cardioid cusp

The main cardioid has conjugate pairs just to the right of
one quarter with arbitrarily large ratio of horizontal excess
to vertical distance. The real trace of the Mandelbrot set ends
at one quarter. This obstructs bounded turning for every set
between the cardioid curve and the Mandelbrot set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set Complex NormedSpace
open scoped ComplexConjugate

namespace TopologyByExample

/-- The real excess and height of a point on the cardioid curve
have a common factor vanishing at the cusp. -/
theorem mainCardioidMap_coordinates {w : ℂ} (hw : w ∈ sphere (0 : ℂ) 1) :
    (mainCardioidMap w).re - 1 / 4 = w.re * (1 - w.re) / 2 ∧
    (mainCardioidMap w).im = w.im * (1 - w.re) / 2 := by
  have hn : w.re * w.re + w.im * w.im = 1 := by
    rw [← normSq_apply, normSq_eq_norm_sq, mem_sphere_zero_iff_norm.mp hw, one_pow]
  change (w / 2 - w ^ 2 / 4).re - 1 / 4 = _ ∧ (w / 2 - w ^ 2 / 4).im = _
  simp only [sq, sub_re, sub_im, div_ofNat_re, div_ofNat_im, mul_re, mul_im]
  constructor
  · linear_combination hn / 4
  · ring

/-- Conjugate points on the cardioid curve with arbitrarily large
horizontal excess relative to their height. -/
theorem exists_conj_pair_mainCardioid (D : ℝ) :
    ∃ z ∈ mainCardioidMap '' sphere 0 1, conj z ∈ mainCardioidMap '' sphere 0 1 ∧
      D * |z.im| < z.re - 1 / 4 := by
  let v : ℂ := ⟨D + 1, 1⟩
  let w := NormedSpace.normalize v
  have hv : v ≠ 0 := fun h ↦ one_ne_zero (congrArg im h)
  have hw : w ∈ sphere (0 : ℂ) 1 :=
    mem_sphere_zero_iff_norm.mpr (norm_normalize_eq_one_iff.mpr hv)
  have hn := inv_pos.mpr (norm_pos_iff.mpr hv)
  have hi : 0 < w.im := by simpa [w, NormedSpace.normalize, v] using hn
  have hr : D * w.im < w.re := by
    change D * (‖v‖⁻¹ • v).im < (‖v‖⁻¹ • v).re
    simp only [smul_im, smul_re, smul_eq_mul]
    change D * (‖v‖⁻¹ * 1) < ‖v‖⁻¹ * (D + 1)
    linarith
  have h₁ : w.re < 1 := by
    have hm : w.re * w.re + w.im * w.im = 1 := by
      rw [← normSq_apply, normSq_eq_norm_sq, mem_sphere_zero_iff_norm.mp hw, one_pow]
    nlinarith [sq_pos_of_pos hi]
  refine ⟨mainCardioidMap w, mem_image_of_mem _ hw, ⟨conj w, ?_, ?_⟩, ?_⟩
  · simpa [mem_sphere_zero_iff_norm] using hw
  · change conj w / 2 - conj w ^ 2 / 4 = conj (w / 2 - w ^ 2 / 4)
    simp only [map_sub, map_div₀, map_pow, map_ofNat]
  · obtain ⟨h, h'⟩ := mainCardioidMap_coordinates hw
    rw [h, h', abs_of_pos (by positivity : 0 < w.im * (1 - w.re) / 2)]
    linarith [mul_lt_mul_of_pos_right hr (sub_pos.mpr h₁)]

/-- The cusp prevents bounded turning in every intermediate set,
regardless of what other points of the Mandelbrot set are included. -/
theorem not_isBoundedTurning_of_cardioid_subset {A : Set ℂ}
    (ha : mainCardioidMap '' sphere 0 1 ⊆ A) (hm : A ⊆ mandelbrotSet) :
    ¬IsBoundedTurning A := by
  refine not_isBoundedTurning_of_conj_pairs
    (fun _ hx ↦ (ofReal_mem_mandelbrotSet_iff.mp (hm hx)).2) ?_
  intro D _
  obtain ⟨z, hz, hc, h⟩ := exists_conj_pair_mainCardioid D
  exact ⟨z, ha hz, ha hc, h⟩

/-- The Mandelbrot set fails bounded turning. -/
theorem not_isBoundedTurning_mandelbrotSet : ¬IsBoundedTurning mandelbrotSet :=
  not_isBoundedTurning_of_cardioid_subset
    (mapsTo_mainCardioidMap_frontier.image_subset.trans
      isCompact_mandelbrotSet.isClosed.frontier_subset) Subset.rfl

/-- The Mandelbrot boundary fails bounded turning. -/
theorem not_isBoundedTurning_frontier_mandelbrotSet :
    ¬IsBoundedTurning (frontier mandelbrotSet) :=
  not_isBoundedTurning_of_cardioid_subset mapsTo_mainCardioidMap_frontier.image_subset
    isCompact_mandelbrotSet.isClosed.frontier_subset

/-- The boundary of the period-one component fails bounded turning. -/
theorem not_isBoundedTurning_frontier_mainCardioid :
    ¬IsBoundedTurning (frontier (connectedComponentIn (interior mandelbrotSet) 0)) := by
  rw [frontier_mainCardioid]
  exact not_isBoundedTurning_of_cardioid_subset Subset.rfl
    (mapsTo_mainCardioidMap_frontier.image_subset.trans
      isCompact_mandelbrotSet.isClosed.frontier_subset)


/-- Even the closed main cardioid fails bounded turning. -/
theorem not_isBoundedTurning_closure_mainCardioid :
    ¬IsBoundedTurning (closure (connectedComponentIn (interior mandelbrotSet) 0)) := by
  apply not_isBoundedTurning_of_cardioid_subset
  · rw [← frontier_mainCardioid]
    exact frontier_subset_closure
  · exact closure_minimal ((connectedComponentIn_subset _ _).trans interior_subset)
      isCompact_mandelbrotSet.isClosed

/-- The open main cardioid fails bounded turning as well. -/
theorem not_isBoundedTurning_mainCardioid :
    ¬IsBoundedTurning (connectedComponentIn (interior mandelbrotSet) 0) :=
  fun h ↦ not_isBoundedTurning_closure_mainCardioid h.closure

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaRadius
public import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import Mathlib.Tactic.Linarith

/-!
# The real trace of a connected quadratic filled Julia set

For a real parameter in the Mandelbrot set, all points between
the positive outer fixed point and its negative have bounded orbit.
The two endpoints already belong to the Julia set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function

namespace TopologyByExample

variable {c x : ℝ}

/-- A real point beyond the outer fixed point escapes, whether or not the
critical orbit is bounded. -/
theorem notMem_filledJuliaSet_of_realJuliaRadius_lt (hc : c ≤ 1 / 4)
    (hx : realJuliaRadius c < x) : (x : ℂ) ∉ filledJuliaSet c := by
  intro h
  have hδ : 0 < (x - realJuliaRadius c) ^ 2 := sq_pos_of_pos (sub_pos.mpr hx)
  obtain ⟨n, hn⟩ := exists_nat_gt
    ((max 2 ‖(c : ℂ)‖ - x) / (x - realJuliaRadius c) ^ 2)
  have hb := mem_filledJuliaSet_iff.mp h n
  rw [iterate_quadraticMap_ofReal, Complex.norm_real, Real.norm_eq_abs] at hb
  have hle := (iterate_quadratic_lower_of_realJuliaRadius hc hx.le n).trans
    ((le_abs_self _).trans hb)
  linarith only [hle, (div_lt_iff₀ hδ).mp hn]

/-- Sharp outer bound for a real point of a filled Julia set. -/
theorem abs_le_realJuliaRadius (hc : c ≤ 1 / 4) (hx : (x : ℂ) ∈ filledJuliaSet c) :
    |x| ≤ realJuliaRadius c := by
  have hn : ((-x : ℝ) : ℂ) ∈ filledJuliaSet c := by
    rw [Complex.ofReal_neg, neg_mem_filledJuliaSet_iff]
    exact hx
  exact abs_le.mpr ⟨neg_le.mp (le_of_not_gt fun h ↦
    notMem_filledJuliaSet_of_realJuliaRadius_lt hc h hn),
    le_of_not_gt fun h ↦ notMem_filledJuliaSet_of_realJuliaRadius_lt hc h hx⟩

/-- The real filled Julia set is exactly a closed interval if the real
critical orbit stays bounded. -/
theorem preimage_filledJuliaSet_ofReal (hc : (c : ℂ) ∈ mandelbrotSet) :
    Complex.ofReal ⁻¹' filledJuliaSet c = Icc (-realJuliaRadius c) (realJuliaRadius c) := by
  obtain ⟨hl, hr⟩ := ofReal_mem_mandelbrotSet_iff.mp hc
  refine Subset.antisymm (fun _ hx ↦ abs_le.mp (abs_le_realJuliaRadius hr hx)) ?_
  intro x hx
  apply mem_filledJuliaSet_iff.mpr
  intro n
  have hI := (mapsTo_Icc_realJuliaRadius hl hr).iterate n hx
  rw [iterate_quadraticMap_ofReal, Complex.norm_real, Real.norm_eq_abs]
  have hβ := strictAntiOn_realJuliaRadius.antitoneOn
    (show -2 ∈ Iic (1 / 4 : ℝ) from by norm_num) hr hl
  rw [realJuliaRadius_neg_two] at hβ
  exact (abs_le.mpr hI).trans (hβ.trans (le_max_left _ _))

/-- Both endpoints of the closed interval belong to the Julia set. -/
theorem endpoints_mem_juliaSet (hc : (c : ℂ) ∈ mandelbrotSet) :
    -(realJuliaRadius c : ℂ) ∈ juliaSet c ∧ (realJuliaRadius c : ℂ) ∈ juliaSet c := by
  have h := Complex.continuous_ofReal.frontier_preimage_subset (filledJuliaSet c)
  rw [preimage_filledJuliaSet_ofReal hc,
    frontier_Icc (neg_le_self (realJuliaRadius_pos c).le)] at h
  rw [← Complex.ofReal_neg]
  exact ⟨h (mem_insert _ _), h (mem_insert_of_mem _ (mem_singleton _))⟩

end TopologyByExample

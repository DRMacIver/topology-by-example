/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import TopologyByExample.Theorems.EscapingOrbits
import MLC.MultBound
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# The circle and the interval as Julia sets

For squaring, the boundary between bounded and unbounded orbits is the unit
circle. Subtracting two at each step gives the Chebyshev map, with bounded
orbit set the real interval from minus two to two. This interval has empty
interior in the complex plane and is therefore its own Julia set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Complex

namespace TopologyByExample

/-- The filled Julia set for squaring is the closed unit disc. -/
theorem filledJuliaSet_zero : filledJuliaSet 0 = closedBall 0 1 := by
  have h : quadraticMap 0 = fun z : ℂ ↦ z ^ 2 := funext fun z ↦ add_zero _
  rw [filledJuliaSet, h, boundedOrbitSet_pow ℂ one_lt_two]

/-- Squaring has the unit circle as Julia set. -/
theorem juliaSet_zero : juliaSet 0 = sphere 0 1 := by
  rw [juliaSet, filledJuliaSet_zero, frontier_closedBall _ one_ne_zero]

/-- Real points in the invariant interval of a nonpositive parameter belong
to the filled Julia set. -/
theorem ofReal_mem_filledJuliaSet_of_mem_Icc {c x : ℝ} (hc : -2 ≤ c) (h₀ : c ≤ 0)
    (hx : x ∈ Icc c (-c)) : (x : ℂ) ∈ filledJuliaSet c := by
  rw [mem_filledJuliaSet_iff]
  intro n
  rw [iterate_quadraticMap_ofReal, norm_real, Real.norm_eq_abs]
  have h := (mapsTo_quadratic_Icc hc h₀).iterate n hx
  apply le_trans _ (le_max_left _ _)
  exact abs_le.mpr ⟨hc.trans h.1, h.2.trans (by linarith)⟩

/-- Outside the real interval, the substitution sending a point to the sum
of that point and its reciprocal conjugates squaring to the Chebyshev map.
Consequently all these points escape. -/
theorem filledJuliaSet_neg_two : filledJuliaSet (-2) = {z : ℂ | z.im = 0 ∧ |z.re| ≤ 2} := by
  ext z
  constructor
  · intro hz
    by_contra h
    obtain ⟨w, hw, rfl⟩ := MLC.Bound.Chebyshev.exists_φ h
    have he : ∀ u, 1 < ‖u‖ → quadraticMap (-2) (MLC.Bound.Chebyshev.φ u) =
        MLC.Bound.Chebyshev.φ (u ^ 2) := by
      intro u hu
      have hu₀ : u ≠ 0 := norm_pos_iff.mp (zero_lt_one.trans hu)
      unfold quadraticMap MLC.f MLC.Bound.Chebyshev.φ
      field_simp
      ring
    exact notMem_boundedOrbitSet_of_tendsto
      (tendsto_iterate_of_power_coordinates one_lt_two he MLC.Bound.Chebyshev.φ_inf hw) hz
  · rintro ⟨hi, hr⟩
    have ha : (z.re : ℂ) = z := Complex.ext rfl hi.symm
    have h := ofReal_mem_filledJuliaSet_of_mem_Icc (c := -2) (x := z.re) le_rfl
      (by norm_num) (by simpa only [neg_neg, mem_Icc] using abs_le.mp hr)
    simpa only [ha, ofReal_neg, ofReal_ofNat] using h

/-- A subset of the real axis has empty interior in the complex plane. -/
theorem interior_eq_empty_of_im_eq_zero {s : Set ℂ} (hs : ∀ z ∈ s, z.im = 0) :
    interior s = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  have hm : x + (↑(ε / 2) : ℂ) * I ∈ ball x ε := by
    rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_mul, norm_real,
      Real.norm_eq_abs, abs_of_pos (half_pos hε), norm_I, mul_one]
    exact half_lt_self hε
  have h := hs _ (he hm)
  simp only [add_im, hs _ (interior_subset hx), mul_I_im, ofReal_re, zero_add] at h
  exact (half_pos hε).ne' h

/-- The Chebyshev Julia set is a real interval. -/
theorem juliaSet_neg_two : juliaSet (-2) = {z : ℂ | z.im = 0 ∧ |z.re| ≤ 2} := by
  have h : interior (filledJuliaSet (-2)) = ∅ := by
    rw [filledJuliaSet_neg_two]
    exact interior_eq_empty_of_im_eq_zero (fun _ hz ↦ hz.1)
  rw [juliaSet, frontier, (isCompact_filledJuliaSet _).isClosed.closure_eq, h,
    sdiff_empty, filledJuliaSet_neg_two]

end TopologyByExample

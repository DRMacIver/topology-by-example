/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczInterior
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFiniteDendrites
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMainTopology
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticQuarterLanding
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticShape
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJordan
import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczExamples
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal

/-!
# Examples distinguished by the bounded Fatou components

The real parameters 1, 1/4, −1 and −2 and the imaginary unit
exhibit escape, a Jordan curve, infinitely many bounded Fatou
components, an interval and a dendrite other than an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti

namespace TopologyByExample

/-- The critical orbit escapes at 1. -/
theorem one_notMem_mandelbrotSet : (1 : ℂ) ∉ mandelbrotSet := by
  have h : (1 : ℝ) ∉ Icc (-2 : ℝ) (1 / 4) := by norm_num
  simpa only [Complex.ofReal_one] using mt (ofReal_mem_mandelbrotSet_iff (c := 1)).mp h

/-- The basilica parameter belongs to the attracting locus. -/
theorem neg_one_mem_quadraticAttractors : (-1 : ℂ) ∈ quadraticAttractors :=
  ball_neg_one_subset_quadraticAttractors (mem_ball_self (by norm_num))

/-- The open main cardioid lies in the open disc of radius three quarters. -/
theorem mainCardioid_subset_ball :
    mainCardioidMap '' ball 0 1 ⊆ ball 0 (3 / 4) := by
  rintro _ ⟨w, hw, rfl⟩
  rw [mem_ball_zero_iff] at hw ⊢
  apply lt_of_le_of_lt (norm_sub_le (w / 2) (w ^ 2 / 4))
  norm_num [norm_div, norm_pow, Complex.norm_ofNat]
  nlinarith [norm_nonneg w]

/-- The basilica has more than one bounded Fatou component. -/
theorem not_isPreconnected_interior_filledJuliaSet_neg_one :
    ¬IsPreconnected (interior (filledJuliaSet (-1))) := by
  intro h
  have := mainCardioid_subset_ball
    ((isPreconnected_interior_filledJuliaSet_iff_mainCardioid
      neg_one_mem_quadraticAttractors).mp h)
  norm_num [mem_ball] at this

/-- The cusp at one quarter gives a Jordan curve. -/
theorem isJordanCurve_juliaSet_quarter : IsJordanCurve (juliaSet (1 / 4)) :=
  isJordanCurve_juliaSet_of_norm_le_quarter (by norm_num)

/-- At the cusp there is just one bounded Fatou component. -/
theorem isConnected_interior_filledJuliaSet_quarter :
    IsConnected (interior (filledJuliaSet (1 / 4))) := by
  have hn := interior_filledJuliaSet_nonempty_of_isJordanCurve isJordanCurve_juliaSet_quarter
  have := locallyConnectedSpace_filledJuliaSet_quarter
  exact ⟨hn, (isJordanCurve_juliaSet_iff hn).mp isJordanCurve_juliaSet_quarter⟩

/-- The imaginary unit gives a locally connected Julia set. -/
theorem locallyConnectedSpace_juliaSet_I : LocallyConnectedSpace (juliaSet Complex.I) :=
  locallyConnectedSpace_juliaSet_of_finite I_mem_quadraticMisiurewiczSet.1

/-- At the imaginary unit the filled set has empty interior. -/
theorem interior_filledJuliaSet_I : interior (filledJuliaSet Complex.I) = ∅ :=
  interior_filledJuliaSet_eq_empty_of_misiurewicz I_mem_quadraticMisiurewiczSet

/-- The left endpoint gives a locally connected Julia set. -/
theorem locallyConnectedSpace_juliaSet_neg_two : LocallyConnectedSpace (juliaSet (-2)) :=
  locallyConnectedSpace_juliaSet_of_finite neg_two_mem_quadraticMisiurewiczSet.1

/-- At the left endpoint the filled set has empty interior. -/
theorem interior_filledJuliaSet_neg_two : interior (filledJuliaSet (-2)) = ∅ :=
  interior_filledJuliaSet_eq_empty_of_misiurewicz neg_two_mem_quadraticMisiurewiczSet

/-- Nonempty bounded Fatou components rule out the interval parameter. -/
theorem ne_neg_two_of_interior_nonempty {c : ℂ} (h : (interior (filledJuliaSet c)).Nonempty) :
    c ≠ -2 := by
  rintro rfl
  exact h.ne_empty interior_filledJuliaSet_neg_two

/-- A disconnected interior is nonempty. -/
theorem interior_nonempty_of_not_isPreconnected {c : ℂ}
    (h : ¬IsPreconnected (interior (filledJuliaSet c))) :
    (interior (filledJuliaSet c)).Nonempty :=
  ne_empty_iff_nonempty.mp fun he ↦ h (he.symm ▸ isPreconnected_empty)

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedParameters
public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaTrace

/-!
# Real marks and real parameters approaching minus two

The right endpoint of the real interval of boundedness is found by
setting the larger fixed point equal to the modulus of the mark,
with a cut-off at one half. The interval can be empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {c x : ℝ}

/-- The upper bound in parameter space imposed by a real marking. -/
noncomputable def realMarkEndpoint (x : ℝ) : ℝ :=
  max (1 / 2) |x| - max (1 / 2) |x| ^ 2

/-- The endpoint never lies beyond the parabolic fixed point parameter. -/
theorem realMarkEndpoint_le_quarter (x : ℝ) : realMarkEndpoint x ≤ 1 / 4 := by
  unfold realMarkEndpoint
  nlinarith [sq_nonneg (max (1 / 2) |x| - 1 / 2)]

/-- Convert the fixed point bound on the mark to a bound on the parameter. -/
theorem le_realJuliaRadius_iff (hc : c ≤ 1 / 4) :
    |x| ≤ realJuliaRadius c ↔ c ≤ realMarkEndpoint x := by
  let m := max (1 / 2) |x|
  have hm : 1 / 2 ≤ m := le_max_left _ _
  have hr := half_le_realJuliaRadius c
  have he := realJuliaRadius_fixed hc
  change _ ↔ c ≤ m - m ^ 2
  suffices h : m ≤ realJuliaRadius c ↔ c ≤ m - m ^ 2 by
    simpa only [m, max_le_iff, hr, true_and] using h
  constructor
  · intro h
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ realJuliaRadius c + m - 1 by linarith)]
  intro h
  by_contra! hn
  nlinarith [mul_pos (sub_pos.mpr hn) (show 0 < realJuliaRadius c + m - 1 by linarith)]

/-- All real marked parameters are bounded above by the same endpoint. -/
theorem le_realMarkEndpoint_of_mem (h : (c : ℂ) ∈ markedMandelbrotSet x) :
    c ≤ realMarkEndpoint x := by
  have hc : c ≤ 1 / 4 := le_of_not_gt fun h' ↦ ofReal_notMem_filledJuliaSet h' x h
  exact (le_realJuliaRadius_iff hc).mp (abs_le_realJuliaRadius hc h)

/-- Starting at minus two, the real trace of a real marked parameter
set is exactly an interval, including its endpoints when nonempty. -/
theorem preimage_markedMandelbrotSet_inter_Ici (x : ℝ) :
    Complex.ofReal ⁻¹' markedMandelbrotSet x ∩ Ici (-2) =
      Icc (-2) (realMarkEndpoint x) := by
  ext c
  refine ⟨fun h ↦ ⟨h.2, le_realMarkEndpoint_of_mem h.1⟩, fun h ↦ ⟨?_, h.1⟩⟩
  have hc := h.2.trans (realMarkEndpoint_le_quarter x)
  change x ∈ Complex.ofReal ⁻¹' filledJuliaSet c
  rw [preimage_filledJuliaSet_ofReal (ofReal_mem_mandelbrotSet_iff.mpr ⟨h.1, hc⟩)]
  exact abs_le.mp ((le_realJuliaRadius_iff hc).mpr h.2)

/-- The real interval is nondegenerate precisely for marks of modulus below two. -/
theorem neg_two_lt_realMarkEndpoint_iff : -2 < realMarkEndpoint x ↔ |x| < 2 := by
  let m := max (1 / 2) |x|
  have hm : 1 / 2 ≤ m := le_max_left _ _
  change -2 < m - m ^ 2 ↔ _
  refine ⟨fun h ↦ lt_of_le_of_lt (le_max_right (1 / 2) |x|) ?_, fun h ↦ ?_⟩
  · change m < 2
    nlinarith
  have h' : m < 2 := max_lt (by norm_num) h
  nlinarith

end TopologyByExample

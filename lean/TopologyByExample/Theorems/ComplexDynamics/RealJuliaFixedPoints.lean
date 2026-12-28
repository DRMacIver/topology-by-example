/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticQuarter
public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaTrace
import TopologyByExample.Theorems.RepellingCycles

/-!
# Repulsion and the real fixed points

The outer real fixed point has multiplier at least one. The
other fixed point is repelling for parameters to the left of the
first period doubling. This gives a point of the Julia set strictly
inside its real span. At the right endpoint of the parameter interval
the multiplier one precludes uniform expansion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function

namespace TopologyByExample

/-- Every repelling cycle of a quadratic belongs to its Julia set. -/
theorem mem_juliaSet_of_repelling_periodic {c z : ℂ} {p : ℕ} (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p z) (hd : 1 < ‖deriv ((quadraticMap c)^[p]) z‖) :
    z ∈ juliaSet c :=
  mem_frontier_boundedOrbitSet_of_repelling (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isBounded hp hz hd

variable {c x : ℝ}

/-- A real fixed point outside the interval of nonrepelling multipliers
is a Julia point. -/
theorem ofReal_mem_juliaSet_of_fixed (hf : x ^ 2 + c = x) (hx : 1 / 2 < |x|) :
    (x : ℂ) ∈ juliaSet c := by
  have h : quadraticMap c x = x := by
    change (x : ℂ) ^ 2 + c = x
    exact_mod_cast hf
  apply mem_juliaSet_of_repelling_periodic one_pos (p := 1) h
  rw [iterate_one, norm_deriv_quadraticMap, Complex.norm_real, Real.norm_eq_abs]
  linarith

/-- The outer real fixed point is on the Julia set, even for
real parameters to the left of the connectedness locus. -/
theorem realJuliaRadius_mem_juliaSet (hc : c ≤ 1 / 4) :
    (realJuliaRadius c : ℂ) ∈ juliaSet c := by
  rcases le_total (-2) c with hl | hl
  · exact (endpoints_mem_juliaSet (ofReal_mem_mandelbrotSet_iff.mpr ⟨hl, hc⟩)).2
  have h := strictAntiOn_realJuliaRadius.antitoneOn hc
    (show -2 ∈ Iic (1 / 4 : ℝ) from by norm_num) hl
  rw [realJuliaRadius_neg_two] at h
  exact ofReal_mem_juliaSet_of_fixed (realJuliaRadius_fixed hc)
    ((show 1 / 2 < realJuliaRadius c by linarith).trans_le (le_abs_self _))

/-- At the first period doubling the outer point is three halves. -/
theorem realJuliaRadius_neg_three_quarters : realJuliaRadius (-3 / 4) = 3 / 2 := by
  norm_num [realJuliaRadius, show Real.sqrt 4 = 2 from by
    rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num]

/-- To the left of the first period doubling, the inner real fixed
point lies on the Julia set. -/
theorem inner_fixed_mem_juliaSet (hc : c < -3 / 4) :
    ((1 - realJuliaRadius c : ℝ) : ℂ) ∈ juliaSet c := by
  have h := strictAntiOn_realJuliaRadius (show c ∈ Iic (1 / 4 : ℝ) from
    show c ≤ 1 / 4 by linarith) (show -3 / 4 ∈ Iic (1 / 4 : ℝ) from by norm_num) hc
  rw [realJuliaRadius_neg_three_quarters] at h
  refine ofReal_mem_juliaSet_of_fixed ?_ ?_
  · linarith only [realJuliaRadius_fixed (show c ≤ 1 / 4 by linarith)]
  · exact lt_of_lt_of_le (by linarith) (neg_le_abs _)

/-- The common fixed point of the cusp polynomial lies on the Julia set. -/
theorem half_mem_juliaSet_quarter : (1 / 2 : ℂ) ∈ juliaSet (1 / 4) := by
  have h := realJuliaRadius_mem_juliaSet (le_refl (1 / 4))
  norm_num [realJuliaRadius] at h
  exact h

/-- Within the closed quarter disc the cusp is the unique
nonexpanding parameter. -/
theorem isExpandingQuadratic_iff_of_norm_le_quarter {a : ℂ} (ha : ‖a‖ ≤ 1 / 4) :
    IsExpandingQuadratic a ↔ a ≠ 1 / 4 := by
  refine ⟨?_, isExpandingQuadratic_of_norm_le_quarter ha⟩
  rintro ⟨n, _, hn⟩ rfl
  have h := hn _ half_mem_juliaSet_quarter
  have hf : quadraticMap (1 / 4) (1 / 2) = 1 / 2 := by norm_num [quadraticMap, MLC.f]
  rw [(HasDerivAt.iterate _ (hasDerivAt_quadraticMap _ _) hf n).deriv,
    show (2 : ℂ) * (1 / 2) = 1 by norm_num, one_pow, norm_one] at h
  exact lt_irrefl _ h

end TopologyByExample

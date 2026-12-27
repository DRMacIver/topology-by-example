/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics

/-!
# Real parameters and the Mandelbrot set

On the negative real axis there is an invariant interval. To the right of the cusp the
critical orbit is bounded below by a strictly increasing arithmetic progression. This
determines the exact intersection with the real axis and locates two boundary points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function

namespace TopologyByExample

/-- On the real axis the polynomial preserves the real line and agrees with the real
polynomial. This comparison works for every starting point and every iterate. -/
theorem iterate_quadraticMap_ofReal (c x : ℝ) (n : ℕ) :
    (quadraticMap c)^[n] x = ((fun t : ℝ ↦ t ^ 2 + c)^[n] x : ℝ) := by
  have h : Semiconj Complex.ofReal (fun t : ℝ ↦ t ^ 2 + c) (quadraticMap c) := by
    intro t
    rw [Complex.ofReal_add, Complex.ofReal_pow]
    rfl
  exact (h.iterate_right n x).symm

/-- The interval from a nonpositive real parameter to its negative is a trap when
the parameter is at least minus two. -/
theorem mapsTo_quadratic_Icc {c : ℝ} (hc : -2 ≤ c) (h₀ : c ≤ 0) :
    MapsTo (fun x : ℝ ↦ x ^ 2 + c) (Icc c (-c)) (Icc c (-c)) := by
  intro x hx
  refine ⟨le_add_of_nonneg_left (sq_nonneg _), ?_⟩
  nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)]

/-- For a real parameter, the gain on every step is at least `c - 1/4`. -/
theorem iterate_real_quadratic_lower (c x : ℝ) (n : ℕ) :
    x + n * (c - 1 / 4) ≤ (fun t : ℝ ↦ t ^ 2 + c)^[n] x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply', Nat.cast_succ]
    linarith [sq_nonneg ((fun t : ℝ ↦ t ^ 2 + c)^[n] x - 1 / 2)]

/-- For a real parameter beyond the right endpoint, every real starting point escapes. -/
theorem ofReal_notMem_filledJuliaSet {c : ℝ} (hc : 1 / 4 < c) (x : ℝ) :
    (x : ℂ) ∉ filledJuliaSet c := by
  intro hx
  have hδ := sub_pos.mpr hc
  obtain ⟨n, hn⟩ := exists_nat_gt ((max 2 ‖(c : ℂ)‖ - x) / (c - 1 / 4))
  have hb := mem_filledJuliaSet_iff.mp hx n
  rw [iterate_quadraticMap_ofReal, Complex.norm_real, Real.norm_eq_abs] at hb
  have h := (iterate_real_quadratic_lower c x n).trans ((le_abs_self _).trans hb)
  linarith [(div_lt_iff₀ hδ).mp hn]

/-- Exactly the real parameters between minus two and one quarter give bounded
critical orbits. -/
theorem ofReal_mem_mandelbrotSet_iff {c : ℝ} :
    (c : ℂ) ∈ mandelbrotSet ↔ -2 ≤ c ∧ c ≤ 1 / 4 := by
  constructor
  · intro hc
    have h := mandelbrotSet_subset hc
    rw [mem_closedBall, dist_zero_right, Complex.norm_real, Real.norm_eq_abs] at h
    refine ⟨(abs_le.mp h).1, le_of_not_gt fun hgt ↦ ofReal_notMem_filledJuliaSet hgt 0 ?_⟩
    rw [Complex.ofReal_zero]
    exact hc
  · rintro ⟨hl, hr⟩
    rcases le_total 0 c with h | h
    · apply closedBall_quarter_subset_mandelbrotSet
      rwa [mem_closedBall, dist_zero_right, Complex.norm_real, Real.norm_of_nonneg h]
    · apply mem_mandelbrotSet_iff.mpr
      intro n
      have hI := (mapsTo_quadratic_Icc hl h).iterate n (show 0 ∈ Icc c (-c) from
        ⟨h, neg_nonneg.mpr h⟩)
      rw [← Complex.ofReal_zero, iterate_quadraticMap_ofReal, Complex.norm_real,
        Real.norm_eq_abs, abs_le]
      exact ⟨hl.trans hI.1, hI.2.trans (by linarith)⟩

/-- The trace of the Mandelbrot set on the real line. -/
theorem preimage_mandelbrotSet_ofReal :
    Complex.ofReal ⁻¹' mandelbrotSet = Icc (-2) (1 / 4) :=
  Set.ext fun _ ↦ ofReal_mem_mandelbrotSet_iff

/-- Both endpoints of the real trace lie on the boundary in the plane. -/
theorem real_endpoints_mem_frontier_mandelbrotSet :
    (-2 : ℂ) ∈ frontier mandelbrotSet ∧ (1 / 4 : ℂ) ∈ frontier mandelbrotSet := by
  have h := Complex.continuous_ofReal.frontier_preimage_subset mandelbrotSet
  rw [preimage_mandelbrotSet_ofReal, frontier_Icc (by norm_num)] at h
  simpa only [mem_preimage, Complex.ofReal_neg, Complex.ofReal_ofNat, Complex.ofReal_div,
    Complex.ofReal_one] using
    And.intro (h (mem_insert (-2) {(1 / 4 : ℝ)})) (h (mem_insert_of_mem _ (mem_singleton _)))

end TopologyByExample

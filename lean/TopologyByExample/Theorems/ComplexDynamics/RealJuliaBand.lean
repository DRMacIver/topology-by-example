/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaTrace
public import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardDensity
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicBackward
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky

/-!
# Real Julia sets to the left of the Mandelbrot set

For real c at most minus two, the real interval bounded by the
outer fixed point and its negative contains all its preimages.
A dense backward orbit then places the entire Julia set in it.
Preimages of zero are real as well, and accumulate on this set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

/-- Real interval between the outer fixed point and its negative,
viewed inside the complex plane. -/
def realJuliaBand (c : ℝ) : Set ℂ := {z | z.im = 0 ∧ |z.re| ≤ realJuliaRadius c}

variable {c : ℝ} {z : ℂ}

/-- The outer fixed point grows as the parameter moves left from minus two. -/
theorem two_le_realJuliaRadius (hc : c ≤ -2) : 2 ≤ realJuliaRadius c := by
  rw [← realJuliaRadius_neg_two]
  exact strictAntiOn_realJuliaRadius.antitoneOn (show c ∈ Iic (1 / 4) from by
    exact le_trans hc (by norm_num)) (by norm_num) hc

/-- The critical value is on or beyond the left endpoint. -/
theorem le_neg_realJuliaRadius (hc : c ≤ -2) : c ≤ -realJuliaRadius c := by
  nlinarith [two_le_realJuliaRadius hc,
    realJuliaRadius_fixed (show c ≤ 1 / 4 by linarith)]

/-- A complex preimage of a point of the interval is again in the interval. -/
theorem mem_realJuliaBand_of_map (hc : c ≤ -2)
    (hz : quadraticMap c z ∈ realJuliaBand c) : z ∈ realJuliaBand c := by
  change (z ^ 2 + (c : ℂ)).im = 0 ∧ |(z ^ 2 + (c : ℂ)).re| ≤ realJuliaRadius c at hz
  simp only [sq, Complex.add_im, Complex.add_re, Complex.ofReal_im, Complex.ofReal_re,
    add_zero, Complex.mul_re, Complex.mul_im, abs_le] at hz
  obtain ⟨he, hl, hr⟩ := hz
  have hi : z.im = 0 := by
    rcases mul_eq_zero.mp (show z.re * z.im = 0 by linarith) with h | h
    · rw [h] at hl
      nlinarith [le_neg_realJuliaRadius hc]
    · exact h
  refine ⟨hi, ?_⟩
  rw [hi] at hr
  apply (sq_le_sq₀ (abs_nonneg _) (realJuliaRadius_pos _).le).mp
  rw [sq_abs]
  nlinarith [realJuliaRadius_fixed (show c ≤ 1 / 4 by linarith)]

/-- Every backward orbit starting in the interval stays real. -/
theorem backwardSaturation_subset_realJuliaBand (hc : c ≤ -2)
    (hz : z ∈ realJuliaBand c) :
    backwardSaturation (quadraticMap c) {z} ⊆ realJuliaBand c := by
  intro w hw
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hw
  change (quadraticMap c)^[n] w = z at hn
  clear hw
  induction n generalizing w with
  | zero => exact (show w = z from hn).symm ▸ hz
  | succ n ih =>
    rw [iterate_succ_apply] at hn
    exact mem_realJuliaBand_of_map hc (ih hn)

/-- The Julia set is already the entire filled Julia set on this ray. -/
theorem juliaSet_eq_filledJuliaSet_of_le_neg_two (hc : c ≤ -2) :
    juliaSet c = filledJuliaSet c := by
  rcases hc.eq_or_lt with rfl | h
  · rw [Complex.ofReal_neg, Complex.ofReal_ofNat, juliaSet_neg_two, filledJuliaSet_neg_two]
  · exact juliaSet_eq_filledJuliaSet_of_notMem (fun hm ↦
      h.not_ge (ofReal_mem_mandelbrotSet_iff.mp hm).1)

/-- All bounded orbits for real parameters at most minus two are real. -/
theorem filledJuliaSet_subset_realJuliaBand (hc : c ≤ -2) :
    filledJuliaSet c ⊆ realJuliaBand c := by
  have hj := ofReal_mem_juliaSet_of_fixed
    (realJuliaRadius_fixed (show c ≤ 1 / 4 by linarith))
    (by rw [abs_of_pos (realJuliaRadius_pos _)]; linarith [two_le_realJuliaRadius hc])
  rw [← juliaSet_eq_filledJuliaSet_of_le_neg_two hc, ← closure_backwardSaturation_eq_juliaSet hj]
  apply closure_minimal (backwardSaturation_subset_realJuliaBand hc
    (by simp [realJuliaBand, abs_of_pos (realJuliaRadius_pos c)]))
  exact (isClosed_eq Complex.continuous_im continuous_const).inter
    (isClosed_le Complex.continuous_re.abs continuous_const)

/-- Real preimages of zero accumulate on every point of the filled set. -/
theorem filledJuliaSet_subset_closure_precritical (hc : c ≤ -2) :
    filledJuliaSet c ⊆ closure (backwardSaturation (quadraticMap c) {0}) := by
  rw [← juliaSet_eq_filledJuliaSet_of_le_neg_two hc]
  refine frontier_subset_closure_backwardSaturation plane_schottky
    (differentiable_quadraticMap _) (isCompact_filledJuliaSet _).isClosed
    (nontrivial_backwardSaturation_singleton_iff.mpr (Or.inl ?_))
  exact_mod_cast (show c ≠ 0 by linarith)

end TopologyByExample

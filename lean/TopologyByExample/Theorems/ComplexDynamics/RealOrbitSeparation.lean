/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaBand
import Mathlib.Tactic.LinearCombination

/-!
# Signs distinguish bounded orbits on the negative ray

Two points with compatible weak signs at every iterate trap the
interval between them, and no interior point of that interval can
hit zero. Density of the real preimages of zero rules this out.
The argument covers the limiting case of the interval Julia set
without any uniform derivative estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

namespace RealOrbit

variable {c x y t : ℝ}

/-- Strict betweenness persists under a quadratic step whenever
the endpoints have compatible signs. -/
theorem between_step (c : ℝ) (hb : (t - x) * (t - y) < 0) (hs : 0 ≤ x * y) :
    (t ^ 2 + c - (x ^ 2 + c)) * (t ^ 2 + c - (y ^ 2 + c)) < 0 := by
  have hh : 0 < (t + x) * (t + y) := by
    nlinarith [sq_nonneg t]
  convert! mul_neg_of_neg_of_pos hb hh using 1
  ring

/-- The same relation persists through any number of steps if
the endpoint orbits have compatible signs at all times. -/
theorem between_iterate (hb : (t - x) * (t - y) < 0)
    (hs : ∀ n : ℕ, 0 ≤ (fun a : ℝ ↦ a ^ 2 + c)^[n] x * (fun a : ℝ ↦ a ^ 2 + c)^[n] y)
    (n : ℕ) :
    let f := fun a : ℝ ↦ a ^ 2 + c
    (f^[n] t - f^[n] x) * (f^[n] t - f^[n] y) < 0 := by
  induction n with
  | zero => exact hb
  | succ n ih =>
    dsimp only
    rw [iterate_succ_apply', iterate_succ_apply', iterate_succ_apply']
    exact between_step c ih (hs n)

/-- A point strictly between two points in a symmetric interval
obeys the same bound. -/
theorem abs_le_of_between {R : ℝ} (hb : (t - x) * (t - y) < 0)
    (hx : |x| ≤ R) (hy : |y| ≤ R) : |t| ≤ R := by
  rw [abs_le] at hx hy ⊢
  rcases mul_neg_iff.mp hb with h | h <;> constructor <;> linarith

/-- A real starting point strictly between two bounded orbits
with compatible signs has bounded orbit. -/
theorem mem_of_between (hb : (t - x) * (t - y) < 0)
    (hx : (x : ℂ) ∈ filledJuliaSet c) (hy : (y : ℂ) ∈ filledJuliaSet c)
    (hs : ∀ n : ℕ, 0 ≤ (fun a : ℝ ↦ a ^ 2 + c)^[n] x * (fun a : ℝ ↦ a ^ 2 + c)^[n] y) :
    (t : ℂ) ∈ filledJuliaSet c := by
  apply mem_filledJuliaSet_iff.mpr
  intro n
  have ha := mem_filledJuliaSet_iff.mp hx n
  have hd := mem_filledJuliaSet_iff.mp hy n
  rw [iterate_quadraticMap_ofReal, Complex.norm_real, Real.norm_eq_abs] at ha hd ⊢
  exact abs_le_of_between (between_iterate hb hs n) ha hd

/-- Distinct bounded real orbits cannot have compatible signs
at all times when the parameter is at most minus two. -/
theorem eq_of_signs (hc : c ≤ -2)
    (hx : (x : ℂ) ∈ filledJuliaSet c) (hy : (y : ℂ) ∈ filledJuliaSet c)
    (hs : ∀ n : ℕ, 0 ≤ (fun a : ℝ ↦ a ^ 2 + c)^[n] x * (fun a : ℝ ↦ a ^ 2 + c)^[n] y) :
    x = y := by
  by_contra hn
  let t := (x + y) / 2
  have ht : (t - x) * (t - y) < 0 := by
    unfold t
    nlinarith [sq_pos_of_ne_zero (sub_ne_zero.mpr hn)]
  have hm := filledJuliaSet_subset_closure_precritical hc (mem_of_between ht hx hy hs)
  let V := {u : ℂ | (u.re - x) * (u.re - y) < 0}
  have ho : IsOpen V := isOpen_lt
    ((Complex.continuous_re.sub continuous_const).mul
      (Complex.continuous_re.sub continuous_const)) continuous_const
  obtain ⟨u, hu, hw⟩ := mem_closure_iff.mp hm V ho ht
  have h₀ : (0 : ℂ) ∈ realJuliaBand c := by
    simp [realJuliaBand, (realJuliaRadius_pos c).le]
  have hi := (backwardSaturation_subset_realJuliaBand hc h₀ hw).1
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hw
  change (quadraticMap c)^[n] u = 0 at hn
  have he : (u.re : ℂ) = u := Complex.ext rfl (by simp [hi])
  have hz : (fun a : ℝ ↦ a ^ 2 + c)^[n] u.re = 0 := by
    have hz' := (iterate_quadraticMap_ofReal c u.re n).symm
    rw [he, hn] at hz'
    exact_mod_cast hz'
  have h := between_iterate (t := u.re) hu hs n
  dsimp only at h
  rw [hz, zero_sub, zero_sub, neg_mul_neg] at h
  exact (hs n).not_gt h

end RealOrbit

/-- Any two different points of a Julia set on the real ray up to
minus two have iterates with strictly opposite real parts. -/
theorem eq_of_compatible_signs {c : ℝ} (hc : c ≤ -2) {x y : ℂ}
    (hx : x ∈ filledJuliaSet c) (hy : y ∈ filledJuliaSet c)
    (hs : ∀ n : ℕ, 0 ≤ ((quadraticMap c)^[n] x).re * ((quadraticMap c)^[n] y).re) :
    x = y := by
  have he {w : ℂ} (h : w ∈ filledJuliaSet c) : (w.re : ℂ) = w :=
    Complex.ext rfl (by simp [(filledJuliaSet_subset_realJuliaBand hc h).1])
  have hp : ∀ n : ℕ, 0 ≤ (fun a : ℝ ↦ a ^ 2 + c)^[n] x.re *
      (fun a : ℝ ↦ a ^ 2 + c)^[n] y.re := by
    intro n
    simpa only [iterate_quadraticMap_ofReal, Complex.ofReal_re] using
      (show 0 ≤ ((quadraticMap c)^[n] (x.re : ℂ)).re * ((quadraticMap c)^[n] (y.re : ℂ)).re by
        rw [he hx, he hy]; exact hs n)
  have hr := RealOrbit.eq_of_signs hc (show (x.re : ℂ) ∈ filledJuliaSet c by rwa [he hx])
    (show (y.re : ℂ) ∈ filledJuliaSet c by rwa [he hy]) hp
  exact (he hx).symm.trans ((congrArg Complex.ofReal hr).trans (he hy))

end TopologyByExample

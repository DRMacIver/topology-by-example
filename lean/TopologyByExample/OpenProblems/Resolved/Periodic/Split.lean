/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Periodic.Product
import Mathlib.Tactic

/-!
# Moving the argument of a complex number into a semicircle

On the upper semicircle square the input. On the lower one use its
squared modulus. This map is homotopic to the identity away from zero
by first rotating through a right angle. Its reflection exchanges the
two semicircles. At each point one of these maps is real and nonnegative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Resolved.Periodic

open Complex

/-- Linear interpolation in the complex plane. -/
def mix (t : unitInterval) (x y : ℂ) : ℂ := (1 - (t : ℝ) : ℂ) * x + (t : ℝ) * y

@[simp] theorem mix_zero (x y : ℂ) : mix 0 x y = x := by simp [mix]
@[simp] theorem mix_one (x y : ℂ) : mix 1 x y = y := by simp [mix]

@[fun_prop]
theorem continuous_mix {X : Type} [TopologicalSpace X] {t : X → unitInterval} {x y : X → ℂ}
    (ht : Continuous t) (hx : Continuous x) (hy : Continuous y) :
    Continuous fun p ↦ mix (t p) (x p) (y p) := by unfold mix; fun_prop

theorem mix_ne {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0) (h : 0 ≤ (x * conj y).re)
    (t : unitInterval) : mix t x y ≠ 0 := by
  rcases t.property.1.eq_or_lt with h₀ | h₀
  · have he : t = 0 := Subtype.ext h₀.symm
    simpa [he] using hx
  have hp : 0 < (mix t x y * conj y).re := by
    rw [mix, add_mul, _root_.mul_assoc, _root_.mul_assoc, Complex.mul_conj]
    simp only [add_re, mul_re, sub_re, one_re, ofReal_re, sub_im, one_im, ofReal_im,
      sub_zero, zero_mul]
    rw [mul_re] at h
    exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr t.property.2) h)
      (mul_pos h₀ (normSq_pos.mpr hy))
  intro he
  simp [he] at hp

/-- Carry the full variation of the argument on the upper half. -/
def upper (z : ℂ) : ℂ := if 0 ≤ z.im then z ^ 2 else (normSq z : ℂ)

/-- Carry the full variation on the lower half. -/
def lower (z : ℂ) : ℂ := conj (upper (conj z))

@[fun_prop]
theorem continuous_upper : Continuous upper := by
  refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) ?_
  intro z h
  have he : conj z = z := Complex.ext rfl (by simp [show z.im = 0 from h.symm])
  rw [sq, ← Complex.mul_conj, he]

theorem upper_ne {z : ℂ} (h : z ≠ 0) : upper z ≠ 0 := by
  unfold upper
  split
  · exact pow_ne_zero _ h
  exact ofReal_ne_zero.mpr (normSq_pos.mpr h).ne'

private theorem acute (z : ℂ) : 0 ≤ (I * z * conj (upper z)).re := by
  unfold upper
  split
  next h =>
    rw [sq, map_mul]
    have e : I * z * (conj z * conj z) = I * conj z * (z * conj z) := by ring
    rw [e, Complex.mul_conj]
    simpa using mul_nonneg h (normSq_nonneg z)
  next h =>
    simpa using mul_nonneg (neg_nonneg.mpr (le_of_not_ge h)) (normSq_nonneg z)

/-- The rotation at the beginning and the straightening can take place simultaneously. -/
def upperPath (t : unitInterval) (z : ℂ) : ℂ :=
  mix t (-I) 1 * mix t (I * z) (upper z)

/-- The reflected homotopy. -/
def lowerPath (t : unitInterval) (z : ℂ) : ℂ := conj (upperPath t (conj z))

theorem upperPath_ne {z : ℂ} (h : z ≠ 0) (t : unitInterval) : upperPath t z ≠ 0 :=
  mul_ne_zero (mix_ne (neg_ne_zero.mpr I_ne_zero) one_ne_zero (by simp) t)
    (mix_ne (mul_ne_zero I_ne_zero h) (upper_ne h) (acute z) t)

theorem lowerPath_ne {z : ℂ} (h : z ≠ 0) (t : unitInterval) : lowerPath t z ≠ 0 := by
  simpa [lowerPath] using upperPath_ne (z := conj z) (by simpa using h) t

@[simp] theorem upperPath_zero (z : ℂ) : upperPath 0 z = z := by
  simp [upperPath, ← _root_.mul_assoc]

@[simp] theorem upperPath_one (z : ℂ) : upperPath 1 z = upper z := by simp [upperPath]
@[simp] theorem lowerPath_zero (z : ℂ) : lowerPath 0 z = z := by simp [lowerPath]
@[simp] theorem lowerPath_one (z : ℂ) : lowerPath 1 z = lower z := by simp [lowerPath, lower]

/-- At least one of the two factors is positive real. -/
theorem split_positive {z : ℂ} (hz : z ≠ 0) (m n : ℕ) :
    (∃ r : ℝ, 0 < r ∧ upper z ^ m = (r : ℂ)) ∨
    ∃ r : ℝ, 0 < r ∧ lower z ^ n = (r : ℂ) := by
  by_cases h : 0 ≤ z.im
  · right
    have e : lower z = (normSq z : ℂ) := by
      rcases h.eq_or_lt with e | h
      · have he : conj z = z := Complex.ext rfl (by simp [show z.im = 0 from e.symm])
        simp [lower, upper, he, h, sq, ← Complex.mul_conj]
      simp [lower, upper, h.not_ge]
    exact ⟨_, pow_pos (normSq_pos.mpr hz) n, by rw [e, ofReal_pow]⟩
  exact Or.inl ⟨_, pow_pos (normSq_pos.mpr hz) m, by simp [upper, h]⟩

end TopologyByExample.OpenProblems.Resolved.Periodic

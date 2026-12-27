/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Linear interpolation on a finite integer interval

Write the interpolant as a finite sum of clipped affine functions.
This gives continuity on the real line and monotonicity when the
prescribed values are nondecreasing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- The linear rise from zero to one between `i` and `i + 1`. -/
def ramp (i : ℕ) (x : ℝ) := min 1 (max 0 (x - i))

/-- Linear interpolation with constant extension off the interval. -/
def polygon (m : ℕ) (f : ℕ → ℝ) (x : ℝ) :=
  f 0 + ∑ i ∈ Finset.range m, ramp i x * (f (i + 1) - f i)

variable {i m : ℕ} {x : ℝ} {f g : ℕ → ℝ}

theorem polygon_continuous (m : ℕ) (f : ℕ → ℝ) : Continuous (polygon m f) := by
  unfold polygon ramp
  fun_prop

theorem polygon_step (f : ℕ → ℝ) (m : ℕ) (x : ℝ) :
    polygon (m + 1) f x = polygon m f x + ramp m x * (f (m + 1) - f m) := by
  simp only [polygon, Finset.sum_range_succ, add_assoc]

theorem ramp_end (hi : (i : ℝ) + 1 ≤ x) : ramp i x = 1 :=
  min_eq_left ((le_sub_iff_add_le.mpr (by linarith)).trans (le_max_right _ _))

theorem ramp_start (hi : x ≤ i) : ramp i x = 0 := by
  rw [ramp, max_eq_left (sub_nonpos.mpr hi), min_eq_right zero_le_one]

theorem polygon_end (f : ℕ → ℝ) (h : (m : ℝ) ≤ x) : polygon m f x = f m := by
  induction m with
  | zero => simp [polygon]
  | succ m ih =>
    rw [Nat.cast_succ] at h
    rw [polygon_step, ramp_end h, ih (by linarith)]
    ring

theorem polygon_start (m : ℕ) (f : ℕ → ℝ) (h : x ≤ 0) : polygon m f x = f 0 := by
  induction m with
  | zero => simp [polygon]
  | succ m ih =>
    rw [polygon_step, ih, ramp_start (h.trans (Nat.cast_nonneg _)), zero_mul, add_zero]

theorem polygon_formula (hi : i < m) (hx : i ≤ x) (hx' : x ≤ (i : ℝ) + 1) :
    polygon m f x = (1 - (x - i)) * f i + (x - i) * f (i + 1) := by
  induction m, hi using Nat.le_induction with
  | base =>
    rw [polygon_step, polygon_end f hx, ramp, max_eq_right (by linarith),
      min_eq_right (by linarith)]
    ring
  | succ m hi ih =>
    have hh : (i : ℝ) + 1 ≤ m := by exact_mod_cast hi
    rw [polygon_step, ramp_start (hx'.trans hh), zero_mul, add_zero, ih]

theorem polygon_at (f : ℕ → ℝ) (hi : i ≤ m) : polygon m f i = f i := by
  rcases hi.eq_or_lt with rfl | hi
  · exact polygon_end _ le_rfl
  rw [polygon_formula hi le_rfl (by linarith)]
  ring

theorem polygon_mono (m : ℕ) (h : Monotone f) : Monotone (polygon m f) := by
  intro x y hxy
  refine add_le_add_right (Finset.sum_le_sum ?_) _
  intro i _
  exact mul_le_mul_of_nonneg_right (min_le_min le_rfl
    (max_le_max le_rfl (sub_le_sub_right hxy _))) (sub_nonneg.mpr (h i.le_succ))

theorem polygon_le (m : ℕ) (h : ∀ i, f i ≤ g i) (x : ℝ) : polygon m f x ≤ polygon m g x := by
  rcases le_or_gt x 0 with hx | hx
  · rw [polygon_start _ _ hx, polygon_start _ _ hx]
    exact h _
  rcases le_or_gt (m : ℝ) x with hm | hm
  · rw [polygon_end _ hm, polygon_end _ hm]
    exact h _
  let i := ⌊x⌋₊
  have hi : i < m := by exact_mod_cast (Nat.floor_le hx.le).trans_lt hm
  have hl : (i : ℝ) ≤ x := Nat.floor_le hx.le
  have hr : x ≤ (i : ℝ) + 1 := (Nat.lt_floor_add_one x).le
  rw [polygon_formula hi hl hr, polygon_formula hi hl hr]
  exact add_le_add (mul_le_mul_of_nonneg_left (h i) (by linarith))
    (mul_le_mul_of_nonneg_left (h _) (by linarith))

theorem polygon_between (hi : i < m) (hx : i ≤ x) (hx' : x ≤ (i : ℝ) + 1) :
    min (f i) (f (i + 1)) ≤ polygon m f x ∧ polygon m f x ≤ max (f i) (f (i + 1)) := by
  rw [polygon_formula hi hx hx']
  rcases le_total (f i) (f (i + 1)) with h | h
  · rw [min_eq_left h, max_eq_right h]
    constructor <;> nlinarith
  rw [min_eq_right h, max_eq_left h]
  constructor <;> nlinarith

end TopologyByExample.Accessible

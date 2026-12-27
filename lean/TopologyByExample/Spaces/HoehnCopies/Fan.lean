/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Shadow
public import TopologyByExample.Spaces.Hoehn.Clock
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A straight fan in the plane

The five arms have the five directions chosen on the upper side of
the rectangle. The split end marker selects the two extreme directions
of the final passage around the three cyclic arms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace

/-- The horizontal slope of arm `d`. -/
def slope (d : Arm) : ℝ := (d.val : ℝ) - 2

/-- Position on one straight ray. -/
def ray (d : Arm) (r : ℝ) : Plane := (r * slope d, r)

/-- The fixed embedding of the five-arm star. -/
def fan (x : T) : Plane := (∑ d : Arm, coord d x * slope d, ∑ d : Arm, coord d x)

theorem fan_cont : Continuous fan :=
  (continuous_finsetSum _ (fun d _ ↦ (continuous_coord d).mul continuous_const)).prodMk
    (continuous_finsetSum _ (fun d _ ↦ continuous_coord d))

theorem fan_leg (d : Arm) {r : ℝ} (hr : r ∈ Icc 0 2) : fan (leg d r) = ray d r := by
  have he (i : Arm) : coord i (leg d r) = if i = d then r else 0 := by
    split
    · subst i
      exact coord_leg _ hr
    exact coord_leg_of_ne ‹_› _
  simp [fan, he, ray]

theorem fan_inj : Injective fan := by
  intro x y h
  obtain ⟨d, r, hr, rfl⟩ := exists_leg x
  obtain ⟨e, s, hs, rfl⟩ := exists_leg y
  rw [fan_leg _ hr, fan_leg _ hs, ray, ray] at h
  obtain ⟨hh, rfl⟩ := Prod.mk.inj h
  by_cases h : r = 0
  · simp [h]
  have he : (d.val : ℝ) = (e.val : ℝ) := sub_left_inj.mp (mul_left_cancel₀ h hh)
  rw [show d = e by exact Fin.ext (Nat.cast_injective he)]

theorem ray_close (d : Arm) (r s : ℝ) : dist (ray d r) (ray d s) ≤ 2 * |r - s| := by
  have h : |slope d| ≤ 2 := by
    have h' : (d.val : ℝ) ≤ 4 := by exact_mod_cast (show d.val ≤ 4 by omega)
    unfold slope
    exact abs_le.mpr ⟨by linarith [Nat.cast_nonneg (α := ℝ) d.val], by linarith⟩
  simp only [ray, Prod.dist_eq, Real.dist_eq, max_le_iff, ← sub_mul, abs_mul]
  exact ⟨by rw [mul_comm 2]; exact mul_le_mul_of_nonneg_left h (abs_nonneg _),
    le_mul_of_one_le_left (abs_nonneg _) (by norm_num)⟩

private theorem dir_small {k : ℕ} (hk : k < 3) :
    direction (k : ℝ) = (slope (cyclic k), 1) := by
  rw [direction_eq ⟨by positivity, by exact_mod_cast hk⟩]
  interval_cases k <;> norm_num [circuit, ultimate, topSide, slope, cyclic]

theorem polar_cyclic (k : ℕ) (r : ℝ) : polar (k : ℝ) r = ray (cyclic k) r := by
  have he : (k : ℝ) = ((k % 3 : ℕ) : ℝ) + 3 * ((k / 3 : ℕ) : ℤ) := by
    rw [Int.cast_natCast]
    exact_mod_cast (show k = k % 3 + 3 * (k / 3) by omega)
  have hh : direction (k : ℝ) = (slope (cyclic k), 1) := by
    conv_lhs => rw [he, direction_period, dir_small (by omega)]
    simp [cyclic]
  simp [polar, hh, ray]

theorem spoke_cyclic {n k : ℕ} (h : k < lead n) (y r : ℝ) :
    polar (spoke n k y) r = ray (cyclic k) r := by
  rw [spoke, ite_eq_right h.ne, polar_cyclic]

theorem spoke_initial (n : ℕ) {y : ℝ} (hy : 2 ≤ y) (r : ℝ) :
    polar (spoke n (lead n) y) r = ray initial r := by
  have he : spoke n (lead n) y = penultimate + 3 * ((ticks n : ℕ) : ℤ) := by
    rw [spoke, ite_eq_left rfl, gate, gain_last hy, lead, ticks, penultimate]
    push_cast
    ring
  rw [he, polar_period, polar, direction_eq (by norm_num [penultimate])]
  norm_num [ray, slope, initial, circuit, penultimate, ultimate, topSide]

theorem spoke_terminal (n : ℕ) {y : ℝ} (hy : y ≤ 1) (r : ℝ) :
    polar (spoke n (lead n) y) r = ray terminal r := by
  have he : spoke n (lead n) y = ultimate + 3 * ((ticks n : ℕ) : ℤ) := by
    rw [spoke, ite_eq_left rfl, gate, gain_first hy, lead, ticks, ultimate]
    push_cast
    ring
  rw [he, polar_period, polar, direction_eq (by norm_num [ultimate])]
  norm_num [ray, slope, terminal, circuit, ultimate, topSide]

end TopologyByExample.HoehnCopies

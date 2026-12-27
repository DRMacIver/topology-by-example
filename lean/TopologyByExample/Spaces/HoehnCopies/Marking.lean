/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Fan
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Reading the marked peaks in the strip

A mark specifies a ray and a radial parameter. The full peaks are
read exactly by the unperturbed radial profile. The first blue peak
uses the interpolated height parameter, with a uniform error.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace

/-- A word letter matching the prescribed depth and strip height. -/
structure Marking (n k : ℕ) (y : ℝ) (p : Peak) : Prop where
  /-- Depth belongs to the strip. -/
  depth : k ≤ lead n
  /-- The ideal ray is the correct one. -/
  axis : ∀ r, polar (spoke n k y) r = ray p.arm r
  /-- The varying peak can have a small error. -/
  varying : k = 1 → |rise n y - p.t| ≤ 2 / blocks n
  /-- All other peaks are at full height. -/
  full : k ≠ 1 → p.t = 1

variable {n i k : ℕ} {y q : ℝ} {p : Peak}

theorem marking_stem (hi : i ≤ blocks n) (hy : |y - (2 * (i : ℝ) + 1)| ≤ 3)
    (hk : k < lead n) : Marking n k y (stem n i k) := by
  refine ⟨hk.le, fun r ↦ by rw [spoke_cyclic hk, stem_arm], fun h ↦ ?_, fun h ↦ ?_⟩
  · rw [h, stem_one]
    exact rise_close hi hy
  rw [stem_full h]
  rfl

private theorem lead_ne_one (n : ℕ) : lead n ≠ 1 := by unfold lead; omega

theorem marking_terminal (n : ℕ) (hy : y ≤ 1) : Marking n (lead n) y (tip terminal) :=
  ⟨le_rfl, spoke_terminal n hy, fun h ↦ (lead_ne_one _ h).elim, fun _ ↦ rfl⟩

theorem marking_initial (n : ℕ) (hy : 2 ≤ y) : Marking n (lead n) y (tip initial) :=
  ⟨le_rfl, spoke_initial n hy, fun h ↦ (lead_ne_one _ h).elim, fun _ ↦ rfl⟩

private theorem profile_peak (hk : |q - k| ≤ 1 / 2) (hp : k ≠ 1 → p.t = 1) :
    profile q p.t = p.radius (1 - 2 * |q - k|) := by
  rw [profile, radial_at k hk]
  by_cases h : k = 1
  · subst k
    rw [Nat.cast_one, spot, Peak.radius]
    split
    · rw [max_eq_left (by linarith : 1 - 4 * |q - 1| ≤ 0)]
      ring
    rw [max_eq_right (by linarith : 0 ≤ 1 - 4 * |q - 1|)]
    ring
  rw [hp h, Peak.radius, hp h]
  split <;> ring

private theorem profile_away (hk : |q - k| ≤ 1 / 2) (h : k ≠ 1) : spot q = 0 := by
  obtain ⟨ha, hb⟩ := abs_le.mp hk
  apply max_eq_left
  rcases lt_or_gt_of_ne h with h | h
  · have he : (k : ℝ) = 0 := by exact_mod_cast (show k = 0 by omega)
    linarith [neg_le_abs (q - 1)]
  have he : 2 ≤ (k : ℝ) := by exact_mod_cast (show 2 ≤ k by omega)
  linarith [le_abs_self (q - 1)]

theorem Marking.radial (h : Marking n k y p) (hk : |q - k| ≤ 1 / 2) :
    |profile q (rise n y) - profile q p.t| ≤ 2 / blocks n := by
  by_cases he : k = 1
  · exact (profile_dist _ _ _).trans (h.varying he)
  simp only [profile, profile_away hk he, mul_zero, sub_zero, sub_self, abs_zero]
  positivity

theorem Marking.read (h : Marking n k y p) (hk : |q - k| ≤ 1 / 2) :
    dist (polar (spoke n k y) (profile q (rise n y)))
      (fan (leg p.arm (p.radius (1 - 2 * |q - k|)))) ≤ 4 / blocks n := by
  rw [← profile_peak hk h.full, h.axis,
    fan_leg p.arm ⟨profile_nonneg _ p.pos.le, (profile_le _ p.le).trans (radial_bound _)⟩]
  refine (ray_close _ _ _).trans ?_
  calc
    _ ≤ 2 * (2 / (blocks n : ℝ)) := mul_le_mul_of_nonneg_left (h.radial hk) (by norm_num)
    _ = _ := by ring

end TopologyByExample.HoehnCopies

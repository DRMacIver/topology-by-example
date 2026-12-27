/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Algebra.Order.Round
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Radial profile of a winding strip

The period-one profile varies from two at an integer to zero at the
next half integer. On the outer half of the first visit to the second
ray, the height parameter `a` shortens the peak.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

/-- The full-height radius. -/
def radial (q : ℝ) := 2 - 4 * |q - round q|

/-- The part of the first visit to ray one which can be shortened. -/
def spot (q : ℝ) := max 0 (1 - 4 * |q - 1|)

/-- Radius with the shortening at the first peak on ray one. -/
def profile (q a : ℝ) := radial q - (1 - a) * spot q

variable {q a b : ℝ}

theorem radial_cont : Continuous radial := by
  let f (u : ℝ) := min u (1 - u)
  have hf : Continuous f := by unfold f; fun_prop
  have he : f 0 = f 1 := by norm_num [f]
  have hh : radial = fun q ↦ 2 - 4 * (f ∘ Int.fract) q := by
    funext q
    rw [radial, abs_sub_round_eq_min]
    rfl
  rw [hh]
  exact continuous_const.sub (continuous_const.mul (hf.continuousOn.comp_fract'' he))

theorem spot_cont : Continuous spot := by unfold spot; fun_prop

theorem profile_cont : Continuous fun z : ℝ × ℝ ↦ profile z.1 z.2 :=
  (radial_cont.comp continuous_fst).sub
    ((continuous_const.sub continuous_snd).mul (spot_cont.comp continuous_fst))

theorem radial_period (q : ℝ) (k : ℤ) : radial (q + k) = radial q := by
  simp only [radial, abs_sub_round_eq_min, Int.fract_add_intCast]

theorem radial_pos (q : ℝ) : 0 ≤ radial q := by
  unfold radial
  linarith [abs_sub_round q]

theorem radial_bound (q : ℝ) : radial q ≤ 2 :=
  sub_le_self 2 (by positivity)

theorem radial_at (k : ℕ) (h : |q - k| ≤ 1 / 2) : radial q = 2 - 4 * |q - k| := by
  obtain ⟨hl, hr⟩ := abs_le.mp h
  rcases hr.eq_or_lt with he | he
  · have hh : round q = (k : ℤ) + 1 := by
      rw [round_eq_iff, mem_Ico]
      push_cast
      constructor <;> linarith
    rw [radial, hh, Int.cast_add, Int.cast_one, Int.cast_natCast,
      abs_of_nonpos (by linarith : q - ((k : ℝ) + 1) ≤ 0), abs_of_nonneg (by linarith)]
    linarith
  have hh : round q = (k : ℤ) := by
    rw [round_eq_iff, mem_Ico]
    push_cast
    constructor <;> linarith
  rw [radial, hh, Int.cast_natCast]

theorem spot_zero (h : 2 ≤ q) : spot q = 0 := by
  exact max_eq_left (by linarith [le_abs_self (q - 1)])

theorem spot_nonneg (q : ℝ) : 0 ≤ spot q := le_max_left _ _

theorem spot_bound (q : ℝ) : spot q ≤ 1 := max_le zero_le_one (sub_le_self _ (by positivity))

theorem profile_le (q : ℝ) (ha : a ≤ 1) : profile q a ≤ radial q :=
  sub_le_self _ (mul_nonneg (sub_nonneg.mpr ha) (spot_nonneg q))

theorem profile_full (a : ℝ) (h : 2 ≤ q) : profile q a = radial q := by
  rw [profile, spot_zero h, mul_zero, sub_zero]

theorem profile_nonneg (q : ℝ) (ha : 0 ≤ a) : 0 ≤ profile q a := by
  have hh : spot q ≤ radial q := by
    refine max_le (radial_pos _) ?_
    unfold radial
    linarith [show |q - (round q : ℝ)| ≤ |q - 1| by simpa using round_le q 1]
  exact sub_nonneg.mpr ((mul_le_of_le_one_left (spot_nonneg _) (by linarith : 1 - a ≤ 1)).trans hh)

theorem profile_mono (q : ℝ) (hab : a ≤ b) : profile q a ≤ profile q b :=
  sub_le_sub le_rfl (mul_le_mul_of_nonneg_right (sub_le_sub le_rfl hab) (spot_nonneg _))

theorem profile_dist (q a b : ℝ) : |profile q a - profile q b| ≤ |a - b| := by
  rw [show profile q a - profile q b = (a - b) * spot q by unfold profile; ring,
    abs_mul, abs_of_nonneg (spot_nonneg q)]
  exact mul_le_of_le_one_right (abs_nonneg _) (spot_bound q)

theorem radial_last {D : ℕ} (hl : (D : ℝ) - 1 / 2 ≤ q) (hr : q ≤ D) :
    radial q = 2 - 4 * (D - q) := by
  rw [radial_at D (abs_le.mpr ⟨by linarith, by linarith⟩), abs_of_nonpos (sub_nonpos.mpr hr)]
  ring

end TopologyByExample.HoehnCopies

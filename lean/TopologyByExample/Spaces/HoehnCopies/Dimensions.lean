/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Angle
public import TopologyByExample.Spaces.Hoehn.Marks
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Dimensions and markings of the strip

The parameter goes from the first end marker through all successive
blocks to the last end marker. Each half block and each end stem takes
one unit. We vary the first blue peak continuously across the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- Number of successive long straight passages, including the two end stems. -/
def ticks (n : ℕ) := 2 * blocks n + 2

/-- Depth at which the two possible end markers branch off. -/
def gate (n : ℕ) : ℝ := (lead n : ℝ) - 1 / 2

/-- Angular speed at the final branching, determined by strip height. -/
def gain (y : ℝ) := 1 / 2 - 1 / 4 * clip (y - 1)

/-- The parameter on the first blue peak at height `y`. -/
def rise (n : ℕ) (y : ℝ) : ℝ :=
  1 / 4 + 3 / 4 * clip ((y - 1) / (2 * blocks n))

theorem count_pos (n : ℕ) : 0 < (blocks n : ℝ) := by exact_mod_cast blocks_pos _

theorem lead_bound (n : ℕ) : 9 ≤ (lead n : ℝ) := by
  exact_mod_cast (show 9 ≤ lead n by unfold lead; omega)

theorem ticks_bound (n : ℕ) : 4 ≤ (ticks n : ℝ) := by
  exact_mod_cast (show 4 ≤ ticks n by unfold ticks; have := blocks_pos n; omega)

theorem gate_bound (n : ℕ) : 8 ≤ gate n := by unfold gate; linarith [lead_bound n]

theorem gate_le (n : ℕ) : gate n ≤ lead n := by unfold gate; linarith

theorem gate_angle (n : ℕ) (δ : ℝ) : angle δ (gate n) = gate n := by
  have h : gate n = ((lead n - 1 : ℕ) : ℝ) + 1 / 2 := by
    rw [Nat.cast_sub (by unfold lead; omega : 1 ≤ lead n), Nat.cast_one, gate]
    ring
  rw [h, angle_half]

theorem gain_cont : Continuous gain :=
  continuous_const.sub (continuous_const.mul (clip_cont.comp (continuous_id.sub continuous_const)))

theorem gain_antitone : Antitone gain := fun _ _ h ↦
  sub_le_sub le_rfl (mul_le_mul_of_nonneg_left (clip_mono (sub_le_sub h le_rfl)) (by norm_num))

theorem gain_pos (y : ℝ) : 0 < gain y := by unfold gain; linarith [clip_le (y - 1)]

theorem gain_le (y : ℝ) : gain y ≤ 1 := by unfold gain; linarith [clip_nonneg (y - 1)]

theorem gain_first {y : ℝ} (hy : y ≤ 1) : gain y = 1 / 2 := by
  rw [gain, clip_below (by linarith)]
  ring

theorem gain_last {y : ℝ} (hy : 2 ≤ y) : gain y = 1 / 4 := by
  rw [gain, clip_above (by linarith)]
  ring

theorem rise_cont (n : ℕ) : Continuous (rise n) := by
  unfold rise
  exact continuous_const.add (continuous_const.mul (clip_cont.comp
    ((continuous_id.sub continuous_const).div_const _)))

theorem rise_mono (n : ℕ) : Monotone (rise n) := fun _ _ h ↦
  add_le_add le_rfl (mul_le_mul_of_nonneg_left (clip_mono
    (div_le_div_of_nonneg_right (sub_le_sub h le_rfl) (by positivity))) (by norm_num))

theorem rise_nonneg (n : ℕ) (y : ℝ) : 0 ≤ rise n y := by
  unfold rise
  linarith [clip_nonneg ((y - 1) / (2 * blocks n))]

theorem rise_le (n : ℕ) (y : ℝ) : rise n y ≤ 1 := by
  unfold rise
  linarith [clip_le ((y - 1) / (2 * blocks n))]

theorem rise_exact {i n : ℕ} (hi : i ≤ blocks n) :
    rise n (2 * (i : ℝ) + 1) = shade n i := by
  have hp := count_pos n
  have hi' : (i : ℝ) ≤ blocks n := by exact_mod_cast hi
  rw [rise, add_sub_cancel_right, mul_div_mul_left _ _ (by norm_num),
    clip_eq ⟨by positivity, (div_le_one hp).mpr hi'⟩, shade, min_eq_left hi]
  ring

theorem rise_close {i n : ℕ} (hi : i ≤ blocks n) {y : ℝ}
    (hy : |y - (2 * (i : ℝ) + 1)| ≤ 3) : |rise n y - shade n i| ≤ 2 / blocks n := by
  have hp := count_pos n
  rw [← rise_exact hi, rise, rise, add_sub_add_left_eq_sub, ← mul_sub, abs_mul,
    abs_of_pos (by norm_num : (0 : ℝ) < 3 / 4)]
  refine (mul_le_mul_of_nonneg_left (clip_dist _ _) (by norm_num : (0 : ℝ) ≤ 3 / 4)).trans ?_
  rw [← sub_div, sub_sub_sub_cancel_right, abs_div,
    abs_of_pos (by positivity : 0 < 2 * (blocks n : ℝ))]
  field_simp
  linarith

end TopologyByExample.HoehnCopies

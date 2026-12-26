/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Marks
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Fitting a route on one arm

The inverse parameter changes below keep the last half of the input arm for
the last half of the terminal ray. This permits partial traversals to retain
their exact lengths under the bonding map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

variable (n : ℕ) (d : Arm) {r s : ℝ}

/-- The total running time from the first to the last letter. -/
def total (n : ℕ) (d : Arm) : ℝ := 2 * last n d

theorem total_large : 16 < total n d := by
  have h : (8 : ℝ) < last n d := by exact_mod_cast last_large n d
  unfold total
  linarith

/-- Route time at radius `r` on the input arm. -/
def time (n : ℕ) (d : Arm) (r : ℝ) :=
  if r ≤ 1 then total n d - (total n d - 1 / 2) * r else 1 - r / 2

/-- Radius of the input point corresponding to route time `s`. -/
def input (n : ℕ) (d : Arm) (s : ℝ) :=
  if s ≤ 1 / 2 then 2 - 2 * s else (total n d - s) / (total n d - 1 / 2)

@[fun_prop] theorem continuous_time : Continuous (time n d) := by
  apply continuous_if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
  intro r hr
  rw [hr]
  ring

private theorem den_pos : 0 < total n d - 1 / 2 := by linarith [total_large n d]

@[fun_prop] theorem continuous_input : Continuous (input n d) := by
  apply continuous_if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
  intro s hs
  rw [hs, div_self (den_pos n d).ne']
  ring

@[simp] theorem time_zero : time n d 0 = total n d := by simp [time]
@[simp] theorem time_one : time n d 1 = 1 / 2 := by simp [time]
@[simp] theorem time_two : time n d 2 = 0 := by norm_num [time]
@[simp] theorem input_zero : input n d 0 = 2 := by norm_num [input]
theorem input_half : input n d (1 / 2) = 1 := by rw [input, ite_eq_left le_rfl]; ring
@[simp] theorem input_end : input n d (total n d) = 0 := by
  rw [input, ite_eq_right (by linarith [total_large n d]), sub_self, zero_div]

theorem time_antitone : Antitone (time n d) := by
  intro a b h
  have hp := den_pos n d
  unfold time
  split_ifs with hb ha ha
  · exact sub_le_sub_left (mul_le_mul_of_nonneg_left h hp.le) _
  · linarith
  · linarith [mul_le_mul_of_nonneg_left ha hp.le]
  · linarith

theorem input_antitone : Antitone (input n d) := by
  intro a b h
  have hp := den_pos n d
  unfold input
  split_ifs with hb ha ha
  · linarith
  · linarith
  · exact ((div_le_one hp).mpr (by linarith)).trans (by linarith)
  · exact div_le_div_of_nonneg_right (by linarith) hp.le

@[simp] theorem time_input (s : ℝ) : time n d (input n d s) = s := by
  have hp := den_pos n d
  rcases lt_trichotomy s (1 / 2) with h | h | h
  · rw [input, ite_eq_left h.le, time, ite_eq_right (by linarith)]
    ring
  · rw [h, input_half, time_one]
  · rw [input, ite_eq_right h.not_ge, time, ite_eq_left ((div_le_one hp).mpr (by linarith)),
      mul_div_cancel₀ _ hp.ne', sub_sub_cancel]

@[simp] theorem input_time (r : ℝ) : input n d (time n d r) = r := by
  have hp := den_pos n d
  rcases lt_trichotomy r 1 with h | h | h
  · rw [time, ite_eq_left h.le, input, ite_eq_right
      (by linarith [mul_lt_mul_of_pos_left h hp]), sub_sub_cancel, mul_div_cancel_left₀ _ hp.ne']
  · rw [h, time_one, input_half]
  · rw [time, ite_eq_right h.not_ge, input, ite_eq_left (by linarith)]
    ring

theorem time_mem (hr : r ∈ Icc 0 2) : time n d r ∈ Icc 0 (total n d) :=
  ⟨(time_two n d).symm.le.trans (time_antitone n d hr.2),
    (time_antitone n d hr.1).trans (time_zero n d).le⟩

theorem input_mem (hs : s ∈ Icc 0 (total n d)) : input n d s ∈ Icc 0 2 :=
  ⟨(input_end n d).symm.le.trans (input_antitone n d hs.2),
    (input_antitone n d hs.1).trans (input_zero n d).le⟩

theorem time_tail (hr : 1 ≤ r) : time n d r = 1 - r / 2 := by
  rcases hr.eq_or_lt with hr | hr
  · rw [← hr, time_one]
    ring
  · rw [time, ite_eq_right hr.not_ge]

theorem input_inner (hs : 1 / 2 ≤ s) : input n d s ≤ 1 :=
  (input_antitone n d hs).trans (input_half n d).le

theorem letter_bound {j : ℕ} (h : j ≤ last n d) : 2 * (j : ℝ) ≤ total n d := by
  unfold total
  exact_mod_cast Nat.mul_le_mul_left 2 h

end TopologyByExample.Hoehn

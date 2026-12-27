/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Dimensions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Block times and the word clock

Every half block takes one unit of time even when different arms have
different block lengths. The resulting word clock is a continuous,
strictly increasing function, extended by translations at both ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- The time of checkpoint `i`. -/
def entry (i : ℕ) : ℝ := 2 * (i : ℝ) + 1

theorem entry_mono : Monotone entry := by
  intro i j h
  unfold entry
  gcongr

@[simp] theorem entry_zero : entry 0 = 1 := by simp [entry]

@[simp] theorem entry_succ (i : ℕ) : entry (i + 1) = entry i + 2 := by
  unfold entry
  push_cast
  ring

theorem entry_pos (i : ℕ) : 1 ≤ entry i := entry_zero ▸ entry_mono (Nat.zero_le i)

theorem ticks_eq (n : ℕ) : (ticks n : ℝ) = entry (blocks n) + 1 := by
  unfold ticks entry
  push_cast
  ring

/-- Time spent in block `i` by the given moment. -/
def ramp (i : ℕ) (t : ℝ) := min 2 (max 0 (t - entry i))

theorem ramp_cont (i : ℕ) : Continuous (ramp i) := by unfold ramp; fun_prop

theorem ramp_mono (i : ℕ) : Monotone (ramp i) := fun _ _ h ↦
  min_le_min le_rfl (max_le_max le_rfl (sub_le_sub h le_rfl))

variable {t : ℝ} {n i j : ℕ}

theorem ramp_before (h : t ≤ entry i) : ramp i t = 0 := by
  rw [ramp, max_eq_left (sub_nonpos.mpr h), min_eq_right (by norm_num)]

theorem ramp_after (h : entry (i + 1) ≤ t) : ramp i t = 2 := by
  rw [entry_succ] at h
  exact min_eq_left (le_max_of_le_right (by linarith))

theorem ramp_active (h : t ∈ Icc (entry i) (entry (i + 1))) : ramp i t = t - entry i := by
  obtain ⟨hl, hr⟩ := h
  rw [entry_succ] at hr
  rw [ramp, max_eq_right (sub_nonneg.mpr hl), min_eq_right (by linarith)]

/-- Word clock using only the first `i` blocks. -/
def partialClock (n : ℕ) (d : Arm) : ℕ → ℝ → ℝ
  | 0, t => t + ((lead n : ℝ) - 1) * clip t
  | i + 1, t => partialClock n d i t + ((depth n d i : ℝ) - 1) * ramp i t

/-- Continuous word position, counting outer letters starting at zero. -/
def clock (n : ℕ) (d : Arm) (t : ℝ) :=
  partialClock n d (blocks n) t + ((lead n : ℝ) - 1) * clip (t - entry (blocks n))

theorem prefix_cont (n : ℕ) (d : Arm) (i : ℕ) : Continuous (partialClock n d i) := by
  induction i with
  | zero => exact continuous_id.add (continuous_const.mul clip_cont)
  | succ i ih => exact ih.add (continuous_const.mul (ramp_cont i))

theorem clock_cont (n : ℕ) (d : Arm) : Continuous (clock n d) :=
  (prefix_cont n d _).add (continuous_const.mul (clip_cont.comp
    (continuous_id.sub continuous_const)))

theorem prefix_strict (n : ℕ) (d : Arm) (i : ℕ) : StrictMono (partialClock n d i) := by
  induction i with
  | zero =>
    intro t u h
    exact add_lt_add_of_lt_of_le h (mul_le_mul_of_nonneg_left (clip_mono h.le)
      (by linarith [lead_bound n] : 0 ≤ (lead n : ℝ) - 1))
  | succ i ih =>
    have hd : 1 ≤ (depth n d i : ℝ) := by
      exact_mod_cast (show 1 ≤ depth n d i by unfold depth; omega)
    intro t u h
    exact add_lt_add_of_lt_of_le (ih h) (mul_le_mul_of_nonneg_left (ramp_mono i h.le)
      (sub_nonneg.mpr hd))

theorem clock_strict (n : ℕ) (d : Arm) : StrictMono (clock n d) := by
  intro t u h
  exact add_lt_add_of_lt_of_le (prefix_strict n d _ h)
    (mul_le_mul_of_nonneg_left (clip_mono (sub_le_sub h.le le_rfl))
      (by linarith [lead_bound n] : 0 ≤ (lead n : ℝ) - 1))

theorem prefix_before (n : ℕ) (d : Arm) (h : i ≤ j) (ht : t ≤ entry i) :
    partialClock n d j t = partialClock n d i t := by
  induction j, h using Nat.le_induction with
  | base => rfl
  | succ j hj ih =>
    rw [partialClock, ramp_before (ht.trans (entry_mono hj)), mul_zero, add_zero, ih]

theorem prefix_after (n : ℕ) (d : Arm) (ht : entry i ≤ t) :
    partialClock n d i t = (check n d i : ℝ) + (t - entry i) := by
  induction i with
  | zero =>
    rw [partialClock, check_zero, entry_zero, clip_above (by simpa using ht)]
    ring
  | succ i ih =>
    rw [partialClock, ih ((entry_mono (Nat.le_succ _)).trans ht), ramp_after ht,
      entry_succ, check_succ]
    push_cast
    ring

end TopologyByExample.HoehnCopies

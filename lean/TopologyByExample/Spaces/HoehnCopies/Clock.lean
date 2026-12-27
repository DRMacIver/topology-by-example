/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Ramp
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The affine pieces of the word clock

Each straight passage is run at constant speed. Globally, the clock
is an order isomorphism of the real line, so we can match each radius
of a fan arm to its moment in the drawing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

variable {t : ℝ} {n i : ℕ}

theorem clock_begin (n : ℕ) (d : Arm) (h : t ≤ 1) :
    clock n d t = t + ((lead n : ℝ) - 1) * clip t := by
  rw [clock, prefix_before n d (Nat.zero_le _) (by simpa using h),
    clip_below (sub_nonpos.mpr (h.trans (entry_pos _))), mul_zero, add_zero, partialClock]

theorem clock_first (n : ℕ) (d : Arm) (h : t ∈ Icc 0 1) :
    clock n d t = (lead n : ℝ) * t := by
  rw [clock_begin n d h.2, clip_eq h]
  ring

theorem clock_block (d : Arm) (hi : i < blocks n) (h : t ∈ Icc (entry i) (entry (i + 1))) :
    clock n d t = (check n d i : ℝ) + (depth n d i : ℝ) * (t - entry i) := by
  have hh := h.2.trans (entry_mono (show i + 1 ≤ blocks n from hi))
  rw [clock, prefix_before n d (show i + 1 ≤ blocks n from hi) h.2,
    clip_below (sub_nonpos.mpr hh), mul_zero, add_zero, partialClock, prefix_after n d h.1,
    ramp_active h]
  ring

theorem clock_tail (d : Arm) (h : entry (blocks n) ≤ t) :
    clock n d t = (check n d (blocks n) : ℝ) + (t - entry (blocks n)) +
      ((lead n : ℝ) - 1) * clip (t - entry (blocks n)) := by
  rw [clock, prefix_after n d h]

theorem clock_final (d : Arm) (h : t ∈ Icc (entry (blocks n)) (ticks n : ℝ)) :
    clock n d t = (check n d (blocks n) : ℝ) + (lead n : ℝ) * (t - entry (blocks n)) := by
  have ht := h.2
  rw [ticks_eq] at ht
  rw [clock_tail d h.1, clip_eq ⟨sub_nonneg.mpr h.1, by linarith⟩]
  ring

theorem clock_zero (n : ℕ) (d : Arm) : clock n d 0 = 0 := by
  rw [clock_first n d ⟨le_rfl, zero_le_one⟩, mul_zero]

theorem clock_end (n : ℕ) (d : Arm) : clock n d (ticks n) = last n d := by
  rw [clock_final d ⟨by rw [ticks_eq]; linarith, le_rfl⟩, last, Nat.cast_add, ticks_eq]
  ring

theorem clock_mem (d : Arm) (h : t ∈ Icc (0 : ℝ) (ticks n)) :
    clock n d t ∈ Icc (0 : ℝ) (last n d) := by
  have hm := (clock_strict n d).monotone
  exact ⟨(clock_zero n d).symm.le.trans (hm h.1), (hm h.2).trans_eq (clock_end n d)⟩

theorem clock_onto (n : ℕ) (d : Arm) : Surjective (clock n d) := by
  intro s
  apply mem_range_of_exists_le_of_exists_ge (clock_cont n d)
  · refine ⟨min s 0, ?_⟩
    rw [clock_begin n d ((min_le_right _ _).trans zero_le_one), clip_below (min_le_right _ _),
      mul_zero, add_zero]
    exact min_le_left _ _
  refine ⟨(ticks n : ℝ) + max s 0, ?_⟩
  have hh : 0 ≤ max s 0 := le_max_right _ _
  rw [ticks_eq, clock_tail d (by linarith), clip_above (by linarith)]
  linarith [le_max_left s 0, lead_bound n, Nat.cast_nonneg (α := ℝ) (check n d (blocks n))]

/-- Change of parameter from synchronized time to word position. -/
def clockIso (n : ℕ) (d : Arm) : ℝ ≃o ℝ :=
  (clock_strict n d).orderIsoOfSurjective _ (clock_onto n d)

end TopologyByExample.HoehnCopies

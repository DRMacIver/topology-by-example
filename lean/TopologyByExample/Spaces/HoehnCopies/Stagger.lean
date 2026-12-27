/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Alignment
import Mathlib.Tactic.Linarith

/-!
# The two height parametrizations

The second drawing runs a block ahead until it reaches the last
checkpoint. Its first short part after that checkpoint is stretched
vertically so the final stem passes above the entire first drawing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- Height of the selected drawing at time `t`. The first drawing has
code `true` and the second has code `false`. -/
def altitude (n : ℕ) (η : ℝ) (b : Bool) (t : ℝ) :=
  if b then t else t - 2 + 3 * clip ((lead n : ℝ) * (t - entry (blocks n)) / η)

variable {n : ℕ} {η t u : ℝ}

theorem altitude_cont (n : ℕ) (η : ℝ) (b : Bool) : Continuous (altitude n η b) := by
  cases b
  · exact (continuous_id.sub continuous_const).add (continuous_const.mul
      (clip_cont.comp ((continuous_const.mul
        (continuous_id.sub continuous_const)).div_const _)))
  exact continuous_id

theorem altitude_strict (n : ℕ) (hη : 0 < η) (b : Bool) : StrictMono (altitude n η b) := by
  cases b
  · intro t u h
    exact add_lt_add_of_lt_of_le (by linarith : t - 2 < u - 2)
      (mul_le_mul_of_nonneg_left (clip_mono (div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_left (sub_le_sub h.le le_rfl) (Nat.cast_nonneg _)) hη.le))
          (by norm_num : (0 : ℝ) ≤ 3))
  exact strictMono_id

theorem altitude_early (hη : 0 < η) (h : t ≤ entry (blocks n)) :
    altitude n η false t = t - 2 := by
  rw [altitude, ite_eq_right (by simp),
    clip_below (div_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) (sub_nonpos.mpr h)) hη.le)]
  ring

theorem altitude_align (n : ℕ) (hη : 0 < η) (b : Bool) (t : ℝ) :
    Align t (altitude n η b t) := by
  cases b
  · constructor
    · exact le_add_of_nonneg_right (mul_nonneg (by norm_num) (clip_nonneg _))
    · change t - 2 + 3 * clip _ ≤ _
      linarith [clip_le ((lead n : ℝ) * (t - entry (blocks n)) / η)]
    intro ht
    rw [altitude_early hη (ht.trans (entry_pos _))]
    linarith
  change Align t t
  exact ⟨by linarith, by linarith, fun h ↦ h⟩

/-- At a shared height the second fan has at most the depth of the
first fan, up to the short initial part of its final stem. -/
theorem altitude_order (hη : 0 < η) (d e : Arm) (hu : u ∈ Icc (0 : ℝ) (ticks n))
    (he : altitude n η false t = altitude n η true u) :
    level n d t ≤ level n e u ∨ level n d t < η := by
  change altitude n η false t = u at he
  rcases le_or_gt t (entry (blocks n)) with h | h
  · rw [altitude_early hη h] at he
    left
    have hz : u ≤ (ticks n : ℝ) - 3 := by rw [ticks_eq]; linarith
    rw [show t = u + 2 by linarith]
    exact level_shift _ _ ⟨hu.1, hz⟩
  right
  rw [level_final d h.le]
  by_contra! hd
  have hc := clip_above ((one_le_div hη).mpr hd)
  have ht := hu.2
  rw [ticks_eq] at ht
  simp only [altitude, Bool.false_eq_true, ↓reduceIte, hc] at he
  linarith

end TopologyByExample.HoehnCopies

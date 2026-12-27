/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Tents
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Interleaving two synchronized fans

Since every later block has smaller depth than every preceding one,
a fan one block ahead fits inside the excursions of the other fan.
This is the nesting used in Hoehn's two intermediate drawings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

variable {n i m : ℕ} {t : ℝ}

theorem in_block (hm : 0 < m) (hl : 1 ≤ t) (hr : t ≤ entry m) :
    ∃ i < m, t ∈ Icc (entry i) (entry (i + 1)) := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h : entry m ≤ t
    · exact ⟨m, by omega, h, hr⟩
    have hp : 0 < m := by
      by_contra! hn
      rw [show m = 0 by omega, entry_zero] at h
      contradiction
    obtain ⟨i, hi, ht⟩ := ih hp (not_le.mp h).le
    exact ⟨i, by omega, ht⟩

theorem level_mem (d : Arm) (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    level n d t ∈ Icc (0 : ℝ) (lead n) := by
  have hh : 0 ≤ (lead n : ℝ) := by positivity
  rcases le_total t 1 with h | h
  · rw [level_first n d h]
    exact ⟨mul_nonneg hh (by linarith), mul_le_of_le_one_right hh (by linarith [ht.1])⟩
  rcases le_total (entry (blocks n)) t with h' | h'
  · rw [level_final d h']
    have hu := ht.2
    rw [ticks_eq] at hu
    exact ⟨mul_nonneg hh (sub_nonneg.mpr h'), mul_le_of_le_one_right hh (by linarith)⟩
  obtain ⟨i, hi, hs⟩ := in_block (blocks_pos _) h h'
  rw [level_block d hi hs]
  have hu : (depth n d i : ℝ) ≤ lead n := by
    exact_mod_cast (show depth n d i ≤ lead n by have := depth_lt_lead n d i; omega)
  exact ⟨mul_nonneg (by positivity) (tent_nonneg _ _),
    (mul_le_of_le_one_right (by positivity) (tent_le _ _)).trans hu⟩

theorem tent_left (h : entry i ≤ t) (h' : t ≤ entry i + 1) :
    tent i t = t - entry i := by
  rw [tent, abs_of_nonpos (sub_nonpos.mpr h'), max_eq_right (by linarith)]
  ring

theorem tent_right (h : entry i + 1 ≤ t) (h' : t ≤ entry (i + 1)) :
    tent i t = entry (i + 1) - t := by
  rw [entry_succ] at h' ⊢
  rw [tent, abs_of_nonneg (sub_nonneg.mpr h), max_eq_right (by linarith)]
  ring

theorem tent_move (i : ℕ) (t : ℝ) : tent (i + 1) (t + 2) = tent i t := by
  rw [tent, entry_succ, show t + 2 - (entry i + 2 + 1) = t - (entry i + 1) by ring, tent]

/-- Any arm of a fan one block ahead has no greater depth than any
arm of the original fan, up to the last complete block. -/
theorem level_shift (d e : Arm) (ht : t ∈ Icc (0 : ℝ) ((ticks n : ℝ) - 3)) :
    level n d (t + 2) ≤ level n e t := by
  have hu := ht.2
  rw [ticks_eq] at hu
  have hM : 0 < blocks n - 1 := by
    have : 0 < (2 : ℕ)^n := by positivity
    unfold blocks
    omega
  rcases le_total t 1 with h | h
  · have ha : entry 0 + 1 ≤ t + 2 := by rw [entry_zero]; linarith [ht.1]
    have hb : t + 2 ≤ entry (0 + 1) := by rw [entry_succ, entry_zero]; linarith
    rw [level_first n e h, level_block d (blocks_pos n) ⟨by linarith, hb⟩, tent_right ha hb,
      entry_succ, entry_zero, show (1 : ℝ) + 2 - (t + 2) = 1 - t by ring]
    exact mul_le_mul_of_nonneg_right
      (Nat.cast_le.mpr (by have := depth_lt_lead n d 0; omega)) (sub_nonneg.mpr h)
  have he : entry (blocks n) = entry (blocks n - 1) + 2 := by
    have hh := entry_succ (blocks n - 1)
    rwa [Nat.sub_add_cancel (blocks_pos _)] at hh
  obtain ⟨i, hi, hs⟩ := in_block hM h (by linarith)
  have hs' : t + 2 ∈ Icc (entry (i + 1)) (entry (i + 1 + 1)) := by
    rw [entry_succ (i + 1), entry_succ]
    rw [entry_succ] at hs
    exact ⟨by linarith [hs.1], by linarith [hs.2]⟩
  rw [level_block d (by omega : i + 1 < blocks n) hs', tent_move,
    level_block e (by omega : i < blocks n) hs]
  exact mul_le_mul_of_nonneg_right
    (Nat.cast_le.mpr (depth_decreases e d (by omega : i < blocks n)).le) (tent_nonneg _ _)

end TopologyByExample.HoehnCopies

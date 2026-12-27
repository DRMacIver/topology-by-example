/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Interleave
public import TopologyByExample.Spaces.HoehnCopies.Stems
public import TopologyByExample.Spaces.HoehnCopies.Phase
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Alignment of the strip with the original folding map

Moving by at most one block in the vertical direction changes the
interpolated blue peak by a small amount. The error is bounded
uniformly along all four kinds of straight passages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace

/-- Permitted vertical shifts of a synchronized drawing. -/
structure Align (t y : ℝ) : Prop where
  /-- No more than one block below. -/
  below : t - 2 ≤ y
  /-- No more than one half-block above. -/
  above : y ≤ t + 1
  /-- The branch for the first marker. -/
  start : t ≤ 1 → y ≤ 1

variable {t y δ ε : ℝ} {n i : ℕ}

theorem Align.mem (h : Align t y) (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    y ∈ Ioo (-3 : ℝ) ((ticks n : ℝ) + 2) :=
  ⟨by linarith [h.below, ht.1], by linarith [h.above, ht.2]⟩

theorem Align.near (h : Align t y) (hl : entry i - 1 ≤ t) (hr : t ≤ entry i + 1) :
    |y - (2 * (i : ℝ) + 1)| ≤ 3 := by
  unfold entry at hl hr
  exact abs_le.mpr ⟨by linarith [h.below], by linarith [h.above]⟩

private theorem aligned_first (d : Arm) (ha : Align t y) (ht : t ∈ Icc 0 1) :
    Passage n d (lead n) (clock n d t) (level n d t) y := by
  have hh := ha.start ht.2
  rw [clock_first n d ht, level_first n d ht.2,
    show (lead n : ℝ) * t = lead n - lead n * (1 - t) by ring]
  exact .first _ _ _ (abs_le.mpr ⟨by linarith [ha.below, ht.1], by linarith⟩) hh

private theorem aligned_final (d : Arm) (ha : Align t y)
    (ht : t ∈ Icc (entry (blocks n)) (ticks n : ℝ)) :
    Passage n d (lead n) (clock n d t) (level n d t) y := by
  have hu := ht.2
  rw [ticks_eq] at hu
  have hM : 2 ≤ blocks n := by
    have : 0 < (2 : ℕ)^n := by positivity
    unfold blocks
    omega
  have hl : 5 ≤ entry (blocks n) := by
    have hh := entry_mono hM
    norm_num [entry] at hh ⊢
    linarith
  rw [clock_final d ht, level_final d ht.1]
  exact .final _ _ _ (ha.near (by linarith [ht.1]) hu) (by linarith [ha.below, ht.1])

private theorem aligned_block (d : Arm) (ha : Align t y)
    (hi : i < blocks n) (ht : t ∈ Icc (entry i) (entry (i + 1))) :
    Passage n d (depth n d i) (clock n d t) (level n d t) y := by
  rw [clock_block d hi ht, level_block d hi ht]
  rcases le_total t (entry i + 1) with h | h
  · rw [tent_left ht.1 h]
    exact .outgoing _ _ hi (ha.near (by linarith [ht.1]) h)
  rw [tent_right h ht.2]
  have he : (check n d i : ℝ) + (depth n d i : ℝ) * (t - entry i) =
      check n d (i + 1) - (depth n d i : ℝ) * (entry (i + 1) - t) := by
    rw [entry_succ, check_succ]
    push_cast
    ring
  rw [he]
  exact .returning _ _ hi (ha.near (by rw [entry_succ]; linarith) (by linarith [ht.2]))

theorem Shadows.aligned (hs : Shadows n δ ε) (d : Arm) (ha : Align t y)
    (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    dist (wind n δ (level n d t, y)) (fan (track n d (2 * clock n d t))) <
      ε + 4 / blocks n := by
  have hr {m : ℕ} := hs.read (m := m) (q := level n d t)
    (Ioo_subset_Icc_self (ha.mem ht)) (clock_mem d ht)
  rcases le_total t 1 with h | h
  · exact hr (level_mem d ht) (aligned_first d ha ⟨ht.1, h⟩)
  rcases le_total (entry (blocks n)) t with h' | h'
  · exact hr (level_mem d ht) (aligned_final d ha ⟨h', ht.2⟩)
  obtain ⟨i, hi, hh⟩ := in_block (blocks_pos n) h h'
  have hm : level n d t ∈ Icc (0 : ℝ) (depth n d i) := by
    rw [level_block d hi hh]
    exact ⟨mul_nonneg (by positivity) (tent_nonneg _ _),
      mul_le_of_le_one_right (by positivity) (tent_le _ _)⟩
  exact hr hm (aligned_block d ha hi hh)

end TopologyByExample.HoehnCopies

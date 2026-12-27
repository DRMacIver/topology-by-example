/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Unfold
public import TopologyByExample.Theorems.MeanChainable.Diamond
import Mathlib.Tactic.Linarith

/-!
# The diamond associated to three turns

On its shell the two coarse readings are close. Over its marked point
the two readings are close to the separated reference values instead.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

namespace Fold

variable {X : Type*} {Q : Levels X} {s : X → ℝ} (F : Fold Q s)

/-- Use the unfolded coordinate and mark the two reference thresholds. -/
def diamond : Diamond X where
  p := F.p
  R := F.R
  t := Q.lo - Q.q F.b
  w := Q.hi - Q.q F.b
  ht := sub_nonneg.mpr F.low
  hw := by unfold R; linarith [F.high]
  gap := by linarith [Q.gap']

private theorem read_back {x : X} (hl : -F.R + 1 < F.p x) (hr : F.p x < 2 * F.R - 1) :
    (F.p x ≤ F.R → Q.q x = Q.q F.b + |F.p x|) ∧
      (0 ≤ F.p x → Q.q x = Q.q F.b + F.R - |F.p x - F.R|) := by
  rcases le_or_gt (s x) (s F.a) with ha | ha
  · rw [F.p_left ha, R] at hl
    linarith [F.peak]
  rcases le_or_gt (s x) (s F.b) with hb | hb
  · have hh := F.p_first ha hb
    have hx : F.p x ≤ 0 := by linarith [F.first x ha.le hb]
    rw [abs_of_nonpos hx, abs_of_nonpos (show F.p x - F.R ≤ 0 by linarith [F.height])]
    constructor <;> intro h <;> linarith
  rcases le_or_gt (s x) (s F.c) with hc | hc
  · have hh := F.p_middle hb hc
    have hx := F.middle x hb.le hc
    rw [abs_of_nonneg (show 0 ≤ F.p x by linarith),
      abs_of_nonpos (show F.p x - F.R ≤ 0 by unfold R; linarith)]
    constructor <;> intro h <;> linarith
  rcases le_or_gt (s x) (s F.d) with hd | hd
  · have hh := F.p_last hc hd
    have hx : F.R ≤ F.p x := by
      unfold R at *
      linarith [F.last x hc.le hd]
    rw [abs_of_nonneg (show 0 ≤ F.p x by linarith [F.height]), abs_of_nonneg (sub_nonneg.mpr hx)]
    constructor <;> intro h <;> unfold R at * <;> linarith
  rw [F.p_right hd] at hr
  linarith [F.trough]

theorem read_lower {x : X} (hx : |F.p x| < F.R - 1) : Q.q x = Q.q F.b + |F.p x| := by
  rw [abs_lt] at hx
  exact (F.read_back (by linarith) (by linarith [F.height])).1 (by linarith)

theorem read_upper {x : X} (hx : |F.p x - F.R| < F.R - 1) :
    Q.q x = Q.q F.b + F.R - |F.p x - F.R| := by
  rw [abs_lt] at hx
  exact (F.read_back (by linarith [F.height]) (by linarith)).2 (by linarith)

theorem shell_close {u : X × X} (h : u ∈ F.diamond.shell) :
    |Q.q u.1 - Q.q u.2| ≤ 100 := by
  change F.R - 24 ≤ |F.p u.1| + |F.p u.2 - F.R| ∧
    |F.p u.1| + |F.p u.2 - F.R| ≤ F.R - 16 at h
  have hx : |F.p u.1| < F.R - 1 := by linarith [abs_nonneg (F.p u.2 - F.R)]
  have hy : |F.p u.2 - F.R| < F.R - 1 := by linarith [abs_nonneg (F.p u.1)]
  rw [F.read_lower hx, F.read_upper hy, abs_le]
  constructor <;> linarith

theorem mark_close {u : X × X} (h : u ∈ F.diamond.mark) :
    |Q.q u.1 - Q.q Q.a| ≤ 100 ∧ |Q.q u.2 - Q.q Q.b| ≤ 100 := by
  change |F.p u.1 - (Q.lo - Q.q F.b)| ≤ 2 ∧ |F.p u.2 - (Q.hi - Q.q F.b)| ≤ 2 at h
  rw [abs_le, abs_le] at h
  have hx : |F.p u.1| < F.R - 1 := by
    rw [abs_lt, R]
    constructor <;> linarith [F.low, F.high, Q.gap']
  have hy : |F.p u.2 - F.R| < F.R - 1 := by
    rw [abs_lt, R]
    constructor <;> linarith [F.low, F.high, Q.gap']
  rw [F.read_lower hx, F.read_upper hy, abs_le, abs_le]
  have hlo := F.low
  have hhi := F.high
  unfold R Levels.lo Levels.hi at *
  constructor
  · rcases le_total 0 (F.p u.1) with hp | hp
    · rw [abs_of_nonneg hp]
      constructor <;> linarith
    · rw [abs_of_nonpos hp]
      constructor <;> linarith
  · rcases le_total 0 (F.p u.2 - (Q.q F.c - Q.q F.b)) with hp | hp
    · rw [abs_of_nonneg hp]
      constructor <;> linarith
    · rw [abs_of_nonpos hp]
      constructor <;> linarith

end Fold

end TopologyByExample.MeanChainable

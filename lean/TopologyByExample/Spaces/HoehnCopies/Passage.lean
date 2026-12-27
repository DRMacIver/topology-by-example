/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Marking
public import TopologyByExample.Spaces.Hoehn.Route
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Reading a straight passage

A passage can be traced in either direction. Take a nearest integer
depth and use the half edge incident to the corresponding word letter.
At a half integer either choice gives the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace

variable {n j m : ℕ} {d : Arm} {q y s δ ε : ℝ}

theorem track_near (hj : j ≤ last n d) (hs : s ∈ Icc (0 : ℝ) (last n d))
    (hh : |s - j| ≤ 1 / 2) :
    track n d (2 * s) = leg (word n d j).arm ((word n d j).radius (1 - 2 * |s - j|)) := by
  have he : 1 - 2 * |s - j| ∈ Icc (0 : ℝ) 1 :=
    ⟨by linarith, by linarith [abs_nonneg (s - j)]⟩
  rcases lt_trichotomy s (j : ℝ) with h | rfl | h
  · cases j with
    | zero => norm_num at h; exact (h.not_ge hs.1).elim
    | succ j =>
      have ht := track_right (d := d) (n := n) (j := j) hj he
      rw [abs_of_nonpos (sub_nonpos.mpr h.le)] at ht ⊢
      rw [show 2 * (j : ℝ) + 1 + (1 - 2 * -(s - ↑(j + 1 : ℕ))) = 2 * s by push_cast; ring] at ht
      exact ht
  · simp [track_letter hj, Peak.point]
  have hj' : j < last n d := by exact_mod_cast h.trans_le hs.2
  have ht := track_left hj' he
  rw [abs_of_nonneg (sub_nonneg.mpr h.le)] at ht ⊢
  rw [show 2 * (j : ℝ) + 1 - (1 - 2 * (s - j)) = 2 * s by ring] at ht
  exact ht

private theorem nearest (h : q ∈ Icc (0 : ℝ) m) : ∃ k ≤ m, |q - k| ≤ 1 / 2 := by
  have hl : (0 : ℝ) ≤ q + 1 / 2 := by linarith [h.1]
  let k := ⌊q + 1 / 2⌋₊
  have ha := Nat.floor_le hl
  have hb := Nat.lt_floor_add_one (q + 1 / 2)
  have hk : (k : ℝ) < (m : ℝ) + 1 := by unfold k; linarith [h.2]
  have hk' : k < m + 1 := by exact_mod_cast hk
  exact ⟨k, by omega, abs_le.mpr (by unfold k; constructor <;> linarith)⟩

/-- A straight run of marks at all depths through `m`. The parameters
`s` and `q` measure absolute word position and local depth, respectively. -/
def Passage (n : ℕ) (d : Arm) (m : ℕ) (s q y : ℝ) : Prop :=
  ∀ k ≤ m, ∃ j ≤ last n d, |s - j| = |q - k| ∧ Marking n k y (word n d j)

theorem Shadows.read (h : Shadows n δ ε) (hy : y ∈ Icc (-3 : ℝ) ((ticks n : ℝ) + 2))
    (hs : s ∈ Icc (0 : ℝ) (last n d)) (hq : q ∈ Icc (0 : ℝ) m)
    (hp : Passage n d m s q y) :
    dist (wind n δ (q, y)) (fan (track n d (2 * s))) < ε + 4 / blocks n := by
  obtain ⟨k, hk, he⟩ := nearest hq
  obtain ⟨j, hj, hh, hm⟩ := hp _ hk
  obtain ⟨j', _, _, hm'⟩ := hp m le_rfl
  have hr : (q, y) ∈ strip n :=
    ⟨⟨hq.1, hq.2.trans (Nat.cast_le.mpr hm'.depth)⟩, hy⟩
  rw [track_near hj hs (hh.le.trans he), hh]
  exact (dist_triangle _ _ _).trans_lt (add_lt_add_of_lt_of_le
    (h q y hr k hm.depth he) (hm.read he))

end TopologyByExample.HoehnCopies

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Passage
import Mathlib.Tactic.Linarith

/-!
# The four kinds of straight passages

The two end stems and the outgoing and returning parts of each block
satisfy the same radial marking rule.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

namespace Passage

variable {n i : ℕ} {y : ℝ}

theorem first (n : ℕ) (d : Arm) (q : ℝ) (hy : |y - 1| ≤ 3) (hh : y ≤ 1) :
    Passage n d (lead n) ((lead n : ℝ) - q) q y := by
  intro k hk
  refine ⟨lead n - k, (Nat.sub_le _ _).trans (lead_lt_last n d).le, ?_, ?_⟩
  · rw [Nat.cast_sub hk, sub_sub_sub_cancel_left, abs_sub_comm]
  rcases hk.eq_or_lt with rfl | h
  · rw [Nat.sub_self, word_zero]
    exact marking_terminal _ hh
  rw [word_lead _ h]
  exact marking_stem (Nat.zero_le _) (by simpa using hy) h

theorem final (n : ℕ) (d : Arm) (q : ℝ)
    (hy : |y - (2 * (blocks n : ℝ) + 1)| ≤ 3) (hh : 2 ≤ y) :
    Passage n d (lead n) ((check n d (blocks n) : ℝ) + q) q y := by
  intro k hk
  refine ⟨check n d (blocks n) + k, Nat.add_le_add_left hk _, ?_, ?_⟩
  · rw [Nat.cast_add, add_sub_add_left_eq_sub]
  rcases hk.eq_or_lt with rfl | h
  · change Marking n _ _ (word n d (last n d))
    rw [word_last]
    exact marking_initial _ hh
  rw [word_trail _ h]
  exact marking_stem le_rfl hy h

theorem outgoing (d : Arm) (q : ℝ) (hi : i < blocks n)
    (hy : |y - (2 * (i : ℝ) + 1)| ≤ 3) :
    Passage n d (depth n d i) ((check n d i : ℝ) + q) q y := by
  intro k hk
  have hh := check_lt_last d (n := n) (i := i + 1) hi
  rw [check_succ] at hh
  refine ⟨check n d i + k, by omega, ?_, ?_⟩
  · rw [Nat.cast_add, add_sub_add_left_eq_sub]
  rw [word_out hi hk]
  exact marking_stem hi.le hy (by have := depth_lt_lead n d i; omega)

theorem returning (d : Arm) (q : ℝ) (hi : i < blocks n)
    (hy : |y - (2 * ((i + 1 : ℕ) : ℝ) + 1)| ≤ 3) :
    Passage n d (depth n d i) ((check n d (i + 1) : ℝ) - q) q y := by
  intro k hk
  have hh := check_lt_last d (n := n) (i := i + 1) hi
  have hl : k ≤ check n d (i + 1) := by rw [check_succ]; omega
  refine ⟨check n d (i + 1) - k, by omega, ?_, ?_⟩
  · rw [Nat.cast_sub hl, sub_sub_sub_cancel_left, abs_sub_comm]
  rw [word_back hi hk]
  exact marking_stem hi hy (by have := depth_lt_lead n d i; omega)

end Passage

end TopologyByExample.HoehnCopies

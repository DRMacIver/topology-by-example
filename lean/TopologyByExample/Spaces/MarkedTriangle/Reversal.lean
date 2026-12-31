/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Centralizer
import Mathlib.Tactic.Group

/-!
# Reversal of the long turn is odd

Reversing both cycles at their initial letters requires seven swaps.
Any other reverser differs by a power of the turn, so it too is odd.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Equiv.Perm Subgroup

namespace TopologyByExample.TriangleGroups.Marked

/-- Invert each cycle while fixing its chosen initial letter. -/
def reverseTurn : Perm (Fin 17) :=
  swap 7 13 * swap 15 9 * swap 2 5 * swap 6 1 * swap 10 14 * swap 4 16 * swap 8 12

theorem reverse_odd : reverseTurn ∉ Letters.G := by
  rw [mem_alternatingGroup, reverseTurn]
  simp (disch := decide) only [map_mul, sign_swap]
  decide

theorem reverse_relation : reverseTurn * turn = turn⁻¹ * reverseTurn := by
  rw [turn_eq]
  apply Equiv.ext
  decide +kernel

theorem no_reversal (d : H) (he : (markedLabels d)⁻¹ * turn * markedLabels d = turn⁻¹) :
    False := by
  have hc : Commute (markedLabels d * reverseTurn) turn := by
    change _ * turn = turn * _
    rw [mul_assoc, reverse_relation, ← he]
    group
  have hy : turn ∈ Letters.G := by
    rw [← range_marked]
    exact ⟨lastTurn, rfl⟩
  have hd : markedLabels d ∈ Letters.G := by rw [← range_marked]; exact ⟨_, rfl⟩
  exact reverse_odd ((Letters.G.mul_mem_cancel_left hd).mp
    ((zpowers_le.mpr hy) (centralizes hc)))

theorem turn_congruent (j : ℕ) (k : ℤ) (h : (j : ZMod 55) = k) : turn ^ j = turn ^ k := by
  rw [← zpow_natCast, ← orderOf_dvd_sub_iff_zpow_eq_zpow, turn_order,
    ← ZMod.intCast_zmod_eq_zero_iff_dvd, Int.cast_sub, Int.cast_natCast, h, sub_self]

theorem power_detect (d : H) (j : ℕ) (he : (markedLabels d)⁻¹ * turn * markedLabels d = turn ^ j)
    (h : (j : ZMod 55) = 1 ∨ (j : ZMod 55) = -1) : markedLabels d ∈ zpowers turn := by
  rcases h with h | h
  · rw [turn_congruent j 1 (by rw [h, Int.cast_one]), zpow_one] at he
    apply centralizes
    change markedLabels d * turn = turn * markedLabels d
    exact (inv_mul_eq_iff_eq_mul.mp ((mul_assoc _ _ _).symm.trans he)).symm
  · rw [turn_congruent j (-1) (by rw [h, Int.cast_neg, Int.cast_one]), zpow_neg_one] at he
    exact (no_reversal d he).elim

end TopologyByExample.TriangleGroups.Marked

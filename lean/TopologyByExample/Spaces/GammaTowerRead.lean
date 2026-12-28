/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerPullback
public import TopologyByExample.Spaces.GammaTowerScores

/-!
# A finite-to-one reading of binary words

A true bit at k can label words of length at most F k. Other words
receive fallback labels, and the odd integers ensure surjectivity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree

open Set Filter Function


variable (F : ℕ → ℕ)

/-- Positions capable of labelling a word. -/
def allowed (t : Node) := {k | k ∈ ones t ∧ t.1 ≤ F k}

open Classical in
/-- Read an allowed position from a word, using the code if none exists. -/
def readAt (t : Node) := if h : (allowed F t).Nonempty then h.choose else code t

theorem readAt_spec {t : Node} (h : (allowed F t).Nonempty) :
    readAt F t ∈ allowed F t := by
  rw [readAt, dite_eq_left h]
  exact h.choose_spec

theorem readAt_bound (t : Node) : t.1 ≤ F (readAt F t) ∨ code t = readAt F t := by
  by_cases h : (allowed F t).Nonempty
  · exact Or.inl (readAt_spec F h).2
  rw [readAt, dite_eq_right h]
  exact Or.inr rfl

/-- Reserve the odd integers for one preimage of each possible label. -/
def read := extend code (readAt F) (fun n ↦ n / 2)

theorem read_code (t : Node) : read F (code t) = readAt F t :=
  code_injective.extend_apply _ _ _

theorem read_odd (k : ℕ) : read F (2 * k + 1) = k := by
  rw [read, extend_apply' _ _ _ (fun ⟨t, ht⟩ ↦ code_ne_odd t k ht)]
  omega

theorem finite_fibre (k : ℕ) : (read F ⁻¹' {k}).Finite := by
  refine (((finite_levels (F k + 1)).image code).union (finite_Iic (2 * k + 1))).subset ?_
  intro n hn
  change read F n = k at hn
  by_cases h : ∃ t, code t = n
  · obtain ⟨t, rfl⟩ := h
    rw [read_code] at hn
    have hm := readAt_bound F t
    rw [hn] at hm
    rcases hm with h | h
    · exact Or.inl ⟨t, Nat.lt_succ_of_le h, rfl⟩
    exact Or.inr (show code t ≤ 2 * k + 1 by omega)
  rw [read, extend_apply' _ _ _ h] at hn
  exact Or.inr (show n ≤ 2 * k + 1 by omega)

/-- The resulting finite-to-one map of the integers onto themselves. -/
def labels : Labelling :=
  ⟨read F, fun k ↦ ⟨_, read_odd F k⟩, finite_fibre F⟩

end TopologyByExample.GammaTowers.Tree

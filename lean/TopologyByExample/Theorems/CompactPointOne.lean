/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointTraps

/-!
# Reducing a finite-memory Markov strategy to one previous move

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

namespace Bounds

variable {X : Type} [TopologicalSpace X] (B : Bounds X)

/-- In round n > 0 take the first n bounds for the immediately
preceding point. There is no restriction on the initial move. -/
def one : Strategy X where
  depth := 1
  response n h := match h with
    | [] => ∅
    | x :: _ => ⋃ i : Fin n, B.atPoint i x
  compact n h := by
    cases h with
    | nil => exact isCompact_empty
    | cons x _ => exact isCompact_iUnion fun i ↦ B.compact i x

omit [TopologicalSpace X] in
theorem last_move (p : ℕ → X) (n : ℕ) : (initial p (n + 1)).drop n = [p n] := by
  simp [initial, List.range_succ]

theorem one_wins [WeaklyLocallyCompactSpace X] (hl : B.Late) : B.one.Wins := by
  intro p hp
  apply escapes_of_compact
  apply hl
  intro n i hi m hm hx
  have h := hp m (n + 1) hm
  change p m ∉ B.one.response (n + 1) ((initial p (n + 1)).drop (n + 1 - 1)) at h
  rw [Nat.add_sub_cancel, last_move] at h
  exact h (mem_iUnion.mpr ⟨⟨i, Nat.lt_succ_of_le hi⟩, hx⟩)

end Bounds

/-- The number of earlier moves needed by a winning Markov strategy
on a space with compact neighbourhoods can always be reduced to one. -/
theorem Strategy.Wins.one {X : Type} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]
    {s : Strategy X} (hw : s.Wins) : ∃ t : Strategy X, t.depth = 1 ∧ t.Wins := by
  by_cases hc : IsCompact (univ : Set X)
  · let B : Bounds X := ⟨fun _ _ ↦ univ, fun _ _ ↦ hc⟩
    refine ⟨B.one, rfl, B.one_wins ?_⟩
    intro p hp
    exact (hp 0 0 le_rfl 1 zero_lt_one (mem_univ _)).elim
  obtain ⟨d⟩ := hw.blocks hc
  exact ⟨d.toBounds.one, rfl, d.toBounds.one_wins (d.late hw)⟩

end TopologyByExample.CompactPoint

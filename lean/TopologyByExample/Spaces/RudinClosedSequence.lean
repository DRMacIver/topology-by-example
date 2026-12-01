/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinTopology

/-!
# Rudin's decreasing closed sets

The set `closedTail n` consists of points attaining a coordinate's prescribed
upper endpoint at some index at least `n`. These closed sets decrease and have
empty intersection. Each is nonempty. They are the closed sets used in Section
II of Rudin's paper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The cofinality of a coordinate is at most the corresponding finite aleph. -/
theorem cof_coordinate_le {n : ℕ} (a : Coordinate n) :
    (ordinal a).cof ≤ Cardinal.aleph (n + 1) := by
  exact (Ordinal.cof_le_card _).trans (by
    simpa only [Ordinal.card_omega] using Ordinal.card_le_card (ordinal_le a))

/-- Changing one coordinate to another value of uncountable cofinality preserves
membership in Rudin's space. -/
def replaceCoordinate (x : Space) (n : ℕ) (a : Coordinate n)
    (ha : ℵ₀ < (ordinal a).cof) : Space where
  coord := Function.update x.coord n a
  cofinalities := by
    classical
    obtain ⟨i, hi⟩ := x.cofinalities
    refine ⟨max i (n + 2), fun k ↦ ?_⟩
    by_cases hk : k = n
    · subst k
      simp only [Function.update_self]
      refine ⟨ha, (cof_coordinate_le a).trans_lt (Cardinal.aleph.strictMono ?_)⟩
      exact_mod_cast (show n + 1 < max i (n + 2) by omega)
    · simp only [Function.update_of_ne hk]
      refine ⟨(hi k).1, (hi k).2.trans_le (Cardinal.aleph.monotone ?_)⟩
      exact_mod_cast le_max_left i (n + 2)

/-- A top coordinate has the successor aleph as its cofinality. -/
theorem cof_top (n : ℕ) : (ordinal (top n)).cof = Cardinal.aleph (n + 1) := by
  simp only [top, ordinal_coordinate, Cardinal.cof_omega_add_one]

/-- Points whose coordinate at some index at least `n` reaches its upper endpoint. -/
def closedTail (n : ℕ) : Set Space := {x | ∃ k, n ≤ k ∧ x.coord k = top k}

/-- Rudin's closed sets decrease with their index. -/
theorem closedTail_antitone : Antitone closedTail := by
  intro n m hnm x hx
  obtain ⟨k, hmk, hk⟩ := hx
  exact ⟨k, hnm.trans hmk, hk⟩

/-- Rudin's tail sets are closed. -/
theorem isClosed_closedTail (n : ℕ) : IsClosed (closedTail n) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  apply mem_of_superset ((isOpen_box zero x.coord).mem_nhds (mem_box_zero_self x))
  intro y hy ⟨k, hk, hyk⟩
  apply hx
  refine ⟨k, hk, ?_⟩
  apply le_antisymm
  · apply ordinal_le_ordinal.1
    simpa only [top, ordinal_coordinate] using ordinal_le (x.coord k)
  · simpa only [hyk] using (hy k).2

/-- The finite uniform cofinality bound prevents a point from lying in every tail set. -/
theorem iInter_closedTail : ⋂ n, closedTail n = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨i, hi⟩ := x.cofinalities
  obtain ⟨k, hik, hk⟩ := mem_iInter.1 hx i
  have hc := (hi k).2
  rw [hk, cof_top] at hc
  have hle : Cardinal.aleph i ≤ Cardinal.aleph (k + 1) :=
    Cardinal.aleph.monotone (by exact_mod_cast Nat.le_add_right_of_le hik)
  exact hc.not_ge hle

/-- Every member of the decreasing closed sequence is nonempty. -/
theorem closedTail_nonempty (n : ℕ) : (closedTail n).Nonempty := by
  have htop : ℵ₀ < (ordinal (top n)).cof := by
    rw [cof_top]
    exact Cardinal.aleph0_lt_aleph.2 (by positivity)
  refine ⟨replaceCoordinate constantOmegaOne n (top n) htop, n, le_rfl, ?_⟩
  simp only [replaceCoordinate, Function.update_self]

end TopologyByExample.RudinDowker

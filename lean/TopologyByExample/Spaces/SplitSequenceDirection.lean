/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanLists
public import Mathlib.Analysis.Real.Cardinality

/-!
# Directions for split sequence fans

A direction is a partial graph over the tips with only finitely many
pairs below each fixed level. This condition makes the graph countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences

open Set Cardinal Function CompactTraceTests

/-- An assignment of at most one level to each tip, escaping finite levels. -/
@[ext] structure Direction (X : Type) where
  /-- The cells used by the direction. -/
  cells : Set (X × ℕ)
  /-- At most one cell is used in each row. -/
  row : InjOn Prod.fst cells
  /-- Only finitely many cells lie below a given level. -/
  low : ∀ k, {p ∈ cells | p.2 < k}.Finite

namespace Direction

variable {X : Type}

instance : Inhabited (Direction X) :=
  ⟨⟨∅, injOn_empty _, fun _ ↦ finite_empty.subset fun _ h ↦ h.1⟩⟩

theorem countable (d : Direction X) : d.cells.Countable := by
  refine (countable_iUnion fun k ↦ (d.low k).countable).mono ?_
  exact fun p hp ↦ mem_iUnion.mpr ⟨p.2 + 1, hp, Nat.lt_succ_self _⟩

theorem size (h : #X ≤ 𝔠) : #(Direction X) ≤ 𝔠 := by
  let f (d : Direction X) : {S : Set (X × ℕ) // S.Countable} := ⟨d.cells, d.countable⟩
  have hi : Injective f := fun _ _ he ↦ Direction.ext (congrArg Subtype.val he)
  refine (mk_le_of_injective hi).trans (countable_sets_le ?_)
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact mul_le_of_le aleph0_le_continuum h aleph0_le_continuum

theorem above_row (d : Direction X) (x : X) :
    ∃ k, ∀ n, (x, n) ∈ d.cells → n < k := by
  by_cases h : ∃ n, (x, n) ∈ d.cells
  · obtain ⟨n, hn⟩ := h
    refine ⟨n + 1, fun m hm ↦ ?_⟩
    have he : m = n := congrArg Prod.snd (d.row hm hn rfl)
    exact he ▸ Nat.lt_succ_self _
  exact ⟨0, fun n hn ↦ (h ⟨n, hn⟩).elim⟩

end Direction

end TopologyByExample.SplitSequences

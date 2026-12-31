/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Between
import Mathlib.Tactic.Linarith

/-!
# Sweeping the second circle along its real chart

The intervals between the marks have disjoint interiors. Together with
the first circle they cover the entire second ray beyond the first mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The first circle together with the positive tail of the second strip. -/
def swept := range (blocks T) ∪ second T '' Ioi (mark T 0)

variable [Infinite T.leaf]

theorem sweep_done (y : Space T) : y ∈ swept T ↔
    y ∈ range (blocks T) ∨ ∃ n, y ∈ (between T n).body.set := by
  constructor
  · rintro (h | ⟨t, ht, rfl⟩)
    · exact Or.inl h
    obtain ⟨n, hn, hh⟩ := gap T ht
    rcases hn.eq_or_lt with h | h
    · exact Or.inl (h ▸ at_mark T n)
    exact Or.inr ⟨n, t, ⟨h, hh⟩, rfl⟩
  rintro (h | ⟨n, t, ht, rfl⟩)
  · exact Or.inl h
  exact Or.inr ⟨t, lt_of_le_of_lt ((strict_mark T).monotone (Nat.zero_le n)) ht.1, rfl⟩

theorem sweep_disjoint {m n : ℕ} (h : m < n) :
    Disjoint (between T m).body.set (between T n).body.set := by
  apply disjoint_left.mpr
  rintro _ ⟨s, hs, rfl⟩ ⟨t, ht, he⟩
  have hh := (strict_mark T).monotone (show m + 1 ≤ n from h)
  exact hs.2.not_ge (hh.trans ((open_second T).injective he ▸ ht.1.le))

/-- Add the countably many intervals between the marks. -/
def sweep : Growth (root T).set ℕ (range (blocks T)) (swept T) where
  step := between T
  done := sweep_done T
  overlap n y hy := by
    refine Iff.trans ?_ (between_side T n y hy)
    refine ⟨fun h ↦ ?_, Or.inl⟩
    rcases h with h | ⟨m, hm, h⟩
    · exact h
    exact (disjoint_left.mp (sweep_disjoint T hm) h hy).elim

theorem shared_begin {t : ℝ} (h : second T t ∈ range (blocks T)) :
    mark T 0 - 1 / 2 < t := by
  obtain ⟨n, hn⟩ := (ordered_shared T t).mp h
  linarith [hn.1, (strict_mark T).monotone (Nat.zero_le n)]

theorem swept_iff {v : Loop} :
    bridges T v ∈ swept T ↔ ∃ t, mark T 0 - 1 / 2 < t ∧ strip t = v := by
  constructor
  · rintro (h | ⟨t, ht, he⟩)
    · obtain ⟨g, rfl⟩ := (shared T v).mp h
      let t := 8 * (number g.1 : ℝ) + orient g.2.1 g.2.2
      exact ⟨t, shared_begin T h, rfl⟩
    exact ⟨t, by linarith [show mark T 0 < t from ht], (open_bridges T).injective he⟩
  rintro ⟨t, ht, rfl⟩
  rcases le_or_gt t (mark T 0) with h | h
  · exact Or.inl ((ordered_shared T t).mpr ⟨0, ht, by linarith⟩)
  exact Or.inr ⟨t, h, rfl⟩

end Bands

end TopologyByExample.HalfLineBridges

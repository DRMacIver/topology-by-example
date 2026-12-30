/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Shared
import Mathlib.Tactic.Linarith

/-!
# Intervals between successive marks

Each gap between marks meets the first circle only at its two ends.
Both open ends have width one half.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf] [Infinite T.leaf]

theorem interval_shared (n : ℕ) {t : ℝ} (ht : t ∈ Ioo (mark T n) (mark T (n + 1))) :
    second T t ∈ range (blocks T) ↔
      t ∈ Ioo (mark T n) (mark T n + 1 / 2) ∨
      t ∈ Ioo (mark T (n + 1) - 1 / 2) (mark T (n + 1)) := by
  rw [ordered_shared]
  constructor
  · rintro ⟨k, hk⟩
    rcases le_or_gt k n with h | h
    · exact Or.inl ⟨ht.1, by linarith [hk.2, (strict_mark T).monotone h]⟩
    exact Or.inr ⟨by linarith [hk.1, (strict_mark T).monotone (show n + 1 ≤ k from h)], ht.2⟩
  rintro (h | h)
  · exact ⟨n, by linarith [h.1], h.2⟩
  exact ⟨n + 1, h.1, by linarith [h.2]⟩

/-- The open interval between consecutive marks. -/
def between (n : ℕ) : Addition (root T).set where
  body := Patch.between (open_second T) (strict_mark T (Nat.lt_succ_self n))
  left := Patch.between (open_second T) (show mark T n < mark T n + 1 / 2 by linarith)
  right := Patch.between (open_second T)
    (show mark T (n + 1) - 1 / 2 < mark T (n + 1) by linarith)
  disjoint := by
    apply disjoint_left.mpr
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
    have h := (open_second T).injective he
    linarith [ha.2, hb.1, separated T (Nat.lt_succ_self n)]
  includes := by
    rintro _ (⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩)
    · exact ⟨t, ⟨ht.1, by linarith [ht.2, separated T (Nat.lt_succ_self n)]⟩, rfl⟩
    exact ⟨t, ⟨by linarith [ht.1, separated T (Nat.lt_succ_self n)], ht.2⟩, rfl⟩
  meets_left := by
    let t := mark T n + 1 / 4
    refine ⟨second T t, ⟨t, by unfold t; constructor <;> linarith, rfl⟩, in_root T ?_⟩
    apply (ordered_shared T t).mpr
    exact ⟨n, by unfold t; constructor <;> linarith⟩
  meets_right := by
    let t := mark T (n + 1) - 1 / 4
    refine ⟨second T t, ⟨t, by unfold t; constructor <;> linarith, rfl⟩, in_root T ?_⟩
    apply (ordered_shared T t).mpr
    exact ⟨n + 1, by unfold t; constructor <;> linarith⟩

theorem between_side (n : ℕ) (y : Space T) (hy : y ∈ (between T n).body.set) :
    y ∈ range (blocks T) ↔ y ∈ (between T n).left.set ∨ y ∈ (between T n).right.set := by
  obtain ⟨t, ht, rfl⟩ := hy
  rw [interval_shared T n ht]
  constructor
  · rintro (h | h)
    · exact Or.inl ⟨t, h, rfl⟩
    exact Or.inr ⟨t, h, rfl⟩
  rintro (⟨s, hs, he⟩ | ⟨s, hs, he⟩)
  · exact Or.inl ((open_second T).injective he ▸ hs)
  exact Or.inr ((open_second T).injective he ▸ hs)

end Bands

end TopologyByExample.HalfLineBridges

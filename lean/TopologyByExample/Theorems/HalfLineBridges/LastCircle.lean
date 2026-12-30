/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Sweep
import Mathlib.Tactic.Linarith

/-!
# The last chart of the second circle

Wrap around the omitted point, leaving out the closed interval between
the first two marks. The overlap now consists of the first half-strip
and the entire ray beyond the second mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf] [Infinite T.leaf]

/-- Last chart needed to cover the second circle. -/
def last : Addition (root T).set where
  body := wrap (open_bridges T) ((strict_mark T) (show 0 < 1 by decide)).le
  left := Patch.between (open_second T) (show mark T 0 - 1 / 2 < mark T 0 by linarith)
  right := Patch.after (open_second T) (mark T 1)
  disjoint := by
    apply disjoint_left.mpr
    rintro _ ⟨s, hs, rfl⟩ ⟨t, ht, he⟩
    have hh : mark T 1 < t := ht
    linarith [(open_second T).injective he, hs.2, strict_mark T (show 0 < 1 by decide)]
  includes := by
    rw [wrap_set]
    rintro _ (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
    · exact ⟨strip s, fun ⟨t, ht, he⟩ ↦ hs.2.not_ge (strip_embedding.injective he ▸ ht.1), rfl⟩
    · have hs' : mark T 1 < s := hs
      exact ⟨strip s, fun ⟨t, ht, he⟩ ↦ hs'.not_ge (strip_embedding.injective he ▸ ht.2), rfl⟩
  meets_left := by
    let t := mark T 0 - 1 / 4
    refine ⟨second T t, ⟨t, by unfold t; constructor <;> linarith, rfl⟩, in_root T ?_⟩
    apply (ordered_shared T t).mpr
    exact ⟨0, by unfold t; constructor <;> linarith⟩
  meets_right :=
    ⟨_, ⟨mark T 2, strict_mark T (show 1 < 2 by decide), rfl⟩, in_root T (at_mark T 2)⟩

theorem last_set :
    (last T).body.set = bridges T '' (strip '' Icc (mark T 0) (mark T 1))ᶜ :=
  wrap_set (open_bridges T) ((strict_mark T) (show 0 < 1 by decide)).le

theorem last_done : (range (embed T))ᶜ = swept T ∪ (last T).body.set := by
  rw [complement, last_set]
  ext y
  constructor
  · rintro (hy | ⟨v, rfl⟩)
    · exact Or.inl (Or.inl hy)
    by_cases h : v ∈ strip '' Icc (mark T 0) (mark T 1)
    · obtain ⟨t, ht, rfl⟩ := h
      exact Or.inl ((swept_iff T).mpr ⟨t, by linarith [ht.1], rfl⟩)
    exact Or.inr ⟨v, h, rfl⟩
  rintro ((h | ⟨t, _, rfl⟩) | ⟨v, _, rfl⟩)
  · exact Or.inl h
  · exact Or.inr ⟨strip t, rfl⟩
  exact Or.inr ⟨v, rfl⟩

/-- Add all remaining points of the second circle. -/
def finish : Growth (root T).set Unit (swept T) (range (embed T))ᶜ := by
  refine Growth.one (last T) (last_done T) ?_
  intro y hy
  rw [last_set] at hy
  constructor
  · obtain ⟨v, hv, rfl⟩ := hy
    intro h
    obtain ⟨t, ht, rfl⟩ := (swept_iff T).mp h
    rcases lt_or_ge t (mark T 0) with h | h
    · exact Or.inl ⟨t, ⟨ht, h⟩, rfl⟩
    exact Or.inr ⟨t, lt_of_not_ge (fun he ↦ hv ⟨t, ⟨h, he⟩, rfl⟩), rfl⟩
  rintro (⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩)
  · exact (swept_iff T).mpr ⟨t, ht.1, rfl⟩
  exact Or.inr ⟨t, lt_trans (strict_mark T (show 0 < 1 by decide)) ht, rfl⟩

/-- The order of the additional charts used on the two circles. -/
abbrev CircleStages := (Unit ⊕ₗ ℕ) ⊕ₗ Unit

/-- In total these charts cover everything except the centres. -/
def circles : Growth (root T).set CircleStages (root T).set (range (embed T))ᶜ :=
  ((first_circle T).append (sweep T)).append (finish T)

end Bands

end TopologyByExample.HalfLineBridges

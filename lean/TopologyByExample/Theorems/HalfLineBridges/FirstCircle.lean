/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Wrap
public import TopologyByExample.Theorems.HalfLineBridges.Space

/-!
# The first two charts

Use the open real strip in the first circle as initial chart. A second
chart adds the omitted point and meets the first chart in two open rays.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- Open real chart in the first circle. -/
def first (x : ℝ) := blocks T (strip x)

theorem open_first : IsOpenEmbedding (first T) :=
  (open_blocks T).comp strip_embedding

/-- Initial patch used to anchor all the sides. -/
def root := Patch.whole (open_first T)

/-- Any point of a half block lies in the initial chart. -/
theorem block_mem (e : T.leaf × Bool) (t : ℝ) : blocks T (block e t) ∈ (root T).set :=
  ⟨_, rfl⟩

/-- The chart adding the last point of the first circle. -/
def opposite : Addition (root T).set where
  body := wrap (open_blocks T) (le_refl 0)
  left := Patch.before (open_first T) 0
  right := Patch.after (open_first T) 0
  disjoint := by
    apply disjoint_left.mpr
    rintro _ ⟨s, hs, rfl⟩ ⟨t, ht, he⟩
    exact hs.not_ge ((open_first T).injective he ▸ ht.le)
  includes := by
    rw [wrap_set]
    rintro _ (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
    · exact ⟨strip s, fun ⟨t, ht, he⟩ ↦ hs.not_ge (strip_embedding.injective he ▸ ht.1), rfl⟩
    exact ⟨strip s, fun ⟨t, ht, he⟩ ↦ hs.not_ge (strip_embedding.injective he ▸ ht.2), rfl⟩
  meets_left := ⟨_, ⟨_, neg_one_lt_zero, rfl⟩, ⟨_, rfl⟩⟩
  meets_right := ⟨_, ⟨_, zero_lt_one, rfl⟩, ⟨_, rfl⟩⟩

theorem opposite_set :
    (opposite T).body.set = blocks T '' (strip '' Icc 0 0)ᶜ :=
  wrap_set (open_blocks T) (le_refl 0)

/-- The first enlargement covers precisely the first circle. -/
def first_circle : Growth (root T).set Unit (root T).set (range (blocks T)) := by
  refine Growth.one (opposite T) ?_ ?_
  · rw [opposite_set]
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      by_cases h : x ∈ strip '' Icc 0 0
      · obtain ⟨t, -, rfl⟩ := h
        exact Or.inl ⟨t, rfl⟩
      exact Or.inr ⟨x, h, rfl⟩
    rintro (⟨s, rfl⟩ | ⟨v, -, rfl⟩)
    · exact ⟨strip s, rfl⟩
    exact ⟨v, rfl⟩
  intro y hy
  rw [opposite_set] at hy
  constructor
  · rintro ⟨s, rfl⟩
    rcases lt_trichotomy s 0 with h | h | h
    · exact Or.inl ⟨s, h, rfl⟩
    · obtain ⟨v, hv, he⟩ := hy
      obtain rfl := (open_blocks T).injective he
      exact (hv ⟨s, h ▸ ⟨le_refl _, le_refl _⟩, rfl⟩).elim
    exact Or.inr ⟨s, h, rfl⟩
  rintro (⟨s, _, rfl⟩ | ⟨s, _, rfl⟩) <;> exact ⟨s, rfl⟩

end Bands

end TopologyByExample.HalfLineBridges

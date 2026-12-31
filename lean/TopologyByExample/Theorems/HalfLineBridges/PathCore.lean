/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.View
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Tactic.Linarith

/-!
# Points reached by the centre charts

In the second circle the union of the first circle, centres and
junctions occupies precisely the open numbered intervals. The
complementary gaps can be traversed without touching this union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The first circle, all centres, and all junctions. -/
def core := range (blocks T) ∪ range (embed T) ∪ range (knot T)

theorem region_core (U : Set X) : region T U ⊆ core T := by
  rintro y ⟨x, -, hx⟩
  change y ∈ cell T.leaf x at hx
  rcases hx with he | ⟨i, -, b, ⟨s, -, he⟩ | ⟨-, j, he⟩⟩
  · exact .inl (.inr ⟨x, Eq.symm he⟩)
  · exact .inl (.inl ⟨_, he⟩)
  exact .inr ⟨(i, j), Eq.symm he⟩

theorem in_core (v : Loop) : bridges T v ∈ core T ↔
    ∃ ij : T.leaf × T.leaf, ∃ s ∈ Ioo (-1 : ℝ) 1, block ij s = v := by
  constructor
  · rintro ((ha | hx) | ⟨ij, he⟩)
    · obtain ⟨⟨ij, b, s⟩, he⟩ := (shared T v).mp ha
      refine ⟨ij, orient b s.val, ?_, he⟩
      have hs := s.property
      cases b
      · exact ⟨hs.1, hs.2.trans zero_lt_one⟩
      change -s.val ∈ Ioo (-1 : ℝ) 1
      constructor <;> linarith [hs.1, hs.2]
    · exact ((complement T).ge (.inr (mem_range_self v)) hx).elim
    exact ⟨ij, 0, ⟨neg_one_lt_zero, zero_lt_one⟩, (open_bridges T).injective he⟩
  rintro ⟨ij, s, hs, rfl⟩
  rcases lt_trichotomy s 0 with hl | rfl | hr
  · exact .inl (.inl ((shared T _).mpr ⟨(ij, false, ⟨s, hs.1, hl⟩), rfl⟩))
  · exact .inr ⟨ij, rfl⟩
  refine .inl (.inl ((shared T _).mpr ⟨(ij, true, ⟨-s, neg_lt_neg hs.2, neg_neg_of_pos hr⟩), ?_⟩))
  change block ij (- -s) = block ij s
  rw [neg_neg]

theorem gate_out (ij : T.leaf × T.leaf) : gate T ij ∉ core T := by
  intro h
  obtain ⟨kl, s, hs, he⟩ := (in_core T _).mp h
  exact hs.1.ne (block_eq (by constructor <;> linarith [hs.1, hs.2])
    (by constructor <;> norm_num) he).2.symm

theorem angle_between {D : Type} [Countable D] (i : D) {a b u : ℝ}
    (h : u ∈ Ioo (angle i a) (angle i b)) : ∃ t ∈ Ioo a b, angle i t = u := by
  have hu : u ∈ Ioo (-1 : ℝ) 1 :=
    ⟨(angle_inside i a).1.trans h.1, h.2.trans (angle_inside i b).2⟩
  obtain ⟨x, hx⟩ := (orderIsoIooNegOneOne ℝ).surjective ⟨u, hu⟩
  have he : angle i (x - 8 * (number i : ℝ)) = u := by
    rw [angle, offset, add_sub_cancel]
    exact congrArg Subtype.val hx
  rw [← he] at h
  exact ⟨_, ⟨(angle_mono i).lt_iff_lt.mp h.1, (angle_mono i).lt_iff_lt.mp h.2⟩, he⟩

end Paths

end TopologyByExample.HalfLineBridges

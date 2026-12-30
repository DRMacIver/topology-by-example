/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Far
import Mathlib.Tactic.NormNum

/-!
# Turning from a leaf towards a gate

There are two possible routes according to the position of the gate.
A turn through the leaf's own junction reaches gates below both
blocks. Otherwise leave by the earlier block and turn into a fresh
block above the gate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]
    {a : ℝ} {y : Space T}

theorem leaf_turn (hy : Terminal T a y) (ij : T.leaf × T.leaf) (b : Bool)
    (h : a < exitAngle T ij (!b))
    (hs : exitAngle T ij b ≤ a ∨ exitAngle T ij (!b) ≤ angle (side ij b) 0) :
    Passage (embed T (side ij b).1.val) y (insert y (core T)) := by
  refine descend hy h (at_leaf T ij b) ?_ ?_
  · rintro z (rfl | rfl | ⟨s, -, rfl⟩)
    · exact .inl (.inr (mem_range_self _))
    · exact .inr (mem_range_self _)
    exact .inl (.inl (mem_range_self _))
  rintro t ht (he | he | ⟨s, h₀, he⟩)
  · exact leaf_out T _ ⟨_, he⟩
  · exact knot_out T ij ⟨_, he⟩
  have hh : exitAngle T ij (!b) < 1 := (angle_inside _ _).2
  have ht' : t ∈ Ico (-1 : ℝ) 1 := ⟨hy.inside.1.trans ht.1, ht.2.trans hh⟩
  have he' : angle (side ij b) s = t := lift_base (open_blocks T)
    (Ioo_subset_Ico_self (angle_inside _ _)) ht' he
  rcases hs with h₁ | h₁
  · exact ((angle_mono (side ij b)) h₀.2).not_ge (h₁.trans (ht.1.trans_eq he'.symm))
  exact ((angle_mono (side ij b)) h₀.1).not_ge
    (he'.trans_le (ht.2.le.trans h₁))

theorem leaf_link (hy : Terminal T a y) (i j : T.leaf) (b : Bool)
    (h : a < angle (j, b) (cut i))
    (hs : angle (i, !b) (cut j) ≤ a ∨ angle (j, b) (cut i) ≤ angle (i, !b) 0) :
    Passage (embed T i.val) y (insert y (core T)) := by
  cases b
  · exact leaf_turn T hy (i, j) false h hs
  exact leaf_turn T hy (j, i) true h hs

theorem early (i : T.leaf) : ∃ b : Bool, number (i, b) < number (i, !b) := by
  have hn : number (i, false) ≠ number (i, true) := by
    intro h
    cases number_injective h
  rcases hn.lt_or_gt with h | h
  · exact ⟨false, h⟩
  exact ⟨true, h⟩

theorem leaf_gate [Infinite T.leaf] (i : T.leaf) (kl : T.leaf × T.leaf) :
    Passage (embed T i.val) (gate T kl) (insert (gate T kl) (core T)) := by
  obtain ⟨b, hb⟩ := early T i
  let e := (kl.1, true)
  have h4 : lower kl.2 ≤ 4 := (lower_lt _).le.trans ((cut_le _).trans (by norm_num))
  have h₀ : -2 < cut i := (by norm_num : (-2 : ℝ) < 1).trans (cut_gt i)
  rcases lt_or_ge (number e) (number (i, b)) with h | h
  · exact leaf_link T (terminal_gate T kl) i i b (angle_order h h4 h₀.le)
      (.inr (angle_order hb ((cut_le i).trans (by norm_num)) (by norm_num)).le)
  obtain ⟨j, hj, hj'⟩ := fresh T (angle_inside e (lower kl.2)).2 (!b) (number kl.2 + 1)
  refine leaf_link T (terminal_gate T kl) i j (!b)
    (hj.trans ((angle_mono (j, !b)) h₀)) (.inl ?_)
  rw [Bool.not_not]
  rcases h.eq_or_lt with he | he
  · rw [number_injective he]
    exact (angle_mono _).monotone (cuts_ordered hj')
  exact (angle_order he ((cut_le j).trans (by norm_num))
    ((by norm_num : (-2 : ℝ) ≤ 2).trans (lower_gt kl.2).le)).le

end Paths

end TopologyByExample.HalfLineBridges

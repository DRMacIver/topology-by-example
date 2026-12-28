/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiagonalCover
public import TopologyByExample.Spaces.Helly

/-!
# The diagonal of Helly space

Two choices of value at a jump give a pair of functions which differ
at just one coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Cardinal

namespace TopologyByExample.Helly

/-- A step function taking the upper value at the jump. -/
noncomputable def upperJump (t : unitInterval) : Space :=
  ⟨fun x ↦ if x < t then 0 else 1, by
    intro x y hxy
    dsimp only
    split_ifs <;> first | exact le_rfl | exact bot_le | order⟩

theorem jump_ne_upperJump (t : unitInterval) : jump t ≠ upperJump t := by
  intro h
  have hh := congrArg (fun f : Space ↦ f.val t) h
  simp only [jump, upperJump, lt_irrefl, ↓reduceIte] at hh
  have : (1 : ℝ) / 2 = 1 := congrArg Subtype.val hh
  norm_num at this

/-- The continuum many jump pairs have pairwise disjoint differences. -/
theorem not_smallDiagonal : ¬ SmallDiagonal Space := by
  intro h
  let S := range (fun t : unitInterval ↦ (jump t, upperJump t))
  have hj (t i : unitInterval) (hn : (jump t).val i ≠ (upperJump t).val i) : i = t := by
    by_contra he
    exact hn (by simp [jump, upperJump, he])
  have hs : S.Countable := by
    refine h.countable_disjoint_differences (f := fun x : Space ↦ x.val)
      continuous_subtypeVal Subtype.val_injective ?_ ?_
    · rintro _ ⟨t, rfl⟩
      exact jump_ne_upperJump t
    · rintro p ⟨t, rfl⟩ q ⟨s, rfl⟩ hne
      refine disjoint_left.mpr fun i hit his ↦ hne ?_
      exact congrArg (fun t ↦ (jump t, upperJump t)) ((hj t i hit).symm.trans (hj s i his))
  have hc : (range jump).Countable := (hs.image Prod.fst).mono (by
    rintro _ ⟨t, rfl⟩
    exact ⟨_, mem_range_self t, rfl⟩)
  exact aleph0_lt_continuum.not_ge (discrete_jumps.2 ▸ hc.le_aleph0)

end TopologyByExample.Helly

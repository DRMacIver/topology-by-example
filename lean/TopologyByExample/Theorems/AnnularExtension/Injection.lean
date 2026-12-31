/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Pasting
import Mathlib.Tactic.Linarith

/-!
# Injectivity across all shells

Cancelling common iterates reduces a putative collision to the separation
of the fundamental shell from one of its positive iterates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Function

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {h : OpenPartialHomeomorph E E} {k : E ≃ₜ E} {x y : E}

theorem Shrink.ne_zero (hk : Shrink h k) (hh : Small h) (hx : x ≠ 0)
    (hx' : ‖x‖ < 10) : fill h k x ≠ 0 := by
  have hl := depth_lower hx
  have hb := (hh.bounds (by linarith) (depth_lt hx')).1
  intro he
  rw [fill_apply h k hx] at he
  have he' := k.injective.iterate (depth x) (he.trans (iterate_fixed hk.zero _).symm)
  rw [he', norm_zero] at hb
  linarith

private theorem depth_le_of_eq (hk : Shrink h k) (hh : Small h)
    (hx : x ≠ 0) (hy : y ≠ 0) (hy' : ‖y‖ < 10)
    (he : fill h k x = fill h k y) : depth x ≤ depth y := by
  by_contra! hl
  have hd : 0 < depth x := (Nat.zero_le _).trans_lt hl
  have hn : 0 < depth x - depth y := Nat.sub_pos_of_lt hl
  apply hk.separate hh hn (depth_lower hx) (depth_upper hd) (depth_lower hy) (depth_lt hy')
  apply k.injective.iterate (depth y)
  rw [← iterate_add_apply, Nat.add_sub_of_le hl.le, ← fill_apply h k hx, ← fill_apply h k hy, he]

/-- No two points of the open ball collide under the pasted map. -/
theorem Shrink.injOn (hk : Shrink h k) (hh : Small h) :
    InjOn (fill h k) (ball 0 10) := by
  intro x hx y hy he
  replace hx := mem_ball_zero_iff.mp hx
  replace hy := mem_ball_zero_iff.mp hy
  by_cases hx' : x = 0
  · rw [hx', fill_zero] at he
    exact hx'.trans (by_contra fun hn ↦ hk.ne_zero hh (Ne.symm hn) hy he.symm)
  by_cases hy' : y = 0
  · rw [hy', fill_zero] at he
    exact (hk.ne_zero hh hx' hx he).elim
  have hd := (depth_le_of_eq hk hh hx' hy' hy he).antisymm
    (depth_le_of_eq hk hh hy' hx' hx he.symm)
  have h₁ := hh.mem (by linarith [depth_lower hx']) (depth_lt hx)
  have h₂ := hh.mem (by linarith [depth_lower hy']) (depth_lt hy)
  rw [fill_apply h k hx', fill_apply h k hy', hd] at he
  rw [hd] at h₁
  exact dilate.injective.iterate _ (h.injOn h₁ h₂ (k.injective.iterate _ he))

end TopologyByExample.FixedPointIndex.CollarFill

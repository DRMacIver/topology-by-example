/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceAffine
public import TopologyByExample.Spaces.RankedTraceActions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The action on pairs and intervals

Affine motions match arbitrary ordered pairs of distinct points and put the Cantor trace
inside every nondegenerate interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem strong_two : StronglyTwoHomogeneousSpace (Space r) := by
  refine ⟨fun x y a b hx ha ↦ ?_⟩
  have hy := sub_ne_zero.mpr (out.injective.ne hx.symm)
  have hb := sub_ne_zero.mpr (out.injective.ne ha.symm)
  let g := Motion.affine (out x) (out a) _ (div_ne_zero hb hy)
  exact ⟨lift r g, out.injective (Motion.affine_center _ _ _ (div_ne_zero hb hy)),
    out.injective (show g.val (out y) = out b by
      simp [g, Motion.affine_apply, hy])⟩

omit [TopologicalSpace X] in
theorem insert_copy {u v : ℝ} (h : u < v) : ∃ g : Motion, g.copy ⊆ Icc u v := by
  let a : Branch := fun _ ↦ false
  refine ⟨Motion.affine (code a) ((u + v) / 2) (v - u) (sub_pos.mpr h).ne', ?_⟩
  rintro _ ⟨b, rfl⟩
  have hd : |code b - code a| ≤ 1 / 2 := by
    have h := difference b a 0
    norm_num [scale] at h
    exact h
  simp only [Function.comp_apply, Motion.affine_apply, mem_Icc]
  constructor <;> nlinarith [abs_le.mp hd]

end TopologyByExample.RankedTrace

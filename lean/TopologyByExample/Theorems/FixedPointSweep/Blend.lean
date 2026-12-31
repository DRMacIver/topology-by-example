/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Coordinates
import Mathlib.Tactic.Linarith

/-!
# Varying the strength of a compression

A clipped scalar continuously interpolates between the central
weight and any prescribed weight, commuting with exchange of the two
weights.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- Clip to the unit interval. -/
def clip (s : ℝ) := max 0 (min 1 s)

theorem clip_mem (s : ℝ) : clip s ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

theorem clip_eq {s : ℝ} (h : s ∈ Icc (0 : ℝ) 1) : clip s = s := by
  rw [clip, min_eq_right h.2, max_eq_right h.1]

@[fun_prop] theorem continuous_clip : Continuous clip := by unfold clip; fun_prop

/-- Strength zero gives the identity, and strength one gives the specified compression. -/
def blend (t : Weight) (s : ℝ) : Weight :=
  ⟨clip s * t.val + (1 - clip s) * half.val,
    convex_Ioo (𝕜 := ℝ) _ _ t.property half.property (clip_mem s).1
      (sub_nonneg.mpr (clip_mem s).2) (add_sub_cancel _ _)⟩

@[fun_prop] theorem continuous_blend {X : Type*} [TopologicalSpace X]
    {t : X → Weight} {s : X → ℝ} (ht : Continuous t) (hs : Continuous s) :
    Continuous fun x ↦ blend (t x) (s x) := by
  unfold blend
  fun_prop

theorem blend_start (t : Weight) {s : ℝ} (h : s ≤ 0) : blend t s = half := by
  have hz : clip s = 0 := max_eq_left ((min_le_right _ _).trans h)
  exact Subtype.ext (by simp [blend, hz])

theorem blend_end (t : Weight) {s : ℝ} (h : 1 ≤ s) : blend t s = t := by
  have ho : clip s = 1 := by simp [clip, min_eq_left h]
  exact Subtype.ext (by simp [blend, ho])

theorem blend_flip (t : Weight) (s : ℝ) :
    blend (flipWeight t) s = flipWeight (blend t s) := by
  ext
  simp only [blend, flipWeight_val, half]
  ring

end TopologyByExample.FixedPointIndex.Sweep

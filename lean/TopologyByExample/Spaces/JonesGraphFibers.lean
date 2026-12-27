/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-!
# Increasing affine maps on the vertical fibres

Two prescribed affine maps with different slopes agree at some
height. This lets us close a cycle of vertical assignments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.JonesGraph

noncomputable section

/-- An increasing affine change of height. -/
structure Rise where
  /-- Positive coefficient. -/
  scale : ℝ
  /-- Vertical displacement of zero. -/
  bias : ℝ
  positive : 0 < scale

namespace Rise

instance : CoeFun Rise (fun _ ↦ ℝ → ℝ) := ⟨fun v x ↦ v.scale * x + v.bias⟩

variable (v w : Rise)

theorem apply (x : ℝ) : v x = v.scale * x + v.bias := rfl

/-- The identity change of height. -/
def refl : Rise := ⟨1, 0, one_pos⟩

/-- Compose two changes of height. -/
def trans : Rise := ⟨w.scale * v.scale, w v.bias, mul_pos w.positive v.positive⟩

/-- Reverse a change of height. -/
def symm : Rise := ⟨v.scale⁻¹, -(v.scale⁻¹ * v.bias), inv_pos.mpr v.positive⟩

@[simp] theorem refl_apply (x : ℝ) : refl x = x := by simp [refl]

@[simp] theorem trans_apply (x : ℝ) : v.trans w x = w (v x) := by
  simp only [trans]
  ring

@[simp] theorem symm_apply_apply (x : ℝ) : v.symm (v x) = x := by
  simp only [symm, mul_add, ← mul_assoc, inv_mul_cancel₀ v.positive.ne', one_mul]
  ring

@[simp] theorem apply_symm_apply (x : ℝ) : v (v.symm x) = x := by
  simp only [symm, mul_add, mul_neg, ← mul_assoc, mul_inv_cancel₀ v.positive.ne', one_mul]
  ring

theorem agree (h : v.scale ≠ w.scale) : ∃ x, v x = w x := by
  refine ⟨(w.bias - v.bias) / (v.scale - w.scale), ?_⟩
  rw [apply, apply]
  have hn := sub_ne_zero.mpr h
  field_simp
  ring

end Rise

end

end TopologyByExample.JonesGraph

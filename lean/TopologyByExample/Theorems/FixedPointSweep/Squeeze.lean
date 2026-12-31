/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Support
public import TopologyByExample.Theorems.FixedPointSweep.Event
import Mathlib.Tactic.Linarith

/-!
# Sliding one coordinate of an event rectangle

A correction acts on the output by its inverse. Its forward map
takes the target rectangle into itself. On one specified time level
it advances the whole rectangle towards one of two opposite sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {O : Set (E m)} {B : Panel m} {u v : E m ≃ₜ E m}

/-- A supported sweep correction which takes a fixed rectangle into itself. -/
structure Squeeze (B : Panel m) (O : Set (E m)) (u : E m ≃ₜ E m) : Prop where
  /-- Finite affine description. -/
  rules : Rules univ u
  /-- Each time level is preserved. -/
  level : ∀ z, (u z).2 = z.2
  /-- Only the chosen tube is affected. -/
  outside : ∀ z ∉ O, u z = z
  /-- The rectangle is mapped into itself. -/
  target : ∀ z, z.1 ∈ B.target → (u z).1 ∈ B.target

theorem Squeeze.refl (B : Panel m) (O : Set (E m)) :
    Squeeze B O (Homeomorph.refl _) :=
  ⟨Rules.identity _, fun _ ↦ rfl, fun _ _ ↦ rfl, fun _ h ↦ h⟩

theorem Squeeze.trans (hu : Squeeze B O u) (hv : Squeeze B O v) :
    Squeeze B O (u.trans v) :=
  ⟨hv.rules.after hu.rules, fun z ↦ (hv.level _).trans (hu.level z),
    fun z hz ↦ by rw [Homeomorph.trans_apply, hu.outside z hz, hv.outside z hz],
    fun z hz ↦ hv.target _ (hu.target _ hz)⟩

theorem slide_target {i : Fin m} (hi : i ∉ B.axes) {σ : ℝ} (hσ : |σ| = 1)
    {x : V m} (hx : x ∈ B.target) {a : ℝ} (ha : 0 ≤ a) (hb : a ≤ σ * x i + 1 / 4) :
    x + a • Pi.single i (-σ) ∈ B.target := by
  refine ⟨fun j hj ↦ ?_, mem_cube.mpr fun j ↦ ?_⟩
  · have hn : j ≠ i := by rintro rfl; exact hi hj
    simp only [Pi.add_apply, Pi.smul_apply, Pi.single_eq_of_ne hn, smul_zero, add_zero]
    exact hx.1 _ hj
  · by_cases h : j = i
    · subst j
      have h₁ := mem_cube.mp hx.2 i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul]
      rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp hσ with e | e <;>
        rw [e] at hb ⊢ <;> constructor <;> linarith
    · simp only [Pi.add_apply, Pi.smul_apply, Pi.single_eq_of_ne h, smul_zero, add_zero]
      exact mem_cube.mp hx.2 j

end TopologyByExample.FixedPointIndex.Sweep

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Angles
import Mathlib.Tactic.Ring

/-!
# Coordinates for a triangle reflection representation

We use the three wall coordinates as linear coordinates on the ambient
space. Their duals under the adjugate matrix are the heights at the
vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

/-- Wall coordinates in the ambient vector space. -/
abbrev Coord := Fin 3 → ℝ

theorem cyc₁₁ (i : Fin 3) : i + 1 + 1 = i + 2 :=
  (by decide : ∀ j : Fin 3, j + 1 + 1 = j + 2) i

theorem cyc₁₂ (i : Fin 3) : i + 1 + 2 = i :=
  (by decide : ∀ j : Fin 3, j + 1 + 2 = j) i

theorem cyc₂₁ (i : Fin 3) : i + 2 + 1 = i :=
  (by decide : ∀ j : Fin 3, j + 2 + 1 = j) i

theorem cyc₂₂ (i : Fin 3) : i + 2 + 2 = i + 1 :=
  (by decide : ∀ j : Fin 3, j + 2 + 2 = j + 1) i

theorem cyc_cases (i j : Fin 3) : j = i ∨ j = i + 1 ∨ j = i + 2 :=
  (by decide : ∀ a b : Fin 3, b = a ∨ b = a + 1 ∨ b = a + 2) i j

theorem coord_ext {x y : Coord} (i) (h : x i = y i) (k : x (i + 1) = y (i + 1))
    (l : x (i + 2) = y (i + 2)) : x = y := by
  funext j
  rcases cyc_cases i j with rfl | rfl | rfl <;> assumption

namespace Signature

variable (t : Signature)

/-- The height towards the vertex of type i. -/
@[expose] def height (i : Fin 3) (x : Coord) :=
  t.weight i * x i + t.mix (i + 2) * x (i + 1) + t.mix (i + 1) * x (i + 2)

/-- The invariant bilinear form. -/
@[expose] def form (x y : Coord) := x 0 * t.height 0 y + x 1 * t.height 1 y + x 2 * t.height 2 y

theorem form_at (i : Fin 3) (x y : Coord) :
    t.form x y = x i * t.height i y + x (i + 1) * t.height (i + 1) y +
      x (i + 2) * t.height (i + 2) y := by
  rcases cyc_cases 0 i with rfl | rfl | rfl
  · rfl
  · exact (add_assoc _ _ _).trans (add_comm _ _)
  · exact add_comm _ _ |>.trans (add_assoc _ _ _).symm

theorem form_symm (x y : Coord) : t.form x y = t.form y x := by
  rw [form_at t 0, form_at t 0 y x]
  simp only [height, cyc₁₁, cyc₁₂, cyc₂₁, cyc₂₂]
  ring

@[simp] theorem form_zero (x : Coord) : t.form 0 x = 0 := by simp [form]

@[simp] theorem form_zero' (x : Coord) : t.form x 0 = 0 := by rw [form_symm, form_zero]

@[simp] theorem form_add (x y z : Coord) : t.form (x + y) z = t.form x z + t.form y z := by
  simp only [form, Pi.add_apply]
  ring

@[simp] theorem form_add' (x y z : Coord) : t.form x (y + z) = t.form x y + t.form x z := by
  rw [form_symm, form_add, form_symm _ y, form_symm _ z]

@[simp] theorem form_sub (x y z : Coord) : t.form (x - y) z = t.form x z - t.form y z := by
  simp only [form, Pi.sub_apply]
  ring

@[simp] theorem form_sub' (x y z : Coord) : t.form x (y - z) = t.form x y - t.form x z := by
  rw [form_symm, form_sub, form_symm _ y, form_symm _ z]

@[simp] theorem form_smul (a : ℝ) (x y : Coord) : t.form (a • x) y = a * t.form x y := by
  simp only [form, Pi.smul_apply, smul_eq_mul]
  ring

@[simp] theorem form_smul' (a : ℝ) (x y : Coord) : t.form x (a • y) = a * t.form x y := by
  rw [form_symm, form_smul, form_symm _ y]

@[simp] theorem height_add (i) (x y : Coord) :
    t.height i (x + y) = t.height i x + t.height i y := by
  simp only [height, Pi.add_apply]
  ring

@[simp] theorem height_sub (i) (x y : Coord) :
    t.height i (x - y) = t.height i x - t.height i y := by
  simp only [height, Pi.sub_apply]
  ring

@[simp] theorem height_smul (i) (a : ℝ) (x : Coord) :
    t.height i (a • x) = a * t.height i x := by
  simp only [height, Pi.smul_apply, smul_eq_mul]
  ring

@[simp] theorem height_zero (i) : t.height i 0 = 0 := by simp [height]

@[fun_prop] theorem continuous_height (i) : Continuous (t.height i) := by
  unfold height
  fun_prop

@[fun_prop] theorem continuous_form : Continuous (fun z : Coord × Coord ↦ t.form z.1 z.2) := by
  unfold form
  fun_prop

end Signature

end TopologyByExample.TriangleGroups

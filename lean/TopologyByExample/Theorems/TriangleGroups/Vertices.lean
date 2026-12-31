/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Proper
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The three vertices of a chamber

Normalizing the coordinate rays gives the three vertex types. Their
pairings record the side lengths and are unchanged by reflection words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

/-- The vertex opposite the indicated wall. -/
@[expose] def vertex (i) := (sin (t.angle i))⁻¹ • axis i

theorem vertex_sq (i) : t.form (t.vertex i) (t.vertex i) = 1 := by
  rw [vertex, form_smul, form_smul', form_axis, height_axis, ← sin_angle_sq,
    ← mul_assoc, ← mul_inv, ← sq]
  exact inv_mul_cancel₀ (sq_pos_of_pos (t.sin_angle_pos _)).ne'

theorem vertex_mem (i) : t.vertex i ∈ t.chamber := by
  refine ⟨⟨t.vertex_sq i, ?_⟩, ?_⟩
  · rw [vertex, height_smul]
    exact mul_pos (inv_pos.mpr (t.sin_angle_pos _)) (t.axis_pos _ _)
  intro j
  rw [vertex, Pi.smul_apply, smul_eq_mul]
  exact mul_nonneg (inv_pos.mpr (t.sin_angle_pos _)).le (by unfold axis; split <;> norm_num)

theorem vertex_pos (i) : 0 < t.vertex i i := by
  rw [vertex, Pi.smul_apply, smul_eq_mul, axis_self, mul_one]
  exact inv_pos.mpr (t.sin_angle_pos _)

theorem vertex_zero {i j} (h : j ≠ i) : t.vertex i j = 0 := by
  simp [vertex, axis, h]

theorem vertex_injective : Function.Injective t.vertex := by
  intro i j he
  by_contra hn
  have h := t.vertex_pos i
  rw [he, t.vertex_zero hn] at h
  exact lt_irrefl _ h

theorem vertex_orbits {i j u v} (h : t.act u (t.vertex i) = t.act v (t.vertex j)) :
    i = j := by
  have he : t.act (v⁻¹ * u) (t.vertex i) = t.vertex j := by
    rw [act_mul, h, act_cancel']
  exact t.vertex_injective (he.symm.trans (t.unique_point (t.vertex_mem i)
    (he.symm ▸ t.vertex_mem j))).symm

theorem vertex_form (i x) : t.form (t.vertex i) x = (sin (t.angle i))⁻¹ * t.height i x := by
  rw [vertex, form_smul, form_axis]

theorem vertices (i) :
    t.form (t.vertex (i + 1)) (t.vertex (i + 2)) =
    t.mix i / (sin (t.angle (i + 1)) * sin (t.angle (i + 2))) := by
  rw [vertex_form, vertex, height_smul]
  have he := t.height_axis_last (i + 2)
  rw [cyc₂₂, cyc₂₁] at he
  rw [he, div_eq_mul_inv, mul_inv]
  ring

theorem corner_eq (i) : t.walls (t.vertex i) = t.corner i := by
  refine le_antisymm (t.walls_le (t.vertex_pos _).ne') ?_
  rw [corner, Subgroup.closure_le]
  rintro _ ⟨j, hj, rfl⟩
  exact t.wall_mem (t.vertex_zero hj)

theorem corner_fix (i) {w} (h : w ∈ t.corner i) : t.act w (t.vertex i) = t.vertex i :=
  t.walls_fix ((t.corner_eq i).symm ▸ h : w ∈ t.walls (t.vertex i))

theorem rot_mem (i) : (t.rot i).val ∈ t.corner i :=
  Subgroup.mul_mem _ (t.corner_mem ((by decide : ∀ i : Fin 3, i + 1 ≠ i) i))
    (t.corner_mem ((by decide : ∀ i : Fin 3, i + 2 ≠ i) i))

theorem rot_fix (i) (k : ℕ) : t.act ((t.rot i).val ^ k) (t.vertex i) = t.vertex i :=
  t.corner_fix i ((t.corner i).pow_mem (t.rot_mem i) k)

end Signature

end TopologyByExample.TriangleGroups

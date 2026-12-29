/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Volume
public import TopologyByExample.Theorems.TriangleGroups.Torsion
import Mathlib.Tactic.Ring

/-!
# The axis of a noninvolutory rotation or translation

The skew part of an isometry corresponds by contraction with volume to
a vector. Unless the square is the identity this vector is nonzero,
contains every fixed vector in its span and is fixed by the centralizer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.TriangleGroups

theorem axes (x : Coord) :
    x = x 0 • axis 0 + x 1 • axis 1 + x 2 • axis 2 := by
  ext i
  rcases (show ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 by decide) i with rfl | rfl | rfl <;>
    norm_num [axis]

namespace Signature

variable {t : Signature} (w : t.D)

/-- The difference between a word and its inverse. -/
@[expose] def skew : Coord →ₗ[ℝ] Coord :=
  (t.act w.val).toLinearMap - (t.act w.val⁻¹).toLinearMap

theorem skew_apply (x) : skew w x = t.act w.val x - t.act w.val⁻¹ x := rfl

theorem skew_form (x y) :
    t.form (skew w x) y = t.form (t.act w.val x) y - t.form x (t.act w.val y) := by
  rw [skew_apply, form_sub, ← t.invariant w.val (t.act w.val⁻¹ x) y, act_cancel]

theorem skew_swap (x y) : t.form (skew w y) x = -t.form (skew w x) y := by
  rw [skew_form, skew_form, form_symm _ _ x, form_symm _ y, neg_sub]

theorem skew_self (x) : t.form (skew w x) x = 0 := by
  rw [skew_form, form_symm, sub_self]

/-- Volume dual to the skew part of an even word. -/
@[expose] def pole (i : Fin 3) : ℝ :=
  t.form (skew w (axis (i + 1))) (axis (i + 2))

theorem skew_pole (x y) : t.form (skew w x) y = volume (pole w) x y := by
  have k₀ : pole w 0 = t.form (skew w (axis 1)) (axis 2) := rfl
  have k₁ : pole w 1 = t.form (skew w (axis 2)) (axis 0) := rfl
  have k₂ : pole w 2 = t.form (skew w (axis 0)) (axis 1) := rfl
  rw [← show t.form (skew w (x 0 • axis 0 + x 1 • axis 1 + x 2 • axis 2))
      (y 0 • axis 0 + y 1 • axis 1 + y 2 • axis 2) = t.form (skew w x) y by
    rw [← axes, ← axes]]
  simp only [map_add, map_smul, form_add, form_add', form_smul, form_smul',
    skew_self, volume, k₀, k₁, k₂]
  rw [skew_swap w (axis 0) (axis 1), skew_swap w (axis 1) (axis 2),
    skew_swap w (axis 2) (axis 0)]
  ring

theorem act_ext {u v : t.D} (h : ∀ x, t.act u.val x = t.act v.val x) : u = v := by
  by_contra hn
  have he (i) : t.act (v⁻¹ * u : t.D).val (t.vertex i) = t.vertex i := by
    rw [Subgroup.coe_mul, Subgroup.coe_inv, act_mul, h, act_cancel']
  exact (by decide : (0 : Fin 3) ≠ 1) (t.vertex_injective
    (unique_fixed (w := v⁻¹ * u) (mt inv_mul_eq_one.mp (Ne.symm hn))
      (t.vertex_mem _).1 (t.vertex_mem _).1 (he 0) (he 1)))

theorem pole_ne (hw : w ^ 2 ≠ 1) : pole w ≠ 0 := by
  intro h
  apply hw
  rw [sq, mul_eq_one_iff_eq_inv]
  apply act_ext
  intro x
  apply sub_eq_zero.mp
  apply t.form_separates
  intro y
  change t.form (skew w x) y = _
  simp [skew_pole, h, volume]

theorem skew_of_fix {x : Coord} (h : t.act w.val x = x) : skew w x = 0 := by
  have hh := t.act_cancel' w.val x
  rw [h] at hh
  rw [skew_apply, h, hh, sub_self]

theorem span_of_fix {x : Coord} (hw : w ^ 2 ≠ 1) (h : t.act w.val x = x) :
    ∃ c : ℝ, x = c • pole w := by
  apply volume_radical (pole_ne w hw)
  intro y
  rw [← skew_pole, skew_of_fix w h, form_zero]

end Signature

end TopologyByExample.TriangleGroups

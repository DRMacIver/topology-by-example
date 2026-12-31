/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Sheet
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
import Mathlib.Tactic.Ring

/-!
# Three wall reflections

The wall normals are dual to the wall coordinates up to a common factor.
Each reflection changes just one height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

/-- Normal vector rescaled to have i-th coordinate one. -/
@[expose] def normal (i : Fin 3) : Coord :=
  axis i - t.co (i + 2) • axis (i + 1) - t.co (i + 1) • axis (i + 2)

@[simp] theorem normal_self (i) : t.normal i i = 1 := by
  have h : i ≠ i + 1 := (by decide : ∀ i : Fin 3, i ≠ i + 1) i
  have k : i ≠ i + 2 := (by decide : ∀ i : Fin 3, i ≠ i + 2) i
  simp [normal, axis, h, k]

@[simp] theorem normal_next (i) : t.normal i (i + 1) = -t.co (i + 2) := by
  have h : i + 1 ≠ i := (by decide : ∀ i : Fin 3, i + 1 ≠ i) i
  have k : i + 1 ≠ i + 2 := (by decide : ∀ i : Fin 3, i + 1 ≠ i + 2) i
  simp [normal, axis, h, k]

@[simp] theorem normal_last (i) : t.normal i (i + 2) = -t.co (i + 1) := by
  have h : i + 2 ≠ i := (by decide : ∀ i : Fin 3, i + 2 ≠ i) i
  have k : i + 2 ≠ i + 1 := (by decide : ∀ i : Fin 3, i + 2 ≠ i + 1) i
  simp [normal, axis, h, k]

@[simp] theorem height_normal (i) : t.height i (t.normal i) = -t.gap := by
  rw [height, gap_at t i]
  simp only [normal_self, normal_next, normal_last, weight, mix, cyc₁₁, cyc₁₂, cyc₂₁, cyc₂₂]
  ring

@[simp] theorem height_normal_next (i) : t.height (i + 1) (t.normal i) = 0 := by
  simp only [height, weight, mix, cyc₁₁, cyc₁₂, cyc₂₁, cyc₂₂, normal_self, normal_next, normal_last]
  ring

@[simp] theorem height_normal_last (i) : t.height (i + 2) (t.normal i) = 0 := by
  simp only [height, weight, mix, cyc₁₁, cyc₁₂, cyc₂₁, cyc₂₂, normal_self, normal_next, normal_last]
  ring

@[simp] theorem form_normal (i) (x) : t.form x (t.normal i) = -t.gap * x i := by
  rw [form_at t i]
  simp [mul_comm]

private def flip (i) (x : Coord) := x - (2 * x i) • t.normal i

private theorem flip_at (i) (x : Coord) : t.flip i x i = -x i := by
  simp [flip]
  ring

private theorem flip_flip (i) (x : Coord) : t.flip i (t.flip i x) = x := by
  rw [flip, flip_at, flip, mul_neg, neg_smul, sub_neg_eq_add, sub_add_cancel]

/-- Linear reflection in the coordinate hyperplane. -/
def ref (i : Fin 3) : Coord ≃ₗ[ℝ] Coord where
  toFun := t.flip i
  invFun := t.flip i
  left_inv := t.flip_flip i
  right_inv := t.flip_flip i
  map_add' x y := by
    simp only [flip, Pi.add_apply, mul_add, add_smul]
    abel
  map_smul' a x := by
    simp only [flip, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, smul_sub, smul_smul]
    rw [mul_left_comm]

theorem ref_eq (i) (x) : t.ref i x = x - (2 * x i) • t.normal i := by rfl

@[simp] theorem ref_ref (i) (x) : t.ref i (t.ref i x) = x := t.flip_flip i x

@[simp] theorem ref_self (i) (x) : t.ref i x i = -x i := t.flip_at i x

@[simp] theorem ref_next (i) (x) :
    t.ref i x (i + 1) = x (i + 1) + 2 * x i * t.co (i + 2) := by
  simp [ref_eq]

@[simp] theorem ref_last (i) (x) :
    t.ref i x (i + 2) = x (i + 2) + 2 * x i * t.co (i + 1) := by
  simp [ref_eq]

theorem ref_fixed (i) {x : Coord} (h : x i = 0) : t.ref i x = x := by simp [ref_eq, h]

@[simp] theorem height_ref (i) (x) :
    t.height i (t.ref i x) = t.height i x + 2 * x i * t.gap := by simp [ref_eq]

theorem height_ref_ne {i j} (h : j ≠ i) (x) :
    t.height j (t.ref i x) = t.height j x := by
  rcases cyc_cases i j with rfl | rfl | rfl
  · exact (h rfl).elim
  · simp [ref_eq]
  · simp [ref_eq]

theorem form_ref (i) (x y) : t.form (t.ref i x) (t.ref i y) = t.form x y := by
  have h (u v) : t.form (t.ref i u) v = t.form u (t.ref i v) := by
    rw [ref_eq, form_sub, form_smul, form_symm t (t.normal i), form_normal,
      ref_eq, form_sub', form_smul', form_normal]
    ring
  rw [h, ref_ref]

theorem ref_mem (i) {x : Coord} (h : x ∈ t.sheet) : t.ref i x ∈ t.sheet := by
  have he : t.form (t.ref i x) (t.ref i x) = 1 := (t.form_ref i x x).trans h.1
  refine ⟨he, t.height_pos 0 (i + 1) (he.symm ▸ one_pos) ?_⟩
  rw [height_ref_ne _ ((by decide : ∀ i : Fin 3, i + 1 ≠ i) i)]
  exact height_of_mem h _

end Signature

end TopologyByExample.TriangleGroups

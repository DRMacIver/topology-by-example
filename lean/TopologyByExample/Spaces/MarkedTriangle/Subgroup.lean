/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Returns
public import Mathlib.GroupTheory.Index
import Mathlib.Tactic.Group

/-!
# The marked sheet and the seventeen labels

Take the subgroup fixing the sheet marked by the last rotation.
It still acts by the full alternating group on the seventeen
labels. An explicit word in the kernel of the label map carries
the sheet fixed by the first rotation to the marked sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature

/-- The subgroup fixing the marked sheet. -/
def H : Subgroup first.D := (MulAction.stabilizer (Perm Sheet) (1 : Sheet)).comap sheets

theorem mem_H (x : first.D) : x ∈ H ↔ sheets x 1 = 1 := Iff.rfl

instance : H.FiniteIndex := by unfold H; infer_instance

/-- The original label map of the first group. -/
abbrev labels := Letters.first_realizes.hom

/-- The original label map of the second group. -/
abbrev secondLabels := Letters.second_realizes.hom

/-- The label map restricted to the subgroup. -/
def markedLabels : H →* Perm (Fin 17) := labels.comp H.subtype

theorem markedLabels_apply (x : H) : markedLabels x = labels x := rfl

/-- A word preserving all seventeen labels while moving sheet zero to one. -/
def path : first.D :=
  (first.rot 0 * first.rot 1 ^ 3 * first.rot 0 * (first.rot 1 ^ 3)⁻¹) ^ 2

theorem path_mark : sheets path 0 = 1 := by
  simp only [path, map_pow, map_mul, map_inv, sheets_left, sheets_right]
  decide +kernel

theorem path_labels : labels path = 1 := by
  simp only [path, labels, map_pow, map_mul, map_inv, Letters.Realizes.left, Letters.Realizes.right]
  apply Equiv.ext
  decide +kernel

/-- The first rotation based at the marked sheet. -/
def firstTurn : H := ⟨path * first.rot 0 * path⁻¹, by
  rw [mem_H, map_mul, map_mul, map_inv, sheets_left, Perm.mul_apply, Perm.mul_apply,
    show (sheets path)⁻¹ 1 = 0 from (sheets path).symm_apply_eq.mpr path_mark.symm,
    (left_fixed 0).mpr rfl, path_mark]⟩

theorem firstTurn_sq : firstTurn ^ 2 = 1 := by
  apply Subtype.ext
  change (path * first.rot 0 * path⁻¹) ^ 2 = 1
  rw [conj_pow, show first.rot 0 ^ 2 = 1 from first.rot_pow 0, mul_one, mul_inv_cancel]

theorem firstTurn_labels : markedLabels firstTurn = Letters.a := by
  change labels (path * first.rot 0 * path⁻¹) = _
  rw [map_mul, map_mul, map_inv, path_labels, inv_one, mul_one, one_mul]
  exact Letters.first_realizes.left

/-- The rotation at the marked vertex. -/
def lastTurn : H := ⟨first.rot 2, sheets_mark⟩

theorem range_marked : markedLabels.range = Letters.G := by
  refine le_antisymm ?_ (Letters.first_generates ⟨_, firstTurn_labels⟩ ?_)
  · rintro _ ⟨x, rfl⟩
    rw [← Letters.range_first]
    exact ⟨x.val, rfl⟩
  have h : markedLabels lastTurn⁻¹ = Letters.a * Letters.b := by
    change labels (first.rot 2)⁻¹ = _
    rw [rot_two, inv_inv, map_mul, Letters.first_realizes.left, Letters.first_realizes.right]
  exact ⟨firstTurn⁻¹ * lastTurn⁻¹, by
    rw [map_mul, map_inv, firstTurn_labels, h, inv_mul_cancel_left]⟩

end TopologyByExample.TriangleGroups.Marked

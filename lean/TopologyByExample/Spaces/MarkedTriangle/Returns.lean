/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Rounds
public import TopologyByExample.Theorems.TriangleGroups.Labels

/-!
# Monodromy over the first triangle

The rotation orders on the new sheets are two, seventeen and
fifty-five. Only the first and last rotations have short orbits,
in both cases a single fixed sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function Fin.CommRing

namespace TopologyByExample.TriangleGroups.Marked

open Signature

theorem advance_pow (k : ℕ) (i : Fin 4) (j : Fin 55) :
    ((left * right) ^ k) (visit i j) = visit i (j + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Perm.mul_apply, ih, advance, Nat.cast_succ, add_assoc]

theorem stays : (left * right) 1 = 1 := by decide +kernel

theorem stays_pow (k : ℕ) : ((left * right) ^ k) 1 = 1 := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Perm.mul_apply, ih, stays]

theorem product_order : (left * right) ^ 55 = 1 := by
  apply Equiv.ext
  intro s
  rcases visit_cases s with rfl | ⟨i, j, rfl⟩
  · exact stays_pow _
  rw [advance_pow]
  change visit i (j + (0 : Fin 55)) = visit i j
  rw [add_zero]

theorem rotates : ∃ f : first.D →* Perm Sheet,
    f (first.rot 0) = left ∧ f (first.rot 1) = right :=
  first.exists_hom left right left_sq right_order product_order

/-- The action on 221 sheets of the first orientation-preserving triangle group. -/
def sheets : first.D →* Perm Sheet := rotates.choose

@[simp] theorem sheets_left : sheets (first.rot 0) = left := rotates.choose_spec.1

@[simp] theorem sheets_right : sheets (first.rot 1) = right := rotates.choose_spec.2

theorem sheets_back : sheets (first.rot 2) = (left * right)⁻¹ := by
  rw [rot_two, map_inv, map_mul, sheets_left, sheets_right]

theorem sheets_mark : sheets (first.rot 2) 1 = 1 := by
  rw [sheets_back]
  exact (left * right).symm_apply_eq.mpr stays.symm

theorem travel (j : Fin 17) (s : Sheet) :
    sheets (first.rot 1 ^ j.val) s = entry (row s) (col s + j) := by
  rw [map_pow, sheets_right, right_pow]
  have hj : (j.val : Fin 17) = j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rw [hj]

theorem same_row (s t : Sheet) (h : row s = row t) : ∃ g, sheets g s = t := by
  exact ⟨first.rot 1 ^ (col t - col s).val, by
    rw [travel, add_sub_cancel, h, entry_eq]⟩

theorem left_twice (s : Sheet) : left (left s) = s := matched s

theorem transitive (s : Sheet) : ∃ g, sheets g 1 = s := by
  obtain ⟨u, hu⟩ := same_row 1 (left (entry (row s) 0)) (left_row _).symm
  obtain ⟨v, hv⟩ := same_row (entry (row s) 0) s (row_entry _ _)
  exact ⟨v * first.rot 0 * u, by
    rw [map_mul, map_mul, sheets_left, Perm.mul_apply, hu, Perm.mul_apply, left_twice, hv]⟩

end TopologyByExample.TriangleGroups.Marked

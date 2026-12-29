/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Lift
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.ZMod.Defs

/-!
# A matching of 221 sheets

Number thirteen rows of seventeen sheets. The matching pairs one
sheet of every other row with a sheet of the first. Rotation along
the rows together with the matching will act transitively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Function Fin.CommRing

namespace TopologyByExample.TriangleGroups.Marked

/-- Sheets over a chamber. -/
abbrev Sheet := Fin 221

/-- Row of a sheet. -/
def row (i : Sheet) : Fin 13 := ⟨i.val / 17, by omega⟩

/-- Column of a sheet. -/
def col (i : Sheet) : Fin 17 := ⟨i.val % 17, Nat.mod_lt _ (by decide)⟩

/-- The sheet in position (i,j). -/
def entry (i : Fin 13) (j : Fin 17) : Sheet := ⟨17 * i.val + j.val, by omega⟩

@[simp] theorem row_entry (i : Fin 13) (j : Fin 17) : row (entry i j) = i := by
  apply Fin.ext
  change (17 * i.val + j.val) / 17 = i.val
  omega

@[simp] theorem col_entry (i : Fin 13) (j : Fin 17) : col (entry i j) = j := by
  apply Fin.ext
  change (17 * i.val + j.val) % 17 = j.val
  omega

@[simp] theorem entry_eq (i : Sheet) : entry (row i) (col i) = i := by
  apply Fin.ext
  change 17 * (i.val / 17) + i.val % 17 = i.val
  omega

/-- Row-major order. -/
def unroll : Fin 13 × Fin 17 ≃ Sheet where
  toFun z := entry z.1 z.2
  invFun i := (row i, col i)
  left_inv := by rintro ⟨i, j⟩; simp
  right_inv := entry_eq

/-- The matching, with one unmatched sheet. -/
def mates : Array ℕ := #[
  0, 2, 1, 51, 68, 85, 102, 119, 136, 153, 170, 187, 204, 30, 17, 19, 34,
  14, 203, 15, 37, 146, 67, 113, 144, 209, 148, 150, 181, 157, 13, 156, 111, 207,
  16, 142, 134, 20, 114, 202, 96, 218, 45, 186, 101, 42, 195, 93, 52, 112, 107,
  3, 48, 98, 167, 127, 62, 75, 145, 116, 80, 171, 56, 161, 95, 196, 173,
  22, 4, 172, 198, 188, 79, 183, 154, 57, 210, 123, 192, 72, 60, 206, 110, 212,
  176, 5, 220, 100, 199, 158, 152, 149, 191, 47, 108, 64, 40, 174, 53, 175, 87,
  44, 6, 208, 164, 121, 124, 50, 94, 162, 82, 32, 49, 23, 38, 214, 59, 130,
  200, 7, 213, 105, 160, 77, 106, 165, 185, 55, 190, 169, 117, 201, 159, 137, 36,
  215, 8, 133, 168, 184, 155, 147, 35, 189, 24, 58, 21, 141, 26, 91, 27, 205,
  90, 9, 74, 140, 31, 29, 89, 132, 122, 63, 109, 177, 104, 125, 180, 54, 138,
  129, 10, 61, 69, 66, 97, 99, 84, 163, 216, 193, 166, 28, 219, 73, 139, 126,
  43, 11, 71, 143, 128, 92, 78, 179, 197, 46, 65, 194, 70, 88, 118, 131, 39,
  18, 12, 151, 81, 33, 103, 25, 76, 217, 83, 120, 115, 135, 178, 211, 41, 182, 86]

/-- The partner of a sheet. -/
def mate (i : Sheet) : Sheet := Fin.ofNat 221 mates[i.val]!

theorem matched : ∀ i, mate (mate i) = i := by decide +kernel

/-- Monodromy at the first vertex. -/
def left : Perm Sheet := ⟨mate, mate, matched, matched⟩

theorem left_fixed : ∀ i : Sheet, left i = i ↔ i = 0 := by decide +kernel

theorem left_sq : left ^ 2 = 1 := by
  rw [pow_two]
  exact Equiv.ext matched

theorem left_row : ∀ i : Fin 13, row (left (entry i 0)) = 0 := by decide +kernel

/-- Monodromy at the second vertex. -/
def right : Perm Sheet where
  toFun i := entry (row i) (col i + 1)
  invFun i := entry (row i) (col i - 1)
  left_inv i := by simp
  right_inv i := by simp

theorem right_apply (i : Sheet) : right i = entry (row i) (col i + 1) := rfl

theorem right_pow (k : ℕ) (i : Sheet) :
    (right ^ k) i = entry (row i) (col i + (k : Fin 17)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Perm.mul_apply, ih, right_apply, row_entry, col_entry, Nat.cast_succ, add_assoc]

theorem right_order : right ^ 17 = 1 := by
  apply Equiv.ext
  intro i
  rw [right_pow]
  change entry (row i) (col i + (0 : Fin 17)) = i
  rw [add_zero, entry_eq]

end TopologyByExample.TriangleGroups.Marked

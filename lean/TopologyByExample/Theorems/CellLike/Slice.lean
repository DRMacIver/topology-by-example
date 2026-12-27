/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cochain

/-!
# Consecutive subsimplices

These restrictions are used in the Alexander–Whitney cup product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {n m r s k : ℕ}

/-- The inclusion of an interval of consecutive vertices in a simplex. -/
def block (s k : ℕ) (h : s + k ≤ n) : ⦋k⦌ ⟶ ⦋n⦌ :=
  SimplexCategory.mkHom ⟨fun i ↦ ⟨s + i.val, by omega⟩,
    fun _ _ h ↦ Fin.mk_le_mk.mpr (Nat.add_le_add_left (Fin.le_def.mp h) s)⟩

theorem block_val (h : s + k ≤ n) (i : Fin (k + 1)) :
    ((block s k h).toOrderHom i).val = s + i.val := rfl

/-- Restrict a simplex to the vertices from s through s+k. -/
def slice (x : X _⦋n⦌) (s k : ℕ) (h : s + k ≤ n) : X _⦋k⦌ :=
  X.map (block s k h).op x

theorem slice_map (f : X ⟶ Y) (x : X _⦋n⦌) (h : s + k ≤ n) :
    slice (f.app _ x) s k h = f.app _ (slice x s k h) :=
  congr_hom (f.naturality _).symm _

theorem slice_self (x : X _⦋n⦌) : slice x 0 n (by omega) = x := by
  have e : block 0 n (show 0 + n ≤ n by omega) = 𝟙 _ := by
    ext i
    rw [block_val, zero_add]
    rfl
  unfold slice
  rw [e, op_id, X.map_id]
  rfl

theorem map_twice (x : X _⦋n⦌) (f : ⦋k⦌ ⟶ ⦋m⦌) (g : ⦋m⦌ ⟶ ⦋n⦌) :
    X.map f.op (X.map g.op x) = X.map (f ≫ g).op x := by
  rw [op_comp, X.map_comp]
  rfl

theorem comp_val (f : ⦋m⦌ ⟶ ⦋k⦌) (g : ⦋k⦌ ⟶ ⦋n⦌) (i : Fin (m + 1)) :
    ((f ≫ g).toOrderHom i).val = (g.toOrderHom (f.toOrderHom i)).val := rfl

/-- Image of index j under the face injection missing i. -/
def skipVertex (i j : ℕ) : ℕ := if j < i then j else j + 1

theorem face_val (i : Fin (n + 2)) (j : Fin (n + 1)) :
    ((SimplexCategory.δ i).toOrderHom j).val =
      skipVertex i.val j.val := by
  unfold skipVertex
  change (i.succAbove j).val = _
  by_cases h : j.val < i.val
  · rw [Fin.succAbove_of_castSucc_lt i j (Fin.lt_def.mpr h), ite_eq_left h]
    rfl
  · rw [Fin.succAbove_of_le_castSucc i j (Fin.le_def.mpr (not_lt.mp h)), ite_eq_right h]
    rfl

theorem slice_face_before (x : X _⦋n + 1⦌) (i : Fin (n + 2)) (h : s + k ≤ n)
    (hi : i.val ≤ s) :
    slice (X.δ i x) s k h = slice x (s + 1) k (by omega) := by
  have he : block s k h ≫ SimplexCategory.δ i = block (s + 1) k (by omega) := by
    ext j
    simp only [comp_val, face_val, block_val]
    unfold skipVertex
    rw [ite_eq_right (show ¬s + j.val < i.val by omega)]
    omega
  change X.map (block s k h).op (X.map (SimplexCategory.δ i).op x) = _
  rw [map_twice, he]
  rfl

theorem slice_face_after (x : X _⦋n + 1⦌) (i : Fin (n + 2)) (h : s + k ≤ n)
    (hi : s + k < i.val) :
    slice (X.δ i x) s k h = slice x s k (by omega) := by
  have he : block s k h ≫ SimplexCategory.δ i = block s k (by omega) := by
    ext j
    simp only [comp_val, face_val, block_val]
    unfold skipVertex
    change Fin (k + 1) at j
    rw [ite_eq_left (show s + j.val < i.val by omega)]
  change X.map (block s k h).op (X.map (SimplexCategory.δ i).op x) = _
  rw [map_twice, he]
  rfl

theorem slice_face_inside (x : X _⦋n + 1⦌) (i : Fin (n + 2)) (h : s + k ≤ n)
    (j : Fin (k + 2)) (hi : i.val = s + j.val) :
    slice (X.δ i x) s k h = X.δ j (slice x s (k + 1) (by omega)) := by
  have he : block s k h ≫ SimplexCategory.δ i =
      SimplexCategory.δ j ≫ block s (k + 1) (by omega) := by
    ext t
    simp only [comp_val, face_val, block_val]
    unfold skipVertex
    by_cases ht : t.val < j.val
    · rw [ite_eq_left (show s + t.val < i.val by omega), ite_eq_left ht]
    · rw [ite_eq_right (show ¬s + t.val < i.val by omega), ite_eq_right ht, add_assoc]
  change X.map (block s k h).op (X.map (SimplexCategory.δ i).op x) =
    X.map (SimplexCategory.δ j).op (X.map (block s (k + 1) _).op x)
  rw [map_twice, map_twice, he]

theorem slice_face_last (x : X _⦋n⦌) (h : s + (k + 1) ≤ n) :
    X.δ (Fin.last (k + 1)) (slice x s (k + 1) h) = slice x s k (by omega) := by
  have he : SimplexCategory.δ (Fin.last (k + 1)) ≫ block s (k + 1) h =
      block s k (by omega) := by
    ext j
    change Fin (k + 1) at j
    simp only [comp_val, block_val, face_val, skipVertex, Fin.val_last, ite_eq_left j.isLt]
  change X.map (SimplexCategory.δ _).op (X.map (block s (k + 1) h).op x) = _
  rw [map_twice, he]
  rfl

theorem slice_face_zero (x : X _⦋n⦌) (h : s + (k + 1) ≤ n) :
    X.δ 0 (slice x s (k + 1) h) = slice x (s + 1) k (by omega) := by
  have he : SimplexCategory.δ (0 : Fin (k + 2)) ≫ block s (k + 1) h =
      block (s + 1) k (by omega) := by
    ext j
    simp only [comp_val, block_val, face_val, skipVertex, Fin.val_zero, Nat.not_lt_zero,
      ↓reduceIte]
    omega
  change X.map (SimplexCategory.δ _).op (X.map (block s (k + 1) h).op x) = _
  rw [map_twice, he]
  rfl

end TopologyByExample.CellLike

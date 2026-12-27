/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Slice

/-!
# Restricting simplices to a block of vertices

An interval of vertices sent into a second interval gives a map on
the smaller ordinal indexing that interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {n m p q k l : ℕ}

theorem block_factors (f : ⦋n⦌ ⟶ ⦋m⦌) (h : p + k ≤ n) (h' : q + l ≤ m)
    (ha : q ≤ (f.toOrderHom ⟨p, by simp; omega⟩).val)
    (hb : (f.toOrderHom ⟨p + k, by simp; omega⟩).val ≤ q + l) :
    ∃ g : ⦋k⦌ ⟶ ⦋l⦌, block p k h ≫ f = g ≫ block q l h' := by
  let u := (block p k h ≫ f).toOrderHom
  have bound (i : Fin (k + 1)) : q ≤ (u i).val ∧ (u i).val ≤ q + l := by
    change q ≤ (f.toOrderHom ⟨p + i.val, by simp; omega⟩).val ∧
      (f.toOrderHom ⟨p + i.val, by simp; omega⟩).val ≤ q + l
    constructor
    · exact ha.trans (Fin.le_def.mp (f.toOrderHom.monotone (Fin.mk_le_mk.mpr (by omega))))
    · exact le_trans (Fin.le_def.mp (f.toOrderHom.monotone (Fin.mk_le_mk.mpr (by omega)))) hb
  let v : Fin (k + 1) →o Fin (l + 1) :=
    ⟨fun i ↦ ⟨(u i).val - q, by have := bound i; omega⟩,
      fun _ _ hij ↦ Fin.mk_le_mk.mpr (Nat.sub_le_sub_right
        (Fin.le_def.mp (u.monotone hij)) q)⟩
  refine ⟨SimplexCategory.mkHom v, ?_⟩
  ext i
  rw [comp_val (SimplexCategory.mkHom v), block_val]
  exact (Nat.add_sub_of_le (bound i).1).symm

theorem slice_factor (f : ⦋n⦌ ⟶ ⦋m⦌) (x : X _⦋m⦌) (h : p + k ≤ n) (h' : q + l ≤ m)
    (ha : q ≤ (f.toOrderHom ⟨p, by simp; omega⟩).val)
    (hb : (f.toOrderHom ⟨p + k, by simp; omega⟩).val ≤ q + l) :
    ∃ g : ⦋k⦌ ⟶ ⦋l⦌, slice (X.map f.op x) p k h = X.map g.op (slice x q l h') := by
  obtain ⟨g, hg⟩ := block_factors f h h' ha hb
  refine ⟨g, ?_⟩
  rw [slice, slice, map_twice, map_twice, hg]

end TopologyByExample.CellLike

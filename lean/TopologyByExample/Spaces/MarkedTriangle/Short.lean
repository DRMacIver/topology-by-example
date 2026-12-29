/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Subgroup

/-!
# Short cycles and the two marked vertices

A nonidentity power of a vertex rotation fixes a sheet only on
the two singleton cycles. Thus every nontrivial corner stabilizer
in the marked subgroup belongs to one of two vertex orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Function Fin.CommRing Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature

private theorem short_right (s : Sheet) (k : ℕ) (hk : k < 17) (h : (right ^ k) s = s) :
    k = 0 := by
  rw [right_pow] at h
  have e := congrArg col h
  rw [col_entry, add_eq_left] at e
  have ht : (k : Fin 17) = ⟨k, hk⟩ := Fin.ext (Nat.mod_eq_of_lt hk)
  exact congrArg Fin.val (ht.symm.trans e)

private theorem short_back (s : Sheet) (k : ℕ) (hk : k < 55)
    (h : ((left * right)⁻¹ ^ k) s = s) : k = 0 ∨ s = 1 := by
  rcases visit_cases s with he | ⟨i, j, rfl⟩
  · exact Or.inr he
  left
  rw [inv_pow] at h
  have e := ((left * right) ^ k).symm_apply_eq.mp h
  rw [advance_pow] at e
  have h' := (visit_inj e.symm).2
  rw [add_eq_left] at h'
  have ht : (k : Fin 55) = ⟨k, hk⟩ := Fin.ext (Nat.mod_eq_of_lt hk)
  exact congrArg Fin.val (ht.symm.trans h')

theorem short_sheet {i : Fin 3} {k : ℕ} (hk : k < first.n i) (hn : k ≠ 0)
    (s : Sheet) (h : sheets (first.rot i ^ k) s = s) :
    (i = 0 ∧ k = 1 ∧ s = 0) ∨ (i = 2 ∧ s = 1) := by
  rw [map_pow] at h
  rcases ((by decide : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2) i) with rfl | rfl | rfl
  · change k < 2 at hk
    have he : k = 1 := by omega
    rw [he, pow_one, sheets_left] at h
    exact .inl ⟨rfl, he, (left_fixed _).mp h⟩
  · rw [sheets_right] at h
    exact (hn (short_right s k hk h)).elim
  · rw [sheets_back] at h
    exact .inr ⟨rfl, (short_back s k hk h).resolve_left hn⟩

theorem short {d : first.D} {i : Fin 3} {k : ℕ}
    (hk : k < first.n i) (hn : k ≠ 0) (h : d * first.rot i ^ k * d⁻¹ ∈ H) :
    (i = 0 ∧ k = 1 ∧ d * path⁻¹ ∈ H) ∨ (i = 2 ∧ d ∈ H) := by
  rw [mem_H, map_mul, map_mul, Perm.mul_apply, Perm.mul_apply] at h
  have he := (sheets d).injective (h.trans
    (show sheets d (sheets d⁻¹ 1) = 1 by rw [map_inv]; simp).symm)
  rcases short_sheet hk hn _ he with ⟨hi, h1, ha⟩ | ⟨hi, hb⟩
  · refine .inl ⟨hi, h1, ?_⟩
    rw [mem_H, map_mul, Perm.mul_apply, map_inv,
      show (sheets path)⁻¹ 1 = 0 from (sheets path).symm_apply_eq.mpr path_mark.symm,
      ← ha, map_inv]
    simp
  · exact .inr ⟨hi, H.inv_mem_iff.mp hb⟩

end TopologyByExample.TriangleGroups.Marked

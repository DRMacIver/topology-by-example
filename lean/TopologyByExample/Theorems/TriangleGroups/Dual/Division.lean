/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Duality
public import TopologyByExample.Theorems.TriangleGroups.Dual.Model

/-!
# Integral division of boundaries

If a nonzero multiple of a two-chain bounds, the bounding three-chain
is a cycle modulo that integer. Subtracting a lifted four-boundary
makes it divisible, so cancellation in free chains gives the required
integral filling.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

theorem read_smul (n : ℕ) (k : ℤ) (z : Ch (Cells t u n)) (x) :
    R.read n (k • z) x = k * R.read n z x := by
  simp only [read, coeff, map_smul, Finsupp.smul_apply, smul_eq_mul]

theorem read_sub (n : ℕ) (z w : Ch (Cells t u n)) (x) :
    R.read n (z - w) x = R.read n z x - R.read n w x := by
  simp only [read, coeff, map_sub, Finsupp.sub_apply]

variable [Group.IsPerfect G] (ht : ∀ i, orderOf (t.rot i) = t.n i)
  (hu : ∀ j, orderOf (u.rot j) = u.n j) (fin : R.Cocompact)

include ht hu fin

theorem divide (m : ℕ) (z : Ch (C₃ t u))
    (h : ∀ v, (R.read 2 (D₃ t u z) v : ZMod m) = 0) :
    ∃ (w : Ch (C₄ t u)) (y : Ch (C₃ t u)),
      R.projectCells 3 z = R.projectCells 3 (D₄ t u w + (m : ℤ) • y) := by
  obtain ⟨w, hw⟩ := R.fill_mod ht hu fin z h
  let _ := R.act 3
  have e : ∃ y, R.projectCells 3 (z - D₄ t u w) = (m : ℤ) • R.projectCells 3 y := by
    apply descend_divide G (S := Cells t u 3)
    intro v
    change (R.read 3 (z - D₄ t u w) v : ZMod m) = 0
    rw [read_sub, Int.cast_sub, hw, sub_self]
  obtain ⟨y, hy⟩ := e
  refine ⟨w, y, ?_⟩
  rw [map_sub] at hy
  rw [map_add, map_smul, sub_eq_iff_eq_add'.mp hy]

theorem fill_integral (z : Ch (C₃ t u))
    (h : R.projectCells 2 (D₃ t u z) = 0) :
    ∃ w, R.projectCells 3 z = R.projectCells 3 (D₄ t u w) := by
  obtain ⟨w, y, he⟩ := R.divide ht hu fin 0 z fun v ↦ by
    rw [(R.project_zero 2 _).mp h v, Int.cast_zero]
  exact ⟨w, by simpa only [Int.ofNat_zero, zero_smul, add_zero] using he⟩

theorem cancel_multiple (m : ℕ) (hm : m ≠ 0) (z : Ch (C₂ t u))
    (a : Ch (C₃ t u)) (ha : R.projectCells 2 ((m : ℤ) • z) = R.projectCells 2 (D₃ t u a)) :
    ∃ w, R.projectCells 2 z = R.projectCells 2 (D₃ t u w) := by
  have h (v) : (R.read 2 (D₃ t u a) v : ZMod m) = 0 := by
    rw [← (R.project_eq 2 _ _).mp ha v, read_smul, ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact dvd_mul_right _ _
  obtain ⟨v, w, he⟩ := R.divide ht hu fin m a h
  have hb : R.projectCells 2 (D₃ t u a) =
      R.projectCells 2 (D₃ t u (D₄ t u v + (m : ℤ) • w)) := R.project_boundary 2 he
  have hzero : D₃ t u (D₄ t u v) = 0 := DFunLike.congr_fun (D₃_D₄ t u) v
  have eq := ha.trans hb
  rw [map_smul, map_add, hzero, zero_add, map_smul, map_smul] at eq
  refine ⟨w, ?_⟩
  ext c
  have e := congrArg (fun r : Ch (R.QuotientCells 2) ↦ r c) eq
  simp only [Finsupp.smul_apply, smul_eq_mul] at e
  exact mul_left_cancel₀ (Int.ofNat_ne_zero.mpr hm) e

end TopologyByExample.TriangleGroups.Dual.Diagram

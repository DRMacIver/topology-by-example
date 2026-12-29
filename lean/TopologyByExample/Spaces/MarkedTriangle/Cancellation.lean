/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Integral

/-!
# Dividing a boundary after lifting a cycle

If a multiple of a cycle bounds, the bounding chain is itself a
cycle modulo the multiplier. Whenever this last cycle lifts to
an integral cycle one can subtract the lift and divide.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

/-- In degree n+1 every mod-m cycle lifts to an integral cycle. -/
def LiftCycles (n m : ℕ) : Prop :=
  ∀ a, (∀ v, (R.read n (boundary t u n a) v : ZMod m) = 0) →
    ∃ y, R.projectCells n (boundary t u n y) = 0 ∧
      ∀ v, (R.read (n + 1) y v : ZMod m) = R.read (n + 1) a v

theorem cancel_via_lift (n m : ℕ) (hm : m ≠ 0) (lift : R.LiftCycles n m)
    (z : Ch (Cells t u n)) (a)
    (ha : R.projectCells n ((m : ℤ) • z) = R.projectCells n (boundary t u n a)) :
    ∃ w, R.projectCells n z = R.projectCells n (boundary t u n w) := by
  have h (v) : (R.read n (boundary t u n a) v : ZMod m) = 0 := by
    rw [← (R.project_eq n _ _).mp ha v, read_smul, ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact dvd_mul_right _ _
  obtain ⟨y, hy, e⟩ := lift a h
  let _ := R.act (n + 1)
  have he : ∃ w, R.projectCells (n + 1) (a - y) = (m : ℤ) • R.projectCells (n + 1) w := by
    apply descend_divide G (S := Cells t u (n + 1))
    intro v
    change (R.read (n + 1) (a - y) v : ZMod m) = 0
    rw [read_sub, Int.cast_sub, e, sub_self]
  obtain ⟨w, hw⟩ := he
  rw [← map_smul] at hw
  have eq := R.project_boundary n hw
  rw [map_sub, map_sub, hy, sub_zero, ← ha, map_smul, map_smul, map_smul] at eq
  refine ⟨w, ?_⟩
  ext c
  have hc := DFunLike.congr_fun eq c
  simp only [Finsupp.smul_apply, smul_eq_mul] at hc
  exact mul_left_cancel₀ (Int.ofNat_ne_zero.mpr hm) hc

variable [Infinite t.W] [Infinite u.W] {X : Type} [TopologicalSpace X]
  [PathConnectedSpace X] [AsphericalSpace X]

theorem free_via_lift (x : X) (iso : G ≃* FundamentalGroup X x)
    (n : ℕ) (a : SingularHomology ℤ X (n + 1)) (m : ℕ) (hm : m ≠ 0) (ha : m • a = 0)
    (lift : R.LiftCycles (n + 1) m) : a = 0 := by
  obtain ⟨q, hs, hk⟩ := R.presentation x iso n
  obtain ⟨z, rfl⟩ := hs a
  have h : q ((m : ℤ) • z) = 0 := by rw [natCast_zsmul, map_nsmul, ha]
  obtain ⟨y, hy⟩ := (hk _).mp h
  exact (hk z).mpr (R.cancel_via_lift _ m hm lift z.val y hy)

end TopologyByExample.TriangleGroups.Dual.Diagram

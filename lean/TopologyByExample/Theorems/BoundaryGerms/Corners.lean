/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Tactic.TypeStar

/-!
# Products of Euclidean charts with or without boundary

The difference and the minimum of the two height coordinates
turn a closed quadrant into a closed half-plane. This works
without separation, countability or connectedness hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open LocalModels

private theorem recover (x y : ℝ) : max (x - y) 0 + min x y = x := by
  rcases le_total x y with h | h
  · rw [max_eq_right (sub_nonpos.mpr h), min_eq_left h, zero_add]
  rw [max_eq_left (sub_nonneg.mpr h), min_eq_right h, sub_add_cancel]

private theorem diff (x y : ℝ) : max x 0 + y - (max (-x) 0 + y) = x := by
  rw [add_sub_add_right_eq_sub]
  rcases le_total x 0 with h | h
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]
  rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]

private theorem height (x y : ℝ) : min (max x 0 + y) (max (-x) 0 + y) = y := by
  rw [min_add_add_right]
  rcases le_total x 0 with h | h
  · rw [max_eq_right h, min_eq_left (le_max_right _ _), zero_add]
  rw [max_eq_right (neg_nonpos.mpr h), min_eq_right (le_max_right _ _), zero_add]

/-- Straighten the corner by taking the difference and the smaller coordinate. -/
def quadrant : Ici (0 : ℝ) × Ici (0 : ℝ) ≃ₜ ℝ × Ici (0 : ℝ) where
  toFun p := (p.1.val - p.2.val, ⟨min p.1.val p.2.val, le_min p.1.property p.2.property⟩)
  invFun p := (⟨max p.1 0 + p.2.val, add_nonneg (le_max_right _ _) p.2.property⟩,
    ⟨max (-p.1) 0 + p.2.val, add_nonneg (le_max_right _ _) p.2.property⟩)
  left_inv p := Prod.ext (Subtype.ext (recover _ _)) (Subtype.ext (by
    change max (-(p.1.val - p.2.val)) 0 + min p.1.val p.2.val = p.2.val
    rw [neg_sub, min_comm, recover]))
  right_inv _ := Prod.ext (diff _ _) (Subtype.ext (height _ _))
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private def join (m n : ℕ) :
    (Fin m → ℝ) × (Fin n → ℝ) ≃ₜ (Fin (m + n) → ℝ) :=
  _root_.Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (_root_.Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) finSumFinEquiv)

private def both (m n : ℕ) :
    ((Fin m → ℝ) × Ici (0 : ℝ)) × ((Fin n → ℝ) × Ici (0 : ℝ)) ≃ₜ
      (Fin (m + n + 1) → ℝ) × Ici (0 : ℝ) :=
  (_root_.Homeomorph.prodProdProdComm _ _ _ _).trans
    (((join m n).prodCongr quadrant).trans
      ((_root_.Homeomorph.prodAssoc _ _ _).symm.trans
        (((_root_.Homeomorph.refl _).prodCongr
          (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm).trans
          (join (m + n) 1) |>.prodCongr (_root_.Homeomorph.refl _))))

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y} {m n : ℕ} {b : Bool}

/-- The dimension of a product chart is the sum of the dimensions. -/
theorem product (hx : ModelAt b x m) (hy : ModelAt b y n) :
    ModelAt b (x, y) (m + n) := by
  cases b
  · exact (At.prod hx hy).change (join m n)
  cases m with
  | zero =>
    rw [zero_add]
    cases n <;> exact (At.prod hx hy).change (_root_.Homeomorph.uniqueProd _ _)
  | succ m =>
    cases n with
    | zero => exact (At.prod hx hy).change (_root_.Homeomorph.prodUnique _ _)
    | succ n =>
      rw [show m + 1 + (n + 1) = m + n + 1 + 1 by omega]
      exact (At.prod hx hy).change (both m n)

theorem prod_fixed (hx : Fixed b X) (hy : Fixed b Y) : Fixed b (X × Y) := by
  obtain ⟨m, hm⟩ := hx.out
  obtain ⟨n, hn⟩ := hy.out
  exact ⟨m + n, fun p ↦ product (hm p.1) (hn p.2)⟩

theorem prod_variable (hx : Variable b X) (hy : Variable b Y) : Variable b (X × Y) := by
  constructor
  intro p
  obtain ⟨m, hm⟩ := hx.out p.1
  obtain ⟨n, hn⟩ := hy.out p.2
  exact ⟨m + n, product hm hn⟩

end TopologyByExample.BoundaryGerms

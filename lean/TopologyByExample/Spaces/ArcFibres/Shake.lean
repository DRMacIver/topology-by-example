/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.ProjIcc
public import TopologyByExample.Spaces.ArcFibres.Wave

/-!
# Turning local oscillations into small surjective perturbations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Clamp a real value to the unit interval. -/
def clamp (x : ℝ) : I := projIcc 0 1 zero_le_one x

theorem clamp_self (x : I) : clamp x = x := projIcc_of_mem _ x.property

theorem dist_clamp (x y : ℝ) : dist (clamp x) (clamp y) ≤ |x - y| := by
  rw [Subtype.dist_eq, Real.dist_eq]
  exact (abs_max_sub_max_le_max 0 (min 1 x) 0 (min 1 y)).trans (max_le
    (by simp) ((abs_min_sub_min_le_max _ _ _ _).trans (by simp)))

/-- A small oscillatory perturbation of the identity. -/
def shake (d : ℝ) (v : C(I, I)) : C(I, I) :=
  ⟨fun x ↦ clamp (x.val + d * (2 * (v x).val - 1)), continuous_projIcc.comp
    (continuous_subtypeVal.add (continuous_const.mul
      ((continuous_const.mul (continuous_subtypeVal.comp v.continuous)).sub continuous_const)))⟩

variable {d r : ℝ} {v : C(I, I)}

theorem shake_close (hd : 0 < d) (v : C(I, I)) (x : I) :
    dist (shake d v x) x ≤ d := by
  have he : dist (shake d v x) (clamp x.val) ≤ |x.val + d * (2 * (v x).val - 1) - x.val| :=
    dist_clamp _ _
  rw [clamp_self, add_sub_cancel_left, abs_mul, abs_of_pos hd] at he
  exact he.trans (mul_le_of_le_one_right hd.le (abs_le.mpr
    ⟨by linarith [(v x).property.1], by linarith [(v x).property.2]⟩))

theorem shake_shift {x y : I} (h : v x = v y) : dist (shake d v x) (shake d v y) ≤ dist x y := by
  change dist (clamp _) (clamp _) ≤ _
  apply (dist_clamp _ _).trans
  rw [h, add_sub_add_right_eq_sub, Subtype.dist_eq, Real.dist_eq]

theorem shake_bound (hd : 0 < d) (hd' : d ≤ 1) (hr : 0 < r) {x y : I}
    (hx : dist x y ≤ 4 * r) (hv : dist (v x) (v y) < r) :
    dist (shake d v x) (shake d v y) < 6 * r := by
  change dist (clamp _) (clamp _) < _
  apply (dist_clamp _ _).trans_lt
  rw [Subtype.dist_eq, Real.dist_eq, abs_lt] at hv
  rw [Subtype.dist_eq, Real.dist_eq, abs_le] at hx
  have h₁ := mul_lt_mul_of_pos_left hv.1 hd
  have h₂ := mul_lt_mul_of_pos_left hv.2 hd
  have h₃ := mul_le_of_le_one_left hr.le hd'
  apply abs_lt.mpr
  constructor <;> linarith

theorem dist_between {a b x t : I} {r : ℝ} (hx : x ∈ uIcc a b)
    (ha : dist a t ≤ r) (hb : dist b t ≤ r) : dist x t ≤ r := by
  rw [Subtype.dist_eq, Real.dist_eq, abs_le] at ha hb ⊢
  rcases mem_uIcc.mp hx with ⟨h, h'⟩ | ⟨h, h'⟩
  · change a.val ≤ x.val at h
    change x.val ≤ b.val at h'
    constructor <;> linarith
  · change b.val ≤ x.val at h
    change x.val ≤ a.val at h'
    constructor <;> linarith

end TopologyByExample.ArcFibres

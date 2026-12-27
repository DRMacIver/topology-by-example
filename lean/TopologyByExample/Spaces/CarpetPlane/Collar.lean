/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Order.Monotone.Union
import Mathlib.Tactic.Linarith

/-!
# An increasing change of radius with slow variation across a collar

Use linear scaling on the inner square and a small positive power of the distance to
the square in its collar. Outside the enlarged square the radius stays unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

/-- Parameters of a radial contraction. -/
structure Collar where
  /-- Original radius. -/
  r : ℝ
  /-- New radius. -/
  b : ℝ
  /-- Width of the surrounding collar. -/
  d : ℝ
  /-- Exponent in the collar. -/
  a : ℝ
  positive : 0 < b
  smaller : b < r
  width : 0 < d
  narrow : d < r
  exponent : 0 < a

namespace Collar

variable (C : Collar) {x y : ℝ}

theorem radius : 0 < C.r := C.positive.trans C.smaller

theorem length : 0 < C.r + C.d - C.b := by
  linarith [C.width, C.smaller]

/-- The portion of the profile on the collar. -/
def power (x : ℝ) : ℝ := C.b + (C.r + C.d - C.b) * ((x - C.r) / C.d) ^ C.a

/-- The piecewise profile, extended linearly to negative arguments. -/
def profile (x : ℝ) : ℝ :=
  if x ≤ C.r then C.b / C.r * x else if x ≤ C.r + C.d then C.power x else x

theorem power_left : C.power C.r = C.b := by
  simp [power, Real.zero_rpow C.exponent.ne']

theorem power_right : C.power (C.r + C.d) = C.r + C.d := by
  simp [power, div_self C.width.ne']

theorem centre : C.profile 0 = 0 := by
  simp [profile, C.radius.le]

theorem inner (hx : x ≤ C.r) : C.profile x = C.b / C.r * x := ite_eq_left hx

theorem edge : C.profile C.r = C.b := by
  rw [C.inner le_rfl, div_mul_cancel₀ _ C.radius.ne']

theorem middle (hx : C.r ≤ x) (hx' : x ≤ C.r + C.d) : C.profile x = C.power x := by
  rcases hx.eq_or_lt with rfl | h
  · rw [C.edge, C.power_left]
  · rw [profile, ite_eq_right h.not_ge, ite_eq_left hx']

theorem outer (hx : C.r + C.d ≤ x) : C.profile x = x := by
  rcases hx.eq_or_lt with rfl | h
  · rw [C.middle (le_add_of_nonneg_right C.width.le) le_rfl, C.power_right]
  · rw [profile, ite_eq_right (lt_of_le_of_lt (le_add_of_nonneg_right C.width.le) h).not_ge,
      ite_eq_right h.not_ge]

theorem continuous : Continuous C.profile := by
  have h : Continuous C.power := continuous_const.add (continuous_const.mul
    ((Real.continuous_rpow_const C.exponent.le).comp
      ((continuous_id.sub continuous_const).div_const _)))
  have h' : Continuous fun x ↦ if x ≤ C.r + C.d then C.power x else x :=
    h.if_le continuous_id continuous_id continuous_const fun x hx ↦ by
      change x = _ at hx
      exact hx.symm ▸ C.power_right
  refine (continuous_const.mul continuous_id).if_le h' continuous_id continuous_const ?_
  intro x hx
  change x = C.r at hx
  subst x
  simp only [Pi.mul_apply, id_eq, div_mul_cancel₀ _ C.radius.ne',
    ite_eq_left (le_add_of_nonneg_right C.width.le), C.power_left]

theorem strict : StrictMono C.profile := by
  apply StrictMonoOn.Iic_union_Ici (a := C.r)
  · intro x hx y hy h
    rw [C.inner hx, C.inner hy]
    exact mul_lt_mul_of_pos_left h (div_pos C.positive C.radius)
  · intro x hx y hy h
    change C.r ≤ x at hx
    change C.r ≤ y at hy
    have hm : StrictMonoOn C.profile (Icc C.r (C.r + C.d)) := by
      intro u hu v hv huv
      rw [C.middle hu.1 hu.2, C.middle hv.1 hv.2]
      apply add_lt_add_right
      apply mul_lt_mul_of_pos_left _ C.length
      exact Real.rpow_lt_rpow (div_nonneg (sub_nonneg.mpr hu.1) C.width.le)
        (div_lt_div_of_pos_right (sub_lt_sub_right huv _) C.width) C.exponent
    rcases le_total y (C.r + C.d) with hy' | hy'
    · exact hm ⟨hx, h.le.trans hy'⟩ ⟨hy, hy'⟩ h
    rw [C.outer hy']
    rcases lt_or_ge x (C.r + C.d) with hx' | hx'
    · have hv := hm ⟨hx, hx'.le⟩ ⟨le_add_of_nonneg_right C.width.le, le_rfl⟩ hx'
      rw [C.outer le_rfl] at hv
      exact hv.trans_le hy'
    · rwa [C.outer hx']

theorem onto : Surjective C.profile := by
  intro y
  apply mem_range_of_exists_le_of_exists_ge C.continuous
  · let x := min C.r (y / (C.b / C.r))
    refine ⟨x, ?_⟩
    rw [C.inner (min_le_left _ _), mul_comm]
    exact (le_div_iff₀ (div_pos C.positive C.radius)).mp (min_le_right _ _)
  · exact ⟨max y (C.r + C.d), by rw [C.outer (le_max_right _ _)]; exact le_max_left _ _⟩

/-- The scalar homeomorphism defining the radial change. -/
def scalar : ℝ ≃ₜ ℝ := (C.strict.orderIsoOfSurjective _ C.onto).toHomeomorph

end Collar

end TopologyByExample.CarpetPlane

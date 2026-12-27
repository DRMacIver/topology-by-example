/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Marks
public import TopologyByExample.Spaces.OdSpace.Star
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A common timing for radial paths

Every visit reaches radius one at the halfway point. Thus if two visits to the same
ray have different lengths, then at equal times the points either agree or both belong
to the outer half of the ray. Later folds act isometrically there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

/-- The fixed five-arm star. -/
abbrev T := Star 5

/-- Equality or proximity within a single outer half-ray. -/
def Near (ε : ℝ) (x y : T) : Prop :=
  x = y ∨ ∃ (d : Arm) (r s : ℝ), r ∈ Icc 1 2 ∧ s ∈ Icc 1 2 ∧
    x = leg d r ∧ y = leg d s ∧ |r - s| ≤ ε

theorem Near.symm {ε : ℝ} {x y : T} (h : Near ε x y) : Near ε y x := by
  rcases h with h | ⟨d, r, s, hr, hs, rfl, rfl, h⟩
  · exact .inl h.symm
  · exact .inr ⟨d, s, r, hs, hr, rfl, rfl, by rwa [abs_sub_comm]⟩

namespace Peak

variable (p : Peak)

/-- The outer point marked by a letter. -/
def point : T := leg p.arm (1 + p.t)

/-- Radius reached at time `s` in the outward motion. -/
def radius (s : ℝ) : ℝ := if s ≤ 1 / 2 then 2 * s else 1 + p.t * (2 * s - 1)

/-- Time at which the outward motion reaches radius `r`. -/
def clock (r : ℝ) : ℝ := if r ≤ 1 then r / 2 else ((r - 1) / p.t + 1) / 2

@[fun_prop] theorem continuous_radius : Continuous p.radius := by
  apply continuous_if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
  intro s hs
  rw [hs]
  ring

@[fun_prop] theorem continuous_clock : Continuous p.clock := by
  apply continuous_if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
  intro s hs
  simp [hs]

@[simp] theorem radius_zero : p.radius 0 = 0 := by norm_num [radius]

@[simp] theorem radius_one : p.radius 1 = 1 + p.t := by norm_num [radius]

@[simp] theorem clock_zero : p.clock 0 = 0 := by norm_num [clock]

@[simp] theorem clock_end : p.clock (1 + p.t) = 1 := by
  rw [clock, ite_eq_right (by linarith [p.pos]), add_sub_cancel_left, div_self p.pos.ne']
  ring

@[simp] theorem radius_clock (r : ℝ) : p.radius (p.clock r) = r := by
  unfold clock radius
  split_ifs with h h' h'
  · ring
  · linarith
  · have ht := div_pos (sub_pos.mpr (not_le.mp h)) p.pos
    linarith
  · have hp := p.pos
    field_simp
    ring

theorem clock_mem {r : ℝ} (hr : r ∈ Icc 0 (1 + p.t)) : p.clock r ∈ Icc 0 1 := by
  unfold clock
  split_ifs with h
  · constructor <;> linarith [hr.1]
  · have h₁ := div_pos (sub_pos.mpr (not_le.mp h)) p.pos
    have h₂ : (r - 1) / p.t ≤ 1 := (div_le_one p.pos).mpr (by linarith [hr.2])
    constructor <;> linarith

@[simp] theorem radius_tip (d : Arm) (s : ℝ) : (tip d).radius s = 2 * s := by
  unfold radius
  split
  · rfl
  · simp [tip]

@[simp] theorem clock_tip (d : Arm) (r : ℝ) : (tip d).clock r = r / 2 := by
  simp [clock, tip]

private theorem radius_outer {s : ℝ} (hs : 1 / 2 < s) (hs' : s ≤ 1) :
    p.radius s ∈ Icc 1 2 := by
  rw [radius, ite_eq_right hs.not_ge]
  have h : 2 * s - 1 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  have hm := mul_nonneg p.pos.le h.1
  have hu := mul_le_mul p.le h.2 h.1 zero_le_one
  constructor <;> linarith

theorem near_radius {q : Peak} {ε s : ℝ} (ha : p.arm = q.arm) (ht : |p.t - q.t| ≤ ε)
    (hs : s ≤ 1) : Near ε (leg p.arm (p.radius s)) (leg q.arm (q.radius s)) := by
  by_cases h : s ≤ 1 / 2
  · left
    simp only [radius, ite_eq_left h, ha]
  have h' := not_le.mp h
  right
  refine ⟨q.arm, _, _, p.radius_outer h' hs, q.radius_outer h' hs, by rw [ha], rfl, ?_⟩
  rw [radius, radius, ite_eq_right h, ite_eq_right h,
    show 1 + p.t * (2 * s - 1) - (1 + q.t * (2 * s - 1)) =
      (p.t - q.t) * (2 * s - 1) by ring,
    abs_mul, abs_of_nonneg (show 0 ≤ 2 * s - 1 by linarith)]
  exact (mul_le_of_le_one_right (abs_nonneg _) (by linarith)).trans ht

end Peak

end TopologyByExample.Hoehn

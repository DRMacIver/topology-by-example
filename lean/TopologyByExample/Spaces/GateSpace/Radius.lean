/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Stages
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# New heights and radii for the small push

First raise the upper half to the trunk. At the same time shrink the
radius to one admissible for the new label, fading out the dependence
on the parameter at the trunk. Later raise all remaining points to the
trunk, and finally return every radius to a common positive value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GateSpace.Plan

open Gate

variable {B : Type} [TopologicalSpace B] {π : C(B, Parameters)} (p : Plan) (x : Raw π)

/-- Raise the height towards the trunk in stages six and three. -/
def level : ℝ := min 1 ((1 + p.stage 6 x.r) * x.h + p.stage 3 x.r)

/-- The limiting radius needed for the new label. -/
def limit : ℝ := min x.r (1 / (1 + (p.k : ℝ) + (π x.b p.k : ℝ)))

/-- The amount of radial shrinkage, fading out at the trunk. -/
def amount : ℝ := p.stage 6 x.r * min 1 (2 - 2 * x.h)

/-- The reduced radius during the change of labels. -/
def reduced : ℝ := (1 - p.amount x) * x.r + p.amount x * p.limit x

/-- Restore the radius to one unit once every point has reached the trunk. -/
def finalRadius : ℝ :=
  (1 - p.stage 2 x.r) * p.reduced x + p.stage 2 x.r * p.u

theorem raised : x.h ≤ p.level x := by
  apply le_min x.ht.2
  have h := mul_nonneg (p.stage_mem 6 x.r).1 x.ht.1
  linarith [(p.stage_mem 3 x.r).1]

theorem level_mem : p.level x ∈ Icc 0 1 :=
  ⟨x.ht.1.trans (p.raised x), min_le_left _ _⟩

theorem last_stage (h : 0 < p.stage 2 x.r) : p.level x = 1 := by
  have h₃ : p.stage 3 x.r = 1 := p.earlier h
  rw [level, h₃]
  exact min_eq_left (le_add_of_nonneg_left
    (mul_nonneg (add_nonneg zero_le_one (p.stage_mem 6 x.r).1) x.ht.1))

theorem amount_mem : p.amount x ∈ Icc 0 1 := by
  refine ⟨mul_nonneg (p.stage_mem 6 x.r).1
    (le_min zero_le_one (by linarith [x.ht.2])), ?_⟩
  exact (mul_le_of_le_one_right (p.stage_mem 6 x.r).1 (min_le_left _ _)).trans
    (p.stage_mem 6 x.r).2

theorem limit_mem : p.limit x ∈ Icc 0 x.r :=
  ⟨le_min x.rad.1 (by positivity), min_le_left _ _⟩

theorem reduced_mem : p.reduced x ∈ Icc (p.limit x) x.r := by
  have hm := p.amount_mem x
  have hl := p.limit_mem x
  unfold reduced
  constructor
  · nlinarith [mul_nonneg (sub_nonneg.mpr hm.2) (sub_nonneg.mpr hl.2)]
  · nlinarith [mul_nonneg hm.1 (sub_nonneg.mpr hl.2)]

theorem radius_inner (hr : x.r ≤ p.u) : p.finalRadius x = p.u := by
  have h₂ : p.stage 2 x.r = 1 := p.stage_one (n := 1) (by simpa)
  rw [finalRadius, h₂, sub_self, zero_mul, one_mul, zero_add]

theorem level_inner (hr : x.r ≤ p.u) : p.level x = 1 := by
  have h₂ : p.stage 2 x.r = 1 := p.stage_one (n := 1) (by simpa)
  exact p.last_stage x (h₂.symm ▸ zero_lt_one)

theorem radius_positive : 0 < p.finalRadius x := by
  rcases le_or_gt x.r p.u with hr | hr
  · rw [p.radius_inner x hr]
    exact p.pos
  have hδ : 0 < p.limit x := lt_min (p.pos.trans hr) (by positivity)
  have h₁ := hδ.trans_le (p.reduced_mem x).1
  have h₂ := (p.stage_mem 2 x.r).2
  rcases (p.stage_mem 2 x.r).1.lt_or_eq with h | h
  · exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr h₂) h₁.le) (mul_pos h p.pos)
  rw [finalRadius, ← h, sub_zero, one_mul, zero_mul, add_zero]
  exact h₁

theorem radius_le {a : ℝ} (hx : x.r ≤ a) (hu : p.u ≤ a) : p.finalRadius x ≤ a := by
  have h₂ := p.stage_mem 2 x.r
  have h₁ := (p.reduced_mem x).2.trans hx
  unfold finalRadius
  nlinarith [mul_nonneg (sub_nonneg.mpr h₂.2) (sub_nonneg.mpr h₁),
    mul_nonneg h₂.1 (sub_nonneg.mpr hu)]

theorem radius_mem : p.finalRadius x ∈ Icc 0 1 :=
  ⟨(p.radius_positive x).le, p.radius_le x x.rad.2 p.mem.2⟩

theorem radius_reduced (h : p.level x < 1) : p.finalRadius x = p.reduced x := by
  have h₂ : p.stage 2 x.r = 0 :=
    le_antisymm (le_of_not_gt fun a ↦ h.ne (p.last_stage x a)) (p.stage_mem _ _).1
  rw [finalRadius, h₂, sub_zero, one_mul, zero_mul, add_zero]

theorem radius_le_original (h : p.level x < 1) : p.finalRadius x ≤ x.r :=
  (p.radius_reduced x h).trans_le (p.reduced_mem x).2

theorem off_trunk (h : p.level x < 1) : p.u < x.r :=
  lt_of_not_ge fun a ↦ h.ne (p.level_inner x a)

theorem radius_limit (h : p.level x < 1) (hc : 0 < p.stage 5 x.r) :
    p.finalRadius x = p.limit x := by
  have h₆ : p.stage 6 x.r = 1 := p.earlier hc
  have h' : 2 * x.h < 1 := by
    rw [level, h₆, min_lt_iff] at h
    linarith [h.resolve_left (lt_irrefl _), (p.stage_mem 3 x.r).1]
  rw [p.radius_reduced x h, reduced, amount, h₆, min_eq_left (by linarith), one_mul, sub_self,
    zero_mul, one_mul, zero_add]

end TopologyByExample.GateSpace.Plan

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Radius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Admitting a common label across an annulus

Above the inner radius the auxiliary label exceeds every active
index and its corresponding parameter. First raise its weight to one,
then decrease the old weights to zero. In this order the maximum is
always one where labels are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GateSpace.Plan

open Gate

variable {B : Type} [TopologicalSpace B] {π : C(B, Parameters)} (p : Plan) (x : Raw π)

/-- The label inserted in stage five, and the old weights removed in stage four. -/
def label (i : ℕ) : ℝ :=
  max ((1 - p.stage 4 x.r) * x.w i) (if i = p.k then p.stage 5 x.r else 0)

theorem label_mem (i : ℕ) : p.label x i ∈ Icc 0 1 := by
  have h₀ := sub_nonneg.mpr (p.stage_mem 4 x.r).2
  refine ⟨le_max_of_le_left (mul_nonneg h₀ (x.wt i).1),
    max_le ((mul_le_of_le_one_right h₀ (x.wt i).2).trans
      (sub_le_self _ (p.stage_mem _ _).1)) ?_⟩
  split
  · exact (p.stage_mem _ _).2
  · exact zero_le_one

theorem old_height (hq : 0 < p.level x) (hd : p.stage 4 x.r ≠ 1) : 0 < x.h := by
  apply x.ht.1.lt_of_ne
  intro hz
  have he : p.stage 3 x.r = 0 := p.before hd
  rw [level, ← hz, mul_zero, he, add_zero, min_eq_right zero_le_one] at hq
  exact lt_irrefl _ hq

theorem full (hq : 0 < p.level x) (hq' : p.level x < 1) : ∃ i, p.label x i = 1 := by
  rcases (p.stage_mem 4 x.r).1.lt_or_eq with hd | hd
  · refine ⟨p.k, (p.label_mem _ _).2.antisymm ?_⟩
    exact le_max_of_le_right (by
      rw [ite_eq_left rfl, show p.stage 5 x.r = 1 from p.earlier hd])
  obtain ⟨i, hi⟩ := x.full (p.old_height x hq (hd.symm.trans_ne zero_ne_one))
    ((p.raised x).trans_lt hq')
  refine ⟨i, (p.label_mem x i).2.antisymm ?_⟩
  exact le_max_of_le_left (by rw [← hd, sub_zero, hi, one_mul])

theorem label_cases (hq : 0 < p.level x) {i : ℕ} (hi : 0 < p.label x i) :
    (0 < x.h ∧ 0 < x.w i) ∨ (i = p.k ∧ 0 < p.stage 5 x.r) := by
  rcases lt_max_iff.mp hi with h | h
  · have h' := pos_of_mul_pos_left h (x.wt i).1
    exact Or.inl ⟨p.old_height x hq (sub_pos.mp h').ne,
      pos_of_mul_pos_right h h'.le⟩
  · split at h
    · exact Or.inr ⟨‹_›, h⟩
    · exact (lt_irrefl _ h).elim

theorem earlier_label (hq : p.level x < 1) (hh : 0 < x.h) {i : ℕ} (hi : 0 < x.w i) :
    i < p.k ∧ (π x.b i : ℝ) < p.k := by
  have he := (x.large hh ((p.raised x).trans_lt hq) i hi).2
  have ha := (le_div_iff₀ (by positivity)).mp he
  have hu := (p.off_trunk x hq).le
  have hx := (π x.b i).coe_nonneg
  have hn : (0 : ℝ) ≤ i := by positivity
  have hi' := p.large hu hn ((mul_le_mul_of_nonneg_left (by linarith) x.rad.1).trans ha)
  exact ⟨by exact_mod_cast hi', p.large hu hx
    ((mul_le_mul_of_nonneg_left (by linarith) x.rad.1).trans ha)⟩

theorem large_label (hq : 0 < p.level x) (hq' : p.level x < 1) (i : ℕ)
    (hi : 0 < p.label x i) :
    (π x.b 0 : ℝ) < i ∧ p.finalRadius x ≤ 1 / (1 + (i : ℝ) + (π x.b i : ℝ)) := by
  have hh := (p.raised x).trans_lt hq'
  rcases p.label_cases x hq hi with ⟨h, hw⟩ | ⟨rfl, hc⟩
  · obtain ⟨hl, hr⟩ := x.large h hh i hw
    exact ⟨hl, (p.radius_le_original x hq').trans hr⟩
  · have hb := (le_div_iff₀ (by positivity)).mp (x.bound hh)
    refine ⟨p.large (p.off_trunk x hq').le (π x.b 0).coe_nonneg
      ((mul_le_mul_of_nonneg_left (by linarith) x.rad.1).trans hb), ?_⟩
    rw [p.radius_limit x hq' hc]
    exact min_le_right _ _

theorem pair_label (hq : 0 < p.level x) (hq' : p.level x < 1) (i j : ℕ)
    (hij : i < j) (hi : 0 < p.label x i) (hj : 0 < p.label x j) :
    (π x.b i : ℝ) < j := by
  rcases p.label_cases x hq hi with ⟨h, a⟩ | ⟨rfl, _⟩ <;>
    rcases p.label_cases x hq hj with ⟨h', b⟩ | ⟨rfl, _⟩
  · exact x.pair h ((p.raised x).trans_lt hq') _ _ hij a b
  · exact (p.earlier_label x hq' h a).2
  · exact (lt_asymm hij (p.earlier_label x hq' h' b).1).elim
  · exact (lt_irrefl _ hij).elim

/-- Coordinates of the final map in a small push. -/
def target : Raw π where
  r := p.finalRadius x
  h := p.level x
  b := x.b
  w := p.label x
  rad := p.radius_mem x
  ht := p.level_mem x
  wt := p.label_mem x
  bound h := (p.radius_le_original x h).trans (x.bound ((p.raised x).trans_lt h))
  full := p.full x
  large := p.large_label x
  pair := p.pair_label x

end TopologyByExample.GateSpace.Plan

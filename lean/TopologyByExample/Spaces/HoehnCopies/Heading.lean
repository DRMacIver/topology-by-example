/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Dimensions
import Mathlib.Tactic.Linarith

/-!
# The last half turn

After the last visit to the third cyclic ray the strip opens up
towards the two distinct end markers. At a fixed height the angular
motion remains strictly increasing. At a fixed depth higher levels
reach a smaller angle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- Unwrapped angle at depth `q` and height `y`. -/
def heading (n : ℕ) (δ q y : ℝ) :=
  if q ≤ gate n then angle δ q else gate n + gain y * (angle δ q - gate n)

variable {n : ℕ} {δ q r y z : ℝ}

theorem heading_cont (n : ℕ) (hδ : 0 < δ) (hl : δ ≤ 1) :
    Continuous fun w : ℝ × ℝ ↦ heading n δ w.1 w.2 := by
  have h := (angle_cont hδ hl).comp (continuous_fst (Y := ℝ))
  refine h.if_le (continuous_const.add
    ((gain_cont.comp continuous_snd).mul (h.sub continuous_const))) continuous_fst
      continuous_const ?_
  intro w hw
  simp only [comp_apply, hw, gate_angle, sub_self, mul_zero, add_zero]

theorem heading_front (h : q ≤ gate n) : heading n δ q y = angle δ q := ite_eq_left h

theorem heading_end (h : gate n ≤ q) :
    heading n δ q y = gate n + gain y * (angle δ q - gate n) := by
  rcases h.eq_or_lt with rfl | h
  · rw [heading_front le_rfl, gate_angle, sub_self, mul_zero, add_zero]
  exact ite_eq_right h.not_ge

theorem heading_strict (hδ : 0 < δ) (hl : δ ≤ 1) (n : ℕ) (y : ℝ) :
    StrictMono fun q ↦ heading n δ q y := by
  intro q r h
  change heading n δ q y < heading n δ r y
  have hs := angle_strict hδ hl
  rcases le_or_gt r (gate n) with hr | hr
  · rw [heading_front hr, heading_front (h.le.trans hr)]
    exact hs h
  rw [heading_end hr.le]
  rcases le_or_gt q (gate n) with hq | hq
  · rw [heading_front hq]
    have hg : gate n < angle δ r := (gate_angle n δ) ▸ hs hr
    exact ((hs.monotone hq).trans_eq (gate_angle n δ)).trans_lt
      (lt_add_of_pos_right _ (mul_pos (gain_pos _) (sub_pos.mpr hg)))
  rw [heading_end hq.le]
  exact add_lt_add_right (mul_lt_mul_of_pos_left
    (by linarith [hs h] : angle δ q - gate n < angle δ r - gate n) (gain_pos y)) _

theorem heading_antitone (hδ : 0 < δ) (hl : δ ≤ 1) (n : ℕ) (q : ℝ) :
    Antitone (heading n δ q) := by
  intro y z hy
  rcases le_total q (gate n) with h | h
  · rw [heading_front h, heading_front h]
  have hh := (angle_strict hδ hl).monotone h
  rw [gate_angle] at hh
  rw [heading_end h, heading_end h]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right (gain_antitone hy) (sub_nonneg.mpr hh))

theorem heading_le (hδ : 0 < δ) (hl : δ ≤ 1) (n : ℕ) (q y : ℝ) :
    heading n δ q y ≤ angle δ q := by
  rcases le_total q (gate n) with h | h
  · exact (heading_front h).le
  have hh := (angle_strict hδ hl).monotone h
  rw [gate_angle] at hh
  rw [heading_end h]
  linarith [mul_le_of_le_one_left (sub_nonneg.mpr hh) (gain_le y)]

theorem heading_gate (hδ : 0 < δ) (hl : δ ≤ 1) (h : gate n ≤ q) (y : ℝ) :
    gate n ≤ heading n δ q y := by
  have hh := (heading_strict hδ hl n y).monotone h
  rwa [heading_front le_rfl, gate_angle] at hh

theorem heading_bounds (hδ : 0 < δ) (hl : δ ≤ 1) (h : q ∈ Icc (0 : ℝ) (lead n)) (y : ℝ) :
    heading n δ q y ∈ Icc (0 : ℝ) (lead n) := by
  have hz := (heading_strict hδ hl n y).monotone h.1
  rw [heading_front (by linarith [gate_bound n] : 0 ≤ gate n), angle_zero hδ hl] at hz
  exact ⟨hz, (heading_le hδ hl _ _ _).trans
    (((angle_strict hδ hl).monotone h.2).trans_eq (angle_nat hδ hl _))⟩

theorem heading_deficit (hδ : 0 < δ) (hl : δ ≤ 1) (h : q ≤ lead n) (y : ℝ) :
    angle δ q ≤ heading n δ q y + 1 / 2 := by
  rcases le_total q (gate n) with hq | hq
  · rw [heading_front hq]
    linarith
  have hh := ((angle_strict hδ hl).monotone h).trans_eq (angle_nat hδ hl _)
  have ht := heading_gate hδ hl hq y
  unfold gate at ht
  linarith

end TopologyByExample.HoehnCopies

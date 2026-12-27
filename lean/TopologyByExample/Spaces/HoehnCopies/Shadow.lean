/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Spiral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Uniform shadowing of the ideal radial passages

Away from the hub, the angular motion stays near an integer direction
or the corresponding end marker. Near the hub the radius is small, so
even a large angular error is harmless.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- Ideal angular coordinate of a mark, including the split end marker. -/
def spoke (n k : ℕ) (y : ℝ) : ℝ :=
  if k = lead n then gate n + gain y * (1 / 2) else k

variable {k n : ℕ} {δ q y : ℝ}

theorem spoke_eq (hδ : 0 < δ) (hl : δ ≤ 1) (hk : k ≤ lead n) (y : ℝ) :
    spoke n k y = heading n δ k y := by
  rcases hk.eq_or_lt with rfl | h
  · rw [spoke, ite_eq_left rfl, heading_end (gate_le n), angle_nat hδ hl, gate]
    ring
  have ht : (k : ℝ) + 1 ≤ lead n := by exact_mod_cast h
  rw [spoke, ite_eq_right h.ne, heading_front (by unfold gate; linarith), angle_nat hδ hl]

theorem heading_near (hδ : 0 < δ) (hl : δ ≤ 1) (hk : k ≤ lead n)
    (h : |q - k| ≤ (1 - δ) / 2) (y : ℝ) : |heading n δ q y - spoke n k y| ≤ δ := by
  have hs := angle_near hδ hl k h
  obtain ⟨ha, hb⟩ := abs_le.mp h
  rcases hk.eq_or_lt with rfl | h'
  · rw [heading_end (by unfold gate; linarith : gate n ≤ q),
      spoke_eq hδ hl le_rfl, heading_end (gate_le n), angle_nat hδ hl,
      add_sub_add_left_eq_sub, ← mul_sub, sub_sub_sub_cancel_right, abs_mul,
      abs_of_pos (gain_pos _)]
    exact (mul_le_of_le_one_left (abs_nonneg _) (gain_le y)).trans hs
  have ht : (k : ℝ) + 1 ≤ lead n := by exact_mod_cast h'
  rw [spoke, ite_eq_right h'.ne, heading_front (by unfold gate; linarith)]
  exact hs

/-- The quantitative shadowing estimate before changing the shade
parameter of the first blue peak. -/
def Shadows (n : ℕ) (δ ε : ℝ) : Prop :=
  ∀ q y, (q, y) ∈ strip n → ∀ k ≤ lead n, |q - k| ≤ 1 / 2 →
    dist (wind n δ (q, y)) (polar (spoke n k y) (profile q (rise n y))) < ε

theorem shadows_exists (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ Shadows n δ ε := by
  obtain ⟨η, hη, hh⟩ := polar_close (lead n : ℝ) hε
  let δ := min (1 / ((lead n : ℝ) + 4)) (η / ((lead n : ℝ) + 4))
  have hd : 0 < (lead n : ℝ) + 4 := by positivity
  have hδ : 0 < δ := lt_min (one_div_pos.mpr hd) (div_pos hη hd)
  have h₁ : δ * ((lead n : ℝ) + 4) ≤ 1 := (le_div_iff₀ hd).mp (min_le_left _ _)
  have h₂ : δ * ((lead n : ℝ) + 4) ≤ η := (le_div_iff₀ hd).mp (min_le_right _ _)
  have h₃ : δ ≤ 1 := by linarith [mul_nonneg hδ.le (Nat.cast_nonneg (α := ℝ) (lead n))]
  refine ⟨δ, hδ, h₃, fun q y hq k hk h ↦ ?_⟩
  have hy := rise_le n y
  have hf := (profile_le q hy).trans (radial_bound q)
  have hp := height_pos hδ hq
  have hb : δ * offset n q y ≤ δ * ((lead n : ℝ) + 2) :=
    mul_le_mul_of_nonneg_left ((offset_bounds hq).2.trans
      (add_le_add hq.1.2 le_rfl)) hδ.le
  have hr : height n δ q y ≤ 3 := by unfold height; linarith
  have hk' : (k : ℝ) ∈ Icc (0 : ℝ) (lead n) := ⟨by positivity, by exact_mod_cast hk⟩
  have ha := heading_bounds hδ h₃ hk' y
  rw [← spoke_eq hδ h₃ hk] at ha
  refine hh _ (heading_bounds hδ h₃ hq.1 y) _ ha _ ⟨hp.le, hr⟩ _
    ⟨profile_nonneg _ (rise_nonneg n y), by linarith⟩ ?_ ?_
  · have hn : 0 < offset n q y :=
      (add_pos_of_pos_of_nonneg zero_lt_one hq.1.1).trans_le (offset_bounds hq).1
    rw [height, add_sub_cancel_left, abs_of_pos (mul_pos hδ hn)]
    linarith
  rcases le_or_gt |q - (k : ℝ)| ((1 - δ) / 2) with hc | hc
  · exact .inl ((heading_near hδ h₃ hk hc y).trans_lt
      (by linarith [mul_nonneg hδ.le (Nat.cast_nonneg (α := ℝ) (lead n))]))
  have hs := profile_le q hy
  rw [radial_at k h] at hs
  right
  unfold height
  constructor <;> linarith [mul_nonneg hδ.le (Nat.cast_nonneg (α := ℝ) (lead n))]

end TopologyByExample.HoehnCopies

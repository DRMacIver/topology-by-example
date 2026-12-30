/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Segments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FunProp

/-!
# Horizontal slides away from the axis

A piecewise linear interval map, tapered to the identity below
height one half, gives continuous motion of the resolved prism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

/-- Piecewise linear map of the horizontal interval fixing its
endpoints and sending zero to b. -/
noncomputable def shift (b a : ℝ) := a + b * (1 - |a|)

/-- Horizontal shifts by a coefficient of absolute value less than one
are strictly increasing. -/
theorem strict_shift {b : ℝ} (hb : |b| < 1) : StrictMono (shift b) := by
  intro x y h
  have hp : 0 < y - x := sub_pos.mpr h
  have hd : |b * (|x| - |y|)| < y - x := by
    rw [abs_mul]
    have he := abs_abs_sub_abs_le_abs_sub x y
    rw [abs_sub_comm x y, abs_of_pos hp] at he
    exact (mul_le_mul_of_nonneg_left he (abs_nonneg b)).trans_lt (mul_lt_of_lt_one_left hp hb)
  unfold shift
  linarith [(abs_lt.mp hd).1]

/-- A shift maps the horizontal interval to itself. -/
theorem shift_le {b a : ℝ} (hb : |b| < 1) (ha : |a| ≤ 1) : |shift b a| ≤ 1 := by
  obtain ⟨h₁, h₂⟩ := abs_le.mp ha
  refine abs_le.mpr ⟨?_, ?_⟩
  · simpa [shift] using (strict_shift hb).monotone h₁
  simpa [shift] using (strict_shift hb).monotone h₂

/-- Every point of the interval has a preimage. -/
theorem shift_onto {a : ℝ} (b : ℝ) (ha : |a| ≤ 1) :
    ∃ c, |c| ≤ 1 ∧ shift b c = a := by
  have hc : Continuous (shift b) := by unfold shift; fun_prop
  have hi : a ∈ Icc (shift b (-1)) (shift b 1) := by simpa [shift] using abs_le.mp ha
  obtain ⟨c, hc, he⟩ := intermediate_value_Icc (by norm_num) hc.continuousOn hi
  exact ⟨c, abs_le.mpr hc, he⟩

/-- A coefficient vanishing below height one half. -/
noncomputable def weight (r v : ℝ) : ℝ := r * max 0 (v - 1 / 2)

theorem weight_lt {r v : ℝ} (hr : |r| ≤ 1) (hv : v ≤ 1) : |weight r v| < 1 := by
  have hn : 0 ≤ max 0 (v - 1 / 2) := le_max_left _ _
  rw [weight, abs_mul, abs_of_nonneg hn]
  exact (mul_le_of_le_one_left hn hr).trans_lt (max_lt zero_lt_one (by linarith))

variable {E : Set ℝ} {r : ℝ} (hr : |r| ≤ 1)

/-- Slide points horizontally, leaving each low point alone. -/
noncomputable def slide (p : Space E) : Space E :=
  if 0 < v p then up E (shift (weight r (v p)) (t p), u p, v p)
    ⟨shift_le (weight_lt hr (le_v _)) (abs_t _), abs_u _, le_v _⟩ else p

/-- The slide preserves height and signed displacement. -/
theorem base_slide (p : Space E) :
    base (slide hr p) = (shift (weight r (v p)) (t p), u p, v p) := by
  unfold slide
  split
  · rfl
  next h =>
    have hb : v p - 1 / 2 ≤ 0 := by linarith
    rw [weight, max_eq_left hb, mul_zero, shift, zero_mul, add_zero]

/-- The slide fixes a neighbourhood of the axis. -/
theorem slide_fixed (p : Space E) (hp : v p ≤ 1 / 2) : slide hr p = p := by
  by_cases h : 0 < v p
  · symm
    refine eq_of_base h ?_
    rw [base_slide]
    rw [weight, max_eq_left (sub_nonpos.mpr hp), mul_zero, shift, zero_mul, add_zero]
  rw [slide, ite_eq_right h]

/-- Continuity reduces to the base off the axis. -/
theorem continuous_slide (E : Set ℝ) : Continuous (slide (E := E) hr) := by
  have hc : Continuous (base ∘ slide (E := E) hr) := by
    simp only [comp_def, base_slide, shift, weight]
    fun_prop
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  by_cases h : 0 < v p
  · refine tendsto_of_coordinates (hc.tendsto _) fun x hx ↦ ?_
    have he : v (slide hr p) = v p := congrArg (fun b ↦ b.2.2) (base_slide hr p)
    exact (h.ne' (he.symm.trans hx.2)).elim
  have hlt : v p < 1 / 2 := by linarith
  apply (continuousAt_id (x := p)).congr
  filter_upwards [(continuous_v.tendsto _).eventually_lt_const hlt] with q hq
  exact (slide_fixed hr q hq.le).symm

end TopologyByExample.LuzinResolution

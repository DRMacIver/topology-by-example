/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Pasting
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith

/-!
# Control at the accumulation point of the shells

Uniform geometric decay on positive-depth shells gives both continuity
at the origin and an upper bound for the image of the radius-eight ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Function Topology Filter

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {h : OpenPartialHomeomorph E E} {k : E ≃ₜ E} {x : E}

theorem Shrink.bound (hk : Shrink h k) (hh : Small h) (hx : x ≠ 0)
    (hd : 0 < depth x) {n : ℕ} (hn : n ≤ depth x) :
    ‖fill h k x‖ ≤ (9 / 10) ^ n * (91 / 10) := by
  have hb : ‖h (dilate^[depth x] x)‖ ≤ 91 / 10 := by
    have hl := depth_lower hx
    have hu := depth_upper hd
    linarith [(hh.bounds (x := dilate^[depth x] x) (by linarith) (by linarith)).2]
  rw [fill_apply h k hx]
  apply (hk.iterate_pow _ hb).trans
  exact mul_le_mul (pow_le_pow_of_le_one (by norm_num) (by norm_num) hn) hb
    (norm_nonneg _) (by positivity)

/-- The layers of positive depth shrink uniformly to the origin. -/
theorem Shrink.continuousAt_zero (hk : Shrink h k) (hh : Small h) :
    ContinuousAt (fill h k) 0 := by
  rw [ContinuousAt, fill_zero, Metric.tendsto_nhds]
  intro ε hε
  have hr : 0 < (91 / 10 : ℝ) := by norm_num
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε hr) (show (9 / 10 : ℝ) < 1 by norm_num)
  have hc : Continuous fun x : E ↦ ‖dilate^[n] x‖ := (dilate.continuous.iterate n).norm
  have he : ‖dilate^[n] (0 : E)‖ < 6 := by rw [norm_dilate_iterate]; norm_num
  filter_upwards [(isOpen_lt hc continuous_const).mem_nhds he] with x hx
  rw [dist_zero_right]
  by_cases hx₀ : x = 0
  · simpa [hx₀, fill_zero] using hε
  have hd : n < depth x := lt_of_not_ge fun hle ↦
    (depth_lower hx₀).not_gt ((dilate_mono x hle).trans_lt hx)
  exact (hk.bound hh hx₀ (Nat.zero_le n |>.trans_lt hd) hd.le).trans_lt ((lt_div_iff₀ hr).mp hn)

theorem Shrink.continuousOn (hk : Shrink h k) (hh : Small h) :
    ContinuousOn (fill h k) (ball 0 10) := by
  intro x hx
  apply ContinuousAt.continuousWithinAt
  by_cases hn : x = 0
  · exact hn.symm ▸ hk.continuousAt_zero hh
  · exact (hk.map_nhds hh hn (mem_ball_zero_iff.mp hx)).le

/-- The radius-eight ball has image in the radius-nine ball. -/
theorem Shrink.mapsTo (hk : Shrink h k) (hh : Small h) :
    MapsTo (fill h k) (ball 0 8) (ball 0 9) := by
  intro x hx
  replace hx := mem_ball_zero_iff.mp hx
  apply mem_ball_zero_iff.mpr
  by_cases hn : x = 0
  · rw [hn, fill_zero, norm_zero]
    norm_num
  rcases (depth x).eq_zero_or_pos with hd | hd
  · have hl := depth_lower hn
    rw [hd, iterate_zero_apply] at hl
    rw [fill_collar _ _ hl]
    linarith [(hh.bounds (x := x) (by linarith) (by linarith)).2]
  · exact (hk.bound hh hn hd (n := 1) hd).trans_lt (by norm_num)

end TopologyByExample.FixedPointIndex.CollarFill

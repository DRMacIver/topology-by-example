/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.StairIntervals
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Tactic.Linarith

/-!
# A continuous staircase adapted to a separable metric range

Start with a linear ramp across an interval. Replace it with the
average of two ramps across the chosen disjoint child intervals, and
iterate. The uniform limit is continuous and constant on every gap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach.Staircase

variable {B : Type*} [MetricSpace B] {v : ℝ → B} (h : IsSeparable (range v))

/-- Finite-stage continuous ramps. -/
def stage : ℕ → Cell v → ℝ → ℝ
  | 0, I, t => max 0 (min 1 ((t - I.a) / (I.b - I.a)))
  | n + 1, I, t => (stage n (I.left h) t + stage n (I.right h) t) / 2

/-- Each stage is continuous. -/
theorem continuous_stage (n : ℕ) (I : Cell v) : Continuous (stage h n I) := by
  induction n generalizing I with
  | zero =>
    change Continuous (fun t ↦ max 0 (min 1 ((t - I.a) / (I.b - I.a))))
    fun_prop
  | succ n ih => exact ((ih (I.left h)).add (ih (I.right h))).div_const _

/-- The ramps stay in the unit interval and have the prescribed endpoint values. -/
theorem stage_spec (n : ℕ) (I : Cell v) (t : ℝ) :
    stage h n I t ∈ Icc (0 : ℝ) 1 ∧
      (t ≤ I.a → stage h n I t = 0) ∧ (I.b ≤ t → stage h n I t = 1) := by
  induction n generalizing I with
  | zero =>
    have hp := sub_pos.mpr I.lt
    simp only [stage]
    refine ⟨⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩, fun ht ↦ ?_, fun ht ↦ ?_⟩
    · exact max_eq_left ((min_le_right _ _).trans
        (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) hp.le))
    · rw [min_eq_left ((one_le_div hp).mpr (by linarith)),
        max_eq_right zero_le_one]
  | succ n ih =>
    obtain ⟨ha, hm, hb, -, -⟩ := I.split_spec h
    obtain ⟨⟨hl, hl'⟩, hl₀, hl₁⟩ := ih (I.left h)
    obtain ⟨⟨hr, hr'⟩, hr₀, hr₁⟩ := ih (I.right h)
    simp only [stage]
    refine ⟨⟨by linarith, by linarith⟩, fun ht ↦ ?_, fun ht ↦ ?_⟩
    · rw [hl₀ (ht.trans ha.le), hr₀ (ht.trans (ha.trans ((I.left h).lt.trans hm)).le)]
      norm_num
    · rw [hl₁ ((hm.trans ((I.right h).lt.trans hb)).le.trans ht), hr₁ (hb.le.trans ht)]
      norm_num

/-- The change in one refinement step is bounded by a geometric sequence. -/
theorem stage_dist (I : Cell v) (t : ℝ) (n : ℕ) :
    dist (stage h n I t) (stage h (n + 1) I t) ≤ 1 * (1 / 2 : ℝ) ^ n := by
  induction n generalizing I with
  | zero =>
    obtain ⟨ha, hb⟩ := (stage_spec h 0 I t).1
    obtain ⟨hc, hd⟩ := (stage_spec h 1 I t).1
    rw [Real.dist_eq, abs_le, pow_zero]
    exact ⟨by linarith, by linarith⟩
  | succ n ih =>
    have hm := (I.split_spec h).2.1
    change dist ((stage h n (I.left h) t + stage h n (I.right h) t) / 2)
      ((stage h (n + 1) (I.left h) t + stage h (n + 1) (I.right h) t) / 2) ≤ _
    rw [pow_succ]
    by_cases ht : t ≤ (I.right h).a
    · rw [(stage_spec h n _ t).2.1 ht, (stage_spec h (n + 1) _ t).2.1 ht,
        add_zero, add_zero, Real.dist_eq, ← sub_div, abs_div,
        abs_of_pos (by norm_num : (0 : ℝ) < 2)]
      have hx := ih (I.left h)
      rw [Real.dist_eq] at hx
      linarith
    · have ht' := hm.le.trans (le_of_not_ge ht)
      rw [(stage_spec h n _ t).2.2 ht', (stage_spec h (n + 1) _ t).2.2 ht',
        Real.dist_eq, ← sub_div, add_sub_add_left_eq_sub, abs_div,
        abs_of_pos (by norm_num : (0 : ℝ) < 2)]
      have hx := ih (I.right h)
      rw [Real.dist_eq] at hx
      linarith

/-- The limiting staircase. -/
def value (I : Cell v) (t : ℝ) := limUnder atTop fun n ↦ stage h n I t

/-- Pointwise convergence to the staircase. -/
theorem tendsto_stage (I : Cell v) (t : ℝ) :
    Tendsto (fun n ↦ stage h n I t) atTop (𝓝 (value h I t)) :=
  tendsto_nhds_limUnder (cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric _ _ one_half_lt_one (stage_dist h I t)))

/-- Continuity of the limiting staircase. -/
theorem continuous_value (I : Cell v) : Continuous (value h I) := by
  refine continuous_of_uniform_approx_of_continuous fun W hW ↦ ?_
  obtain ⟨ε, hε, hδ⟩ := Metric.mem_uniformity_dist.mp hW
  have ht : Tendsto (fun n : ℕ ↦ 1 * (1 / 2 : ℝ) ^ n / (1 - 1 / 2)) atTop (𝓝 0) := by
    simpa using ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      one_half_lt_one).const_mul 1).div_const (1 - 1 / 2)
  obtain ⟨n, hn⟩ := (ht.eventually (gt_mem_nhds hε)).exists
  refine ⟨stage h n I, continuous_stage h n I, fun t ↦ hδ ?_⟩
  rw [dist_comm]
  exact (dist_le_of_le_geometric_of_tendsto _ _ one_half_lt_one (stage_dist h I t)
    (tendsto_stage h I t) n).trans_lt hn

/-- The staircase is zero to the left of its interval. -/
theorem value_zero (I : Cell v) {t : ℝ} (ht : t ≤ I.a) : value h I t = 0 :=
  tendsto_nhds_unique (tendsto_stage h I t) (tendsto_const_nhds.congr'
    (Eventually.of_forall fun n ↦ ((stage_spec h n I t).2.1 ht).symm))

/-- The staircase is one to the right of its interval. -/
theorem value_one (I : Cell v) {t : ℝ} (ht : I.b ≤ t) : value h I t = 1 :=
  tendsto_nhds_unique (tendsto_stage h I t) (tendsto_const_nhds.congr'
    (Eventually.of_forall fun n ↦ ((stage_spec h n I t).2.2 ht).symm))

/-- The limiting staircase satisfies the averaging recursion. -/
theorem value_eq (I : Cell v) (t : ℝ) :
    value h I t = (value h (I.left h) t + value h (I.right h) t) / 2 :=
  tendsto_nhds_unique ((tendsto_stage h I t).comp (tendsto_add_atTop_nat 1))
    (((tendsto_stage h (I.left h) t).add (tendsto_stage h (I.right h) t)).div_const 2)

end TopologyByExample.Banach.Staircase

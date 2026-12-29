/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Bounded
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A continuous upper estimate for prescribed fibre heights

Take the upper envelope of downward cones with a common steep
slope. At any base point in the projected set this value bounds
the heights above it, yet is no larger than some height above a
nearby base point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {P Z : Type} [TopologicalSpace P] [CompactSpace P] [Nonempty P] [MetricSpace Z]

/-- Majorise all heights on each fibre by a continuous function of
the base, with an upper bound coming from a nearby fibre. -/
theorem fibre_majorant {z : P → Z} (hz : Continuous z) {v : P → ℝ} (hv : Continuous v)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ c : Z → ℝ, Continuous c ∧ ∀ x, v x ≤ c (z x) ∧
      ∃ y, dist (z x) (z y) < δ ∧ c (z x) ≤ v y := by
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn hv.continuousOn
  have hbound (x) : -M ≤ v x ∧ v x ≤ M := by
    simpa only [Real.norm_eq_abs, abs_le] using hM x (mem_univ x)
  have hm : 0 ≤ M := (norm_nonneg _).trans (hM _ (mem_univ (Classical.arbitrary P)))
  let N := (2 * M + 1) / δ
  have hn : 0 < N := by unfold N; positivity
  have hN : N * δ = 2 * M + 1 := div_mul_cancel₀ _ hδ.ne'
  let f (y : Z) (x : P) := v x - N * dist y (z x)
  have hf (y) : Continuous (f y) := hv.sub
    (continuous_const.mul (continuous_const.dist hz))
  choose p _ hp using fun y ↦ isCompact_univ.exists_isMaxOn univ_nonempty (hf y).continuousOn
  let c y := f y (p y)
  have hmax (y x) : f y x ≤ c y := hp y (mem_univ x)
  have hdiff (x y) : c x - c y ≤ N * dist x y := by
    have h := hmax y (p x)
    have ht := mul_le_mul_of_nonneg_left (dist_triangle y x (z (p x))) hn.le
    rw [dist_comm y x, mul_add] at ht
    unfold f at h
    change v (p x) - N * dist x (z (p x)) - c y ≤ _
    linarith only [h, ht]
  have hcont : Continuous c := by
    refine Metric.continuous_iff.mpr fun x ε hε ↦
      ⟨ε / N, div_pos hε hn, fun y hy ↦ ?_⟩
    rw [lt_div_iff₀ hn, mul_comm] at hy
    rw [Real.dist_eq, abs_lt]
    have h := hdiff x y
    rw [dist_comm x y] at h
    exact ⟨by linarith only [hy, h], (hdiff y x).trans_lt hy⟩
  refine ⟨c, hcont, fun x ↦ ?_⟩
  have h : v x ≤ c (z x) := by simpa [f] using hmax (z x) x
  refine ⟨h, p (z x), ?_, sub_le_self _ (mul_nonneg hn.le dist_nonneg)⟩
  by_contra! hfar
  have hd := mul_le_mul_of_nonneg_left hfar hn.le
  unfold c f at h
  linarith only [h, hd, hN, (hbound x).1, (hbound (p (z x))).2]

end TopologyByExample.FixedPointIndex

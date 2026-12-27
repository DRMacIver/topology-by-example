/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.NormedSpace
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Module
import Mathlib.Tactic.Linarith

/-!
# Surjectivity from bounded approximate lifts

An approximate lift with a uniform relative error strictly below one
can be iterated on the residuals. The resulting series converges if the
domain is complete. In particular, bounded lifts on a dense subset of
the target suffice for surjectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Filter Topology Metric

namespace TopologyByExample.Banach

variable {𝕜 E F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F] (q : E →L[𝕜] F)

/-- A bounded approximate right inverse with error ratio less than one
implies surjectivity. No continuity of the lifts is assumed. -/
theorem surjective_of_approx_lifts {C ρ : ℝ} (hρ : ρ < 1)
    (h : ∀ y, ∃ x, ‖x‖ ≤ C * ‖y‖ ∧ ‖y - q x‖ ≤ ρ * ‖y‖) : Surjective q := by
  choose g hg he using h
  intro y
  let b (n : ℕ) := (fun z ↦ z - q (g z))^[n] y
  have hb (n : ℕ) : b (n + 1) = b n - q (g (b n)) := iterate_succ_apply' _ _ _
  have hs : Summable (fun n ↦ ‖b n‖) := by
    refine summable_of_ratio_norm_eventually_le hρ (Eventually.of_forall fun n ↦ ?_)
    rw [norm_norm, norm_norm, hb]
    exact he _
  have ht : Tendsto b atTop (𝓝 0) := tendsto_zero_iff_norm_tendsto_zero.mpr
    hs.tendsto_atTop_zero
  have hu : Summable (fun n ↦ g (b n)) :=
    .of_norm_bounded (hs.mul_left C) fun n ↦ hg _
  have hq := (q.hasSum hu.hasSum).tendsto_sum_nat
  have hf (n : ℕ) : q (g (b n)) = b n - b (n + 1) := by rw [hb, sub_sub_cancel]
  simp only [hf, Finset.sum_range_sub'] at hq
  exact ⟨_, (tendsto_nhds_unique hq (tendsto_const_nhds.sub ht)).trans (sub_zero y)⟩

/-- Bounded preimages on a dense subset suffice for surjectivity. -/
theorem surjective_of_dense_lifts {C : ℝ} (hC : 0 ≤ C) {D : Set F} (hd : Dense D)
    (h : ∀ y ∈ D, ∃ x, q x = y ∧ ‖x‖ ≤ C * ‖y‖) : Surjective q := by
  refine surjective_of_approx_lifts q (C := C * 2) (ρ := 1 / 2) (by norm_num) fun y ↦ ?_
  by_cases hy : y = 0
  · exact ⟨0, by simp [hy]⟩
  obtain ⟨z, hz, hd⟩ := Metric.mem_closure_iff.mp (hd y) _ (half_pos (norm_pos_iff.mpr hy))
  obtain ⟨x, rfl, hx⟩ := h z hz
  rw [dist_eq_norm] at hd
  refine ⟨x, hx.trans ?_, by linarith⟩
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left (by
    linarith [norm_nonneg y, norm_le_norm_add_norm_sub y (q x)]) hC

end TopologyByExample.Banach

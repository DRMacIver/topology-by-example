/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UniformSpace.UniformApproximation
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A geometric estimate for a sequence of homeomorphisms

Bound successive changes in both directions on a complete metric
space. The resulting uniform limits are mutually inverse, including
on a noncompact domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

variable {X : Type*} [MetricSpace X] [CompleteSpace X] {δ : ℝ}

private theorem geometric {F : ℕ → X → X}
    (hs : ∀ n x, dist (F n x) (F (n + 1) x) ≤ δ * (1 / 2 : ℝ) ^ n) :
    ∃ f : X → X, TendstoUniformly F f atTop ∧ ∀ x, dist (f x) (F 0 x) ≤ 2 * δ := by
  have h := half_lt_self (one_pos : (0 : ℝ) < 1)
  choose f hf using fun x ↦ cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric _ _ h (fun n ↦ hs n x))
  have hd (x) (n : ℕ) : dist (f x) (F n x) ≤ δ * (1 / 2 : ℝ) ^ n / (1 - 1 / 2) := by
    rw [dist_comm]
    exact dist_le_of_le_geometric_of_tendsto _ _ h (fun i ↦ hs i x) (hf x) n
  refine ⟨f, Metric.tendstoUniformly_iff.mpr ?_, fun x ↦ ?_⟩
  · have ht : Tendsto (fun n : ℕ ↦ δ * (1 / 2 : ℝ) ^ n / (1 - 1 / 2)) atTop (𝓝 0) := by
      simpa only [mul_zero, zero_div] using
        ((tendsto_const_nhds (x := δ)).mul
          (tendsto_pow_atTop_nhds_zero_of_lt_one (half_pos one_pos).le h)).div_const
            (1 - 1 / 2)
    intro ε hε
    filter_upwards [ht.eventually (gt_mem_nhds hε)] with n hn
    exact fun x ↦ (hd x n).trans_lt hn
  have he : δ / (1 - 1 / 2) = 2 * δ := (div_eq_iff (by norm_num)).mpr (by linarith)
  simpa only [pow_zero, mul_one, he] using hd x 0

/-- Construct a limiting homeomorphism under two-sided geometric bounds. -/
theorem homeo_limit (F : ℕ → X ≃ₜ X)
    (hs : ∀ n x, dist (F n x) (F (n + 1) x) ≤ δ * (1 / 2 : ℝ) ^ n)
    (hs' : ∀ n x, dist ((F n).symm x) ((F (n + 1)).symm x) ≤ δ * (1 / 2 : ℝ) ^ n) :
    ∃ H : X ≃ₜ X, (∀ x, Tendsto (fun n ↦ F n x) atTop (𝓝 (H x))) ∧
      (∀ x, Tendsto (fun n ↦ (F n).symm x) atTop (𝓝 (H.symm x))) ∧
      ∀ x, dist (H x) (F 0 x) ≤ 2 * δ := by
  obtain ⟨f, hf, hd⟩ := geometric (F := fun n ↦ F n) hs
  obtain ⟨g, hg, -⟩ := geometric (F := fun n ↦ (F n).symm) hs'
  have hfc := hf.continuous (Eventually.of_forall fun n ↦ (F n).continuous).frequently
  have hgc := hg.continuous (Eventually.of_forall fun n ↦ (F n).symm.continuous).frequently
  have hl (x) : g (f x) = x := by
    have ht := hg.tendsto_comp hgc.continuousAt (hf.tendsto_at x)
    simp only [Homeomorph.symm_apply_apply] at ht
    exact tendsto_nhds_unique ht tendsto_const_nhds
  have hr (x) : f (g x) = x := by
    have ht := hf.tendsto_comp hfc.continuousAt (hg.tendsto_at x)
    simp only [Homeomorph.apply_symm_apply] at ht
    exact tendsto_nhds_unique ht tendsto_const_nhds
  exact ⟨⟨⟨f, g, hl, hr⟩, hfc, hgc⟩, hf.tendsto_at, hg.tendsto_at, hd⟩

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

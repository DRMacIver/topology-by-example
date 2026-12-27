/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Branches

/-!
# Continuous limits of binary branches

Completeness gives the limit of the orbit points along each branch. The
closed translates retain that limit. Their diameters tend to zero, so the
limit map is continuous in the product topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

namespace Tree

variable {G X : Type*} [Group G] [MetricSpace X] [MulAction G X]
  {p : Pair G X} {C : Cover G X} (T : Tree p C)

/-- Orbit points along a binary branch. -/
def approximation (x : ℕ → Bool) (n : ℕ) : X := T.word x n • p.x

private theorem radius_small {ε : ℝ} (hε : 0 < ε) : ∃ n : ℕ, 1 / ((n : ℝ) + 1) < ε :=
  (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε)).exists

theorem approximation_cauchy (x : ℕ → Bool) : CauchySeq (T.approximation x) := by
  apply Metric.cauchySeq_iff'.mpr
  intro ε hε
  obtain ⟨n, hn⟩ := radius_small hε
  refine ⟨n + 1, fun m hm ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := T.nested x hm (mem_of_mem_nhds (T.L m).nh)
  rw [approximation, approximation, ← he]
  exact ((T.step n).small _ (T.word_mem x _) _ hz _ (mem_of_mem_nhds (T.L _).nh)).trans hn

variable [CompleteSpace X]

/-- Limit of the orbit points along a branch. -/
def point (x : ℕ → Bool) : X :=
  (cauchySeq_tendsto_of_complete (T.approximation_cauchy x)).choose

theorem tendsto_point (x : ℕ → Bool) : Tendsto (T.approximation x) atTop (𝓝 (T.point x)) :=
  (cauchySeq_tendsto_of_complete (T.approximation_cauchy x)).choose_spec

variable [ContinuousConstSMul G X]

/-- The limit belongs to every closed translate along the branch. -/
theorem point_mem (x : ℕ → Bool) (n : ℕ) :
    ∃ z ∈ (T.L n).U, T.word x n • z = T.point x := by
  have hc := isClosedMap_smul (T.word x n) _ (T.L n).closed
  apply hc.mem_of_tendsto (T.tendsto_point x)
  filter_upwards [eventually_ge_atTop n] with m hm
  exact T.nested x hm (mem_of_mem_nhds (T.L m).nh)

theorem continuous_point : Continuous T.point := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply Metric.continuousAt_iff'.mpr
  intro ε hε
  obtain ⟨n, hn⟩ := radius_small hε
  let q (y : ℕ → Bool) := fun i : Fin (n + 1) ↦ y i
  have hq : Continuous q := continuous_pi fun i ↦ continuous_apply i.val
  have ho := (isOpen_discrete {q x}).preimage hq
  filter_upwards [ho.mem_nhds (show x ∈ q ⁻¹' {q x} from rfl)] with y hy
  have he : T.word y (n + 1) = T.word x (n + 1) :=
    T.word_prefix fun i hi ↦ congrFun (show q y = q x from hy) ⟨i, hi⟩
  obtain ⟨z, hz, hez⟩ := T.point_mem y (n + 1)
  obtain ⟨w, hw, hew⟩ := T.point_mem x (n + 1)
  rw [← hez, ← hew, he]
  exact ((T.step n).small _ (T.word_mem x _) _ hz _ hw).trans hn

end Tree

end TopologyByExample.GlimmEffros

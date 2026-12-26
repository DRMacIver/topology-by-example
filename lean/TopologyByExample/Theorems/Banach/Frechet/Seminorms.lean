/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Completion
public import Mathlib.Analysis.LocallyConvex.AbsConvexOpen
import Mathlib.Topology.Algebra.Group.Neighborhood
import Mathlib.Topology.UniformSpace.CompleteSeparated

/-!
# Increasing defining seminorms and the closed diagonal embedding

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Banach.Frechet

variable {X : Type*} [AddCommGroup X] [Module ℝ X]

section Topological

variable [TopologicalSpace X]

/-- The unit balls are cofinal among the neighbourhoods of zero. -/
def CofinalBalls (p : ℕ → Seminorm ℝ X) : Prop :=
  ∀ U ∈ 𝓝 (0 : X), ∃ n, (p n).ball 0 1 ⊆ U

theorem CofinalBalls.shift {p : ℕ → Seminorm ℝ X} (h : CofinalBalls p)
    (hm : Monotone p) (k : ℕ) : CofinalBalls fun n ↦ p (k + n) := by
  intro U hu
  obtain ⟨n, hn⟩ := h U hu
  exact ⟨n, (Seminorm.ball_antitone (hm (Nat.le_add_left n k))).trans hn⟩

variable [IsTopologicalAddGroup X]

theorem exists_seminorms (X : Type*) [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
    [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [FirstCountableTopology X]
    [LocallyConvexSpace ℝ X] :
    ∃ p : ℕ → Seminorm ℝ X, (∀ n, Continuous (p n)) ∧ Monotone p ∧ CofinalBalls p := by
  obtain ⟨q, hq, hb⟩ := (PolynormableSpace.hasBasis_zero_ball ℝ X).exists_antitone_subbasis
  let p (n : ℕ) := (Finset.range (n + 1)).sup q
  refine ⟨p, fun n ↦ Seminorm.continuous_finsetSup fun i _ ↦ hq i,
    fun m n h ↦ Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)), fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb.mem_iff.mp hu
  have hle : q n ≤ p n :=
    Finset.le_sup (f := q) (Finset.mem_range.mpr (Nat.lt_succ_self n))
  exact ⟨n, (Seminorm.ball_antitone hle).trans hn⟩

theorem inducing_project {p : ℕ → Seminorm ℝ X} (hc : ∀ n, Continuous (p n))
    (hb : CofinalBalls p) : IsInducing (fun x n ↦ project (p n) x) := by
  let j := LinearMap.pi (fun n ↦ project (p n))
  have hj : Continuous j := continuous_pi fun n ↦ continuous_project (hc n)
  change IsInducing j
  rw [IsTopologicalAddGroup.isInducing_iff_nhds_zero]
  refine le_antisymm (tendsto_iff_comap.mp (by simpa using hj.tendsto 0)) ?_
  intro U hu
  obtain ⟨n, hn⟩ := hb U hu
  have h : (fun z : ∀ i, Level (p i) ↦ z n) ⁻¹' Metric.ball 0 1 ∈ 𝓝 0 :=
    (continuous_apply n).continuousAt (Metric.ball_mem_nhds _ zero_lt_one)
  refine mem_comap.mpr ⟨_, h, fun x hx ↦ hn ?_⟩
  change project (p n) x ∈ Metric.ball 0 1 at hx
  rwa [Metric.mem_ball, dist_zero_right, norm_project, ← Seminorm.mem_ball_zero] at hx

end Topological

/-- A complete Hausdorff space is closed in the product of the Banach
spaces for any family of continuous seminorms with cofinal unit balls. -/
theorem closedEmbedding_project [UniformSpace X] [IsUniformAddGroup X] [T2Space X]
    [CompleteSpace X] {p : ℕ → Seminorm ℝ X} (hc : ∀ n, Continuous (p n))
    (hb : CofinalBalls p) : IsClosedEmbedding (fun x n ↦ project (p n) x) := by
  let j := LinearMap.pi (fun n ↦ project (p n))
  have hj : IsInducing j := inducing_project hc hb
  exact (AddMonoidHom.isUniformInducing_of_isInducing hj).isUniformEmbedding.isClosedEmbedding

end TopologyByExample.Banach.Frechet

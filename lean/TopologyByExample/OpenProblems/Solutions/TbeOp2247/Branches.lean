/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2247.Scale
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Limits along nested branches of witness balls

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanBranches : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

/-- Cluster points of centers at arbitrarily late levels, in the original space. -/
@[expose] def survivors (e : X ≃ₜ Y) (B : ℕ → Finset (X × ℝ)) : Set Y :=
  ⋂ k : ℕ, closure {y | ∃ n ≥ k, ∃ b ∈ B n, e b.1 = y}

/-- The cluster set is closed. -/
theorem closed_survivors (e : X ≃ₜ Y) (B : ℕ → Finset (X × ℝ)) :
    IsClosed (survivors e B) := isClosed_iInter fun _ ↦ isClosed_closure

private theorem branch_cauchy (p : ℕ → X × ℝ) (hp : ∀ j, 0 < (p j).2)
    (hsub : ∀ j, ball (p (j + 1)).1 (p (j + 1)).2 ⊆ ball (p j).1 (p j).2)
    (hhalf : ∀ j, ¬ (ball (p j).1 (p j).2).Subsingleton → (p (j + 1)).2 ≤ (p j).2 / 2) :
    CauchySeq (fun j ↦ (p j).1) := by
  classical
  have anti : Antitone fun j ↦ ball (p j).1 (p j).2 := antitone_nat_of_succ_le hsub
  by_cases hs : ∃ j, (ball (p j).1 (p j).2).Subsingleton
  · obtain ⟨j, hj⟩ := hs
    apply Filter.Tendsto.cauchySeq (x := (p j).1)
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop j] with k hk
    exact hj (mem_ball_self (hp j)) (anti hk (mem_ball_self (hp k)))
  rw [not_exists] at hs
  have bound (j : ℕ) : (p j).2 ≤ (p 0).2 * (1 / 2 : ℝ) ^ j := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [pow_succ]
      linarith [hhalf j (hs j)]
  apply cauchySeq_of_le_geometric (1 / 2 : ℝ) (p 0).2 (by norm_num)
  intro j
  rw [dist_comm]
  exact (mem_ball.mp (hsub j (mem_ball_self (hp _)))).le.trans (bound j)

/-- Every starting ball retains a point in the cluster set when nonsingleton radii halve. -/
theorem branch_survives [CompleteSpace X] (e : X ≃ₜ Y) (B : ℕ → Finset (X × ℝ))
    (pos : ∀ n, ∀ b ∈ B n, 0 < b.2)
    (succ : ∀ n, ∀ b ∈ B n, ∃ c ∈ B (n + 1), ball c.1 c.2 ⊆ ball b.1 b.2)
    (half : ∀ n, ∀ b ∈ B n, ¬ (ball b.1 b.2).Subsingleton → ∀ c ∈ B (n + 1), c.2 ≤ b.2 / 2)
    (n : ℕ) (b : X × ℝ) (hb : b ∈ B n) :
    ∃ x ∈ closure (ball b.1 b.2), e x ∈ survivors e B := by
  classical
  choose next hn hsub using succ
  let path (j : ℕ) : ↥(B (n + j)) := Nat.rec (motive := fun k ↦ ↥(B (n + k)))
    ⟨b, hb⟩ (fun k a ↦ ⟨next _ _ a.property, hn _ _ a.property⟩) j
  let p (j : ℕ) := (path j).val
  have hp (j : ℕ) : p j ∈ B (n + j) := (path j).property
  have nested (j : ℕ) : ball (p (j + 1)).1 (p (j + 1)).2 ⊆ ball (p j).1 (p j).2 :=
    hsub _ _ (hp j)
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (branch_cauchy p
    (fun j ↦ pos _ _ (hp j)) nested (fun j h ↦ half _ _ (hp j) h _ (hp (j + 1))))
  have anti : Antitone fun j ↦ ball (p j).1 (p j).2 := antitone_nat_of_succ_le nested
  refine ⟨x, mem_closure_of_tendsto hx (Eventually.of_forall fun j ↦ ?_), ?_⟩
  · exact anti (Nat.zero_le j) (mem_ball_self (pos _ _ (hp j)))
  · refine mem_iInter.mpr fun k ↦ mem_closure_of_tendsto (e.continuous.continuousAt.tendsto.comp hx)
      ?_
    filter_upwards [eventually_ge_atTop k] with j hj
    exact ⟨n + j, by omega, p j, hp j, rfl⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247


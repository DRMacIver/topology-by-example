/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2247.Branches

/-!
# A stationary winning tactic for the Wijsman hyperspace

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
local instance instWijsmanGame : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

private def tactic (e : X ≃ₜ Y) (A : VietorisHyperspace Y) (U : Set (VietorisHyperspace Y)) :
    Set (VietorisHyperspace Y) := by
  classical exact if h : IsOpen U ∧ A ∈ U then (reply e h.1 h.2).answer else ∅

/-- A compatible complete metric supplies a stationary strong Choquet tactic. -/
theorem winning [CompleteSpace X] (e : X ≃ₜ Y) :
    @IsStronglyAlphaFavorable (VietorisHyperspace Y) (wijsmanTopology Y) := by
  classical
  refine ⟨tactic e, fun A U ho ha ↦ ?_, fun A U hU hh ↦ ?_⟩
  · simpa [tactic, ho, ha] using (reply e ho ha).legal
  let f (n : ℕ) := reply e (hU n).1 (hU n).2
  let B (n : ℕ) := (f n).balls
  have act (n : ℕ) : tactic e (A n) (U n) = (f n).answer := by
    simp [tactic, hU n, f]
  have step (n : ℕ) : U (n + 1) ⊆ (f n).answer := act n ▸ hh n
  have anti : Antitone U := antitone_nat_of_succ_le fun n ↦ (step n).trans (f n).legal.2.2
  have hits (n : ℕ) (b : X × ℝ) (hb : b ∈ B n) :
      ∀ F ∈ U (n + 1), Hits e F (ball b.1 b.2) := fun F h ↦ (f n).hits F (step n h) b hb
  have survive := branch_survives e B (fun n b hb ↦ ((f n).small b hb).2.1)
    (fun n b hb ↦ (f (n + 1)).forces _ fun F h ↦ hits n b hb F ((f (n + 1)).legal.2.2 h))
    (fun n b hb hn c hc ↦ reply_small e (hU _).1 (hU _).2 b (hits n b hb) hn hc)
  obtain ⟨b₀, hb₀⟩ := (f 0).inhabited
  obtain ⟨x₀, -, hx₀⟩ := survive 0 b₀ hb₀
  let F : VietorisHyperspace Y := ⟨survivors e B, closed_survivors e B, e x₀, hx₀⟩
  have win (n : ℕ) : F ∈ U n := by
    apply (f n).capture F _ (survive n)
    intro y hy
    apply closure_minimal _ (f n).closed_safe (mem_iInter.mp hy (n + 1))
    rintro _ ⟨m, hm, b, hb, rfl⟩
    exact (f n).inside (A m) (step n (anti hm (hU m).2)) ((f m).small b hb).1
  exact ⟨F, mem_iInter.mpr fun n ↦ hh n (win (n + 1))⟩

/-- The stationary tactic works for every original compatible metric. -/
theorem all_metrics : CaoCompletelyMetrizableWijsmanStronglyAlphaFavorable := by
  intro Y d h
  exact @winning Y Y (completelyMetrizableMetric Y) d (complete_completelyMetrizableMetric Y)
    (Homeomorph.refl Y)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247


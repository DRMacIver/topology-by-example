/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinTasks
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# A complete metric for the sequence of tasks

Interleave the requirements, shrinking every parameter neighbourhood to force convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {m : Mode} {A : Set (V × V)}

theorem Advance.trans {s t u : Stage m A} (hs : Advance s t) (ht : Advance t u) :
    Advance s u :=
  ⟨hs.1.trans ht.1, ht.2.trans hs.2⟩

theorem task_limit (s₀ : Stage m A) (E : ℕ → Set Motion) (he : ∀ n, Task m A (E n)) :
    ∃ (s : ℕ → Stage m A) (f : Motion),
      Advance s₀ (s 0) ∧ (∀ i j, i ≤ j → Advance (s i) (s j)) ∧
      (∀ n, Secures (s n) (E n)) ∧ Tendsto (fun n ↦ (s n).f) atTop (𝓝 f) := by
  let := upgradeIsCompletelyMetrizable Motion
  let r := fun n : ℕ ↦ 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  choose step spec using fun n s ↦ advance_task s (he n)
    (fun g ↦ Metric.ball g (r n)) (fun _ ↦ Metric.ball_mem_nhds _ (hr n))
  let s : ℕ → Stage m A := Nat.rec (step 0 s₀) fun n t ↦ step (n + 1) t
  have hs (n : ℕ) : Advance (s n) (s (n + 1)) := (spec _ _).1
  have hm (i j) (hij : i ≤ j) : Advance (s i) (s j) := by
    induction hij with
    | refl => exact ⟨Finset.Subset.refl _, subset_rfl⟩
    | step _ ih => exact ih.trans (hs _)
  have hp (n : ℕ) : Secures (s n) (E n) ∧ (s n).U ⊆ Metric.ball (s n).f (r n) := by
    cases n with
    | zero => exact (spec 0 s₀).2
    | succ n => exact (spec (n + 1) (s n)).2
  have hc : CauchySeq (fun n ↦ (s n).f) := by
    apply cauchySeq_of_le_tendsto_0' r _ tendsto_one_div_add_atTop_nhds_zero_nat
    intro i j hij
    rw [dist_comm]
    exact (Metric.mem_ball.mp ((hp i).2 ((hm i j hij).2 (s j).room.mem))).le
  obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete hc
  exact ⟨s, f, (spec 0 s₀).1, hm, fun n ↦ (hp n).1, hf⟩

end TopologyByExample.VerticalBernstein

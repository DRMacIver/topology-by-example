/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphFrozen
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# Controlling convergence in the open space of drafts

The draft space is open in a Banach space. Use a complete compatible
metric there, shrinking neighbourhoods to force convergence without
reaching the boundary of that open space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

/-- Shrinking neighbourhoods forcing convergence of every sequence
that stays in the previous neighbourhoods. -/
structure Control (X : Type) [TopologicalSpace X] where
  /-- The neighbourhood prescribed at each stage. -/
  sets : ℕ → X → Set X
  near : ∀ n x, sets n x ∈ 𝓝 x
  limit : ∀ u : ℕ → X, (∀ n m, n ≤ m → u m ∈ sets n (u n)) →
    ∃ x, Tendsto u atTop (𝓝 x)

theorem control_exists (X : Type) [TopologicalSpace X] [IsCompletelyMetrizableSpace X] :
    Nonempty (Control X) := by
  let := upgradeIsCompletelyMetrizable X
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  refine ⟨⟨fun n x ↦ Metric.ball x (r n), fun n _ ↦ Metric.ball_mem_nhds _ (hr n), ?_⟩⟩
  intro u hu
  apply cauchySeq_tendsto_of_complete
  apply cauchySeq_of_le_tendsto_0' r _ tendsto_one_div_add_atTop_nhds_zero_nat
  intro n m hnm
  rw [dist_comm]
  exact (Metric.mem_ball.mp (hu n m hnm)).le

/-- A fixed choice of shrinking neighbourhoods for drafts. -/
noncomputable def control : Control Draft := by
  have : IsCompletelyMetrizableSpace Draft := Metric.isOpen_ball.isCompletelyMetrizableSpace
  exact (control_exists Draft).some

end TopologyByExample.JonesGraph

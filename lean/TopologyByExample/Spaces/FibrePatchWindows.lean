/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchExceptions
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Analysis.Real.Cardinality

/-!
# Closed label neighbourhoods for regular labels

At a regular label space the countable metrizable model permits
clopen balls. For arbitrary labels singletons suffice for the
closed refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace Metric Cardinal

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y] [T2Space Y]

theorem closed_label (y : Y) (n : ℕ) :
    ∃ V : Set Y, y ∈ V ∧ V ⊆ base y n ∧ IsClosed V ∧ (RegularSpace Y → IsOpen V) := by
  by_cases h : RegularSpace Y
  · let := metrizableSpaceMetric Y
    obtain ⟨ε, he, hh⟩ := Metric.mem_nhds_iff.mp ((base_open _ _).mem_nhds (base_mem y n))
    have hu : ¬(Ioo (0 : ℝ) ε).Countable :=
      fun hc ↦ aleph0_lt_continuum.not_ge ((mk_Ioo_real he).symm.trans_le hc.le_aleph0)
    obtain ⟨r, hr, hn⟩ := outside hu (countable_range fun x : Y ↦ dist x y)
    refine ⟨closedBall y r, mem_closedBall_self hr.1.le,
      (closedBall_subset_ball hr.2).trans hh, isClosed_closedBall, fun _ ↦ ?_⟩
    have he' : closedBall y r = ball y r := by
      ext x
      exact ⟨fun hx ↦ lt_of_le_of_ne (mem_closedBall.mp hx) (fun e ↦ hn ⟨x, e⟩),
        fun hx ↦ (mem_ball.mp hx).le⟩
    exact he' ▸ isOpen_ball
  exact ⟨{y}, rfl, singleton_subset_iff.mpr (base_mem _ _), isClosed_singleton,
    fun e ↦ (h e).elim⟩

end TopologyByExample.FibrePatches

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A constant expansive map for Pearl H16

Issue 46 points out that on a two-point metric space the distance test in the catalogue
statement can be restricted to equal points. This is also the example behind the
TBE-OP-4340 solution. Here we use the induced metric from the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.PearlExpansiveSurjectivity

/-- TBE-OP-4341. With the minimum nonzero distance as threshold, a constant map qualifies. -/
public theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH16CountablyCompactUniformExpansiveSurj := by
  intro h
  let e : Bool → ℝ := fun b ↦ if b then 1 else 0
  let m : MetricSpace Bool := MetricSpace.induced e (by
    intro a b
    cases a <;> cases b <;> simp [e]) inferInstance
  let _ : TopologicalSpace Bool := m.toUniformSpace.toTopologicalSpace
  let _ : UniformSpace Bool := m.toUniformSpace
  have hsurj := @h Bool m.toUniformSpace {dist} (fun _ ↦ false) (dist true false)
    inferInstance inferInstance
    (dist_pos.mpr (by decide)) continuous_const ?_ ?_ ?_
  · obtain ⟨b, hb⟩ := hsurj true
    contradiction
  · rintro p rfl
    exact ⟨dist_self, fun _ _ ↦ dist_nonneg, dist_comm, dist_triangle⟩
  · intro E
    refine (Metric.uniformity_basis_dist (α := Bool)).mem_iff.trans ?_
    constructor
    · rintro ⟨δ, hδ, hE⟩
      exact ⟨{dist}, δ, hδ, by simp, fun q hq ↦ hE (hq dist (by simp))⟩
    · rintro ⟨F, δ, hδ, hF, hE⟩
      refine ⟨δ, hδ, fun q hq ↦ hE fun p hp ↦ ?_⟩
      obtain rfl : p = dist := hF p hp
      exact hq
  · rintro p rfl x y hxy
    cases x <;> cases y <;> simp_all [dist_comm false true]

end TopologyByExample.OpenProblems.Resolved.PearlExpansiveSurjectivity

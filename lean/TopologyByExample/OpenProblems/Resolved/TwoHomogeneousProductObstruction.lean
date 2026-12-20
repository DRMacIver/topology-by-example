/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A factor obstructing two-homogeneity of every nonempty product

We formalize the example recorded in issue 46. Any product with two copies
of the line has two distinct points on a common line. Their images under a
homeomorphism must have the same discrete coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TwoHomogeneousProductObstruction

/-- TBE-OP-4306 fails with the factor consisting of two copies of the real line. -/
theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH37TychonoffProductFactorTwoHomogeneous := by
  intro h
  obtain ⟨X, t, ⟨x⟩, _, hh⟩ := h (ℝ × Bool) inferInstance
  let f : ℝ → X × ℝ × Bool := fun r ↦ (x, r, false)
  obtain ⟨e, h₀, h₁⟩ := hh (f 0) (f 1) (f 0) (x, 0, true) (by simp [f]) (by simp [f])
  have hc : Continuous (fun r ↦ (e (f r)).2.2) := by unfold f; fun_prop
  have he := hc.isConst_of_preconnectedSpace 0 1
  change (e (f 0)).2.2 = (e (f 1)).2.2 at he
  rw [h₀, h₁] at he
  contradiction

end TopologyByExample.OpenProblems.Resolved.TwoHomogeneousProductObstruction

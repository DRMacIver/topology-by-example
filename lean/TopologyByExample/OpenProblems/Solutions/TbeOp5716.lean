/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# TBE-OP-5716: the countable power of the reals is not uniquely homogeneous

We prove `¬ FrontierMined.PartialMatchRealPowerHasUniquelyHomogeneous`. A uniquely homogeneous
space has exactly one homeomorphism sending a given point to a given point; in `ℕ → ℝ` both the
identity and the negation `x ↦ -x` fix the zero sequence, and they differ.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5716

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5716 fails: `ℕ → ℝ` is not uniquely homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealPowerHasUniquelyHomogeneous := by
  intro h
  obtain ⟨k, -, hk⟩ := h.out (0 : ℕ → ℝ) 0
  have h1 := hk (Homeomorph.refl _) rfl
  have h2 := hk (Homeomorph.neg (ℕ → ℝ)) (by simp)
  have h3 := congrArg (fun f : (ℕ → ℝ) ≃ₜ (ℕ → ℝ) ↦ f (fun _ ↦ 1) 0) (h2.trans h1.symm)
  norm_num at h3

end TopologyByExample.OpenProblems.Solutions.TbeOp5716

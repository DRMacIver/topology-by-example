/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemReflection
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# A square counterexample to point-countable basis reflection

The whole ladder space has no point-countable basis. Its subspaces
of size at most ℵ₁ are metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.LadderSystemSolution

open LadderSystems SetTheoreticFlagship

/-- The negative consistency direction of TBE-OP-0976. -/
theorem op0976 (h : SquareSequence.SquareOmegaOne) :
    ¬ BaloghPointCountableBaseReflection := by
  obtain ⟨S, L, _, _, _, hsmall, hn⟩ := square_reflection_failure h
  intro hr
  exact hn (hr (L.system id).Space inferInstance inferInstance inferInstance
    fun _ hy ↦ hsmall.pointCountable hy)

end TopologyByExample.OpenProblems.Resolved.LadderSystemSolution

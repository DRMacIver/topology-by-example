/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.Sweep29BSober

/-!
# Sobriety of hyperconnected T₁ spaces

The whole space, when nonempty, must have a generic point. The T₁ axiom
forces the space to consist of this point alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A hyperconnected sober T₁ space has at most one point. -/
theorem subsingleton_of_hyperconnected_t1_sober {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] [T1Space X] [SoberSpace X] : Subsingleton X := by
  rcases subsingleton_or_nontrivial X with h | h
  · exact h
  · exact (OpenProblems.Solutions.Sweep29BSober.not_soberSpace_of_preirreducibleSpace
      (X := X) inferInstance).elim

end TopologyByExample

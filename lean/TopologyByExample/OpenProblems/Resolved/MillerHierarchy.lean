/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSum
import TopologyByExample.OpenProblems.Resolved.MillerUpper
import TopologyByExample.OpenProblems.Resolved.MillerLower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A counterexample to finite stabilization for rings of sets

For each finite height the leaf tests, with meagre errors allowed, generate
exactly the sets with the Baire property in finitely many steps. Recognizing
the root colour requires arbitrarily many steps as the height grows.

In the ordinal sum, meeting a component forces every earlier component to
be full. This leaves at most one slice to generate. Each individual set
therefore has finite rank, even though there is no uniform finite bound.
The ordinal sum uses Miller's hypothesis of closure under finite unions
and intersections. It need not be closed under complements.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Miller

/-- Negative answer to Miller's Question 4.4, TBE-OP-0572. -/
public theorem disproved :
    ¬ PorterWoodsMonkSetTheory.AbstractBorelRingUnionStabilizesAtFiniteLevel := by
  apply miller_sum (X := Tree)
  intro n
  obtain ⟨m, hm⟩ := upper (n + 1)
  refine ⟨R (n + 1), algebra_R _, m, ?_, ?_, root false, ?_, lower n⟩
  · rw [hm]
    constructor
    · exact isOpen_empty.baireMeasurableSet
    · intro A h
      exact BaireMeasurableSet.compl h
    · intro A B h k
      exact BaireMeasurableSet.union h k
    · intro A B h k
      exact BaireMeasurableSet.inter h k
  · rw [hm]
    exact fun f hf ↦ BaireMeasurableSet.iUnion hf
  · rw [hm]
    exact (clopen_root false).isOpen.baireMeasurableSet

assert_standard_axioms disproved

end TopologyByExample.OpenProblems.Resolved.Miller

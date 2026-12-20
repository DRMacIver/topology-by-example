/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSum
import TopologyByExample.Theorems.MillerHierarchy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A counterexample to finite stabilization for rings of sets

The explicit ring and its strict hierarchy are in the main library.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was refactored by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.Miller

/-- Negative answer to Miller's Question 4.4, TBE-OP-0572. -/
public theorem disproved :
    ¬ PorterWoodsMonkSetTheory.AbstractBorelRingUnionStabilizesAtFiniteLevel :=
  of_counterexample TopologyByExample.Miller.exampleRing_counterexample

assert_standard_axioms disproved

end TopologyByExample.OpenProblems.Resolved.Miller

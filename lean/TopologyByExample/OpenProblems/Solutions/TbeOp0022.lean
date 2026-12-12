/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0022.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp0023

/-!
# Refutation of the topological Vaught conjecture

The permutation action refuting the dichotomy for the infinite symmetric group also
refutes the dichotomy for general Polish group actions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0022

/-- Some continuous Polish group action has uncountably many orbits but admits no
continuous Cantor family of pairwise inequivalent points. -/
theorem not_vaught : ¬ TopologicalVaughtConjecture :=
  fun h => Op0023.not_vaught (vaught_sInfinity_of_vaught h)

end TopologyByExample.TierS.Op0022

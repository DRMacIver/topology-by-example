/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0036.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp0022

/-!
# Refutation of Solecki's formulation of the topological Vaught conjecture

A Borel reduction of Cantor equality to the orbit relation would give a continuous Cantor
family of pairwise distinct orbits for the action refuting the topological Vaught conjecture.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.TierS.Op0036

/-- A continuous action of a Polish group on a Polish space can have uncountably many
orbits without admitting a Borel reduction of Cantor equality to its orbit relation. -/
theorem not_vaught : ¬ SoleckiTopologicalVaughtConjecture :=
  fun h => Op0022.not_vaught (vaught_of_solecki h)

end TopologyByExample.TierS.Op0036

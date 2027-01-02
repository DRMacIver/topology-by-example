/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.GraphSums

/-!
# The sum of uniquely homogeneous graphs with any number of reflections

We take the topological sum of the uniquely homogeneous graphs with `n` reflected coordinates over
the field with three elements, one for each natural number `n`. The pieces are connected and
pairwise not homeomorphic, and their homeomorphism groups have exponent six. So the homeomorphism
group of the sum has exponent six as well, and the orbits are the pieces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ReflectedSums

open SharpGraphs FrontierMined

/-- **TBE-OP-11545**: some metrizable space has infinitely many orbits, which are all open, and its
homeomorphism group is torsion. -/
theorem op11545 : HomeomorphismObstructionRowMUA11545 := by
  have := ReflectedGraphSum.metrizableSpace ℕ
  exact ⟨ReflectedGraphSum ℕ, inferInstance, inferInstance, ReflectedGraphSum.torsion ℕ,
    ReflectedGraphSum.not_finitelyManyOrbits ℕ, ReflectedGraphSum.openOrbits ℕ, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.ReflectedSums

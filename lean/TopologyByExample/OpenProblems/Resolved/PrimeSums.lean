/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.GraphSums

/-!
# The sum of uniquely homogeneous graphs over all prime exponents

We take the topological sum of uniquely homogeneous graphs `A p` of exponent `p`, one for each prime
number `p`. The pieces are connected and pairwise not homeomorphic, so the homeomorphism group is
the product of the groups of the pieces. It is abelian and not periodic, the orbits are the pieces,
and the sum is not countable dense homogeneous because the pieces are not.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.PrimeSums

open SharpGraphs FrontierMined

/-- **TBE-OP-11555**: some Hausdorff space has infinitely many orbits, which are all open, it is
not countable dense homogeneous, and its homeomorphism group is abelian and not torsion. -/
theorem op11555 : HomeomorphismObstructionRowMUA11555 := by
  have := PrimeGraphSum.metrizableSpace ℕ
  exact ⟨PrimeGraphSum ℕ, inferInstance, inferInstance, PrimeGraphSum.abelian ℕ,
    PrimeGraphSum.not_torsion ℕ, PrimeGraphSum.not_finitelyManyOrbits ℕ,
    PrimeGraphSum.openOrbits ℕ, PrimeGraphSum.not_cdh ℕ, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.PrimeSums

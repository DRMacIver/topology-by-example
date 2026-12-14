/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.DyadicL2Group

/-!
# A countable dense homogeneous Polish group without strong local homogeneity

Use the dyadic subgroup of ℓ², whose nth coordinate is an integer multiple of 2⁻ⁿ
(`TopologyByExample.DyadicL2Group`). This separable group is countable dense homogeneous
and fails to be zero-dimensional. Its inclusion into Erdős space separates distinct points
by clopen sets. Strong local homogeneity would then give a clopen basis.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4926

/-- TBE-OP-4926 fails even for separable completely metrizable abelian groups. -/
public theorem disproved : ¬ FrontierMined.ImplicationT0CdhGroupStronglyLocallyHomogeneous :=
  fun h ↦ DyadicL2Group.not_stronglyLocallyHomogeneous
    (h DyadicL2Group inferInstance DyadicL2Group.countableDenseHomogeneous
      DyadicL2Group.admitsTopologicalGroupStructure)

end TopologyByExample.OpenProblems.Solutions.TbeOp4926

/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import all TopologyByExample.OpenProblems.Solutions.TbeOp5369
import TopologyByExample.Theorems.ClopenLocalHomogeneity
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# A countable dense homogeneous Polish group without strong local homogeneity

Use the dyadic subgroup of ℓ² from Lucas Wiman's solution of TBE-OP-5369. Its nth
coordinate is an integer multiple of 2⁻ⁿ. This separable group is countable dense
homogeneous and fails to be zero-dimensional. Its inclusion into Erdős space separates
distinct points by clopen sets. Strong local homogeneity would then give a clopen basis.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4926

open TbeOp5369

/-- TBE-OP-4926 fails even for separable completely metrizable abelian groups. -/
public theorem disproved : ¬ FrontierMined.ImplicationT0CdhGroupStronglyLocallyHomogeneous := by
  intro h
  have : TotallySeparatedSpace DyadicL2Group := by
    apply totallySeparatedSpace_iff_exists_isClopen.mpr
    intro x y hne
    obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated
      (DyadicL2Group.isometry_toErdos.injective.ne hne)
    exact ⟨DyadicL2Group.toErdos ⁻¹' U, hu.preimage DyadicL2Group.isometry_toErdos.continuous,
      hx, hy⟩
  have : StronglyLocallyHomogeneousSpace DyadicL2Group :=
    h DyadicL2Group inferInstance DyadicL2Group.countableDenseHomogeneous
      PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
  exact DyadicL2Group.not_zeroDimensional HomeoGroups.slh_totallySeparated_zeroDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp4926

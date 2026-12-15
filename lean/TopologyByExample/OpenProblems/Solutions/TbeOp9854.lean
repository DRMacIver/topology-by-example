/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.UniformConeFixedPoint
public import TopologyByExample.Spaces.RoyLattice
import TopologyByExample.Theorems.UniformConeTransfers
import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.SeparationVariants

/-!
# An Urysohn space with the fixed-point property, not functionally Hausdorff (TBE-OP-9854)

Roy's lattice space is countable, Urysohn and connected with more than one point. Being countable
and Hausdorff it has no nonconstant paths, so the uniform-height cone over it has the fixed-point
property (`TopologyByExample.UniformCone.fixedPointProperty`). The cone over an Urysohn space
is Urysohn. Being countable and connected, Roy's lattice space is not functionally Hausdorff, and
neither is the cone, which contains a copy of it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9854

open UniformCone

/-- Roy's lattice space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_roy : ¬ FunctionallyHausdorffSpace RoyLattice.Space := by
  intro h
  have := totallySeparatedSpace_of_countable (X := RoyLattice.Space)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne RoyLattice.Space
  exact hxy ((isPreconnected_univ (α := RoyLattice.Space)).subsingleton (mem_univ x) (mem_univ y))

/-- Roy's lattice space has no nonconstant paths. -/
theorem totallyPathDisconnectedSpace_roy : TotallyPathDisconnectedSpace RoyLattice.Space :=
  totallyPathDisconnectedSpace_of_mk_lt_continuum (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- The cone over Roy's lattice space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_cone :
    ¬ FunctionallyHausdorffSpace (UniformCone RoyLattice.Space) := by
  intro h
  exact not_functionallyHausdorffSpace_roy
    (FunctionallyHausdorffSpace.of_injective_continuous isEmbedding_base.injective continuous_base)

/-- `TBE-OP-9854` has a positive answer, witnessed by the cone over Roy's lattice space. -/
theorem curated100Frontier9854 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9854 := by
  have := totallyPathDisconnectedSpace_roy
  exact ⟨UniformCone RoyLattice.Space, inferInstance, UniformCone.fixedPointProperty,
    UniformCone.t25Space, not_functionallyHausdorffSpace_cone⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9854

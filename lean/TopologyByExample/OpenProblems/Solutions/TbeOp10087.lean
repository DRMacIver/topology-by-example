/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.UniformConeFixedPoint
public import TopologyByExample.Spaces.GolombSpace
import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.SeparationVariants

/-!
# A Hausdorff space with the fixed-point property, not functionally Hausdorff (TBE-OP-10087)

The Golomb space is countable, Hausdorff and connected with more than one point. Being countable
and Hausdorff it has no nonconstant paths, and being connected it is not functionally Hausdorff.
The cone over it is Hausdorff, has the fixed-point property, and is not functionally Hausdorff
because it contains a copy of the Golomb space.

The fixed-point property of the cone is
`TopologyByExample.UniformCone.fixedPointProperty`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

open TopologyByExample.UniformCone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10087

/-- The Golomb space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_golomb : ¬ FunctionallyHausdorffSpace GolombSpace := by
  intro h
  have := totallySeparatedSpace_of_countable (X := GolombSpace)
  have hs := (isPreconnected_univ (α := GolombSpace)).subsingleton
  have : ArithProgSpace.mk 1 one_pos = (ArithProgSpace.mk 2 two_pos : GolombSpace) :=
    hs (mem_univ _) (mem_univ _)
  have := congrArg ArithProgSpace.val this
  simp [ArithProgSpace.val, ArithProgSpace.mk] at this

/-- The Golomb space has no nonconstant paths. -/
theorem totallyPathDisconnectedSpace_golomb : TotallyPathDisconnectedSpace GolombSpace :=
  totallyPathDisconnectedSpace_of_mk_lt_continuum (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- The cone over the Golomb space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_cone :
    ¬ FunctionallyHausdorffSpace (UniformCone GolombSpace) := by
  intro h
  exact not_functionallyHausdorffSpace_golomb
    (FunctionallyHausdorffSpace.of_injective_continuous isEmbedding_base.injective continuous_base)

/-- `TBE-OP-10087` has a positive answer, witnessed by the cone over the Golomb space. -/
theorem curated100Frontier10087 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10087 := by
  have := totallyPathDisconnectedSpace_golomb
  exact ⟨UniformCone GolombSpace, inferInstance, UniformCone.fixedPointProperty, inferInstance,
    not_functionallyHausdorffSpace_cone⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10087

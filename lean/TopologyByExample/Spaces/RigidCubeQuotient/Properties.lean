/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCubeQuotient.Interval
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems

/-!
# Further properties of the rigid interval quotient

The labelled interval quotient has cardinality greater than `2 ^ 𝔠`, so its weight exceeds the
continuum. A dyadic compactum of this weight contains an embedded copy of the Stone–Čech
compactification of the natural numbers, and it is not separable. Paths in the quotient can be
replaced by arcs, so it is arc connected and locally arc connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.RigidCubeQuotient.Continuum

open CompactHausdorff

/-- The quotient has cardinality greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostTwoToContinuum : ¬Cardinal.mk Continuum ≤ 2 ^ Cardinal.continuum :=
  large.not_ge

/-- The weight of the quotient exceeds the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Continuum :=
  fun _ ↦ large.not_ge weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- The quotient is not separable. -/
theorem not_separableSpace : ¬SeparableSpace Continuum :=
  fun _ ↦ not_weightAtMostContinuum separable_regular_weightAtMostContinuum

/-- The quotient is not second countable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology Continuum :=
  fun _ ↦ not_weightAtMostContinuum secondCountable_weightAtMostContinuum

/-- A dyadic compactum of weight above the continuum contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Continuum :=
  have : DyadicSpace Continuum := dyadic
  dyadic_not_weightAtMostContinuum_containsBetaNat not_weightAtMostContinuum

/-- The quotient is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Continuum :=
  have : PathConnectedSpace Continuum := pathConnected
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- The quotient is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Continuum :=
  have : LocallyPathConnectedSpace Continuum := locallyPathConnected
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

end TopologyByExample.RigidCubeQuotient.Continuum

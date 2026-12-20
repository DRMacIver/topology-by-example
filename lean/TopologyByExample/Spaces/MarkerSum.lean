/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerSpaceDim
public import TopologyByExample.Spaces.FiniteRSWSum

/-!
# Rigid and abelian biconnected Polish spaces over the sum of finite-coordinate sections

Take the base `Z` of `MarkerSpace` to be `FiniteRSW.SumSpace`, the topological sum of the
finite-coordinate sections of the Rubin–Schori–Walsh–Pol space. It is completely metrizable,
separable, totally separated, infinite and countable-dimensional, but not finite-dimensional.

* `MarkerRigidSum`: the marked railway tree over `SumSpace` with a point at infinity. It is a
  separable completely metrizable space with a dispersion point (hence biconnected), and it is
  rigid.
* `MarkerDoubleSum`: two copies of that tree with a common point at infinity. Its homeomorphism
  group is abelian but uncountable.

Both spaces are countable-dimensional (`MarkerSpace.countableDimensionalSpace_H`), hence weakly
infinite-dimensional, and contain a closed copy of `SumSpace`, so they are not finite-dimensional.
Both have the homeomorphism fixed point property and are neither homogeneous nor countable dense
homogeneous, since every homeomorphism fixes the dispersion point. Both have the fixed-point
property (`MarkerSpace.fixedPointProperty_H`, `MarkerSpace.fixedPointProperty_H2`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkerSum

open FiniteRSW

attribute [local instance] sum_totallySeparated

/-- The marked railway tree over the sum of the finite-coordinate sections, with a point at
infinity. -/
def MarkerRigidSum : Type := MarkerSpace.H SumSpace

/-- Two copies of the marked railway tree over the sum of the finite-coordinate sections, with a
common point at infinity. -/
def MarkerDoubleSum : Type := MarkerSpace.H2 SumSpace

namespace MarkerRigidSum

instance : TopologicalSpace MarkerRigidSum := inferInstanceAs (TopologicalSpace (MarkerSpace.H _))

instance : MetricSpace MarkerRigidSum := inferInstanceAs (MetricSpace (MarkerSpace.H _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerRigidSum :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H _))

theorem separableSpace : SeparableSpace MarkerRigidSum :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H _))

theorem nontrivial : Nontrivial MarkerRigidSum := inferInstanceAs (Nontrivial (MarkerSpace.H _))

theorem hasDispersionPoint : HasDispersionPoint MarkerRigidSum :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H _))

theorem biconnectedSpace : BiconnectedSpace MarkerRigidSum :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerRigidSum := fun h ↦
  not_finiteDimensional (@PolishSpaces.dimAtMostOne_finiteDimensional _ _
    (MarkerSpace.dimAtMostOneSpace_of_H SumSpace h))

theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace MarkerRigidSum := fun h ↦
  not_finiteDimensional (MarkerSpace.finiteDimensionalSpace_of_H SumSpace h)

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerRigidSum :=
  MarkerSpace.countableDimensionalSpace_H SumSpace

theorem secondCountableTopology : SecondCountableTopology MarkerRigidSum :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerRigidSum :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem rigidSpace : RigidSpace MarkerRigidSum := MarkerSpace.rigidSpace_H SumSpace

theorem finiteHomeomorphismGroup : FiniteHomeomorphismGroup MarkerRigidSum :=
  MarkerSpace.finiteHomeomorphismGroup_H SumSpace

theorem countableHomeomorphismGroup : CountableHomeomorphismGroup MarkerRigidSum :=
  MarkerSpace.countableHomeomorphismGroup_H SumSpace

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerRigidSum :=
  MarkerSpace.abelianHomeomorphismGroup_H SumSpace

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerRigidSum :=
  MarkerSpace.homeomorphismFixedPointProperty_H SumSpace

theorem fixedPointProperty : FixedPointProperty MarkerRigidSum :=
  MarkerSpace.fixedPointProperty_H SumSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerRigidSum :=
  MarkerSpace.not_homogeneousSpace_H SumSpace

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerRigidSum :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H SumSpace

end MarkerRigidSum

namespace MarkerDoubleSum

instance : TopologicalSpace MarkerDoubleSum := inferInstanceAs (TopologicalSpace (MarkerSpace.H2 _))

instance : MetricSpace MarkerDoubleSum := inferInstanceAs (MetricSpace (MarkerSpace.H2 _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerDoubleSum :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H2 _))

theorem separableSpace : SeparableSpace MarkerDoubleSum :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H2 _))

theorem nontrivial : Nontrivial MarkerDoubleSum := inferInstanceAs (Nontrivial (MarkerSpace.H2 _))

theorem hasDispersionPoint : HasDispersionPoint MarkerDoubleSum :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H2 _))

theorem biconnectedSpace : BiconnectedSpace MarkerDoubleSum :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerDoubleSum := fun h ↦
  not_finiteDimensional (@PolishSpaces.dimAtMostOne_finiteDimensional _ _
    (MarkerSpace.dimAtMostOneSpace_of_H2 SumSpace h))

theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace MarkerDoubleSum := fun h ↦
  not_finiteDimensional (MarkerSpace.finiteDimensionalSpace_of_H2 SumSpace h)

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerDoubleSum :=
  MarkerSpace.countableDimensionalSpace_H2 SumSpace

theorem secondCountableTopology : SecondCountableTopology MarkerDoubleSum :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerDoubleSum :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem not_rigidSpace : ¬RigidSpace MarkerDoubleSum := MarkerSpace.not_rigidSpace_H2 SumSpace

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerDoubleSum :=
  MarkerSpace.not_finiteHomeomorphismGroup_H2 SumSpace

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerDoubleSum :=
  MarkerSpace.not_countableHomeomorphismGroup_H2 SumSpace

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerDoubleSum :=
  MarkerSpace.abelianHomeomorphismGroup_H2 SumSpace

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerDoubleSum :=
  MarkerSpace.homeomorphismFixedPointProperty_H2 SumSpace

theorem fixedPointProperty : FixedPointProperty MarkerDoubleSum :=
  MarkerSpace.fixedPointProperty_H2 SumSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerDoubleSum :=
  MarkerSpace.not_homogeneousSpace_H2 SumSpace

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerDoubleSum :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H2 SumSpace

end MarkerDoubleSum

end TopologyByExample.MarkerSum

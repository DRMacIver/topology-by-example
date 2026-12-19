/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerSpace
public import TopologyByExample.Spaces.RSWPol

/-!
# Rigid and abelian biconnected Polish spaces over the Rubin–Schori–Walsh–Pol space

Take the base `Z` of `MarkerSpace` to be the Rubin–Schori–Walsh–Pol space `RSWSpace`, which is
completely metrizable, separable, totally separated and infinite, and is not weakly
infinite-dimensional, not countable-dimensional, not finite-dimensional and not of dimension at
most one.

* `MarkerRigidRSW`: the marked railway tree over `RSWSpace` with a point at infinity. It is a
  separable completely metrizable space with a dispersion point (hence biconnected), it is rigid,
  and it contains a closed copy of `RSWSpace`, so it fails each of the four dimension properties.
* `MarkerDoubleRSW`: two copies of that tree with a common point at infinity. Its homeomorphism
  group is abelian but uncountable.

Both spaces have the homeomorphism fixed point property and are neither homogeneous nor countable
dense homogeneous, since every homeomorphism fixes the dispersion point. Both have the fixed-point
property (`MarkerSpace.fixedPointProperty_H`, `MarkerSpace.fixedPointProperty_H2`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkerRSW

attribute [local instance] rswSpace_completelyMetrizable rswSpace_totallySeparated
  rswSpace_infinite

/-- The marked railway tree over the Rubin–Schori–Walsh–Pol space, with a point at infinity. -/
def MarkerRigidRSW : Type := MarkerSpace.H RSWSpace

/-- Two copies of the marked railway tree over the Rubin–Schori–Walsh–Pol space, with a common
point at infinity. -/
def MarkerDoubleRSW : Type := MarkerSpace.H2 RSWSpace

namespace MarkerRigidRSW

instance : TopologicalSpace MarkerRigidRSW := inferInstanceAs (TopologicalSpace (MarkerSpace.H _))

instance : MetricSpace MarkerRigidRSW := inferInstanceAs (MetricSpace (MarkerSpace.H _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerRigidRSW :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H _))

theorem separableSpace : SeparableSpace MarkerRigidRSW :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H _))

theorem nontrivial : Nontrivial MarkerRigidRSW := inferInstanceAs (Nontrivial (MarkerSpace.H _))

theorem hasDispersionPoint : HasDispersionPoint MarkerRigidRSW :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H _))

theorem biconnectedSpace : BiconnectedSpace MarkerRigidRSW :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerRigidRSW := fun h ↦
  rswSpace_not_dimAtMostOne (MarkerSpace.dimAtMostOneSpace_of_H RSWSpace h)

theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace MarkerRigidRSW := fun h ↦
  rswSpace_not_finiteDimensional (MarkerSpace.finiteDimensionalSpace_of_H RSWSpace h)

theorem not_countableDimensionalSpace : ¬CountableDimensionalSpace MarkerRigidRSW := fun h ↦
  rswSpace_not_countableDimensional (MarkerSpace.countableDimensionalSpace_of_H RSWSpace h)

theorem not_weaklyInfiniteDimensionalSpace : ¬WeaklyInfiniteDimensionalSpace MarkerRigidRSW :=
  fun h ↦ rswSpace_not_weaklyInfiniteDimensional
    (MarkerSpace.weaklyInfiniteDimensionalSpace_of_H RSWSpace h)

theorem rigidSpace : RigidSpace MarkerRigidRSW := MarkerSpace.rigidSpace_H RSWSpace

theorem finiteHomeomorphismGroup : FiniteHomeomorphismGroup MarkerRigidRSW :=
  MarkerSpace.finiteHomeomorphismGroup_H RSWSpace

theorem countableHomeomorphismGroup : CountableHomeomorphismGroup MarkerRigidRSW :=
  MarkerSpace.countableHomeomorphismGroup_H RSWSpace

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerRigidRSW :=
  MarkerSpace.abelianHomeomorphismGroup_H RSWSpace

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerRigidRSW :=
  MarkerSpace.homeomorphismFixedPointProperty_H RSWSpace

theorem fixedPointProperty : FixedPointProperty MarkerRigidRSW :=
  MarkerSpace.fixedPointProperty_H RSWSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerRigidRSW :=
  MarkerSpace.not_homogeneousSpace_H RSWSpace

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerRigidRSW :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H RSWSpace

end MarkerRigidRSW

namespace MarkerDoubleRSW

instance : TopologicalSpace MarkerDoubleRSW := inferInstanceAs (TopologicalSpace (MarkerSpace.H2 _))

instance : MetricSpace MarkerDoubleRSW := inferInstanceAs (MetricSpace (MarkerSpace.H2 _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerDoubleRSW :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H2 _))

theorem separableSpace : SeparableSpace MarkerDoubleRSW :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H2 _))

theorem nontrivial : Nontrivial MarkerDoubleRSW := inferInstanceAs (Nontrivial (MarkerSpace.H2 _))

theorem hasDispersionPoint : HasDispersionPoint MarkerDoubleRSW :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H2 _))

theorem biconnectedSpace : BiconnectedSpace MarkerDoubleRSW :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerDoubleRSW := fun h ↦
  rswSpace_not_dimAtMostOne (MarkerSpace.dimAtMostOneSpace_of_H2 RSWSpace h)

theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace MarkerDoubleRSW := fun h ↦
  rswSpace_not_finiteDimensional (MarkerSpace.finiteDimensionalSpace_of_H2 RSWSpace h)

theorem not_countableDimensionalSpace : ¬CountableDimensionalSpace MarkerDoubleRSW := fun h ↦
  rswSpace_not_countableDimensional (MarkerSpace.countableDimensionalSpace_of_H2 RSWSpace h)

theorem not_weaklyInfiniteDimensionalSpace : ¬WeaklyInfiniteDimensionalSpace MarkerDoubleRSW :=
  fun h ↦ rswSpace_not_weaklyInfiniteDimensional
    (MarkerSpace.weaklyInfiniteDimensionalSpace_of_H2 RSWSpace h)

theorem not_rigidSpace : ¬RigidSpace MarkerDoubleRSW := MarkerSpace.not_rigidSpace_H2 RSWSpace

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerDoubleRSW :=
  MarkerSpace.not_finiteHomeomorphismGroup_H2 RSWSpace

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerDoubleRSW :=
  MarkerSpace.not_countableHomeomorphismGroup_H2 RSWSpace

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerDoubleRSW :=
  MarkerSpace.abelianHomeomorphismGroup_H2 RSWSpace

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerDoubleRSW :=
  MarkerSpace.homeomorphismFixedPointProperty_H2 RSWSpace

theorem fixedPointProperty : FixedPointProperty MarkerDoubleRSW :=
  MarkerSpace.fixedPointProperty_H2 RSWSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerDoubleRSW :=
  MarkerSpace.not_homogeneousSpace_H2 RSWSpace

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerDoubleRSW :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H2 RSWSpace

end MarkerDoubleRSW

end TopologyByExample.MarkerRSW

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.MarkerSpaceDim

/-!
# Rigid and abelian biconnected Polish spaces of dimension one

Take the base `Z` of `MarkerSpace` to be the discrete space `ℕ`. Then the railway tree is the union
of two zero-dimensional sets (`MarkerSpace.exists_cover_W`), so both spaces below have dimension at
most one; hence they are finite-dimensional, countable-dimensional and weakly
infinite-dimensional.

* `MarkerRigidPoint`: the marked railway tree over `ℕ` with a point at infinity. It is a separable
  completely metrizable space with a dispersion point (hence biconnected), and it is rigid.
* `MarkerDoublePoint`: two copies of that tree with a common point at infinity. Its homeomorphism
  group is abelian but uncountable.

Both spaces have the homeomorphism fixed point property and are neither homogeneous nor countable
dense homogeneous, since every homeomorphism fixes the dispersion point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkerPoint

/-- The marked railway tree over the discrete space `ℕ`, with a point at infinity. -/
def MarkerRigidPoint : Type := MarkerSpace.H ℕ

/-- Two copies of the marked railway tree over the discrete space `ℕ`, with a common
point at infinity. -/
def MarkerDoublePoint : Type := MarkerSpace.H2 ℕ

namespace MarkerRigidPoint

instance : TopologicalSpace MarkerRigidPoint := inferInstanceAs (TopologicalSpace (MarkerSpace.H _))

instance : MetricSpace MarkerRigidPoint := inferInstanceAs (MetricSpace (MarkerSpace.H _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerRigidPoint :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H _))

theorem separableSpace : SeparableSpace MarkerRigidPoint :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H _))

theorem nontrivial : Nontrivial MarkerRigidPoint := inferInstanceAs (Nontrivial (MarkerSpace.H _))

theorem hasDispersionPoint : HasDispersionPoint MarkerRigidPoint :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H _))

theorem biconnectedSpace : BiconnectedSpace MarkerRigidPoint :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem dimAtMostOneSpace : DimAtMostOneSpace MarkerRigidPoint := MarkerSpace.dimAtMostOneSpace_H ℕ

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerRigidPoint :=
  @PolishSpaces.dimAtMostOne_finiteDimensional _ _ dimAtMostOneSpace

theorem secondCountableTopology : SecondCountableTopology MarkerRigidPoint :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerRigidPoint :=
  have := dimAtMostOneSpace
  have := secondCountableTopology
  PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerRigidPoint :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem rigidSpace : RigidSpace MarkerRigidPoint := MarkerSpace.rigidSpace_H ℕ

theorem finiteHomeomorphismGroup : FiniteHomeomorphismGroup MarkerRigidPoint :=
  MarkerSpace.finiteHomeomorphismGroup_H ℕ

theorem countableHomeomorphismGroup : CountableHomeomorphismGroup MarkerRigidPoint :=
  MarkerSpace.countableHomeomorphismGroup_H ℕ

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerRigidPoint :=
  MarkerSpace.abelianHomeomorphismGroup_H ℕ

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerRigidPoint :=
  MarkerSpace.homeomorphismFixedPointProperty_H ℕ

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerRigidPoint :=
  MarkerSpace.not_homogeneousSpace_H ℕ

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerRigidPoint :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H ℕ

end MarkerRigidPoint

namespace MarkerDoublePoint

instance : TopologicalSpace MarkerDoublePoint :=
  inferInstanceAs (TopologicalSpace (MarkerSpace.H2 _))

instance : MetricSpace MarkerDoublePoint := inferInstanceAs (MetricSpace (MarkerSpace.H2 _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerDoublePoint :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H2 _))

theorem separableSpace : SeparableSpace MarkerDoublePoint :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H2 _))

theorem nontrivial : Nontrivial MarkerDoublePoint := inferInstanceAs (Nontrivial (MarkerSpace.H2 _))

theorem hasDispersionPoint : HasDispersionPoint MarkerDoublePoint :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H2 _))

theorem biconnectedSpace : BiconnectedSpace MarkerDoublePoint :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem dimAtMostOneSpace : DimAtMostOneSpace MarkerDoublePoint :=
  MarkerSpace.dimAtMostOneSpace_H2 ℕ

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerDoublePoint :=
  @PolishSpaces.dimAtMostOne_finiteDimensional _ _ dimAtMostOneSpace

theorem secondCountableTopology : SecondCountableTopology MarkerDoublePoint :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerDoublePoint :=
  have := dimAtMostOneSpace
  have := secondCountableTopology
  PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerDoublePoint :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem not_rigidSpace : ¬RigidSpace MarkerDoublePoint := MarkerSpace.not_rigidSpace_H2 ℕ

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerDoublePoint :=
  MarkerSpace.not_finiteHomeomorphismGroup_H2 ℕ

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerDoublePoint :=
  MarkerSpace.not_countableHomeomorphismGroup_H2 ℕ

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerDoublePoint :=
  MarkerSpace.abelianHomeomorphismGroup_H2 ℕ

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerDoublePoint :=
  MarkerSpace.homeomorphismFixedPointProperty_H2 ℕ

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerDoublePoint :=
  MarkerSpace.not_homogeneousSpace_H2 ℕ

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerDoublePoint :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H2 ℕ

end MarkerDoublePoint

end TopologyByExample.MarkerPoint

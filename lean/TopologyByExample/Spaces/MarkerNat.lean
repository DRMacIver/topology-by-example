/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerSpaceDim

/-!
# Rigid and abelian biconnected Polish spaces of dimension one

Take the base `Z` of `MarkerSpace` to be the discrete space `ℕ`. Then the railway tree is the union
of two zero-dimensional sets (`MarkerSpace.exists_cover_W`), so both spaces below have dimension at
most one; hence they are finite-dimensional, countable-dimensional and weakly
infinite-dimensional.

* `MarkerRigidNat`: the marked railway tree over `ℕ` with a point at infinity. It is a separable
  completely metrizable space with a dispersion point (hence biconnected), and it is rigid.
* `MarkerDoubleNat`: two copies of that tree with a common point at infinity. Its homeomorphism
  group is abelian but uncountable.

Both spaces have the homeomorphism fixed point property and are neither homogeneous nor countable
dense homogeneous, since every homeomorphism fixes the dispersion point. Both have the fixed-point
property (`MarkerSpace.fixedPointProperty_H`, `MarkerSpace.fixedPointProperty_H2`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkerNat

/-- The marked railway tree over the discrete space `ℕ`, with a point at infinity. -/
def MarkerRigidNat : Type := MarkerSpace.H ℕ

/-- Two copies of the marked railway tree over the discrete space `ℕ`, with a common
point at infinity. -/
def MarkerDoubleNat : Type := MarkerSpace.H2 ℕ

namespace MarkerRigidNat

instance : TopologicalSpace MarkerRigidNat := inferInstanceAs (TopologicalSpace (MarkerSpace.H _))

instance : MetricSpace MarkerRigidNat := inferInstanceAs (MetricSpace (MarkerSpace.H _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerRigidNat :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H _))

theorem separableSpace : SeparableSpace MarkerRigidNat :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H _))

theorem nontrivial : Nontrivial MarkerRigidNat := inferInstanceAs (Nontrivial (MarkerSpace.H _))

theorem hasDispersionPoint : HasDispersionPoint MarkerRigidNat :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H _))

theorem biconnectedSpace : BiconnectedSpace MarkerRigidNat :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem dimAtMostOneSpace : DimAtMostOneSpace MarkerRigidNat := MarkerSpace.dimAtMostOneSpace_H ℕ

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerRigidNat :=
  @PolishSpaces.dimAtMostOne_finiteDimensional _ _ dimAtMostOneSpace

theorem secondCountableTopology : SecondCountableTopology MarkerRigidNat :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerRigidNat :=
  have := dimAtMostOneSpace
  have := secondCountableTopology
  PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerRigidNat :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem rigidSpace : RigidSpace MarkerRigidNat := MarkerSpace.rigidSpace_H ℕ

theorem finiteHomeomorphismGroup : FiniteHomeomorphismGroup MarkerRigidNat :=
  MarkerSpace.finiteHomeomorphismGroup_H ℕ

theorem countableHomeomorphismGroup : CountableHomeomorphismGroup MarkerRigidNat :=
  MarkerSpace.countableHomeomorphismGroup_H ℕ

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerRigidNat :=
  MarkerSpace.abelianHomeomorphismGroup_H ℕ

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerRigidNat :=
  MarkerSpace.homeomorphismFixedPointProperty_H ℕ

theorem fixedPointProperty : FixedPointProperty MarkerRigidNat :=
  MarkerSpace.fixedPointProperty_H ℕ

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerRigidNat :=
  MarkerSpace.not_homogeneousSpace_H ℕ

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerRigidNat :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H ℕ

end MarkerRigidNat

namespace MarkerDoubleNat

instance : TopologicalSpace MarkerDoubleNat :=
  inferInstanceAs (TopologicalSpace (MarkerSpace.H2 _))

instance : MetricSpace MarkerDoubleNat := inferInstanceAs (MetricSpace (MarkerSpace.H2 _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerDoubleNat :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H2 _))

theorem separableSpace : SeparableSpace MarkerDoubleNat :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H2 _))

theorem nontrivial : Nontrivial MarkerDoubleNat := inferInstanceAs (Nontrivial (MarkerSpace.H2 _))

theorem hasDispersionPoint : HasDispersionPoint MarkerDoubleNat :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H2 _))

theorem biconnectedSpace : BiconnectedSpace MarkerDoubleNat :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem dimAtMostOneSpace : DimAtMostOneSpace MarkerDoubleNat :=
  MarkerSpace.dimAtMostOneSpace_H2 ℕ

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerDoubleNat :=
  @PolishSpaces.dimAtMostOne_finiteDimensional _ _ dimAtMostOneSpace

theorem secondCountableTopology : SecondCountableTopology MarkerDoubleNat :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerDoubleNat :=
  have := dimAtMostOneSpace
  have := secondCountableTopology
  PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerDoubleNat :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem not_rigidSpace : ¬RigidSpace MarkerDoubleNat := MarkerSpace.not_rigidSpace_H2 ℕ

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerDoubleNat :=
  MarkerSpace.not_finiteHomeomorphismGroup_H2 ℕ

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerDoubleNat :=
  MarkerSpace.not_countableHomeomorphismGroup_H2 ℕ

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerDoubleNat :=
  MarkerSpace.abelianHomeomorphismGroup_H2 ℕ

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerDoubleNat :=
  MarkerSpace.homeomorphismFixedPointProperty_H2 ℕ

theorem fixedPointProperty : FixedPointProperty MarkerDoubleNat :=
  MarkerSpace.fixedPointProperty_H2 ℕ

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerDoubleNat :=
  MarkerSpace.not_homogeneousSpace_H2 ℕ

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerDoubleNat :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H2 ℕ

end MarkerDoubleNat

end TopologyByExample.MarkerNat

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.MarkerSpaceFin
public import TopologyByExample.Spaces.FiniteRSWSum

/-!
# Finite-dimensional rigid and abelian biconnected Polish spaces of dimension above one

Take the base `Z` of `MarkerSpace` to be `FiniteRSW.Cut 2`, the section of the
Rubin–Schori–Walsh–Pol space with all coordinates beyond the first two equal to zero. It is
completely metrizable, separable, totally separated and infinite; it is a finite union of
zero-dimensional sets (`FiniteRSW.finite_cover`) but does not have dimension at most one.

* `MarkerRigidCut`: the marked railway tree over `Cut 2` with a point at infinity. It is a separable
  completely metrizable space with a dispersion point (hence biconnected), and it is rigid.
* `MarkerDoubleCut`: two copies of that tree with a common point at infinity. Its homeomorphism
  group is abelian but uncountable.

Both spaces are finite unions of zero-dimensional sets (`MarkerSpace.finiteDimensionalSpace_H`),
hence finite-dimensional, countable-dimensional and weakly infinite-dimensional, and contain a
closed copy of `Cut 2`, so they do not have dimension at most one. Both have the homeomorphism fixed
point property and are neither homogeneous nor countable dense homogeneous, since every
homeomorphism fixes the dispersion point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkerCut

open FiniteRSW

/-- The two-coordinate section is totally separated: it injects continuously into
`RSWSpace`. -/
theorem cut_two_totallySeparated : TotallySeparatedSpace (Cut 2) := by
  have := rswSpace_totallySeparated
  let f : Cut 2 → RSWSpace := fun x ↦ ⟨x.val, x.property.1⟩
  have hc : Continuous f := continuous_subtypeVal.subtype_mk _
  have hi : Function.Injective f := fun x y h ↦
    Subtype.ext (congrArg (fun t : RSWSpace ↦ t.val) h)
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (hi.ne hxy)
  exact ⟨f ⁻¹' U, hU.preimage hc, hx, hy⟩

/-- The two-coordinate section is infinite: a finite T₁ space is discrete, so it would have
covering dimension `0`. -/
theorem cut_two_infinite : Infinite (Cut 2) := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact not_coveringDimLe 1
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero.mono (Nat.zero_le 1))

attribute [local instance] cut_two_totallySeparated cut_two_infinite

/-- The marked railway tree over the two-coordinate section, with a point at infinity. -/
def MarkerRigidCut : Type := MarkerSpace.H (Cut 2)

/-- Two copies of the marked railway tree over the two-coordinate section, with a common
point at infinity. -/
def MarkerDoubleCut : Type := MarkerSpace.H2 (Cut 2)

namespace MarkerRigidCut

instance : TopologicalSpace MarkerRigidCut := inferInstanceAs (TopologicalSpace (MarkerSpace.H _))

instance : MetricSpace MarkerRigidCut := inferInstanceAs (MetricSpace (MarkerSpace.H _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerRigidCut :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H _))

theorem separableSpace : SeparableSpace MarkerRigidCut :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H _))

theorem nontrivial : Nontrivial MarkerRigidCut := inferInstanceAs (Nontrivial (MarkerSpace.H _))

theorem hasDispersionPoint : HasDispersionPoint MarkerRigidCut :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H _))

theorem biconnectedSpace : BiconnectedSpace MarkerRigidCut :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerRigidCut := fun h ↦
  not_coveringDimLe 1 (MarkerSpace.dimAtMostOneSpace_of_H (Cut 2) h).out

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerRigidCut :=
  MarkerSpace.finiteDimensionalSpace_H (Cut 2) (finite_cover 2)

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerRigidCut :=
  MarkerSpace.countableDimensionalSpace_H (Cut 2)

theorem secondCountableTopology : SecondCountableTopology MarkerRigidCut :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerRigidCut :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem rigidSpace : RigidSpace MarkerRigidCut := MarkerSpace.rigidSpace_H (Cut 2)

theorem finiteHomeomorphismGroup : FiniteHomeomorphismGroup MarkerRigidCut :=
  MarkerSpace.finiteHomeomorphismGroup_H (Cut 2)

theorem countableHomeomorphismGroup : CountableHomeomorphismGroup MarkerRigidCut :=
  MarkerSpace.countableHomeomorphismGroup_H (Cut 2)

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerRigidCut :=
  MarkerSpace.abelianHomeomorphismGroup_H (Cut 2)

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerRigidCut :=
  MarkerSpace.homeomorphismFixedPointProperty_H (Cut 2)

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerRigidCut :=
  MarkerSpace.not_homogeneousSpace_H (Cut 2)

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerRigidCut :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H (Cut 2)

end MarkerRigidCut

namespace MarkerDoubleCut

instance : TopologicalSpace MarkerDoubleCut := inferInstanceAs (TopologicalSpace (MarkerSpace.H2 _))

instance : MetricSpace MarkerDoubleCut := inferInstanceAs (MetricSpace (MarkerSpace.H2 _))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerDoubleCut :=
  inferInstanceAs (IsCompletelyMetrizableSpace (MarkerSpace.H2 _))

theorem separableSpace : SeparableSpace MarkerDoubleCut :=
  inferInstanceAs (SeparableSpace (MarkerSpace.H2 _))

theorem nontrivial : Nontrivial MarkerDoubleCut := inferInstanceAs (Nontrivial (MarkerSpace.H2 _))

theorem hasDispersionPoint : HasDispersionPoint MarkerDoubleCut :=
  inferInstanceAs (HasDispersionPoint (MarkerSpace.H2 _))

theorem biconnectedSpace : BiconnectedSpace MarkerDoubleCut :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerDoubleCut := fun h ↦
  not_coveringDimLe 1 (MarkerSpace.dimAtMostOneSpace_of_H2 (Cut 2) h).out

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerDoubleCut :=
  MarkerSpace.finiteDimensionalSpace_H2 (Cut 2) (finite_cover 2)

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerDoubleCut :=
  MarkerSpace.countableDimensionalSpace_H2 (Cut 2)

theorem secondCountableTopology : SecondCountableTopology MarkerDoubleCut :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerDoubleCut :=
  have := secondCountableTopology
  have := countableDimensionalSpace
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem not_rigidSpace : ¬RigidSpace MarkerDoubleCut := MarkerSpace.not_rigidSpace_H2 (Cut 2)

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerDoubleCut :=
  MarkerSpace.not_finiteHomeomorphismGroup_H2 (Cut 2)

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerDoubleCut :=
  MarkerSpace.not_countableHomeomorphismGroup_H2 (Cut 2)

theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup MarkerDoubleCut :=
  MarkerSpace.abelianHomeomorphismGroup_H2 (Cut 2)

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerDoubleCut :=
  MarkerSpace.homeomorphismFixedPointProperty_H2 (Cut 2)

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerDoubleCut :=
  MarkerSpace.not_homogeneousSpace_H2 (Cut 2)

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerDoubleCut :=
  MarkerSpace.not_countableDenseHomogeneousSpace_H2 (Cut 2)

end MarkerDoubleCut

end TopologyByExample.MarkerCut

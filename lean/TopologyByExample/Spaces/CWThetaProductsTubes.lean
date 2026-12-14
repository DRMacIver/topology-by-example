/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWThetaProductsSurface

/-!
# Products of the circle and closed surfaces, with and without an attached interval

The two products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_stronglyLocallyHomogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : FiniteDimensionalSpace (EuclSphere 2) := PolishSpaces.sphere_finiteDimensional

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

attribute [local instance] circle_cwComplexSpace Circle.nontrivial sphere_simplyConnected

local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle

private theorem circleRotation : ¬FixedPointProperty Circle := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : Circle)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ a * x) (continuous_const.mul continuous_id)
  exact ha (mul_right_cancel (hx.trans (one_mul x).symm))

section

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (Circle × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (Circle × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (Circle × X) := by
  have : FiniteDimensionalSpace (Circle × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The product of a circle with the sphere, with an interval attached. -/
abbrev CircleSphereStick := CWStick (Circle × EuclSphere 2) (1, Classical.choice Sphere.nonempty)

namespace CircleSphereStick

/-- Shifting homology up a degree and adding preserves torsion-freeness. -/
theorem torsionFreeProduct : TorsionFreeHomologySpace (Circle × EuclSphere 2) := by
  have := sphere_torsionFreeHomology
  exact circleProd_torsionFreeHomology (EuclSphere 2)

/-- Adjacent Betti numbers contribute with opposite signs. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (Circle × EuclSphere 2) := by
  obtain ⟨h₀, h₁, h₂, h₃⟩ := singularHomologySphereEquiv ℚ
  refine circleProd_eulerCharacteristicZero _ (N := 3) h₃ ?_
  intro n
  match n with
  | 0 => exact Module.Finite.equiv h₀.symm
  | 1 => infer_instance
  | 2 => exact Module.Finite.equiv h₂.symm
  | n + 3 =>
    have := h₃ (n + 3) (by omega)
    infer_instance

/-- The fundamental group is infinite cyclic. -/
theorem torsionFreeGroup : TorsionFreeFundamentalGroupSpace CircleSphereStick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩)

/-- Collapsing the interval preserves torsion-freeness of homology. -/
theorem torsionFree : TorsionFreeHomologySpace CircleSphereStick :=
  cwStick_torsionFreeHomology_iff.mpr torsionFreeProduct

/-- The product and attachment are CW constructions. -/
theorem cw : CWComplexSpace CircleSphereStick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace CircleSphereStick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace CircleSphereStick :=
  (cwStick_connectedSpace
    (x₀ := ((1 : Circle), Classical.choice Sphere.nonempty))).toPreconnectedSpace

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace CircleSphereStick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩)

/-- The circle contributes an infinite cyclic factor. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace CircleSphereStick :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp
    (cwStick_finiteFundamentalGroup_iff.mp h)).1

/-- The second homotopy group of the surface survives. -/
theorem notAspherical : ¬AsphericalSpace CircleSphereStick :=
  fun h ↦ sphere_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- A multiplication would induce one on the surface. -/
theorem noHSpace : ¬AdmitsHSpaceStructure CircleSphereStick :=
  fun h ↦ sphere_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).2

/-- The attached interval has no effect on Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace CircleSphereStick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace CircleSphereStick :=
  cwStick_not_dimAtMostOne (PolishSpaces.prod_not_dimAtMostOne_of_right
    sphere_not_dimAtMostOne)

/-- A rotation of the circle extends to a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty CircleSphereStick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    circleRotation)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty CircleSphereStick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- No homeomorphism takes the attachment point to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace CircleSphereStick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The punctured product and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace CircleSphereStick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end CircleSphereStick

/-- The product of a circle with the projective plane, with an interval attached. -/
abbrev CircleRP2Stick :=
  CWStick (Circle × RealProjectivePlane) (1, Classical.choice RealProjectivePlane.nonempty)

namespace CircleRP2Stick

/-- The rational homology agrees with that of the circle. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (Circle × RealProjectivePlane) := by
  have hv := realProjectivePlane_rationallyAcyclic.vanish
  refine circleProd_eulerCharacteristicZero _ (N := 1) hv ?_
  intro n
  match n with
  | 0 => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
  | n + 1 =>
    have := hv (n + 1) (by omega)
    infer_instance

/-- The projective plane contributes a cyclic subgroup of order two. -/
theorem groupTorsion : ¬TorsionFreeFundamentalGroupSpace CircleRP2Stick :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

/-- The product and attachment are CW constructions. -/
theorem cw : CWComplexSpace CircleRP2Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace CircleRP2Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace CircleRP2Stick :=
  (cwStick_connectedSpace
    (x₀ := ((1 : Circle), Classical.choice RealProjectivePlane.nonempty))).toPreconnectedSpace

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace CircleRP2Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩)

/-- The circle contributes an infinite cyclic factor. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace CircleRP2Stick :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp
    (cwStick_finiteFundamentalGroup_iff.mp h)).1

/-- The second homotopy group of the surface survives. -/
theorem notAspherical : ¬AsphericalSpace CircleRP2Stick :=
  fun h ↦ realProjectivePlane_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- A multiplication would induce one on the surface. -/
theorem noHSpace : ¬AdmitsHSpaceStructure CircleRP2Stick :=
  fun h ↦ realProjectivePlane_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).2

/-- The attached interval has no effect on Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace CircleRP2Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace CircleRP2Stick :=
  cwStick_not_dimAtMostOne (PolishSpaces.prod_not_dimAtMostOne_of_right
    realProjectivePlane_not_dimAtMostOne)

/-- A rotation of the circle extends to a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty CircleRP2Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    circleRotation)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty CircleRP2Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- No homeomorphism takes the attachment point to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace CircleRP2Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The punctured product and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace CircleRP2Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end CircleRP2Stick

end

end TopologyByExample

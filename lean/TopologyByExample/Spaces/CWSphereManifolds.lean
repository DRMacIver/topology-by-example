/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGraphProducts

/-!
# Products of the two-sphere and closed manifolds, with and without an attached interval

The products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.SphereManifolds

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  threeSphere_nontrivial threeSphere_simplyConnected threeSphere_compactSpace
  threeSphere_homogeneous threeSphere_cwComplexSpace threeSphere_torsionFreeHomology
  realProjectiveThreeSpace_nontrivial realProjectiveThreeSpace_pathConnectedSpace
  realProjectiveThreeSpace_compactSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (EuclSphere 2 × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (EuclSphere 2 × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (EuclSphere 2 × X) := by
  have : FiniteDimensionalSpace (EuclSphere 2 × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

namespace ThreeSphere

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (EuclSphere 2 × ThreeSphere) := by
  rw [prod_euler_iff]
  exact Or.inr threeSphere_eulerCharacteristicZero

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × ThreeSphere) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × ThreeSphere) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × ThreeSphere))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- Both spheres have torsion-free integral homology. -/
theorem productHomology : TorsionFreeHomologySpace (EuclSphere 2 × ThreeSphere) :=
  SphereProd.torsionFree ThreeSphere 2

/-- The product is a deformation retract. -/
theorem homology : TorsionFreeHomologySpace Stick :=
  cwStick_torsionFreeHomology_iff.mpr productHomology

/-- Both spheres are simply connected. -/
theorem simply : SimplyConnectedSpace Stick :=
  cwStick_simplyConnected_iff.mpr (prod_simplyConnected_iff.mpr
    ⟨sphere_simplyConnected, threeSphere_simplyConnected⟩)

end ThreeSphere

namespace RealProjectivePlane

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : ¬EulerCharacteristicZeroSpace (EuclSphere 2 × RealProjectivePlane) := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨sphere_not_eulerCharacteristicZero,
    realProjectivePlane_not_eulerCharacteristicZero⟩

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × RealProjectivePlane) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × RealProjectivePlane) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × RealProjectivePlane))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace Stick :=
  fun h ↦ eulerProduct (cwStick_eulerCharacteristicZero_iff.mp h)

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩)

/-- The fundamental group is finite. -/
theorem finiteGroup : FiniteFundamentalGroupSpace Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr (prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectivePlane_finiteFundamentalGroup⟩)

/-- The second factor contributes torsion in the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

end RealProjectivePlane

namespace RealProjectiveThreeSpace

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (EuclSphere 2 × RealProjectiveThreeSpace) := by
  rw [prod_euler_iff]
  exact Or.inr realProjectiveThreeSpace_eulerCharacteristicZero

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × RealProjectiveThreeSpace) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × RealProjectiveThreeSpace) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × RealProjectiveThreeSpace))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectiveThreeSpace_abelianFundamentalGroup⟩)

/-- The fundamental group is finite. -/
theorem finiteGroup : FiniteFundamentalGroupSpace Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr (prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectiveThreeSpace_finiteFundamentalGroup⟩)

/-- The second factor contributes torsion in the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

end RealProjectiveThreeSpace

end TopologyByExample.SphereManifolds

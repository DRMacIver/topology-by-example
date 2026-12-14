/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWKlein

/-!
# Products of the Klein bottle and closed surfaces, with and without an attached interval

The products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.KleinProducts

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  CWKleinBottle.homogeneous CWKleinBottle.nontrivial CWKleinBottle.cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (CWKleinBottle × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (CWKleinBottle × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (CWKleinBottle × X) := by
  have : FiniteDimensionalSpace (CWKleinBottle × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The first factor contributes nontrivial first homology. -/
theorem first [Nonempty X] : ¬TrivialFirstHomologySpace (CWKleinBottle × X) :=
  GraphProducts.first CWKleinBottle.not_trivialFirstHomology

/-- The Klein bottle supplies a class of order two in first homology. -/
theorem torsion [Nonempty X] : ¬TorsionFreeHomologySpace (CWKleinBottle × X) :=
  fun h ↦ GraphProducts.torsion CWKleinBottle.not_torsionFreeHomology
    ((Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodComm CWKleinBottle X)).mp h)

/-- The Euler characteristic of the Klein bottle vanishes. -/
theorem euler [CWComplexSpace X] [CompactSpace X] :
    EulerCharacteristicZeroSpace (CWKleinBottle × X) :=
  (prod_euler_iff _ _).mpr (.inl CWKleinBottle.euler)

namespace Sphere

/-- The cylinder has distinguishable ends and interior. -/
theorem cylinder : ¬HomogeneousSpace ((CWKleinBottle × EuclSphere 2) × I) :=
  cylinder_not_homogeneous

/-- The first projection has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (CWKleinBottle × EuclSphere 2) := first

/-- The first projection has a section. -/
theorem homology : ¬TorsionFreeHomologySpace (CWKleinBottle × EuclSphere 2) := torsion

/-- Euler characteristic is multiplicative. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (CWKleinBottle × EuclSphere 2) := euler

/-- Attach a closed interval at a vertex of the product. -/
abbrev Stick := CWStick (CWKleinBottle × EuclSphere 2) (GraphStick.point _)

/-- The interval adds a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- The interval meets the connected product. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (CWKleinBottle × EuclSphere 2))).toPreconnectedSpace

/-- The first factor has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ CWKleinBottle.nonabelian
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The fundamental group is that of the Klein bottle. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Stick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨CWKleinBottle.torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩)

/-- The sphere contributes nontrivial second homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The first homology of the product survives. -/
theorem stickFirst : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ firstHomology (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem stickHomology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ homology (cwStick_torsionFreeHomology_iff.mp h)

/-- The retraction preserves Euler characteristic. -/
theorem stickEuler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map gives a fixed-point-free continuous self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_right
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The homeomorphism group has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end Sphere

namespace RealProjectivePlane

/-- The cylinder has distinguishable ends and interior. -/
theorem cylinder : ¬HomogeneousSpace ((CWKleinBottle × RealProjectivePlane) × I) :=
  cylinder_not_homogeneous

/-- The first projection has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (CWKleinBottle × RealProjectivePlane) := first

/-- The first projection has a section. -/
theorem homology : ¬TorsionFreeHomologySpace (CWKleinBottle × RealProjectivePlane) := torsion

/-- Euler characteristic is multiplicative. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (CWKleinBottle × RealProjectivePlane) := euler

end RealProjectivePlane

end TopologyByExample.KleinProducts

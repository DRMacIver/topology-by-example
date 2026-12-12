/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWThetaProductsPointed
public import TopologyByExample.Theorems.CWRP2Antipodal
public import TopologyByExample.Theorems.CWSphereObstruction
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# Attaching an interval to the sphere and the real projective plane

The point of attachment is fixed by every homeomorphism. The two surfaces differ
on the existence of a fixed-point-free continuous map after attachment.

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

local instance : StronglyLocallyHomogeneousSpace (EuclSphere 2) :=
  cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The sphere with an interval attached at one endpoint. -/
abbrev SphereStick := CWStick (EuclSphere 2) (Classical.choice Sphere.nonempty)

/-- The projective plane with an interval attached at one endpoint. -/
abbrev RP2Stick := CWStick RealProjectivePlane (Classical.choice RealProjectivePlane.nonempty)

namespace RP2Stick

open RealProjectivePlane

private theorem punctured (x : RealProjectivePlane) :
    IsPreconnected ({x}ᶜ : Set RealProjectivePlane) := by
  obtain ⟨p, rfl⟩ := surjective_ofSphere x
  let q : EuclSphere 2 := ⟨-p.val, by simp⟩
  have h : ofSphere ⁻¹' ({ofSphere p}ᶜ : Set RealProjectivePlane) = {p, q}ᶜ := by
    ext z
    simp [ofSphere_eq_iff, q, Subtype.ext_iff]
  rw [← Set.image_preimage_eq ({ofSphere p}ᶜ : Set RealProjectivePlane) surjective_ofSphere, h]
  exact (Sphere.isPreconnected_compl_pair p q).image _ continuous_ofSphere.continuousOn

/-- A loop generating the fundamental group remains nontrivial. -/
theorem notSimply : ¬SimplyConnectedSpace RP2Stick :=
  fun h ↦ realProjectivePlane_not_simplyConnected (cwStick_simplyConnected_iff.mp h)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace RP2Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr realProjectivePlane_abelianFundamentalGroup

/-- The fundamental group is finite. -/
theorem finite : FiniteFundamentalGroupSpace RP2Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr realProjectivePlane_finiteFundamentalGroup

/-- Collapsing the interval preserves rational acyclicity. -/
theorem rational : RationallyAcyclicSpace RP2Stick :=
  cwStick_rationallyAcyclic_iff.mpr realProjectivePlane_rationallyAcyclic

/-- A multiplication would induce one on the projective plane. -/
theorem noHSpace : ¬AdmitsHSpaceStructure RP2Stick :=
  fun h ↦ realProjectivePlane_not_hSpace (cwStick_hSpace_imp h)

/-- Both wedge summands have the fixed-point property. -/
theorem fpp : FixedPointProperty RP2Stick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨PolishSpaces.realProjectivePlane_fixedPointProperty,
      PolishSpaces.unitInterval_fixedPointProperty⟩

/-- The attachment contributes one vertex and one edge. -/
theorem cw : CWComplexSpace RP2Stick := cwStick_cwComplexSpace

/-- A union of two compact sets. -/
theorem compact : CompactSpace RP2Stick := cwStick_compactSpace

/-- The two connected summands meet at the attachment point. -/
theorem connected : PreconnectedSpace RP2Stick :=
  (cwStick_connectedSpace (x₀ := Classical.choice RealProjectivePlane.nonempty)).toPreconnectedSpace

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace RP2Stick :=
  cwStick_not_dimAtMostOne realProjectivePlane_not_dimAtMostOne

/-- Every homeomorphism fixes the point of attachment. -/
theorem nonhomogeneous : ¬HomogeneousSpace RP2Stick :=
  cwStick_not_homogeneous (punctured _)

/-- The punctured surface and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace RP2Stick :=
  cwStick_finitelyManyOrbits (punctured _)

end RP2Stick

namespace SphereStick

private theorem punctured (x : EuclSphere 2) :
    IsPreconnected ({x}ᶜ : Set (EuclSphere 2)) := by
  simpa using Sphere.isPreconnected_compl_pair x x

/-- Collapsing the interval preserves simple connectivity. -/
theorem simply : SimplyConnectedSpace SphereStick :=
  cwStick_simplyConnected_iff.mpr sphere_simplyConnected

/-- The second rational homology of the sphere survives. -/
theorem notRational : ¬RationallyAcyclicSpace SphereStick :=
  fun h ↦ sphere_not_rationallyAcyclic (cwStick_rationallyAcyclic_iff.mp h)

/-- The integral homology is that of the sphere. -/
theorem torsionFree : TorsionFreeHomologySpace SphereStick :=
  cwStick_torsionFreeHomology_iff.mpr sphere_torsionFreeHomology

/-- The Euler characteristic remains two. -/
theorem euler : ¬EulerCharacteristicZeroSpace SphereStick :=
  fun h ↦ sphere_not_eulerCharacteristicZero (cwStick_eulerCharacteristicZero_iff.mp h)

/-- A multiplication would induce one on the sphere. -/
theorem noHSpace : ¬AdmitsHSpaceStructure SphereStick :=
  fun h ↦ sphere_not_hSpace (cwStick_hSpace_imp h)

/-- The antipodal map extends to a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty SphereStick :=
  cwStick_not_fixedPointProperty sphere_not_fixedPointProperty

/-- Every homeomorphism fixes the point of attachment. -/
theorem hfpp : HomeomorphismFixedPointProperty SphereStick :=
  cwStick_homeomorphismFixedPointProperty (punctured _)

/-- The attachment contributes one vertex and one edge. -/
theorem cw : CWComplexSpace SphereStick := cwStick_cwComplexSpace

/-- A union of two compact sets. -/
theorem compact : CompactSpace SphereStick := cwStick_compactSpace

/-- The two connected summands meet at the attachment point. -/
theorem connected : PreconnectedSpace SphereStick :=
  (cwStick_connectedSpace (x₀ := Classical.choice Sphere.nonempty)).toPreconnectedSpace

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace SphereStick :=
  cwStick_not_dimAtMostOne sphere_not_dimAtMostOne

/-- Every homeomorphism fixes the point of attachment. -/
theorem nonhomogeneous : ¬HomogeneousSpace SphereStick :=
  cwStick_not_homogeneous (punctured _)

/-- The punctured surface and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace SphereStick :=
  cwStick_finitelyManyOrbits (punctured _)

end SphereStick

end TopologyByExample

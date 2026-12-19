/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.AcyclicProductGadgets
public import TopologyByExample.Theorems.RationalProducts

/-!
# Arcs attached to products with the binary icosahedral complex

Write `K` for the acyclic binary icosahedral complex and `W` for `K ∨ K`. The products are
`K × S¹`, `W × ΣℝP² × M` for `M = S², S³, ℂP²`, and `W × ℝP² × ℂP²`. The first two factors of
each triple product are rationally acyclic together. Thus the last factor can change both the
Euler characteristic and the fixed-point property. Attaching an arc at a vertex forces every
homeomorphism to fix that vertex, while preserving the fixed-point property in both directions.

Adapted from the constructions of Deklan Webster in `AcyclicProductGadgets` and
`RationalProductGadgets`, written by Claude Opus 5.5 (Anthropic's AI model) under his direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample.MoreCWSticks

open CWComplexes CWManifolds GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres SuspensionSpheres AcyclicProducts ComplexPlane ComplexPlaneWitnesses
  AcyclicProductGadgets RationalProducts

local notation "W" => WedgeTwoIcosahedral.Space

attribute [local instance] PoincareMinusBall.cw PoincareMinusBall.compact WedgeTwoIcosahedral.cw
  WedgeTwoIcosahedral.compact circle_cwComplexSpace Circle.nontrivial sphere_cwComplexSpace
  Sphere.compactSpace threeSphere_cwComplexSpace threeSphere_pathConnectedSpace
  threeSphere_homogeneous threeSphere_nontrivial threeSphere_compactSpace
  RealProjectivePlane.compactSpace RealProjectivePlane.t2Space RealProjectivePlane.nontrivial
  realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  SuspendedPlane.cwComplexSpace SuspendedPlane.simply plane_t2 plane_compact plane_path
  plane_cw plane_homogeneous plane_nontrivial

local instance : T2Space PoincareMinusBall.Space := PoincareMinusBall.cw.t2
local instance : T2Space W := WedgeTwoIcosahedral.cw.t2
local instance : PathConnectedSpace PoincareMinusBall.Space :=
  PoincareMinusBall.acyclic.pathConnected
local instance : PathConnectedSpace W := WedgeTwoIcosahedral.acyclic.pathConnected
local instance : AcyclicSpace W := WedgeTwoIcosahedral.acyclic
local instance : RationallyAcyclicSpace W := acyclic_rationallyAcyclic
local instance : TrivialFirstHomologySpace W := acyclic_trivialFirstHomology
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : Nontrivial SuspendedPlane := by
  let a := Classical.arbitrary RealProjectivePlane
  exact ⟨CWSuspension.q (a, 0), CWSuspension.q (a, 1), fun h ↦ (show (0 : I) ≠ 1 from zero_ne_one)
    (congrArg (CWSuspension.ht (X := RealProjectivePlane)) h)⟩

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-! ### The circle factor -/

/-- The product of the acyclic complex with a circle, with an arc at a vertex. -/
abbrev KCircle := CWStick (PoincareMinusBall.Space × Circle) (point _)

namespace KCircle

/-- The attaching point is a vertex. -/
theorem cw : CWComplexSpace KCircle := point_cw _

/-- The two pieces are compact. -/
theorem compact : CompactSpace KCircle := cwStick_compactSpace

/-- The two pieces are connected and meet. -/
theorem connected : PreconnectedSpace KCircle := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer has finitely many orbits, using circle translations. -/
theorem orbits : FinitelyManyOrbitsSpace KCircle :=
  (prod_finiteStabilizerOrbits k_hasFiniteIsotopyReps exists_isFreeMotion_group
    (point (PoincareMinusBall.Space × Circle))).stick

/-- Interior points of the arc are cut points, unlike the tip. -/
theorem nonhomogeneous : ¬HomogeneousSpace KCircle := cwStick_not_homogeneous_of_preconnected _

/-- No point separates the product. -/
theorem hfpp : HomeomorphismFixedPointProperty KCircle :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- Rotation of the circle gives a fixed-point-free map on the retract. -/
theorem fpp : ¬FixedPointProperty KCircle :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- The fundamental group has a binary icosahedral factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KCircle :=
  not_abelian_of_left cwStickHomotopyEquiv K.not_abelian

/-- The circle contributes an infinite cyclic direct factor. -/
theorem infinite : ¬FiniteFundamentalGroupSpace KCircle := fun h ↦
  circle_not_finiteFundamentalGroup
    (prod_finiteFundamentalGroup_iff.mp (cwStick_finiteFundamentalGroup_iff.mp h)).2

/-- The first factor contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KCircle :=
  not_torsionFree_of_left cwStickHomotopyEquiv K.not_torsionFree

/-- Higher homotopy survives from the first factor. -/
theorem asph : ¬AsphericalSpace KCircle := fun h ↦
  K.not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- The fundamental group obstructs a multiplication. -/
theorem hspace : ¬AdmitsHSpaceStructure KCircle :=
  have : PathConnectedSpace KCircle := cwStick_pathConnectedSpace
  not_hSpace_of_not_abelian nonabelian

/-- The circle is a retract. -/
theorem qac : ¬RationallyAcyclicSpace KCircle :=
  not_rationallyAcyclic_of_right cwStickHomotopyEquiv circle_not_rationallyAcyclic

/-- The generator of the circle survives in first homology. -/
theorem first : ¬TrivialFirstHomologySpace KCircle := fun h ↦
  circle_not_trivialFirstHomology
    (prod_trivialFirstHomology_reflect.2 (cwStick_trivialFirstHomology_iff.mp h))

/-- The homology splitting for a product with a circle preserves torsion-freeness. -/
theorem homology : TorsionFreeHomologySpace KCircle :=
  have : TorsionFreeHomologySpace PoincareMinusBall.Space :=
    acyclic_torsionFreeHomology (h := PoincareMinusBall.acyclic)
  torsionFreeHomology_of_sphere cwStickHomotopyEquiv circleHomeomorphEuclSphereOne

/-- The Euler characteristic of the circle vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KCircle :=
  eulerCharacteristicZero_of_right cwStickHomotopyEquiv circle_eulerCharacteristicZero

end KCircle

/-! ### The two rationally acyclic products -/

/-- The wedge of the two acyclic complexes times the real projective plane. -/
theorem wedge_plane_rational : RationallyAcyclicSpace (W × RealProjectivePlane) :=
  (rationallyAcyclicSpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm W RealProjectivePlane).toHomotopyEquiv).mpr
    (rp2_prod_rationallyAcyclic W)

/-- Suspending the second factor preserves rational acyclicity by the two-cone cover. -/
theorem wedge_suspension_rational : RationallyAcyclicSpace (W × SuspendedPlane) :=
  have := rp2_prod_rationallyAcyclic W
  (rationallyAcyclicSpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm W SuspendedPlane).toHomotopyEquiv).mpr
    (suspension_prod_rationallyAcyclic RealProjectivePlane W)

/-- The intersection of the two cones times the wedge is path connected. -/
theorem wedge_suspension_first : TrivialFirstHomologySpace (W × SuspendedPlane) := by
  have : Subsingleton (SingularHomology ℤ W 1) := TrivialFirstHomologySpace.out
  have := suspension_prod_h1 ℤ RealProjectivePlane W
  exact ⟨(homotopyEquivSingularHomologyEquiv ℤ
    (Homeomorph.prodComm _ _).toHomotopyEquiv 1).toEquiv.subsingleton⟩

attribute [local instance] wedge_plane_rational wedge_suspension_rational wedge_suspension_first

/-! ### Arcs on triple products -/

section Triple

variable {X M : Type} [TopologicalSpace X] [TopologicalSpace M]
  {p : (W × X) × M}

/-- A motion in the last factor allows the isotopies of the wedge to be used away from the
marked fibre. -/
theorem triple_stabilizer [CompactSpace X] [T2Space X] [CompactSpace M] [T2Space M]
    (z : (W × X) × M) (hx : FiniteStabilizerOrbits z.1.2) (hm : FiniteStabilizerOrbits z.2)
    {g : I → M ≃ₜ M} (hg : IsMotion z.2 g) : FiniteStabilizerOrbits z :=
  FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    (finiteStabilizerOrbits_prod_of_motion wedge_hasFiniteIsotopyReps
      (hx.prod hm) (hg.prod_right z.1.2) z.1.1)

variable [T1Space X] [T1Space M] [Nonempty X] [Nonempty M]

private theorem triple_nonabelian : ¬AbelianFundamentalGroupSpace (CWStick _ p) :=
  not_abelian_of_left cwStickHomotopyEquiv fun h ↦
    Wedge.not_abelian (prod_abelianFundamentalGroup_iff.mp h).1

private theorem triple_infinite : ¬FiniteFundamentalGroupSpace (CWStick _ p) :=
  not_finite_of_left cwStickHomotopyEquiv fun h ↦
    WedgeTwoIcosahedral.not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

private theorem triple_torsion : ¬TorsionFreeFundamentalGroupSpace (CWStick _ p) :=
  not_torsionFree_of_left cwStickHomotopyEquiv fun h ↦
    Wedge.not_torsionFree (prod_torsionFreeFundamentalGroup_iff.mp h).1

private theorem triple_homology (hX : ¬TorsionFreeHomologySpace X) :
    ¬TorsionFreeHomologySpace (CWStick _ p) := fun h ↦
  hX (prod_torsionFreeHomology_reflect.2
    (prod_torsionFreeHomology_reflect.1 (cwStick_torsionFreeHomology_iff.mp h)))

end Triple

/-- Attaching an arc to the product of a rationally acyclic compact CW-complex and the
complex projective plane preserves the fixed-point property. -/
theorem plane_stick_fixedPoint {B : Type} [TopologicalSpace B] [PathConnectedSpace B]
    [CompactSpace B] [CWComplexSpace B] [RationallyAcyclicSpace B] (p : B × Plane) :
    FixedPointProperty (CWStick _ p) := by
  have := plane_prod_fixedPoint B
  exact PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _),
      PolishSpaces.unitInterval_fixedPointProperty⟩

/-! ### Products with spheres -/

/-- An arc at a vertex of `W × ΣℝP² × S²`. -/
abbrev WSP2 := CWStick ((W × SuspendedPlane) × EuclSphere 2) (point _)

namespace WSP2

/-- The arc is attached at a vertex. -/
theorem cw : CWComplexSpace WSP2 := point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace WSP2 := cwStick_compactSpace

/-- The pieces are connected and meet. -/
theorem connected : PreconnectedSpace WSP2 := cwStick_connectedSpace.toPreconnectedSpace

/-- The last factor supplies a motion ending in the antipodal map. -/
theorem orbits : FinitelyManyOrbitsSpace WSP2 := by
  let z := point ((W × SuspendedPlane) × EuclSphere 2)
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere z.2
  exact (triple_stabilizer z (suspension_finiteStabilizerOrbits _)
    (finiteStabilizerOrbits_of_homogeneous _) (g := g) ⟨hg.1, hg.2.2.1, hg.2.2.2 _⟩).stick

/-- The arc contains cut points and an endpoint that is not a cut point. -/
theorem nonhomogeneous : ¬HomogeneousSpace WSP2 := cwStick_not_homogeneous_of_preconnected _

/-- The attaching point is fixed. -/
theorem hfpp : HomeomorphismFixedPointProperty WSP2 :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere supplies a fixed-point-free map of the retract. -/
theorem fpp : ¬FixedPointProperty WSP2 :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- The fundamental group contains that of the wedge. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WSP2 := triple_nonabelian

/-- The fundamental group of the wedge is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WSP2 := triple_infinite

/-- A binary icosahedral subgroup contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WSP2 := triple_torsion

/-- The last factor is a retract with nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace WSP2 :=
  not_aspherical_of_right cwStickHomotopyEquiv sphere_not_aspherical

/-- A multiplication would make the fundamental group abelian. -/
theorem hspace : ¬AdmitsHSpaceStructure WSP2 :=
  have : PathConnectedSpace WSP2 := cwStick_pathConnectedSpace
  not_hSpace_of_not_abelian nonabelian

/-- The sphere contributes rational homology. -/
theorem qac : ¬RationallyAcyclicSpace WSP2 :=
  not_rationallyAcyclic_of_right cwStickHomotopyEquiv sphere_not_rationallyAcyclic

/-- The two-sphere does not change first homology. -/
theorem first : TrivialFirstHomologySpace WSP2 :=
  trivialFirstHomology_of_sphere cwStickHomotopyEquiv (j := 0) (Homeomorph.refl _)

/-- The suspended plane contributes torsion. -/
theorem homology : ¬TorsionFreeHomologySpace WSP2 := triple_homology SuspendedPlane.torsion

/-- The factors have Euler characteristics one, one and two. -/
theorem euler : ¬EulerCharacteristicZeroSpace WSP2 :=
  not_eulerCharacteristicZero cwStickHomotopyEquiv rationallyAcyclic_not_eulerCharacteristicZero
    sphere_not_eulerCharacteristicZero

end WSP2

/-- An arc at a vertex of `W × ΣℝP² × S³`. -/
abbrev WSP3 := CWStick ((W × SuspendedPlane) × ThreeSphere) (point _)

namespace WSP3

/-- The arc is attached at a vertex. -/
theorem cw : CWComplexSpace WSP3 := point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace WSP3 := cwStick_compactSpace

/-- The two connected pieces meet. -/
theorem connected : PreconnectedSpace WSP3 := cwStick_connectedSpace.toPreconnectedSpace

/-- The last factor supplies a motion by translations. -/
theorem orbits : FinitelyManyOrbitsSpace WSP3 := by
  let z := point ((W × SuspendedPlane) × ThreeSphere)
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group z.2
  exact (triple_stabilizer z (suspension_finiteStabilizerOrbits _)
    (finiteStabilizerOrbits_of_homogeneous _) (g := g) ⟨hg.1, hg.2.2.1, hg.2.2.2 _⟩).stick

/-- The arc has a tip and interior cut points. -/
theorem nonhomogeneous : ¬HomogeneousSpace WSP3 := cwStick_not_homogeneous_of_preconnected _

/-- The attaching point is fixed. -/
theorem hfpp : HomeomorphismFixedPointProperty WSP3 :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The three-sphere has a fixed-point-free translation. -/
theorem fpp : ¬FixedPointProperty WSP3 :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- The fundamental group contains that of the wedge. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WSP3 := triple_nonabelian

/-- The fundamental group of the wedge is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WSP3 := triple_infinite

/-- The first factor contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WSP3 := triple_torsion

/-- The three-sphere has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace WSP3 :=
  not_aspherical_of_right cwStickHomotopyEquiv threeSphere_not_aspherical

/-- The fundamental group obstructs a multiplication. -/
theorem hspace : ¬AdmitsHSpaceStructure WSP3 :=
  have : PathConnectedSpace WSP3 := cwStick_pathConnectedSpace
  not_hSpace_of_not_abelian nonabelian

/-- The three-sphere is a retract. -/
theorem qac : ¬RationallyAcyclicSpace WSP3 :=
  not_rationallyAcyclic_of_right cwStickHomotopyEquiv threeSphere_not_rationallyAcyclic

/-- The three-sphere does not change first homology. -/
theorem first : TrivialFirstHomologySpace WSP3 :=
  trivialFirstHomology_of_sphere cwStickHomotopyEquiv (j := 1) threeSphereHomeomorphEuclSphere3

/-- The middle factor contributes torsion in homology. -/
theorem homology : ¬TorsionFreeHomologySpace WSP3 := triple_homology SuspendedPlane.torsion

/-- The Euler characteristic of the three-sphere vanishes. -/
theorem euler : EulerCharacteristicZeroSpace WSP3 :=
  eulerCharacteristicZero_of_right cwStickHomotopyEquiv threeSphere_eulerCharacteristicZero

end WSP3

/-! ### Products with the complex projective plane -/

/-- An arc at a vertex of `W × ΣℝP² × ℂP²`. -/
abbrev WSP := CWStick ((W × SuspendedPlane) × Plane) (point _)

namespace WSP

/-- The attaching point is a vertex. -/
theorem cw : CWComplexSpace WSP := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace WSP := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace WSP := cwStick_connectedSpace.toPreconnectedSpace

/-- Projective shears move points of the last factor. -/
theorem orbits : FinitelyManyOrbitsSpace WSP := by
  let z := point ((W × SuspendedPlane) × Plane)
  exact (triple_stabilizer z (suspension_finiteStabilizerOrbits _)
    (finiteStabilizerOrbits_of_homogeneous _) (plane_isMotion z.2)).stick

/-- The tip and the interior points of the arc lie in different orbits. -/
theorem nonhomogeneous : ¬HomogeneousSpace WSP := cwStick_not_homogeneous_of_preconnected _

/-- The attaching point is fixed. -/
theorem hfpp : HomeomorphismFixedPointProperty WSP :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The base of the product with the plane is rationally acyclic. -/
theorem fpp : FixedPointProperty WSP := plane_stick_fixedPoint _

/-- The fundamental group contains that of the wedge. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WSP := triple_nonabelian

/-- The fundamental group of the wedge is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WSP := triple_infinite

/-- The first factor contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WSP := triple_torsion

/-- The complex projective plane has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace WSP :=
  not_aspherical_of_right cwStickHomotopyEquiv plane_not_aspherical

/-- The fundamental group obstructs a multiplication. -/
theorem hspace : ¬AdmitsHSpaceStructure WSP :=
  have : PathConnectedSpace WSP := cwStick_pathConnectedSpace
  not_hSpace_of_not_abelian nonabelian

/-- The plane contributes rational homology. -/
theorem qac : ¬RationallyAcyclicSpace WSP :=
  not_rationallyAcyclic_of_right cwStickHomotopyEquiv plane_not_acyclic

/-- The complex projective plane does not change first homology. -/
theorem first : TrivialFirstHomologySpace WSP :=
  cwStick_trivialFirstHomology_iff.mpr
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv
      (Homeomorph.prodComm (W × SuspendedPlane) Plane).toHomotopyEquiv).mpr
      (plane_prod_trivialFirst (W × SuspendedPlane)))

/-- The suspended plane contributes torsion. -/
theorem homology : ¬TorsionFreeHomologySpace WSP := triple_homology SuspendedPlane.torsion

/-- The factors have Euler characteristics one, one and three. -/
theorem euler : ¬EulerCharacteristicZeroSpace WSP :=
  not_eulerCharacteristicZero cwStickHomotopyEquiv rationallyAcyclic_not_eulerCharacteristicZero
    plane_not_euler_zero

end WSP

/-- An arc at a vertex of `W × ℝP² × ℂP²`. -/
abbrev WRP := CWStick ((W × RealProjectivePlane) × Plane) (point _)

namespace WRP

/-- The attaching point is a vertex. -/
theorem cw : CWComplexSpace WRP := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace WRP := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace WRP := cwStick_connectedSpace.toPreconnectedSpace

/-- Both projective planes are homogeneous and a shear moves the last coordinate. -/
theorem orbits : FinitelyManyOrbitsSpace WRP := by
  let z := point ((W × RealProjectivePlane) × Plane)
  exact (triple_stabilizer z (finiteStabilizerOrbits_of_homogeneous _)
    (finiteStabilizerOrbits_of_homogeneous _) (plane_isMotion z.2)).stick

/-- The attached arc distinguishes the tip from the cut points. -/
theorem nonhomogeneous : ¬HomogeneousSpace WRP := cwStick_not_homogeneous_of_preconnected _

/-- Every homeomorphism fixes the attaching point. -/
theorem hfpp : HomeomorphismFixedPointProperty WRP :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The base of the product with the plane is rationally acyclic. -/
theorem fpp : FixedPointProperty WRP := plane_stick_fixedPoint _

/-- The fundamental group contains that of the wedge. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WRP := triple_nonabelian

/-- The fundamental group of the wedge is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WRP := triple_infinite

/-- The first factor contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WRP := triple_torsion

/-- The complex projective plane has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace WRP :=
  not_aspherical_of_right cwStickHomotopyEquiv plane_not_aspherical

/-- The fundamental group obstructs a multiplication. -/
theorem hspace : ¬AdmitsHSpaceStructure WRP :=
  have : PathConnectedSpace WRP := cwStick_pathConnectedSpace
  not_hSpace_of_not_abelian nonabelian

/-- The complex projective plane contributes rational homology. -/
theorem qac : ¬RationallyAcyclicSpace WRP :=
  not_rationallyAcyclic_of_right cwStickHomotopyEquiv plane_not_acyclic

/-- The real projective plane contributes a summand of order two. -/
theorem first : ¬TrivialFirstHomologySpace WRP := fun h ↦
  realProjectivePlane_not_trivialFirstHomology (prod_trivialFirstHomology_reflect.2
    (prod_trivialFirstHomology_reflect.1 (cwStick_trivialFirstHomology_iff.mp h)))

/-- The real projective plane contributes torsion. -/
theorem homology : ¬TorsionFreeHomologySpace WRP :=
  triple_homology realProjectivePlane_not_torsionFreeHomology

/-- The factors have Euler characteristics one, one and three. -/
theorem euler : ¬EulerCharacteristicZeroSpace WRP :=
  not_eulerCharacteristicZero cwStickHomotopyEquiv rationallyAcyclic_not_eulerCharacteristicZero
    plane_not_euler_zero

end WRP

end TopologyByExample.MoreCWSticks

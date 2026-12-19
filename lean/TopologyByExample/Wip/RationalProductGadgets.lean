/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.AcyclicProductGadgets
public import TopologyByExample.Wip.RationalProducts

/-!
# Gadgets on `K × ℝP² × ℂP²` and `K × ΣRP² × ℂP²`

Let `K` be the acyclic binary icosahedral 2-complex. The bases `K × ℝP²` and `K × ΣRP²` are
rationally acyclic (products of a rationally acyclic space with `ℝP²` and with a suspension), so
their products with `ℂP²` have the fixed-point property. The fundamental groups are finite and
nonabelian; the projective plane (or the suspended projective plane) is a retract and puts
torsion into the homology. For each product: an oscillating mapping cylinder attached at a vertex
and an arc attached at a vertex.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.RationalProductGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres SuspensionSpheres AcyclicProducts ComplexPlane ComplexPlaneWitnesses
  OpenProblems.Solutions.Sweep30GDoubleStick AcyclicProductGadgets RationalProducts

attribute [local instance] PoincareMinusBall.cw PoincareMinusBall.compact WedgeTwoIcosahedral.cw
  WedgeTwoIcosahedral.compact unitInterval_cwComplexSpace sphere_cwComplexSpace
  Sphere.compactSpace sphere_simplyConnected threeSphere_cwComplexSpace
  threeSphere_pathConnectedSpace threeSphere_homogeneous threeSphere_nontrivial
  threeSphere_compactSpace threeSphere_simplyConnected RealProjectivePlane.compactSpace
  RealProjectivePlane.t2Space RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_cwComplexSpace realProjectivePlane_rationallyAcyclic
  SuspendedPlane.cwComplexSpace SuspendedPlane.simply SuspendedPlane.trivialFirst
  SuspendedPlane.rational plane_t2 plane_compact plane_path plane_cw plane_homogeneous
  plane_simplyConnected plane_nontrivial

local instance : T2Space PoincareMinusBall.Space := PoincareMinusBall.cw.t2
local instance : T2Space WedgeTwoIcosahedral.Space := WedgeTwoIcosahedral.cw.t2
local instance : AcyclicSpace PoincareMinusBall.Space := PoincareMinusBall.acyclic
local instance : AcyclicSpace WedgeTwoIcosahedral.Space := WedgeTwoIcosahedral.acyclic
local instance : PathConnectedSpace PoincareMinusBall.Space :=
  PoincareMinusBall.acyclic.pathConnected
local instance : PathConnectedSpace WedgeTwoIcosahedral.Space :=
  WedgeTwoIcosahedral.acyclic.pathConnected
local instance : RationallyAcyclicSpace PoincareMinusBall.Space := acyclic_rationallyAcyclic
local instance : RationallyAcyclicSpace WedgeTwoIcosahedral.Space := acyclic_rationallyAcyclic
local instance : TrivialFirstHomologySpace PoincareMinusBall.Space := acyclic_trivialFirstHomology
local instance : TrivialFirstHomologySpace WedgeTwoIcosahedral.Space :=
  acyclic_trivialFirstHomology
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : Nontrivial SuspendedPlane := by
  let a := Classical.arbitrary RealProjectivePlane
  exact ⟨CWSuspension.q (a, 0), CWSuspension.q (a, 1), fun h ↦ (show (0 : I) ≠ 1 from zero_ne_one)
    (congrArg (CWSuspension.ht (X := RealProjectivePlane)) h)⟩

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

attribute [local instance] trivialFirstHomologySpace_k_prod_suspendedPlane

/-! ### `K × ℝP² × ℂP²` -/

/-- The product `K × ℝP² × ℂP²`. -/
abbrev KRP := (PoincareMinusBall.Space × RealProjectivePlane) × Plane

namespace KRP

/-- The base `K × ℝP²` is rationally acyclic. -/
theorem baseRational : RationallyAcyclicSpace (PoincareMinusBall.Space × RealProjectivePlane) :=
  (rationallyAcyclicSpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm PoincareMinusBall.Space RealProjectivePlane).toHomotopyEquiv).mpr
    (rp2_prod_rationallyAcyclic PoincareMinusBall.Space)

attribute [local instance] baseRational

/-- The fundamental group of `K` is a nonabelian factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KRP :=
  fun h ↦ K.not_abelian
  (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).1

/-- The fundamental group is a product of finite groups. -/
theorem finite : FiniteFundamentalGroupSpace KRP :=
  prod_finiteFundamentalGroup_iff.mpr ⟨prod_finiteFundamentalGroup_iff.mpr
    ⟨PoincareMinusBall.finiteFundamentalGroup, realProjectivePlane_finiteFundamentalGroup⟩,
    simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group of `K` is a factor with torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KRP :=
  fun h ↦ K.not_torsionFree
  (prod_torsionFreeFundamentalGroup_iff.mp (prod_torsionFreeFundamentalGroup_iff.mp h).1).1

/-- The complex projective plane has a nonvanishing second homotopy group. -/
theorem asph : ¬AsphericalSpace KRP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace KRP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The projective plane is a retract, with first homology of order two. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace KRP :=
  fun h ↦ realProjectivePlane_not_trivialFirstHomology
    (prod_trivialFirstHomology_reflect.2 (prod_trivialFirstHomology_reflect.1 h))

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KRP :=
  fun h ↦ realProjectivePlane_not_torsionFreeHomology
    (prod_torsionFreeHomology_reflect.2 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KRP := by
  rw [prod_euler_iff, prod_euler_iff]
  exact not_or.mpr ⟨not_or.mpr ⟨k_not_eulerCharacteristicZeroSpace,
    realProjectivePlane_not_eulerCharacteristicZero⟩, plane_not_euler_zero⟩

/-- The base is a rationally acyclic compact CW-complex, so every Lefschetz number is
`1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty KRP :=
  have := plane_prod_fixedPoint (PoincareMinusBall.Space × RealProjectivePlane)
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point KRP) := by
  let z := point KRP
  exact FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    (finiteStabilizerOrbits_prod_of_motion k_hasFiniteIsotopyReps
      ((finiteStabilizerOrbits_of_homogeneous z.1.2).prod
        (finiteStabilizerOrbits_of_homogeneous z.2))
      ((plane_isMotion z.2).prod_right z.1.2) z.1.1)

end KRP

/-- `K × ℝP² × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KRPOsc := Attach (point KRP)

namespace KRPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KRPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KRPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KRPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KRPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KRPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty KRPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨KRP.fixedPointProperty, ComplexPlaneWitnesses.cylinder_fixedPoint⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv KRPOsc KRP := attachEquiv _

/-- The fundamental group is that of the product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KRPOsc :=
  fun h ↦ KRP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KRPOsc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KRP.finite

/-- The fundamental group is that of the product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KRPOsc :=
  fun h ↦ KRP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The complex projective plane factor has a nonvanishing second homotopy group. -/
theorem asph : ¬AsphericalSpace KRPOsc :=
  fun h ↦ KRP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace KRPOsc :=
  fun h ↦ KRP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the product, which is nonzero. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace KRPOsc :=
  fun h ↦ KRP.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The homology is that of the product, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KRPOsc :=
  fun h ↦ KRP.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is that of the product, which is not zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KRPOsc :=
  fun h ↦ KRP.not_eulerCharacteristicZeroSpace
    ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KRPOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KRPOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KRPOsc

/-- `K × ℝP² × ℂP²` with an arc attached at a vertex. -/
abbrev KRPStick := CWStick KRP (point _)

namespace KRPStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KRPStick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KRPStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KRPStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KRPStick := KRP.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KRPStick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KRPStick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty KRPStick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨KRP.fixedPointProperty, PolishSpaces.unitInterval_fixedPointProperty⟩

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KRPStick KRP := cwStickHomotopyEquiv

/-- The fundamental group is that of the product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KRPStick :=
  fun h ↦ KRP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KRPStick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KRP.finite

/-- The fundamental group is that of the product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KRPStick :=
  fun h ↦ KRP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The complex projective plane factor has a nonvanishing second homotopy group. -/
theorem asph : ¬AsphericalSpace KRPStick :=
  fun h ↦ KRP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace KRPStick :=
  fun h ↦ KRP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the product, which is nonzero. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace KRPStick :=
  fun h ↦ KRP.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The homology is that of the product, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KRPStick :=
  fun h ↦ KRP.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is that of the product, which is not zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KRPStick :=
  fun h ↦ KRP.not_eulerCharacteristicZeroSpace
    ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KRPStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KRPStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KRPStick

/-! ### `K × ΣRP² × ℂP²` -/

/-- The product `K × ΣRP² × ℂP²`. -/
abbrev KSPP := (PoincareMinusBall.Space × SuspendedPlane) × Plane

namespace KSPP

/-- The base `K × ΣRP²` is rationally acyclic. -/
theorem baseRational : RationallyAcyclicSpace (PoincareMinusBall.Space × SuspendedPlane) :=
  have := rp2_prod_rationallyAcyclic PoincareMinusBall.Space
  (rationallyAcyclicSpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm PoincareMinusBall.Space SuspendedPlane).toHomotopyEquiv).mpr
    (suspension_prod_rationallyAcyclic RealProjectivePlane PoincareMinusBall.Space)

attribute [local instance] baseRational

/-- The fundamental group of `K` is a nonabelian factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSPP :=
  fun h ↦ K.not_abelian
  (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).1

/-- The fundamental group is a product of finite groups. -/
theorem finite : FiniteFundamentalGroupSpace KSPP :=
  prod_finiteFundamentalGroup_iff.mpr ⟨prod_finiteFundamentalGroup_iff.mpr
    ⟨PoincareMinusBall.finiteFundamentalGroup, simplyConnected_finiteFundamentalGroup⟩,
    simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group of `K` is a factor with torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSPP :=
  fun h ↦ K.not_torsionFree
  (prod_torsionFreeFundamentalGroup_iff.mp (prod_torsionFreeFundamentalGroup_iff.mp h).1).1

/-- The complex projective plane has a nonvanishing second homotopy group. -/
theorem asph : ¬AsphericalSpace KSPP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace KSPP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSPP :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm (PoincareMinusBall.Space × SuspendedPlane) Plane).toHomotopyEquiv).mpr
    (plane_prod_trivialFirst (PoincareMinusBall.Space × SuspendedPlane))

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSPP :=
  fun h ↦ SuspendedPlane.torsion
    (prod_torsionFreeHomology_reflect.2 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSPP := by
  rw [prod_euler_iff, prod_euler_iff]
  exact not_or.mpr ⟨not_or.mpr ⟨k_not_eulerCharacteristicZeroSpace,
    suspendedPlane_not_eulerCharacteristicZeroSpace⟩, plane_not_euler_zero⟩

/-- The base is a rationally acyclic compact CW-complex, so every Lefschetz number is
`1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty KSPP :=
  have := plane_prod_fixedPoint (PoincareMinusBall.Space × SuspendedPlane)
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point KSPP) := by
  let z := point KSPP
  exact FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    (finiteStabilizerOrbits_prod_of_motion k_hasFiniteIsotopyReps
      ((suspension_finiteStabilizerOrbits z.1.2).prod
        (finiteStabilizerOrbits_of_homogeneous z.2))
      ((plane_isMotion z.2).prod_right z.1.2) z.1.1)

end KSPP

/-- `K × ΣRP² × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KSPPOsc := Attach (point KSPP)

namespace KSPPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KSPPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KSPPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KSPPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KSPPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KSPPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty KSPPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨KSPP.fixedPointProperty, ComplexPlaneWitnesses.cylinder_fixedPoint⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv KSPPOsc KSPP := attachEquiv _

/-- The fundamental group is that of the product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSPPOsc :=
  fun h ↦ KSPP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSPPOsc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSPP.finite

/-- The fundamental group is that of the product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSPPOsc :=
  fun h ↦ KSPP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The complex projective plane factor has a nonvanishing second homotopy group. -/
theorem asph : ¬AsphericalSpace KSPPOsc :=
  fun h ↦ KSPP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace KSPPOsc :=
  fun h ↦ KSPP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the product, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSPPOsc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSPP.first

/-- The homology is that of the product, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSPPOsc :=
  fun h ↦ KSPP.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is that of the product, which is not zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSPPOsc :=
  fun h ↦ KSPP.not_eulerCharacteristicZeroSpace
    ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSPPOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSPPOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSPPOsc

/-- `K × ΣRP² × ℂP²` with an arc attached at a vertex. -/
abbrev KSPPStick := CWStick KSPP (point _)

namespace KSPPStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KSPPStick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KSPPStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KSPPStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KSPPStick := KSPP.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KSPPStick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KSPPStick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty KSPPStick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨KSPP.fixedPointProperty, PolishSpaces.unitInterval_fixedPointProperty⟩

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KSPPStick KSPP := cwStickHomotopyEquiv

/-- The fundamental group is that of the product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSPPStick :=
  fun h ↦ KSPP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSPPStick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSPP.finite

/-- The fundamental group is that of the product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSPPStick :=
  fun h ↦ KSPP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The complex projective plane factor has a nonvanishing second homotopy group. -/
theorem asph : ¬AsphericalSpace KSPPStick :=
  fun h ↦ KSPP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace KSPPStick :=
  fun h ↦ KSPP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the product, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSPPStick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSPP.first

/-- The homology is that of the product, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSPPStick :=
  fun h ↦ KSPP.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is that of the product, which is not zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSPPStick :=
  fun h ↦ KSPP.not_eulerCharacteristicZeroSpace
    ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSPPStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSPPStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSPPStick

end TopologyByExample.RationalProductGadgets

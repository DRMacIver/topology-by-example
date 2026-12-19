/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.CWAcyclicProducts

/-!
# Gadgets on products with the complex projective plane, and on `K × ΣRP² × Sᵐ`

* `Y = B × ℂP²` for `B` one of `K`, `K ∨ K` (`K` the acyclic binary icosahedral 2-complex),
  `ℝP²` and `ΣRP²`: `Y` with an arc attached at a vertex and with an oscillating mapping
  cylinder attached at a vertex, and `ℝP² × ℂP²` itself. The base is rationally acyclic, so `Y`
  has the fixed-point property; its first homology and (for acyclic `B`) the torsion-freeness of
  its homology come from the Mayer–Vietoris sequence of the cell structure of `ℂP²`.
* `Y = K × ΣRP² × S²` and `K × ΣRP² × S³`: the paired construction, the oscillating attachment,
  the cylinder and the stick. Here `H₁(K × ΣRP²) = 0` by Mayer–Vietoris for the two cones of the
  suspension.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.AcyclicProductGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres SuspensionSpheres AcyclicProducts ComplexPlane ComplexPlaneWitnesses
  OpenProblems.Solutions.Sweep30GDoubleStick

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

/-- `H₁(K × ΣRP²) = 0`: Mayer–Vietoris for the two cones of the suspension. -/
theorem trivialFirstHomologySpace_k_prod_suspendedPlane :
    TrivialFirstHomologySpace (PoincareMinusBall.Space × SuspendedPlane) := by
  have : Subsingleton (SingularHomology ℤ PoincareMinusBall.Space 1) :=
    TrivialFirstHomologySpace.out
  have := suspension_prod_h1 ℤ RealProjectivePlane PoincareMinusBall.Space
  exact ⟨(homotopyEquivSingularHomologyEquiv ℤ
    (Homeomorph.prodComm _ _).toHomotopyEquiv 1).toEquiv.subsingleton⟩

attribute [local instance] trivialFirstHomologySpace_k_prod_suspendedPlane

/-- Every point of the complex projective plane is moved by an isotopy. -/
theorem plane_isMotion (s : Plane) : IsMotion s (exists_isMotion_plane s).choose :=
  (exists_isMotion_plane s).choose_spec

/-! ### `K × ℂP²` -/

/-- The product `K × ℂP²`. -/
abbrev KP := PoincareMinusBall.Space × Plane

namespace KP

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KP :=
  fun h ↦ K.not_abelian (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KP :=
  prod_finiteFundamentalGroup_iff.mpr
    ⟨PoincareMinusBall.finiteFundamentalGroup, simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KP :=
  fun h ↦ K.not_torsionFree (prod_torsionFreeFundamentalGroup_iff.mp h).1

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KP :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm PoincareMinusBall.Space Plane).toHomotopyEquiv).mpr
    (plane_prod_trivialFirst PoincareMinusBall.Space)

/-- The base is acyclic, so the homology is that of the projective plane. -/
theorem homology : TorsionFreeHomologySpace KP :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm PoincareMinusBall.Space Plane).toHomotopyEquiv).mpr
    (plane_prod_torsionFree PoincareMinusBall.Space)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KP :=
  by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨k_not_eulerCharacteristicZeroSpace, plane_not_euler_zero⟩

/-- The base is a rationally acyclic compact CW-complex, so every Lefschetz number is
`1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty KP :=
  have := plane_prod_fixedPoint PoincareMinusBall.Space
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point KP) :=
  finiteStabilizerOrbits_prod_of_motion k_hasFiniteIsotopyReps
    (finiteStabilizerOrbits_of_homogeneous (point KP).2) (plane_isMotion _) (point KP).1

end KP

/-- `K × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KPOsc := Attach (point KP)

namespace KPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty KPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨KP.fixedPointProperty, ComplexPlaneWitnesses.cylinder_fixedPoint⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv KPOsc KP := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KPOsc :=
  fun h ↦ KP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KPOsc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KP.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KPOsc :=
  fun h ↦ KP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KPOsc :=
  fun h ↦ KP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KPOsc :=
  fun h ↦ KP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KPOsc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KP.first

/-- The base is acyclic, so the homology is that of the projective plane. -/
theorem homology : TorsionFreeHomologySpace KPOsc :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr KP.homology

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KPOsc :=
  fun h ↦ KP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KPOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KPOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KPOsc

/-- `K × ℂP²` with an arc attached at a vertex. -/
abbrev KPStick := CWStick KP (point _)

namespace KPStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KPStick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KPStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KPStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KPStick := KP.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KPStick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KPStick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty KPStick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨KP.fixedPointProperty, PolishSpaces.unitInterval_fixedPointProperty⟩

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KPStick KP := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KPStick :=
  fun h ↦ KP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KPStick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KP.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KPStick :=
  fun h ↦ KP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KPStick :=
  fun h ↦ KP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KPStick :=
  fun h ↦ KP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KPStick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KP.first

/-- The base is acyclic, so the homology is that of the projective plane. -/
theorem homology : TorsionFreeHomologySpace KPStick :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr KP.homology

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KPStick :=
  fun h ↦ KP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KPStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KPStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KPStick

/-! ### `(K ∨ K) × ℂP²` -/

/-- The product `(K ∨ K) × ℂP²`. -/
abbrev WP := WedgeTwoIcosahedral.Space × Plane

namespace WP

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WP :=
  fun h ↦ Wedge.not_abelian (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WP :=
  fun h ↦ WedgeTwoIcosahedral.not_finiteFundamentalGroup
  (prod_finiteFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WP :=
  fun h ↦ Wedge.not_torsionFree (prod_torsionFreeFundamentalGroup_iff.mp h).1

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace WP :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm WedgeTwoIcosahedral.Space Plane).toHomotopyEquiv).mpr
    (plane_prod_trivialFirst WedgeTwoIcosahedral.Space)

/-- The base is acyclic, so the homology is that of the projective plane. -/
theorem homology : TorsionFreeHomologySpace WP :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm WedgeTwoIcosahedral.Space Plane).toHomotopyEquiv).mpr
    (plane_prod_torsionFree WedgeTwoIcosahedral.Space)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace WP :=
  by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨wedge_not_eulerCharacteristicZeroSpace, plane_not_euler_zero⟩

/-- The base is a rationally acyclic compact CW-complex, so every Lefschetz number is
`1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty WP :=
  have := plane_prod_fixedPoint WedgeTwoIcosahedral.Space
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point WP) :=
  finiteStabilizerOrbits_prod_of_motion wedge_hasFiniteIsotopyReps
    (finiteStabilizerOrbits_of_homogeneous (point WP).2) (plane_isMotion _) (point WP).1

end WP

/-- `(K ∨ K) × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev WPOsc := Attach (point WP)

namespace WPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty WPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨WP.fixedPointProperty, ComplexPlaneWitnesses.cylinder_fixedPoint⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv WPOsc WP := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WPOsc :=
  fun h ↦ WP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WPOsc :=
  fun h ↦ WP.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WPOsc :=
  fun h ↦ WP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WPOsc :=
  fun h ↦ WP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WPOsc :=
  fun h ↦ WP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace WPOsc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr WP.first

/-- The base is acyclic, so the homology is that of the projective plane. -/
theorem homology : TorsionFreeHomologySpace WPOsc :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr WP.homology

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace WPOsc :=
  fun h ↦ WP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WPOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WPOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end WPOsc

/-- `(K ∨ K) × ℂP²` with an arc attached at a vertex. -/
abbrev WPStick := CWStick WP (point _)

namespace WPStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace WPStick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace WPStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace WPStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace WPStick := WP.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace WPStick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WPStick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty WPStick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨WP.fixedPointProperty, PolishSpaces.unitInterval_fixedPointProperty⟩

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv WPStick WP := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WPStick :=
  fun h ↦ WP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WPStick :=
  fun h ↦ WP.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WPStick :=
  fun h ↦ WP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WPStick :=
  fun h ↦ WP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WPStick :=
  fun h ↦ WP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace WPStick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr WP.first

/-- The base is acyclic, so the homology is that of the projective plane. -/
theorem homology : TorsionFreeHomologySpace WPStick :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr WP.homology

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace WPStick :=
  fun h ↦ WP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WPStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WPStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end WPStick

/-! ### `ℝP² × ℂP²` -/

/-- The product `ℝP² × ℂP²`. -/
abbrev PP := RealProjectivePlane × Plane

namespace PP

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace PP :=
  prod_abelianFundamentalGroup_iff.mpr
    ⟨realProjectivePlane_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PP :=
  prod_finiteFundamentalGroup_iff.mpr
    ⟨realProjectivePlane_finiteFundamentalGroup, simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PP :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
  (prod_torsionFreeFundamentalGroup_iff.mp h).1

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PP :=
  fun h ↦ realProjectivePlane_not_trivialFirstHomology (prod_trivialFirstHomology_reflect.1 h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PP :=
  fun h ↦ realProjectivePlane_not_torsionFreeHomology (prod_torsionFreeHomology_reflect.1 h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PP :=
  by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨realProjectivePlane_not_eulerCharacteristicZero, plane_not_euler_zero⟩

/-- The base is a rationally acyclic compact CW-complex, so every Lefschetz number is
`1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty PP :=
  have := plane_prod_fixedPoint RealProjectivePlane
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point PP) :=
  (finiteStabilizerOrbits_of_homogeneous _).prod (finiteStabilizerOrbits_of_homogeneous _)

end PP

namespace PP

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace PP := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace PP := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace PP := inferInstance

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty PP := inferInstance

/-- A product of homogeneous spaces. -/
theorem homogeneous : HomogeneousSpace PP := PolishSpaces.prod_homogeneous

/-- A homogeneous space has a single orbit. -/
theorem orbits : FinitelyManyOrbitsSpace PP :=
  have := homogeneous
  HomeoGroups.homogeneous_finitelyManyOrbits

/-- A homeomorphism is a self-map. -/
theorem hfpp : HomeomorphismFixedPointProperty PP :=
  have := fixedPointProperty
  HomeoGroups.fixedPointProperty_hfpp

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure PP := fun _ ↦
  not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero fun _ ↦
    qac contractible_rationallyAcyclic)

end PP

/-- `ℝP² × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev PPOsc := Attach (point PP)

namespace PPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace PPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace PPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace PPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty PPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨PP.fixedPointProperty, ComplexPlaneWitnesses.cylinder_fixedPoint⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv PPOsc PP := attachEquiv _

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace PPOsc :=
  (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PP.abelian

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PPOsc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PP.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PPOsc :=
  fun h ↦ PP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PPOsc :=
  fun h ↦ PP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PPOsc :=
  fun h ↦ PP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PPOsc :=
  fun h ↦ PP.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PPOsc :=
  fun h ↦ PP.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PPOsc :=
  fun h ↦ PP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure PPOsc := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end PPOsc

/-- `ℝP² × ℂP²` with an arc attached at a vertex. -/
abbrev PPStick := CWStick PP (point _)

namespace PPStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace PPStick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace PPStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace PPStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace PPStick := PP.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace PPStick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PPStick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty PPStick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨PP.fixedPointProperty, PolishSpaces.unitInterval_fixedPointProperty⟩

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv PPStick PP := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace PPStick :=
  (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PP.abelian

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PPStick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PP.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PPStick :=
  fun h ↦ PP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PPStick :=
  fun h ↦ PP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PPStick :=
  fun h ↦ PP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PPStick :=
  fun h ↦ PP.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PPStick :=
  fun h ↦ PP.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PPStick :=
  fun h ↦ PP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure PPStick := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end PPStick

/-! ### `ΣRP² × ℂP²` -/

/-- The product `ΣRP² × ℂP²`. -/
abbrev SPP := SuspendedPlane × Plane

namespace SPP

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SPP :=
  prod_simplyConnected_iff.mpr ⟨inferInstance, inferInstance⟩

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SPP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SPP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace SPP :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm SuspendedPlane Plane).toHomotopyEquiv).mpr
    (plane_prod_trivialFirst SuspendedPlane)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SPP :=
  fun h ↦ SuspendedPlane.torsion (prod_torsionFreeHomology_reflect.1 h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SPP :=
  by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨suspendedPlane_not_eulerCharacteristicZeroSpace, plane_not_euler_zero⟩

/-- The base is a rationally acyclic compact CW-complex, so every Lefschetz number is
`1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty SPP :=
  have := plane_prod_fixedPoint SuspendedPlane
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point SPP) :=
  (suspension_finiteStabilizerOrbits _).prod (finiteStabilizerOrbits_of_homogeneous _)

end SPP

/-- `ΣRP² × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev SPPOsc := Attach (point SPP)

namespace SPPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace SPPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace SPPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace SPPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SPPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SPPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty SPPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨SPP.fixedPointProperty, ComplexPlaneWitnesses.cylinder_fixedPoint⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv SPPOsc SPP := attachEquiv _

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SPPOsc :=
  (e.simplyConnectedSpace_iff).mpr SPP.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SPPOsc :=
  fun h ↦ SPP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SPPOsc :=
  fun h ↦ SPP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace SPPOsc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SPP.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SPPOsc :=
  fun h ↦ SPP.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SPPOsc :=
  fun h ↦ SPP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure SPPOsc := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end SPPOsc

/-- `ΣRP² × ℂP²` with an arc attached at a vertex. -/
abbrev SPPStick := CWStick SPP (point _)

namespace SPPStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace SPPStick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace SPPStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace SPPStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace SPPStick := SPP.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace SPPStick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SPPStick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty SPPStick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨SPP.fixedPointProperty, PolishSpaces.unitInterval_fixedPointProperty⟩

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv SPPStick SPP := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SPPStick :=
  (e.simplyConnectedSpace_iff).mpr SPP.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SPPStick :=
  fun h ↦ SPP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SPPStick :=
  fun h ↦ SPP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace SPPStick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SPP.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SPPStick :=
  fun h ↦ SPP.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SPPStick :=
  fun h ↦ SPP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure SPPStick := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end SPPStick

/-! ### `K × ΣRP² × S²` -/

/-- The product `K × ΣRP² × S²`. -/
abbrev KSP2 := (PoincareMinusBall.Space × SuspendedPlane) × EuclSphere 2

namespace KSP2

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP2 :=
  fun h ↦ K.not_abelian
  (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).1

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP2 :=
  prod_finiteFundamentalGroup_iff.mpr ⟨prod_finiteFundamentalGroup_iff.mpr
    ⟨PoincareMinusBall.finiteFundamentalGroup, simplyConnected_finiteFundamentalGroup⟩,
    simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP2 :=
  fun h ↦ K.not_torsionFree
  (prod_torsionFreeFundamentalGroup_iff.mp (prod_torsionFreeFundamentalGroup_iff.mp h).1).1

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP2 :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP2 :=
  fun h ↦ sphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP2 :=
  trivialFirstHomology_prod_sphere (j := 0) (Homeomorph.refl _)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP2 :=
  fun h ↦ SuspendedPlane.torsion
  (prod_torsionFreeHomology_reflect.2 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSP2 :=
  by
  rw [prod_euler_iff, prod_euler_iff]
  exact not_or.mpr ⟨not_or.mpr ⟨k_not_eulerCharacteristicZeroSpace,
    suspendedPlane_not_eulerCharacteristicZeroSpace⟩, sphere_not_eulerCharacteristicZero⟩

/-- Finitely many orbits of the factors. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace KSP2 :=
  have := k_hasFiniteIsotopyReps.finitelyManyOrbits
  have := SuspendedPlane.orbits
  have : FinitelyManyOrbitsSpace (PoincareMinusBall.Space × SuspendedPlane) :=
    HomeoGroups.prod_finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := EuclSphere 2)
  HomeoGroups.prod_finitelyManyOrbits

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point KSP2) :=
  by
  let z := point (KSP2)
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere z.2
  exact FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    (finiteStabilizerOrbits_prod k_hasFiniteIsotopyReps ((suspension_finiteStabilizerOrbits
      z.1.2).prod
      (finiteStabilizerOrbits_of_homogeneous z.2)) (hg.prod_right (z := (z.1.2, z.2))) z.1.1)

end KSP2

/-- `K × ΣRP² × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev KSP2Paired := Paired (point KSP2)

namespace KSP2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace KSP2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace KSP2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace KSP2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KSP2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KSP2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point KSP2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KSP2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv KSP2Paired KSP2 := pairedEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP2Paired :=
  fun h ↦ KSP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP2Paired :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP2Paired :=
  fun h ↦ KSP2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP2Paired :=
  fun h ↦ KSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP2Paired :=
  fun h ↦ KSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP2Paired :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP2Paired :=
  fun h ↦ KSP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSP2Paired :=
  fun h ↦ KSP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP2Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP2Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP2Paired

/-- `K × ΣRP² × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KSP2Osc := Attach (point KSP2)

namespace KSP2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KSP2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KSP2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KSP2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KSP2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KSP2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KSP2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv KSP2Osc KSP2 := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP2Osc :=
  fun h ↦ KSP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP2Osc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP2Osc :=
  fun h ↦ KSP2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP2Osc :=
  fun h ↦ KSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP2Osc :=
  fun h ↦ KSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP2Osc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP2Osc :=
  fun h ↦ KSP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSP2Osc :=
  fun h ↦ KSP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP2Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP2Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP2Osc

/-- The cylinder over `K × ΣRP² × S²`. -/
abbrev KSP2Cyl := KSP2 × I

namespace KSP2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty KSP2Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace KSP2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace KSP2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace KSP2Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KSP2Cyl :=
  have := KSP2.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace KSP2Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KSP2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KSP2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv KSP2Cyl KSP2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP2Cyl :=
  fun h ↦ KSP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP2Cyl :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP2Cyl :=
  fun h ↦ KSP2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP2Cyl :=
  fun h ↦ KSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP2Cyl :=
  fun h ↦ KSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP2Cyl :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP2Cyl :=
  fun h ↦ KSP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSP2Cyl :=
  fun h ↦ KSP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP2Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP2Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP2Cyl

/-- `K × ΣRP² × S²` with an arc attached at a vertex. -/
abbrev KSP2Stick := CWStick KSP2 (point _)

namespace KSP2Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KSP2Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KSP2Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KSP2Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KSP2Stick := KSP2.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KSP2Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KSP2Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KSP2Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KSP2Stick KSP2 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP2Stick :=
  fun h ↦ KSP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP2Stick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP2Stick :=
  fun h ↦ KSP2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP2Stick :=
  fun h ↦ KSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP2Stick :=
  fun h ↦ KSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP2Stick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP2Stick :=
  fun h ↦ KSP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace KSP2Stick :=
  fun h ↦ KSP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP2Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP2Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP2Stick

/-! ### `K × ΣRP² × S³` -/

/-- The product `K × ΣRP² × S³`. -/
abbrev KSP3 := (PoincareMinusBall.Space × SuspendedPlane) × ThreeSphere

namespace KSP3

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP3 :=
  fun h ↦ K.not_abelian
  (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).1

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP3 :=
  prod_finiteFundamentalGroup_iff.mpr ⟨prod_finiteFundamentalGroup_iff.mpr
    ⟨PoincareMinusBall.finiteFundamentalGroup, simplyConnected_finiteFundamentalGroup⟩,
    simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP3 :=
  fun h ↦ K.not_torsionFree
  (prod_torsionFreeFundamentalGroup_iff.mp (prod_torsionFreeFundamentalGroup_iff.mp h).1).1

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP3 :=
  fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP3 :=
  fun h ↦ threeSphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP3 :=
  trivialFirstHomology_prod_sphere (j := 1) threeSphereHomeomorphEuclSphere3

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP3 :=
  fun h ↦ SuspendedPlane.torsion
  (prod_torsionFreeHomology_reflect.2 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KSP3 :=
  (prod_euler_iff _ _).mpr (Or.inr threeSphere_eulerCharacteristicZero)

/-- Finitely many orbits of the factors. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace KSP3 :=
  have := k_hasFiniteIsotopyReps.finitelyManyOrbits
  have := SuspendedPlane.orbits
  have : FinitelyManyOrbitsSpace (PoincareMinusBall.Space × SuspendedPlane) :=
    HomeoGroups.prod_finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := ThreeSphere)
  HomeoGroups.prod_finitelyManyOrbits

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point KSP3) :=
  by
  let z := point (KSP3)
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group z.2
  exact FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    (finiteStabilizerOrbits_prod k_hasFiniteIsotopyReps ((suspension_finiteStabilizerOrbits
      z.1.2).prod
      (finiteStabilizerOrbits_of_homogeneous z.2)) (hg.prod_right (z := (z.1.2, z.2))) z.1.1)

end KSP3

/-- `K × ΣRP² × S³` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev KSP3Paired := Paired (point KSP3)

namespace KSP3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace KSP3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace KSP3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace KSP3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KSP3Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KSP3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group (point KSP3).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KSP3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv KSP3Paired KSP3 := pairedEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP3Paired :=
  fun h ↦ KSP3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP3Paired :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP3Paired :=
  fun h ↦ KSP3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP3Paired :=
  fun h ↦ KSP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP3Paired :=
  fun h ↦ KSP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP3Paired :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP3Paired :=
  fun h ↦ KSP3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KSP3Paired :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr KSP3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP3Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP3Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP3Paired

/-- `K × ΣRP² × S³` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KSP3Osc := Attach (point KSP3)

namespace KSP3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KSP3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KSP3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KSP3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KSP3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KSP3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KSP3Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv KSP3Osc KSP3 := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP3Osc :=
  fun h ↦ KSP3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP3Osc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP3Osc :=
  fun h ↦ KSP3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP3Osc :=
  fun h ↦ KSP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP3Osc :=
  fun h ↦ KSP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP3Osc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP3Osc :=
  fun h ↦ KSP3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KSP3Osc :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr KSP3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP3Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP3Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP3Osc

/-- The cylinder over `K × ΣRP² × S³`. -/
abbrev KSP3Cyl := KSP3 × I

namespace KSP3Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty KSP3Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace KSP3Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace KSP3Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace KSP3Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KSP3Cyl :=
  have := KSP3.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace KSP3Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KSP3Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_group

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KSP3Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv KSP3Cyl KSP3 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP3Cyl :=
  fun h ↦ KSP3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP3Cyl :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP3Cyl :=
  fun h ↦ KSP3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP3Cyl :=
  fun h ↦ KSP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP3Cyl :=
  fun h ↦ KSP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP3Cyl :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP3Cyl :=
  fun h ↦ KSP3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KSP3Cyl :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr KSP3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP3Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP3Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP3Cyl

/-- `K × ΣRP² × S³` with an arc attached at a vertex. -/
abbrev KSP3Stick := CWStick KSP3 (point _)

namespace KSP3Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KSP3Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KSP3Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KSP3Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KSP3Stick := KSP3.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KSP3Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KSP3Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KSP3Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KSP3Stick KSP3 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KSP3Stick :=
  fun h ↦ KSP3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KSP3Stick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr KSP3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KSP3Stick :=
  fun h ↦ KSP3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KSP3Stick :=
  fun h ↦ KSP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KSP3Stick :=
  fun h ↦ KSP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base, which vanishes. -/
theorem first : TrivialFirstHomologySpace KSP3Stick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr KSP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace KSP3Stick :=
  fun h ↦ KSP3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KSP3Stick :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr KSP3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KSP3Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KSP3Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end KSP3Stick

end TopologyByExample.AcyclicProductGadgets

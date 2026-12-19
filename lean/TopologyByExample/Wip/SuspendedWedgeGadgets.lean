/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.WedgeHomology
public import TopologyByExample.Wip.AcyclicProductGadgets

/-!
# Gadgets on the wedge `(K ∨ K) ∨ ΣRP²`

Let `B = (K ∨ K) ∨ ΣRP²`, with `K` the acyclic binary icosahedral 2-complex. It is rationally
acyclic with trivial first homology, its fundamental group is infinite, nonabelian and has
torsion, and its homology has torsion.

* The prism `I × B` with an oscillating mapping cylinder attached at a vertex: rationally acyclic,
  so it has the fixed-point property.
* `B × ℂP²` with an oscillating mapping cylinder attached at a vertex: every Lefschetz number of
  `B × ℂP²` is `1 + d + d²`, so it has the fixed-point property.
* `B × S²` and `B × S³`: the paired construction and the oscillating attachment.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.SuspendedWedgeGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres SuspensionSpheres AcyclicProducts ComplexPlane ComplexPlaneWitnesses
  OpenProblems.Solutions.Sweep30GDoubleStick SuspendedWedge

attribute [local instance] unitInterval_cwComplexSpace sphere_cwComplexSpace
  Sphere.compactSpace sphere_simplyConnected threeSphere_cwComplexSpace
  threeSphere_pathConnectedSpace threeSphere_homogeneous threeSphere_nontrivial
  threeSphere_compactSpace threeSphere_simplyConnected plane_t2 plane_compact plane_path plane_cw
  plane_homogeneous plane_simplyConnected plane_nontrivial
  SuspendedWedge.cw SuspendedWedge.compact SuspendedWedge.pathConnected SuspendedWedge.nontrivial
  SuspendedWedge.rational SuspendedWedge.first

local instance : T2Space SuspendedWedge.Space := SuspendedWedge.cw.t2
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : ContractibleSpace I := PolishSpaces.unitInterval_contractible

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-- Torsion in the homology of the first factor survives. -/
theorem not_torsionFreeHomology_of_left {G B M : Type} [TopologicalSpace G] [TopologicalSpace B]
    [TopologicalSpace M] [Nonempty B] [Nonempty M] (e : ContinuousMap.HomotopyEquiv G (B × M))
    (h : ¬TorsionFreeHomologySpace B) : ¬TorsionFreeHomologySpace G := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv e]
  exact fun hp ↦ h (prod_torsionFreeHomology_reflect.1 hp)

/-! ### The prism `I × B` with an oscillating cylinder -/

/-- The prism over `B` with an oscillating mapping cylinder attached at a vertex. -/
abbrev PrismOsc := Attach (point (I × SuspendedWedge.Space))

namespace PrismOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace PrismOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace PrismOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace PrismOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PrismOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PrismOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The space is homotopy equivalent to `B`. -/
def e : ContinuousMap.HomotopyEquiv PrismOsc SuspendedWedge.Space :=
  (attachEquiv _).trans (prodContractibleSndHomotopyEquiv I SuspendedWedge.Space)

/-- The space is homotopy equivalent to `B`, which is rationally acyclic. -/
theorem rational : RationallyAcyclicSpace PrismOsc :=
  (rationallyAcyclicSpace_iff_of_homotopyEquiv e).mpr SuspendedWedge.rational

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty PrismOsc := by
  have := cw
  have := compact
  have := rational
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace PrismOsc :=
  fun h ↦ SuspendedWedge.infinite
    ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of `B`, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PrismOsc :=
  fun h ↦ SuspendedWedge.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of `B`, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PrismOsc :=
  fun h ↦ SuspendedWedge.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- Aspherical CW-complexes have torsion-free fundamental group. -/
theorem asph : ¬AsphericalSpace PrismOsc := fun _ ↦
  have := cw
  have := compact
  torsion AsphericalCW.torsionFree

/-- The first homology is that of `B`, which vanishes. -/
theorem first : TrivialFirstHomologySpace PrismOsc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SuspendedWedge.first

/-- The homology is that of `B`, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PrismOsc :=
  fun h ↦ SuspendedWedge.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- A rationally acyclic space has Euler characteristic one. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PrismOsc :=
  have := rational
  rationallyAcyclic_not_eulerCharacteristicZero

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PrismOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PrismOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PrismOsc

/-! ### `B × ℂP²` with an oscillating cylinder -/

/-- The product `B × ℂP²`. -/
abbrev BP := SuspendedWedge.Space × Plane

namespace BP

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BP :=
  fun h ↦ SuspendedWedge.nonabelian (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group of `B` is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BP :=
  fun h ↦ SuspendedWedge.infinite (prod_finiteFundamentalGroup_iff.mp h).1

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BP :=
  fun h ↦ SuspendedWedge.torsion (prod_torsionFreeFundamentalGroup_iff.mp h).1

/-- The projective plane has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the projective plane is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of `B`, which vanishes. -/
theorem first : TrivialFirstHomologySpace BP :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm SuspendedWedge.Space Plane).toHomotopyEquiv).mpr
    (plane_prod_trivialFirst SuspendedWedge.Space)

/-- The torsion in the homology of `B` survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BP :=
  fun h ↦ SuspendedWedge.not_torsionFreeHomologySpace (prod_torsionFreeHomology_reflect.1 h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace BP := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨SuspendedWedge.not_eulerCharacteristicZeroSpace, plane_not_euler_zero⟩

/-- `B` is a rationally acyclic compact CW-complex, so every Lefschetz number is `1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty BP :=
  have := plane_prod_fixedPoint SuspendedWedge.Space
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

end BP

/-- `B × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev BPOsc := Attach (point BP)

namespace BPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace BPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace BPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace BPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace BPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty BPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty BPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨BP.fixedPointProperty, ComplexPlaneWitnesses.cylinder_fixedPoint⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv BPOsc BP := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BPOsc :=
  fun h ↦ BP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BPOsc :=
  fun h ↦ BP.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BPOsc :=
  fun h ↦ BP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The projective plane has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BPOsc :=
  fun h ↦ BP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the projective plane is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BPOsc :=
  fun h ↦ BP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of `B`, which vanishes. -/
theorem first : TrivialFirstHomologySpace BPOsc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr BP.first

/-- The torsion in the homology of `B` survives. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BPOsc :=
  fun h ↦ BP.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace BPOsc :=
  fun h ↦ BP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BPOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BPOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end BPOsc

/-! ### Gadgets on `B × S²` -/

/-- The product `B × S²`. -/
abbrev BS2 := SuspendedWedge.Space × EuclSphere 2

/-- `B × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev BS2Paired := Paired (point BS2)

namespace BS2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace BS2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace BS2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace BS2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace BS2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty BS2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point BS2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty BS2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv BS2Paired BS2 := pairedEquiv _

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BS2Paired :=
  not_finite_of_left e SuspendedWedge.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS2Paired :=
  not_abelian_of_left e SuspendedWedge.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS2Paired :=
  not_torsionFree_of_left e SuspendedWedge.torsion

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS2Paired := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS2Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS2Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS2Paired :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace BS2Paired :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- The torsion in the homology of `B` survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BS2Paired :=
  not_torsionFreeHomology_of_left e SuspendedWedge.not_torsionFreeHomologySpace

/-- The factors have Euler characteristics one and two. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace BS2Paired :=
  not_eulerCharacteristicZero e SuspendedWedge.not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end BS2Paired

/-- `B × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev BS2Osc := Attach (point BS2)

namespace BS2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace BS2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace BS2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace BS2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace BS2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty BS2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty BS2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv BS2Osc BS2 := attachEquiv _

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BS2Osc :=
  not_finite_of_left e SuspendedWedge.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS2Osc :=
  not_abelian_of_left e SuspendedWedge.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS2Osc :=
  not_torsionFree_of_left e SuspendedWedge.torsion

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS2Osc := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS2Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS2Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS2Osc :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace BS2Osc :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- The torsion in the homology of `B` survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BS2Osc :=
  not_torsionFreeHomology_of_left e SuspendedWedge.not_torsionFreeHomologySpace

/-- The factors have Euler characteristics one and two. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace BS2Osc :=
  not_eulerCharacteristicZero e SuspendedWedge.not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end BS2Osc

/-! ### Gadgets on `B × S³` -/

/-- The product `B × S³`. -/
abbrev BS3 := SuspendedWedge.Space × ThreeSphere

/-- `B × S³` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev BS3Paired := Paired (point BS3)

namespace BS3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace BS3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace BS3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace BS3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace BS3Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty BS3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group (point BS3).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty BS3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv BS3Paired BS3 := pairedEquiv _

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BS3Paired :=
  not_finite_of_left e SuspendedWedge.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS3Paired :=
  not_abelian_of_left e SuspendedWedge.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS3Paired :=
  not_torsionFree_of_left e SuspendedWedge.torsion

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS3Paired := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS3Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS3Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS3Paired :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace BS3Paired :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- The torsion in the homology of `B` survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BS3Paired :=
  not_torsionFreeHomology_of_left e SuspendedWedge.not_torsionFreeHomologySpace

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace BS3Paired :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end BS3Paired

/-- `B × S³` with an oscillating mapping cylinder attached at a vertex. -/
abbrev BS3Osc := Attach (point BS3)

namespace BS3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace BS3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace BS3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace BS3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace BS3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty BS3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty BS3Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv BS3Osc BS3 := attachEquiv _

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BS3Osc :=
  not_finite_of_left e SuspendedWedge.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS3Osc :=
  not_abelian_of_left e SuspendedWedge.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS3Osc :=
  not_torsionFree_of_left e SuspendedWedge.torsion

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS3Osc := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS3Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS3Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS3Osc :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace BS3Osc :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- The torsion in the homology of `B` survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BS3Osc :=
  not_torsionFreeHomology_of_left e SuspendedWedge.not_torsionFreeHomologySpace

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace BS3Osc :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end BS3Osc

/-! ### The stick on `B` at the joining point -/

/-- `B` with an arc attached at the point where `K ∨ K` and `ΣRP²` are joined. -/
abbrev BStick := CWStick SuspendedWedge.Space (WedgeAt.inl SuspendedWedge.vertex)

namespace BStick

/-- The joining point is a `0`-cell of the wedge structure. -/
theorem cw : CWComplexSpace BStick := SuspendedWedge.stick_cw

/-- `B` and the arc are compact. -/
theorem compact : CompactSpace BStick := cwStick_compactSpace

/-- The arc meets the connected space `B`. -/
theorem connected : PreconnectedSpace BStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace BStick := SuspendedWedge.stab.stick

/-- The free end of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace BStick := cwStick_not_homogeneous_of_preconnected _

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv BStick SuspendedWedge.Space := cwStickHomotopyEquiv

/-- The space is homotopy equivalent to `B`, which is rationally acyclic. -/
theorem rational : RationallyAcyclicSpace BStick :=
  (rationallyAcyclicSpace_iff_of_homotopyEquiv e).mpr SuspendedWedge.rational

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty BStick := by
  have := cw
  have := compact
  have := rational
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- A homeomorphism is in particular a continuous self-map. -/
theorem hfpp : HomeomorphismFixedPointProperty BStick :=
  have := fpp
  HomeoGroups.fixedPointProperty_hfpp

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BStick :=
  fun h ↦ SuspendedWedge.infinite
    ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of `B`, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BStick :=
  fun h ↦ SuspendedWedge.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of `B`, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BStick :=
  fun h ↦ SuspendedWedge.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- Aspherical CW-complexes have torsion-free fundamental group. -/
theorem asph : ¬AsphericalSpace BStick := fun _ ↦
  have := cw
  have := compact
  torsion AsphericalCW.torsionFree

/-- The first homology is that of `B`, which vanishes. -/
theorem first : TrivialFirstHomologySpace BStick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SuspendedWedge.first

/-- The homology is that of `B`, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BStick :=
  fun h ↦ SuspendedWedge.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- A rationally acyclic space has Euler characteristic one. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace BStick :=
  have := rational
  rationallyAcyclic_not_eulerCharacteristicZero

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end BStick

/-- The cylinder `(B × S²) × I`. -/
abbrev BS2Cyl := BS2 × I

namespace BS2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty BS2Cyl := inferInstance

/-- A product of finite CW-complexes. -/
theorem cw : CWComplexSpace BS2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace BS2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace BS2Cyl := inferInstance

/-- Products of homeomorphisms of the factors: `B` has finitely many orbits, the sphere is
homogeneous and the interval has two orbits. -/
theorem orbits : FinitelyManyOrbitsSpace BS2Cyl :=
  have := SuspendedWedge.finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := EuclSphere 2)
  have : FinitelyManyOrbitsSpace BS2 := HomeoGroups.prod_finitelyManyOrbits
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- A cylinder on a compact CW-complex is not homogeneous. -/
theorem nonhomogeneous : ¬HomogeneousSpace BS2Cyl := cylinder_not_homogeneous

/-- A fixed-point-free homeomorphism of the sphere factor. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty BS2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty BS2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Sliding the interval coordinate to zero. -/
def e : ContinuousMap.HomotopyEquiv BS2Cyl BS2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BS2Cyl :=
  not_finite_of_left e SuspendedWedge.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS2Cyl :=
  not_abelian_of_left e SuspendedWedge.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS2Cyl :=
  not_torsionFree_of_left e SuspendedWedge.torsion

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS2Cyl := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS2Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS2Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS2Cyl :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace BS2Cyl :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- The torsion in the homology of `B` survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BS2Cyl :=
  not_torsionFreeHomology_of_left e SuspendedWedge.not_torsionFreeHomologySpace

/-- The factors have Euler characteristics one and two. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace BS2Cyl :=
  not_eulerCharacteristicZero e SuspendedWedge.not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end BS2Cyl

/-- The cylinder `(B × S³) × I`. -/
abbrev BS3Cyl := BS3 × I

namespace BS3Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty BS3Cyl := inferInstance

/-- A product of finite CW-complexes. -/
theorem cw : CWComplexSpace BS3Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace BS3Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace BS3Cyl := inferInstance

/-- Products of homeomorphisms of the factors: `B` has finitely many orbits, the sphere is
homogeneous and the interval has two orbits. -/
theorem orbits : FinitelyManyOrbitsSpace BS3Cyl :=
  have := SuspendedWedge.finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := ThreeSphere)
  have : FinitelyManyOrbitsSpace BS3 := HomeoGroups.prod_finitelyManyOrbits
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- A cylinder on a compact CW-complex is not homogeneous. -/
theorem nonhomogeneous : ¬HomogeneousSpace BS3Cyl := cylinder_not_homogeneous

/-- A fixed-point-free homeomorphism of the sphere factor. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty BS3Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_group

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty BS3Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Sliding the interval coordinate to zero. -/
def e : ContinuousMap.HomotopyEquiv BS3Cyl BS3 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BS3Cyl :=
  not_finite_of_left e SuspendedWedge.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS3Cyl :=
  not_abelian_of_left e SuspendedWedge.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS3Cyl :=
  not_torsionFree_of_left e SuspendedWedge.torsion

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS3Cyl := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS3Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS3Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS3Cyl :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace BS3Cyl :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- The torsion in the homology of `B` survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace BS3Cyl :=
  not_torsionFreeHomology_of_left e SuspendedWedge.not_torsionFreeHomologySpace

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace BS3Cyl :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end BS3Cyl

end TopologyByExample.SuspendedWedgeGadgets

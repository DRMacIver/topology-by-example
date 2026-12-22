/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.AcyclicProductGadgets
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Theorems.RigidCountableHomotopy
public import TopologyByExample.Theorems.TinyBundle013

/-!
# Gadgets on the wedge of two real projective planes

Let `W = ℝP² ∨ ℝP²` be the wedge of two real projective planes at a point. It is a rationally
acyclic compact CW-complex with the fixed-point property, and its fundamental group is
infinite. Each copy of `ℝP²` is a retract, so the fundamental group has torsion and the first
homology group is nonzero with torsion; an abelian fundamental group would be finite, since the
space has the fixed-point property, so the fundamental group is nonabelian.

* The prism `I × W` with an oscillating mapping cylinder attached at a vertex: rationally
  acyclic, with the fixed-point property and infinitely many homeomorphism orbits.
* `W × ℂP²` with an oscillating mapping cylinder attached at a vertex: every self-map has
  Lefschetz number `1 + d + d²`, so it has the fixed-point property.
* `W × S²` with oscillating mapping cylinders attached at the two ends of a prism: a free motion
  of the sphere gives a fixed-point-free homeomorphism.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.ProjectiveWedgeGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets AcyclicProducts
  ComplexPlane ComplexPlaneWitnesses

attribute [local instance] unitInterval_cwComplexSpace sphere_cwComplexSpace Sphere.compactSpace
  sphere_simplyConnected RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_cwComplexSpace plane_t2 plane_compact
  plane_path plane_cw plane_homogeneous plane_simplyConnected plane_nontrivial

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : ContractibleSpace I := PolishSpaces.unitInterval_contractible

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-- The point at which the two projective planes are joined. -/
def basePoint : RealProjectivePlane := Classical.arbitrary _

/-- The wedge of two real projective planes. -/
abbrev RW := WedgeAt RealProjectivePlane RealProjectivePlane basePoint basePoint

namespace RW

/-- The wedge of two projective planes is a CW-complex. -/
theorem cw : CWComplexSpace RW := realProjectivePlaneWedge_cwComplexSpace _ _

/-- Both summands are compact. -/
theorem compact : CompactSpace RW := realProjectivePlaneWedge_compactSpace _ _

/-- Both summands are path connected. -/
theorem pathConnected : PathConnectedSpace RW := realProjectivePlaneWedge_pathConnectedSpace _ _

/-- Both summands are rationally acyclic. -/
theorem rational : RationallyAcyclicSpace RW := realProjectivePlaneWedge_rationallyAcyclic _ _

/-- Both summands have the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty RW :=
  realProjectivePlaneWedge_fixedPointProperty _ _

attribute [local instance] cw compact pathConnected rational fixedPointProperty

/-- The inclusion of the first projective plane. -/
def incl : C(RealProjectivePlane, RW) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩

/-- The retraction onto the first projective plane. -/
def retr : C(RW, RealProjectivePlane) := ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩

theorem retr_incl : Function.LeftInverse retr incl := WedgeAt.retractLeft_inl

/-- A point of the first summand other than the wedge point gives two points. -/
theorem nontrivial : Nontrivial RW := by
  obtain ⟨x, hx⟩ := exists_ne basePoint
  refine ⟨⟨incl x, incl basePoint, fun h ↦ hx ?_⟩⟩
  have := congrArg retr h
  rwa [retr_incl x, retr_incl basePoint] at this

attribute [local instance] nontrivial

/-- The fundamental group of the wedge is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace RW :=
  OpenProblems.Solutions.WedgeCover.projectivePlane_not_finiteFundamentalGroup basePoint

/-- An abelian fundamental group of a compact connected CW-complex with the fixed-point property
is finite. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace RW := fun _ ↦
  infinite CWFirstHomology.finite_fundamentalGroup

/-- The projective plane is a retract, and its fundamental group has order two. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace RW := fun h ↦
  realProjectivePlane_not_torsionFreeFundamentalGroup
    (torsionFreeFundamentalGroupSpace_of_retract incl retr retr_incl (hY := h))

/-- Aspherical CW-complexes have torsion-free fundamental group. -/
theorem asph : ¬AsphericalSpace RW := fun _ ↦ torsion AsphericalCW.torsionFree

/-- The projective plane is a retract, with first homology of order two. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace RW := fun h ↦
  realProjectivePlane_not_trivialFirstHomology
    (trivialFirstHomology_of_retract incl retr retr_incl h)

/-- The projective plane is a retract, with torsion in its first homology. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace RW := fun h ↦
  realProjectivePlane_not_torsionFreeHomology
    (torsionFreeHomology_of_retract incl retr retr_incl h)

/-- A rationally acyclic space has Euler characteristic one. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace RW :=
  rationallyAcyclic_not_eulerCharacteristicZero

end RW

attribute [local instance] RW.cw RW.compact RW.pathConnected RW.rational RW.fixedPointProperty
  RW.nontrivial

local instance : T2Space RW := RW.cw.t2

/-! ### The prism `I × W` with an oscillating cylinder -/

/-- The prism over `ℝP² ∨ ℝP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev RWPrismOsc := Attach (point (I × RW))

namespace RWPrismOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace RWPrismOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace RWPrismOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace RWPrismOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace RWPrismOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty RWPrismOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The space is homotopy equivalent to `ℝP² ∨ ℝP²`. -/
def equiv : ContinuousMap.HomotopyEquiv RWPrismOsc RW :=
  (attachEquiv _).trans (prodContractibleSndHomotopyEquiv I RW)

/-- The space is rationally acyclic. -/
theorem rational : RationallyAcyclicSpace RWPrismOsc :=
  (rationallyAcyclicSpace_iff_of_homotopyEquiv equiv).mpr RW.rational

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty RWPrismOsc := by
  have := cw
  have := compact
  have := rational
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- The fundamental group is that of the wedge, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace RWPrismOsc := fun h ↦
  RW.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp h)

/-- The fundamental group is that of the wedge, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace RWPrismOsc := fun h ↦
  RW.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp h)

/-- The fundamental group is that of the wedge, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace RWPrismOsc := fun h ↦
  RW.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp h)

/-- The homotopy groups are those of the wedge. -/
theorem asph : ¬AsphericalSpace RWPrismOsc := fun h ↦
  RW.asph ((asphericalSpace_iff_of_homotopyEquiv equiv).mp h)

/-- The homology is that of the wedge, whose first homology is nonzero. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace RWPrismOsc := fun h ↦
  RW.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv equiv).mp h)

/-- The homology is that of the wedge, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace RWPrismOsc := fun h ↦
  RW.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv equiv).mp h)

/-- A rationally acyclic space has Euler characteristic one. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace RWPrismOsc :=
  have := rational
  rationallyAcyclic_not_eulerCharacteristicZero

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure RWPrismOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace RWPrismOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end RWPrismOsc

/-! ### `W × ℂP²` with an oscillating cylinder -/

/-- The product of `ℝP² ∨ ℝP²` and the complex projective plane. -/
abbrev RWP := RW × Plane

namespace RWP

/-- The fundamental group is that of the wedge, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace RWP :=
  fun h ↦ RW.nonabelian (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the wedge, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace RWP :=
  fun h ↦ RW.infinite (prod_finiteFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the wedge, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace RWP :=
  fun h ↦ RW.torsion (prod_torsionFreeFundamentalGroup_iff.mp h).1

/-- The complex projective plane has a nonvanishing second homotopy group. -/
theorem asph : ¬AsphericalSpace RWP :=
  fun h ↦ plane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace RWP :=
  fun h ↦ plane_not_acyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The wedge is a retract with nonzero first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace RWP :=
  fun h ↦ RW.not_trivialFirstHomologySpace (prod_trivialFirstHomology_reflect.1 h)

/-- The wedge is a retract with torsion in its homology. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace RWP :=
  fun h ↦ RW.not_torsionFreeHomologySpace (prod_torsionFreeHomology_reflect.1 h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace RWP := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨RW.not_eulerCharacteristicZeroSpace, plane_not_euler_zero⟩

/-- The base is a rationally acyclic compact CW-complex, so every Lefschetz number is
`1 + d + d²`. -/
theorem fixedPointProperty : FixedPointProperty RWP :=
  have := plane_prod_fixedPoint RW
  TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)

end RWP

/-- `(ℝP² ∨ ℝP²) × ℂP²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev RWPOsc := Attach (point RWP)

namespace RWPOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace RWPOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace RWPOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace RWPOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace RWPOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty RWPOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty RWPOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨RWP.fixedPointProperty, OscillatingCylinder.fixedPointProperty⟩

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv RWPOsc RWP := attachEquiv _

/-- The fundamental group is that of the wedge, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace RWPOsc :=
  fun h ↦ RWP.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the wedge, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace RWPOsc :=
  fun h ↦ RWP.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the wedge, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace RWPOsc :=
  fun h ↦ RWP.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The complex projective plane factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace RWPOsc :=
  fun h ↦ RWP.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the complex projective plane is a retract of that of the
product. -/
theorem qac : ¬RationallyAcyclicSpace RWPOsc :=
  fun h ↦ RWP.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the product, which is nonzero. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace RWPOsc :=
  fun h ↦ RWP.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv
    e).mp h)

/-- The homology is that of the product, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace RWPOsc :=
  fun h ↦ RWP.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv
    e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace RWPOsc :=
  fun h ↦ RWP.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure RWPOsc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace RWPOsc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end RWPOsc

/-! ### `W × S²` with paired cylinders -/

/-- The product of `ℝP² ∨ ℝP²` and the two-sphere. -/
abbrev RWS2 := RW × EuclSphere 2

/-- `(ℝP² ∨ ℝP²) × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev RWS2Paired := Paired (point RWS2)

namespace RWS2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace RWS2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace RWS2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace RWS2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace RWS2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty RWS2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point RWS2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty RWS2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv RWS2Paired RWS2 := pairedEquiv _

/-- The fundamental group is that of the wedge, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace RWS2Paired :=
  not_abelian_of_left e RW.nonabelian

/-- The fundamental group is that of the wedge, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace RWS2Paired := not_finite_of_left e RW.infinite

/-- The fundamental group is that of the wedge, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace RWS2Paired :=
  not_torsionFree_of_left e RW.torsion

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace RWS2Paired := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure RWS2Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace RWS2Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace RWS2Paired :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- The wedge is a retract with nonzero first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace RWS2Paired := fun h ↦
  RW.not_trivialFirstHomologySpace (prod_trivialFirstHomology_reflect.1
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h))

/-- The wedge is a retract with torsion in its homology. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace RWS2Paired := fun h ↦
  RW.not_torsionFreeHomologySpace (prod_torsionFreeHomology_reflect.1
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h))

/-- The two factors have Euler characteristics one and two. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace RWS2Paired :=
  not_eulerCharacteristicZero e RW.not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero

end RWS2Paired

end TopologyByExample.ProjectiveWedgeGadgets

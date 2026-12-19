/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.HSpaceTransfer

/-!
# Gadgets on `ΣRP² × S³` and `S¹ × ΣRP² × S²` that are not H-spaces

The paired construction, the oscillating attachment and the stick over `Y = ΣRP² × S³` and over
`Y = S¹ × ΣRP² × S²`. Both products retract onto the suspended projective plane `ΣRP²` with
path-connected fibres, and `ΣRP²` admits a retraction of `ΣRP² × I` onto `ΣRP² × {0} ∪ {e} × I`
at every point `e`; so an H-space structure on any of these gadgets would pass to `ΣRP²`, which
has none. The other values follow from those of `Y` along the collapse of the attachments.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.HSpaceTransferGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres OpenProblems.Solutions.Sweep30GDoubleStick SuspensionSpheres HSpaceTransfer

attribute [local instance] PoincareMinusBall.cw PoincareMinusBall.compact
  unitInterval_cwComplexSpace sphere_cwComplexSpace
  Sphere.compactSpace sphere_simplyConnected threeSphere_cwComplexSpace
  threeSphere_pathConnectedSpace threeSphere_homogeneous threeSphere_nontrivial
  threeSphere_compactSpace threeSphere_simplyConnected RealProjectivePlane.compactSpace
  RealProjectivePlane.t2Space RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_cwComplexSpace circle_cwComplexSpace Circle.nontrivial
  FigureEight.compactSpace FigureEight.cwComplexSpace FigureEight.dimAtMostOneSpace
  SuspendedPlane.cwComplexSpace SuspendedPlane.simply SuspendedPlane.trivialFirst

local instance : T2Space PoincareMinusBall.Space := PoincareMinusBall.cw.t2
local instance : PathConnectedSpace PoincareMinusBall.Space :=
  PoincareMinusBall.acyclic.pathConnected
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
local instance : Nontrivial FigureEight := Bouquet.nontrivial
local instance : PathConnectedSpace FigureEight := cw_connected_nonempty_pathConnected
local instance : Nontrivial SuspendedPlane := by
  let a := Classical.arbitrary RealProjectivePlane
  exact ⟨CWSuspension.q (a, 0), CWSuspension.q (a, 1), fun h ↦ (show (0 : I) ≠ 1 from zero_ne_one)
    (congrArg (CWSuspension.ht (X := RealProjectivePlane)) h)⟩

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

local instance : T2Space SuspendedPlane := SuspendedPlane.cwComplexSpace.t2

/-! ### Retractions onto `ΣRP²` -/

/-- The projection of `ΣRP² × S³` onto the suspended projective plane. -/
def sp3Ret : C(SP3, SuspendedPlane) := ContinuousMap.fst

/-- The section of `sp3Ret` at a chosen point of the three-sphere. -/
def sp3Sec : C(SuspendedPlane, SP3) :=
  ⟨fun a ↦ (a, Classical.arbitrary ThreeSphere), by fun_prop⟩

theorem sp3Ret_sec (a : SuspendedPlane) : sp3Ret (sp3Sec a) = a := rfl

/-- The fibres of `sp3Ret` are joined to the section inside the fibre. -/
theorem sp3_joined (y : SP3) : JoinedIn {a | sp3Ret a = sp3Ret y} (sp3Sec (sp3Ret y)) y := by
  obtain ⟨γ⟩ := PathConnectedSpace.joined (Classical.arbitrary ThreeSphere) y.2
  exact ⟨(Path.refl y.1).prod γ, fun _ ↦ rfl⟩

/-- The projection of `S¹ × ΣRP² × S²` onto the suspended projective plane. -/
def csp2Ret : C(CSP2, SuspendedPlane) := ⟨fun p ↦ p.1.2, by fun_prop⟩

/-- The section of `csp2Ret` at chosen points of the circle and the sphere. -/
def csp2Sec : C(SuspendedPlane, CSP2) :=
  ⟨fun a ↦ ((Classical.arbitrary Circle, a), Classical.arbitrary (EuclSphere 2)), by fun_prop⟩

theorem csp2Ret_sec (a : SuspendedPlane) : csp2Ret (csp2Sec a) = a := rfl

/-- The fibres of `csp2Ret` are joined to the section inside the fibre. -/
theorem csp2_joined (y : CSP2) :
    JoinedIn {a | csp2Ret a = csp2Ret y} (csp2Sec (csp2Ret y)) y := by
  obtain ⟨γ⟩ := PathConnectedSpace.joined (Classical.arbitrary Circle) y.1.1
  obtain ⟨δ⟩ := PathConnectedSpace.joined (Classical.arbitrary (EuclSphere 2)) y.2
  exact ⟨(γ.prod (Path.refl y.1.2)).prod δ, fun _ ↦ rfl⟩

/-- The stabilizer of the chosen vertex of `ΣRP² × S³` has finitely many orbits. -/
theorem sp3_stab : FiniteStabilizerOrbits (point SP3) :=
  (suspension_finiteStabilizerOrbits _).prod (finiteStabilizerOrbits_of_homogeneous _)

/-- The stabilizer of the chosen vertex of `S¹ × ΣRP² × S²` has finitely many orbits. -/
theorem csp2_stab : FiniteStabilizerOrbits (point CSP2) :=
  ((finiteStabilizerOrbits_of_homogeneous _).prod (suspension_finiteStabilizerOrbits _)).prod
    (finiteStabilizerOrbits_of_homogeneous _)

/-- `ΣRP² × S³` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev SP3Paired := Paired (point SP3)

namespace SP3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace SP3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace SP3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace SP3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SP3Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty SP3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group (point SP3).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty SP3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv SP3Paired SP3 := pairedEquiv _

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP3Paired :=
  (e.simplyConnectedSpace_iff).mpr SP3.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP3Paired :=
  fun h ↦ SP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP3Paired :=
  fun h ↦ SP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP3Paired :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP3Paired :=
  fun h ↦ SP3.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SP3Paired :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr SP3.euler

/-- An H-space structure would pass to the suspended projective plane, which has none. -/
theorem hspace : ¬AdmitsHSpaceStructure SP3Paired :=
  paired_not_hSpace suspendedPlane_hasPointRetraction suspendedPlane_not_admitsHSpaceStructure
    sp3Ret_sec sp3_joined _

end SP3Paired

/-- `ΣRP² × S³` with an oscillating mapping cylinder attached at a vertex. -/
abbrev SP3Osc := Attach (point SP3)

namespace SP3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace SP3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace SP3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace SP3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SP3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SP3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty SP3Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv SP3Osc SP3 := attachEquiv _

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP3Osc :=
  (e.simplyConnectedSpace_iff).mpr SP3.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP3Osc :=
  fun h ↦ SP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP3Osc :=
  fun h ↦ SP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP3Osc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP3Osc :=
  fun h ↦ SP3.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SP3Osc :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr SP3.euler

/-- An H-space structure would pass to the suspended projective plane, which has none. -/
theorem hspace : ¬AdmitsHSpaceStructure SP3Osc :=
  attach_not_hSpace suspendedPlane_hasPointRetraction suspendedPlane_not_admitsHSpaceStructure
    sp3Ret_sec sp3_joined _

end SP3Osc

/-- `ΣRP² × S³` with an arc attached at a vertex. -/
abbrev SP3Stick := CWStick SP3 (point _)

namespace SP3Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace SP3Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace SP3Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace SP3Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace SP3Stick := sp3_stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace SP3Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SP3Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty SP3Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv SP3Stick SP3 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP3Stick :=
  (e.simplyConnectedSpace_iff).mpr SP3.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP3Stick :=
  fun h ↦ SP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP3Stick :=
  fun h ↦ SP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP3Stick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP3Stick :=
  fun h ↦ SP3.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SP3Stick :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr SP3.euler

/-- An H-space structure would pass to the suspended projective plane, which has none. -/
theorem hspace : ¬AdmitsHSpaceStructure SP3Stick :=
  stick_not_hSpace suspendedPlane_hasPointRetraction suspendedPlane_not_admitsHSpaceStructure
    sp3Ret_sec sp3_joined _

end SP3Stick

/-- `S¹ × ΣRP² × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev CSP2Paired := Paired (point CSP2)

namespace CSP2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace CSP2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace CSP2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace CSP2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace CSP2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty CSP2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point CSP2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty CSP2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv CSP2Paired CSP2 := pairedEquiv _

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace CSP2Paired :=
  (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr CSP2.abelian

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace CSP2Paired :=
  fun h ↦ CSP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace CSP2Paired :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    CSP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace CSP2Paired :=
  fun h ↦ CSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace CSP2Paired :=
  fun h ↦ CSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace CSP2Paired :=
  fun h ↦ CSP2.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace CSP2Paired :=
  fun h ↦ CSP2.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace CSP2Paired :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr CSP2.euler

/-- An H-space structure would pass to the suspended projective plane, which has none. -/
theorem hspace : ¬AdmitsHSpaceStructure CSP2Paired :=
  paired_not_hSpace suspendedPlane_hasPointRetraction suspendedPlane_not_admitsHSpaceStructure
    csp2Ret_sec csp2_joined _

end CSP2Paired

/-- `S¹ × ΣRP² × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev CSP2Osc := Attach (point CSP2)

namespace CSP2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace CSP2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace CSP2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace CSP2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace CSP2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty CSP2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty CSP2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv CSP2Osc CSP2 := attachEquiv _

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace CSP2Osc :=
  (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr CSP2.abelian

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace CSP2Osc :=
  fun h ↦ CSP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace CSP2Osc :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    CSP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace CSP2Osc :=
  fun h ↦ CSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace CSP2Osc :=
  fun h ↦ CSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace CSP2Osc :=
  fun h ↦ CSP2.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace CSP2Osc :=
  fun h ↦ CSP2.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace CSP2Osc :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr CSP2.euler

/-- An H-space structure would pass to the suspended projective plane, which has none. -/
theorem hspace : ¬AdmitsHSpaceStructure CSP2Osc :=
  attach_not_hSpace suspendedPlane_hasPointRetraction suspendedPlane_not_admitsHSpaceStructure
    csp2Ret_sec csp2_joined _

end CSP2Osc

/-- `S¹ × ΣRP² × S²` with an arc attached at a vertex. -/
abbrev CSP2Stick := CWStick CSP2 (point _)

namespace CSP2Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace CSP2Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace CSP2Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace CSP2Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace CSP2Stick := csp2_stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace CSP2Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty CSP2Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty CSP2Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv CSP2Stick CSP2 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace CSP2Stick :=
  (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr CSP2.abelian

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace CSP2Stick :=
  fun h ↦ CSP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace CSP2Stick :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    CSP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace CSP2Stick :=
  fun h ↦ CSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace CSP2Stick :=
  fun h ↦ CSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace CSP2Stick :=
  fun h ↦ CSP2.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace CSP2Stick :=
  fun h ↦ CSP2.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace CSP2Stick :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr CSP2.euler

/-- An H-space structure would pass to the suspended projective plane, which has none. -/
theorem hspace : ¬AdmitsHSpaceStructure CSP2Stick :=
  stick_not_hSpace suspendedPlane_hasPointRetraction suspendedPlane_not_admitsHSpaceStructure
    csp2Ret_sec csp2_joined _

end CSP2Stick

end TopologyByExample.HSpaceTransferGadgets

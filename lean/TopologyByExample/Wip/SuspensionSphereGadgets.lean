/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.IcosahedralSphereGadgets
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Theorems.CWHopf

/-!
# Gadgets on products of the suspended projective plane with spheres

* Point stabilizers of a suspension `ΣX` of a homogeneous compact connected CW-complex have
  finitely many orbits at every point: lift homeomorphisms of `X` fixing the base coordinate and
  homeomorphisms of the interval fixing the height.
* Witnesses built from `Y = B × S²` or `Y = B × S³` with `B` one of `ΣRP²`, `S¹ × ΣRP²`,
  `F₈ × ΣRP²` (`F₈` the figure-eight) and `ℝP² × K` (`K` the acyclic binary icosahedral
  2-complex): the paired construction, the oscillating attachment, the cylinder and the stick,
  for the combinations whose homotopy-invariant values are settled by the product formulas,
  retractions onto factors and the splitting of the homology of a product with a sphere.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.SuspensionSpheres

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres OpenProblems.Solutions.Sweep30GDoubleStick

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

/-! ### Stabilizers -/

section Suspension

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

open CWSuspension

/-- Stabilizers of the base and of the interval act on the suspension. -/
theorem finiteStabilizerOrbits_q {x₀ : X} {t₀ : I} (hx : FiniteStabilizerOrbits x₀)
    (ht : FiniteStabilizerOrbits t₀) : FiniteStabilizerOrbits (q (x₀, t₀)) := by
  obtain ⟨S, hS, hSx⟩ := hx
  obtain ⟨T, hT, hTx⟩ := ht
  refine ⟨q '' (S ×ˢ T), (hS.prod hT).image _, fun z ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := onto z
  obtain ⟨a, ha, e, he₀, hea⟩ := hSx x
  obtain ⟨b, hb, f, hf₀, hfb⟩ := hTx t
  refine ⟨q (a, b), mem_image_of_mem _ ⟨ha, hb⟩, action e f, ?_, ?_⟩
  · change move e f _ = _
    rw [move_q, he₀, hf₀]
  · change move e f _ = _
    rw [move_q, hea, hfb]

/-- Every point stabilizer of the suspension of a homogeneous compact connected CW-complex has
finitely many orbits. -/
theorem suspension_finiteStabilizerOrbits [CWComplexSpace X] [HomogeneousSpace X]
    [PreconnectedSpace X] [Nontrivial X] (z : CWSuspension X) : FiniteStabilizerOrbits z := by
  have := unitInterval_dimAtMostOne
  rw [← base_spec z]
  exact finiteStabilizerOrbits_q (finiteStabilizerOrbits_of_homogeneous _)
    (finiteStabilizerOrbits_of_dimAtMostOne _)

end Suspension

/-! ### Facts about `ΣRP²` -/

/-- `ΣRP²` is rationally acyclic, so its Euler characteristic is one. -/
theorem suspendedPlane_not_eulerCharacteristicZeroSpace :
    ¬EulerCharacteristicZeroSpace SuspendedPlane :=
  have := SuspendedPlane.rational
  rationallyAcyclic_not_eulerCharacteristicZero

/-- `ΣRP²` has torsion in its homology, so it is not contractible. -/
theorem suspendedPlane_not_contractibleSpace : ¬ContractibleSpace SuspendedPlane := fun _ ↦
  SuspendedPlane.torsion (acyclic_torsionFreeHomology (h := contractible_acyclic))

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem suspendedPlane_not_admitsHSpaceStructure : ¬AdmitsHSpaceStructure SuspendedPlane := fun _ ↦
  suspendedPlane_not_eulerCharacteristicZeroSpace
    (cw_compact_connected_hSpace_not_contractible_eulerZero suspendedPlane_not_contractibleSpace)

/-! ### `ΣRP² × S²` -/

/-- The product `ΣRP² × S²`. -/
abbrev SP2 := SuspendedPlane × EuclSphere 2

namespace SP2

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP2 :=
  prod_simplyConnected_iff.mpr ⟨inferInstance, inferInstance⟩

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP2 :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP2 :=
  fun h ↦ sphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP2 :=
  trivialFirstHomology_prod_sphere (j := 0) (Homeomorph.refl _)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP2 :=
  fun h ↦ SuspendedPlane.torsion (prod_torsionFreeHomology_reflect.1 h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SP2 :=
  by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨suspendedPlane_not_eulerCharacteristicZeroSpace,
    sphere_not_eulerCharacteristicZero⟩

/-- Finitely many orbits of the factors. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace SP2 :=
  have := SuspendedPlane.orbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := EuclSphere 2)
  HomeoGroups.prod_finitelyManyOrbits

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point SP2) :=
  (suspension_finiteStabilizerOrbits _).prod (finiteStabilizerOrbits_of_homogeneous _)

end SP2

/-- `ΣRP² × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev SP2Paired := Paired (point SP2)

namespace SP2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace SP2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace SP2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace SP2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SP2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty SP2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point SP2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty SP2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv SP2Paired SP2 := pairedEquiv _

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP2Paired :=
  (e.simplyConnectedSpace_iff).mpr SP2.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP2Paired :=
  fun h ↦ SP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP2Paired :=
  fun h ↦ SP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP2Paired :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP2Paired :=
  fun h ↦ SP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SP2Paired :=
  fun h ↦ SP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure SP2Paired := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end SP2Paired

/-- `ΣRP² × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev SP2Osc := Attach (point SP2)

namespace SP2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace SP2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace SP2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace SP2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SP2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SP2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty SP2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv SP2Osc SP2 := attachEquiv _

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP2Osc :=
  (e.simplyConnectedSpace_iff).mpr SP2.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP2Osc :=
  fun h ↦ SP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP2Osc :=
  fun h ↦ SP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP2Osc :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP2Osc :=
  fun h ↦ SP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SP2Osc :=
  fun h ↦ SP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure SP2Osc := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end SP2Osc

/-- The cylinder over `ΣRP² × S²`. -/
abbrev SP2Cyl := SP2 × I

namespace SP2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty SP2Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace SP2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace SP2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace SP2Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace SP2Cyl :=
  have := SP2.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace SP2Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty SP2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty SP2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv SP2Cyl SP2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP2Cyl :=
  (e.simplyConnectedSpace_iff).mpr SP2.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP2Cyl :=
  fun h ↦ SP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP2Cyl :=
  fun h ↦ SP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP2Cyl :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP2Cyl :=
  fun h ↦ SP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SP2Cyl :=
  fun h ↦ SP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure SP2Cyl := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end SP2Cyl

/-- `ΣRP² × S²` with an arc attached at a vertex. -/
abbrev SP2Stick := CWStick SP2 (point _)

namespace SP2Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace SP2Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace SP2Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace SP2Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace SP2Stick := SP2.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace SP2Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SP2Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty SP2Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv SP2Stick SP2 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP2Stick :=
  (e.simplyConnectedSpace_iff).mpr SP2.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP2Stick :=
  fun h ↦ SP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP2Stick :=
  fun h ↦ SP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP2Stick :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP2.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP2Stick :=
  fun h ↦ SP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace SP2Stick :=
  fun h ↦ SP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem hspace : ¬AdmitsHSpaceStructure SP2Stick := by
  intro _
  have := cw
  have := compact
  have := connected
  exact not_eulerCharacteristicZeroSpace (cw_compact_connected_hSpace_not_contractible_eulerZero
    fun _ ↦
    qac contractible_rationallyAcyclic)

end SP2Stick

/-! ### `ΣRP² × S³` -/

/-- The product `ΣRP² × S³`. -/
abbrev SP3 := SuspendedPlane × ThreeSphere

namespace SP3

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP3 :=
  prod_simplyConnected_iff.mpr ⟨inferInstance, inferInstance⟩

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP3 :=
  fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP3 :=
  fun h ↦ threeSphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP3 :=
  trivialFirstHomology_prod_sphere (j := 1) threeSphereHomeomorphEuclSphere3

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP3 :=
  fun h ↦ SuspendedPlane.torsion (prod_torsionFreeHomology_reflect.1 h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SP3 :=
  (prod_euler_iff _ _).mpr (Or.inr threeSphere_eulerCharacteristicZero)

/-- Finitely many orbits of the factors. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace SP3 :=
  have := SuspendedPlane.orbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := ThreeSphere)
  HomeoGroups.prod_finitelyManyOrbits

end SP3

/-- The cylinder over `ΣRP² × S³`. -/
abbrev SP3Cyl := SP3 × I

namespace SP3Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty SP3Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace SP3Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace SP3Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace SP3Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace SP3Cyl :=
  have := SP3.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace SP3Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty SP3Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_group

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty SP3Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv SP3Cyl SP3 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is trivial. -/
theorem simply : SimplyConnectedSpace SP3Cyl :=
  (e.simplyConnectedSpace_iff).mpr SP3.simply

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace SP3Cyl :=
  fun h ↦ SP3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace SP3Cyl :=
  fun h ↦ SP3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology is that of the base product. -/
theorem first : TrivialFirstHomologySpace SP3Cyl :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr SP3.first

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace SP3Cyl :=
  fun h ↦ SP3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SP3Cyl :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr SP3.euler

/-- An H-space structure on a product passes to the factors. -/
theorem hspace : ¬AdmitsHSpaceStructure SP3Cyl :=
  fun h ↦ suspendedPlane_not_admitsHSpaceStructure (prod_admitsHSpaceStructure_iff.mp
    (prod_admitsHSpaceStructure_iff.mp h).1).1

end SP3Cyl

/-! ### `S¹ × ΣRP² × S²` -/

/-- The product `S¹ × ΣRP² × S²`. -/
abbrev CSP2 := (Circle × SuspendedPlane) × EuclSphere 2

namespace CSP2

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace CSP2 :=
  prod_abelianFundamentalGroup_iff.mpr ⟨prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩,
    simplyConnected_abelianFundamentalGroup⟩

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace CSP2 :=
  fun h ↦ circle_not_finiteFundamentalGroup
  (prod_finiteFundamentalGroup_iff.mp (prod_finiteFundamentalGroup_iff.mp h).1).1

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace CSP2 :=
  prod_torsionFreeFundamentalGroup_iff.mpr ⟨prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩,
    simplyConnected_torsionFreeFundamentalGroup⟩

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace CSP2 :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace CSP2 :=
  fun h ↦ sphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace CSP2 :=
  fun h ↦ circle_not_trivialFirstHomology
  (prod_trivialFirstHomology_reflect.1 (prod_trivialFirstHomology_reflect.1 h))

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace CSP2 :=
  fun h ↦ SuspendedPlane.torsion
  (prod_torsionFreeHomology_reflect.2 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace CSP2 :=
  (prod_euler_iff _ _).mpr
    (Or.inl ((prod_euler_iff _ _).mpr (Or.inl circle_eulerCharacteristicZero)))

/-- Finitely many orbits of the factors. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace CSP2 :=
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := Circle)
  have := SuspendedPlane.orbits
  have : FinitelyManyOrbitsSpace (Circle × SuspendedPlane) := HomeoGroups.prod_finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := EuclSphere 2)
  HomeoGroups.prod_finitelyManyOrbits

end CSP2

/-- The cylinder over `S¹ × ΣRP² × S²`. -/
abbrev CSP2Cyl := CSP2 × I

namespace CSP2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty CSP2Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace CSP2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace CSP2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace CSP2Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace CSP2Cyl :=
  have := CSP2.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace CSP2Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty CSP2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty CSP2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv CSP2Cyl CSP2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace CSP2Cyl :=
  (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr CSP2.abelian

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace CSP2Cyl :=
  fun h ↦ CSP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace CSP2Cyl :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    CSP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace CSP2Cyl :=
  fun h ↦ CSP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace CSP2Cyl :=
  fun h ↦ CSP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace CSP2Cyl :=
  fun h ↦ CSP2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace CSP2Cyl :=
  fun h ↦ CSP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace CSP2Cyl :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr CSP2.euler

/-- An H-space structure on a product passes to the factors. -/
theorem hspace : ¬AdmitsHSpaceStructure CSP2Cyl :=
  fun h ↦ suspendedPlane_not_admitsHSpaceStructure (prod_admitsHSpaceStructure_iff.mp
    (prod_admitsHSpaceStructure_iff.mp (prod_admitsHSpaceStructure_iff.mp h).1).1).2

end CSP2Cyl

/-! ### `F₈ × ΣRP² × S²` -/

/-- The product `F₈ × ΣRP² × S²`. -/
abbrev ESP2 := (FigureEight × SuspendedPlane) × EuclSphere 2

namespace ESP2

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace ESP2 :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
  (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).1

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace ESP2 :=
  fun h ↦ FigureEight.not_finiteFundamentalGroupSpace
  (prod_finiteFundamentalGroup_iff.mp (prod_finiteFundamentalGroup_iff.mp h).1).1

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace ESP2 :=
  prod_torsionFreeFundamentalGroup_iff.mpr ⟨prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩,
    simplyConnected_torsionFreeFundamentalGroup⟩

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace ESP2 :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace ESP2 :=
  fun h ↦ sphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace ESP2 :=
  fun h ↦ FigureEight.not_trivialFirstHomologySpace
  (prod_trivialFirstHomology_reflect.1 (prod_trivialFirstHomology_reflect.1 h))

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace ESP2 :=
  fun h ↦ SuspendedPlane.torsion
  (prod_torsionFreeHomology_reflect.2 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace ESP2 :=
  by
  rw [prod_euler_iff, prod_euler_iff]
  exact not_or.mpr ⟨not_or.mpr ⟨FigureEight.not_eulerCharacteristicZeroSpace,
    suspendedPlane_not_eulerCharacteristicZeroSpace⟩,
    sphere_not_eulerCharacteristicZero⟩

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point ESP2) :=
  ((finiteStabilizerOrbits_of_dimAtMostOne _).prod (suspension_finiteStabilizerOrbits _)).prod
    (finiteStabilizerOrbits_of_homogeneous _)

/-- Finitely many orbits, from the stabilizer of a point. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace ESP2 := stab.finitelyManyOrbits

end ESP2

/-- `F₈ × ΣRP² × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev ESP2Paired := Paired (point ESP2)

namespace ESP2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace ESP2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace ESP2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace ESP2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace ESP2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty ESP2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point ESP2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty ESP2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv ESP2Paired ESP2 := pairedEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace ESP2Paired :=
  fun h ↦ ESP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace ESP2Paired :=
  fun h ↦ ESP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace ESP2Paired :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    ESP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace ESP2Paired :=
  fun h ↦ ESP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace ESP2Paired :=
  fun h ↦ ESP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace ESP2Paired :=
  fun h ↦ ESP2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace ESP2Paired :=
  fun h ↦ ESP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace ESP2Paired :=
  fun h ↦ ESP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure ESP2Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace ESP2Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end ESP2Paired

/-- `F₈ × ΣRP² × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev ESP2Osc := Attach (point ESP2)

namespace ESP2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace ESP2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace ESP2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace ESP2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace ESP2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty ESP2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty ESP2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv ESP2Osc ESP2 := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace ESP2Osc :=
  fun h ↦ ESP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace ESP2Osc :=
  fun h ↦ ESP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace ESP2Osc :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    ESP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace ESP2Osc :=
  fun h ↦ ESP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace ESP2Osc :=
  fun h ↦ ESP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace ESP2Osc :=
  fun h ↦ ESP2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace ESP2Osc :=
  fun h ↦ ESP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace ESP2Osc :=
  fun h ↦ ESP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure ESP2Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace ESP2Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end ESP2Osc

/-- The cylinder over `F₈ × ΣRP² × S²`. -/
abbrev ESP2Cyl := ESP2 × I

namespace ESP2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty ESP2Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace ESP2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace ESP2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace ESP2Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace ESP2Cyl :=
  have := ESP2.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace ESP2Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty ESP2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty ESP2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv ESP2Cyl ESP2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace ESP2Cyl :=
  fun h ↦ ESP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace ESP2Cyl :=
  fun h ↦ ESP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace ESP2Cyl :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    ESP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace ESP2Cyl :=
  fun h ↦ ESP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace ESP2Cyl :=
  fun h ↦ ESP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace ESP2Cyl :=
  fun h ↦ ESP2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace ESP2Cyl :=
  fun h ↦ ESP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace ESP2Cyl :=
  fun h ↦ ESP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure ESP2Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace ESP2Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end ESP2Cyl

/-- `F₈ × ΣRP² × S²` with an arc attached at a vertex. -/
abbrev ESP2Stick := CWStick ESP2 (point _)

namespace ESP2Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace ESP2Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace ESP2Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace ESP2Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace ESP2Stick := ESP2.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace ESP2Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty ESP2Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty ESP2Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv ESP2Stick ESP2 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace ESP2Stick :=
  fun h ↦ ESP2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace ESP2Stick :=
  fun h ↦ ESP2.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace ESP2Stick :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    ESP2.torsionFreeFundamentalGroupSpace

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace ESP2Stick :=
  fun h ↦ ESP2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace ESP2Stick :=
  fun h ↦ ESP2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace ESP2Stick :=
  fun h ↦ ESP2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace ESP2Stick :=
  fun h ↦ ESP2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace ESP2Stick :=
  fun h ↦ ESP2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure ESP2Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace ESP2Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end ESP2Stick

/-! ### `ℝP² × K × S²` -/

/-- The product `ℝP² × K × S²`. -/
abbrev PK2 := (RealProjectivePlane × PoincareMinusBall.Space) × EuclSphere 2

namespace PK2

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK2 :=
  fun h ↦ K.not_abelian
  (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).2

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK2 :=
  prod_finiteFundamentalGroup_iff.mpr ⟨prod_finiteFundamentalGroup_iff.mpr
    ⟨realProjectivePlane_finiteFundamentalGroup, PoincareMinusBall.finiteFundamentalGroup⟩,
    simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK2 :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
  (prod_torsionFreeFundamentalGroup_iff.mp (prod_torsionFreeFundamentalGroup_iff.mp h).1).1

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK2 :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK2 :=
  fun h ↦ sphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK2 :=
  fun h ↦ realProjectivePlane_not_trivialFirstHomology
  (prod_trivialFirstHomology_reflect.1 (prod_trivialFirstHomology_reflect.1 h))

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK2 :=
  fun h ↦ realProjectivePlane_not_torsionFreeHomology
  (prod_torsionFreeHomology_reflect.1 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PK2 :=
  by
  rw [prod_euler_iff, prod_euler_iff]
  exact not_or.mpr ⟨not_or.mpr ⟨realProjectivePlane_not_eulerCharacteristicZero,
    k_not_eulerCharacteristicZeroSpace⟩,
    sphere_not_eulerCharacteristicZero⟩

/-- Finitely many orbits of the factors. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace PK2 :=
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := RealProjectivePlane)
  have := k_hasFiniteIsotopyReps.finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (RealProjectivePlane × PoincareMinusBall.Space) :=
    HomeoGroups.prod_finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := EuclSphere 2)
  HomeoGroups.prod_finitelyManyOrbits

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point PK2) :=
  by
  let z := point (PK2)
  exact FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    ((finiteStabilizerOrbits_of_homogeneous z.1.1).prod
    (prod_finiteStabilizerOrbits k_hasFiniteIsotopyReps exists_isFreeMotion_sphere (z.1.2, z.2)))

end PK2

/-- `ℝP² × K × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev PK2Paired := Paired (point PK2)

namespace PK2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PK2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PK2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PK2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PK2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PK2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point PK2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty PK2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv PK2Paired PK2 := pairedEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK2Paired :=
  fun h ↦ PK2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK2Paired :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK2Paired :=
  fun h ↦ PK2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK2Paired :=
  fun h ↦ PK2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK2Paired :=
  fun h ↦ PK2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK2Paired :=
  fun h ↦ PK2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK2Paired :=
  fun h ↦ PK2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PK2Paired :=
  fun h ↦ PK2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK2Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK2Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK2Paired

/-- `ℝP² × K × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev PK2Osc := Attach (point PK2)

namespace PK2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace PK2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace PK2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace PK2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PK2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PK2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty PK2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv PK2Osc PK2 := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK2Osc :=
  fun h ↦ PK2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK2Osc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK2Osc :=
  fun h ↦ PK2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK2Osc :=
  fun h ↦ PK2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK2Osc :=
  fun h ↦ PK2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK2Osc :=
  fun h ↦ PK2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK2Osc :=
  fun h ↦ PK2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PK2Osc :=
  fun h ↦ PK2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK2Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK2Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK2Osc

/-- The cylinder over `ℝP² × K × S²`. -/
abbrev PK2Cyl := PK2 × I

namespace PK2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty PK2Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace PK2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace PK2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace PK2Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace PK2Cyl :=
  have := PK2.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace PK2Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PK2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty PK2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv PK2Cyl PK2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK2Cyl :=
  fun h ↦ PK2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK2Cyl :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK2Cyl :=
  fun h ↦ PK2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK2Cyl :=
  fun h ↦ PK2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK2Cyl :=
  fun h ↦ PK2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK2Cyl :=
  fun h ↦ PK2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK2Cyl :=
  fun h ↦ PK2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PK2Cyl :=
  fun h ↦ PK2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK2Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK2Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK2Cyl

/-- `ℝP² × K × S²` with an arc attached at a vertex. -/
abbrev PK2Stick := CWStick PK2 (point _)

namespace PK2Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace PK2Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace PK2Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace PK2Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace PK2Stick := PK2.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace PK2Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PK2Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty PK2Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv PK2Stick PK2 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK2Stick :=
  fun h ↦ PK2.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK2Stick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK2.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK2Stick :=
  fun h ↦ PK2.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK2Stick :=
  fun h ↦ PK2.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK2Stick :=
  fun h ↦ PK2.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK2Stick :=
  fun h ↦ PK2.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK2Stick :=
  fun h ↦ PK2.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic is multiplicative and no factor has Euler characteristic zero. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace PK2Stick :=
  fun h ↦ PK2.not_eulerCharacteristicZeroSpace ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    e).mp h)

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK2Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK2Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK2Stick

/-! ### `ℝP² × K × S³` -/

/-- The product `ℝP² × K × S³`. -/
abbrev PK3 := (RealProjectivePlane × PoincareMinusBall.Space) × ThreeSphere

namespace PK3

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK3 :=
  fun h ↦ K.not_abelian
  (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).2

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK3 :=
  prod_finiteFundamentalGroup_iff.mpr ⟨prod_finiteFundamentalGroup_iff.mpr
    ⟨realProjectivePlane_finiteFundamentalGroup, PoincareMinusBall.finiteFundamentalGroup⟩,
    simplyConnected_finiteFundamentalGroup⟩

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK3 :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
  (prod_torsionFreeFundamentalGroup_iff.mp (prod_torsionFreeFundamentalGroup_iff.mp h).1).1

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK3 :=
  fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK3 :=
  fun h ↦ threeSphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK3 :=
  fun h ↦ realProjectivePlane_not_trivialFirstHomology
  (prod_trivialFirstHomology_reflect.1 (prod_trivialFirstHomology_reflect.1 h))

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK3 :=
  fun h ↦ realProjectivePlane_not_torsionFreeHomology
  (prod_torsionFreeHomology_reflect.1 (prod_torsionFreeHomology_reflect.1 h))

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace PK3 :=
  (prod_euler_iff _ _).mpr (Or.inr threeSphere_eulerCharacteristicZero)

/-- Finitely many orbits of the factors. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace PK3 :=
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := RealProjectivePlane)
  have := k_hasFiniteIsotopyReps.finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (RealProjectivePlane × PoincareMinusBall.Space) :=
    HomeoGroups.prod_finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := ThreeSphere)
  HomeoGroups.prod_finitelyManyOrbits

/-- The stabilizer of the chosen vertex has finitely many orbits. -/
theorem stab : FiniteStabilizerOrbits (point PK3) :=
  by
  let z := point (PK3)
  exact FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    ((finiteStabilizerOrbits_of_homogeneous z.1.1).prod
    (prod_finiteStabilizerOrbits k_hasFiniteIsotopyReps exists_isFreeMotion_group (z.1.2, z.2)))

end PK3

/-- `ℝP² × K × S³` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev PK3Paired := Paired (point PK3)

namespace PK3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PK3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PK3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PK3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PK3Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PK3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group (point PK3).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty PK3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv PK3Paired PK3 := pairedEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK3Paired :=
  fun h ↦ PK3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK3Paired :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK3Paired :=
  fun h ↦ PK3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK3Paired :=
  fun h ↦ PK3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK3Paired :=
  fun h ↦ PK3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK3Paired :=
  fun h ↦ PK3.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK3Paired :=
  fun h ↦ PK3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace PK3Paired :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr PK3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK3Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK3Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK3Paired

/-- `ℝP² × K × S³` with an oscillating mapping cylinder attached at a vertex. -/
abbrev PK3Osc := Attach (point PK3)

namespace PK3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace PK3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace PK3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace PK3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PK3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PK3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty PK3Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv PK3Osc PK3 := attachEquiv _

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK3Osc :=
  fun h ↦ PK3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK3Osc :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK3Osc :=
  fun h ↦ PK3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK3Osc :=
  fun h ↦ PK3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK3Osc :=
  fun h ↦ PK3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK3Osc :=
  fun h ↦ PK3.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK3Osc :=
  fun h ↦ PK3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace PK3Osc :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr PK3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK3Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK3Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK3Osc

/-- The cylinder over `ℝP² × K × S³`. -/
abbrev PK3Cyl := PK3 × I

namespace PK3Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty PK3Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace PK3Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace PK3Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace PK3Cyl := inferInstance

/-- The base and the interval have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace PK3Cyl :=
  have := PK3.finitelyManyOrbitsSpace
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace PK3Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PK3Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_group

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty PK3Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv PK3Cyl PK3 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK3Cyl :=
  fun h ↦ PK3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK3Cyl :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK3Cyl :=
  fun h ↦ PK3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK3Cyl :=
  fun h ↦ PK3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK3Cyl :=
  fun h ↦ PK3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK3Cyl :=
  fun h ↦ PK3.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK3Cyl :=
  fun h ↦ PK3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace PK3Cyl :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr PK3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK3Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK3Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK3Cyl

/-- `ℝP² × K × S³` with an arc attached at a vertex. -/
abbrev PK3Stick := CWStick PK3 (point _)

namespace PK3Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace PK3Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace PK3Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace PK3Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace PK3Stick := PK3.stab.stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace PK3Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PK3Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty PK3Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv PK3Stick PK3 := cwStickHomotopyEquiv

/-- The fundamental group is that of the base product, which is not abelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace PK3Stick :=
  fun h ↦ PK3.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of the base product, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace PK3Stick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr PK3.finite

/-- The fundamental group is that of the base product, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PK3Stick :=
  fun h ↦ PK3.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The sphere factor has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace PK3Stick :=
  fun h ↦ PK3.asph ((asphericalSpace_iff_of_homotopyEquiv e).mp h)

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace PK3Stick :=
  fun h ↦ PK3.qac ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h)

/-- The first homology of a factor is a retract of that of the product. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace PK3Stick :=
  fun h ↦ PK3.not_trivialFirstHomologySpace ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp
    h)

/-- The torsion in the homology of a factor survives in the product. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace PK3Stick :=
  fun h ↦ PK3.not_torsionFreeHomologySpace ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace PK3Stick :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr PK3.euler

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure PK3Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace PK3Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end PK3Stick

end TopologyByExample.SuspensionSpheres

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.CWSphereGadgets
public import TopologyByExample.Wip.IcosahedralComplexCW

/-!
# Gadgets on the acyclic binary icosahedral complexes and their products with spheres

Let `K` be the acyclic binary icosahedral 2-complex and `K ∨ K` the wedge of two copies.

* A stick attached at a vertex of the triangulation of `K` (or `K ∨ K`): the point stabilizers
  of a vertex have finitely many orbits (a homeomorphism fixing the vertices moves any point to
  one of finitely many representatives), so the stick has finitely many orbits; it
  keeps the fixed-point property of the rationally acyclic base.
* For `Y = K × S²`, `K × S³`, `(K ∨ K) × S²` and `(K ∨ K) × S³`: the paired construction, the
  oscillating attachment, the cylinder `Y × I` and the stick on `Y`. All four are homotopy
  equivalent to `Y`, which has nonabelian fundamental group with torsion, vanishing first
  homology, torsion-free homology, and is not rationally acyclic. The sphere factor moves freely,
  which settles the fixed-point properties and, with finitely many isotopy representatives for the
  first factor, the orbits of the stick.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IcosahedralSpheres

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  OpenProblems.Solutions.Sweep30GDoubleStick

attribute [local instance] PoincareMinusBall.cw PoincareMinusBall.compact WedgeTwoIcosahedral.cw
  WedgeTwoIcosahedral.compact unitInterval_cwComplexSpace sphere_cwComplexSpace
  Sphere.compactSpace sphere_simplyConnected threeSphere_cwComplexSpace
  threeSphere_pathConnectedSpace threeSphere_homogeneous threeSphere_nontrivial
  threeSphere_compactSpace threeSphere_simplyConnected

local instance : T2Space PoincareMinusBall.Space := PoincareMinusBall.cw.t2
local instance : T2Space WedgeTwoIcosahedral.Space := WedgeTwoIcosahedral.cw.t2
local instance : PathConnectedSpace PoincareMinusBall.Space :=
  PoincareMinusBall.acyclic.pathConnected
local instance : PathConnectedSpace WedgeTwoIcosahedral.Space :=
  WedgeTwoIcosahedral.acyclic.pathConnected
local instance : TrivialFirstHomologySpace PoincareMinusBall.Space :=
  acyclic_trivialFirstHomology (h := PoincareMinusBall.acyclic)
local instance : TrivialFirstHomologySpace WedgeTwoIcosahedral.Space :=
  acyclic_trivialFirstHomology (h := WedgeTwoIcosahedral.acyclic)
local instance : TorsionFreeHomologySpace PoincareMinusBall.Space :=
  acyclic_torsionFreeHomology (h := PoincareMinusBall.acyclic)
local instance : TorsionFreeHomologySpace WedgeTwoIcosahedral.Space :=
  acyclic_torsionFreeHomology (h := WedgeTwoIcosahedral.acyclic)
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-! ### A stick at a vertex of the realization of a finite poset -/

namespace Vertex

open McCord.Realization

variable (α : Type) [PartialOrder α] [Fintype α] [Nonempty (McCord.Realization α)]

/-- An element of the poset. -/
def elt : α := (cwSupport_nonempty (Classical.arbitrary (McCord.Realization α))).choose

/-- A one-element chain. -/
def cell : Cell α 0 :=
  ⟨{elt α}, by rw [Finset.coe_singleton]; exact subsingleton_singleton.isChain,
    Finset.card_singleton _⟩

/-- The vertex of the realization at that chain, a `0`-cell of its triangulation. -/
def vertex : McCord.Realization α := (cwComplex (α := α)).map 0 (cell α) 0

/-- A vertex is supported on a single element. -/
theorem vertex_card : (cwSupport (vertex α)).card = 1 := by
  have h : vertex α ∈ (cellMap (cell α)).target :=
    (cellMap (cell α)).map_source (Metric.mem_ball_self one_pos)
  have : cwSupport (vertex α) = (cell α).val := by
    ext a
    rw [mem_cwSupport]
    exact h a
  rw [this]
  exact (cell α).property.2

/-- A stick attached at a `0`-cell is a CW-complex. -/
theorem stick_cw : CWComplexSpace (CWStick (McCord.Realization α) (vertex α)) :=
  have := t2Space (α := α)
  cwStick_cwComplexSpace_of_zeroCell cwComplex (cell α)

/-- The stabilizer of a vertex has finitely many orbits, so the stick has finitely many
homeomorphism orbits. -/
theorem stick_orbits : FinitelyManyOrbitsSpace (CWStick (McCord.Realization α) (vertex α)) :=
  (finiteStabilizerOrbits_of_card_support (vertex_card α)).stick

end Vertex

/-! ### Facts about the factors -/

/-- Every point of `K` is moved to one of finitely many representatives by the end of an isotopy
starting at the identity. -/
theorem k_hasFiniteIsotopyReps : HasFiniteIsotopyReps PoincareMinusBall.Space :=
  @realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

/-- Every point of `K ∨ K` is moved to one of finitely many representatives by the end of an
isotopy starting at the identity. -/
theorem wedge_hasFiniteIsotopyReps : HasFiniteIsotopyReps WedgeTwoIcosahedral.Space :=
  @realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

/-- `K` is rationally acyclic, so its Euler characteristic is one. -/
theorem k_not_eulerCharacteristicZeroSpace :
    ¬EulerCharacteristicZeroSpace PoincareMinusBall.Space :=
  have : RationallyAcyclicSpace PoincareMinusBall.Space :=
    acyclic_rationallyAcyclic (h := PoincareMinusBall.acyclic)
  rationallyAcyclic_not_eulerCharacteristicZero

/-- `K ∨ K` is rationally acyclic, so its Euler characteristic is one. -/
theorem wedge_not_eulerCharacteristicZeroSpace :
    ¬EulerCharacteristicZeroSpace WedgeTwoIcosahedral.Space :=
  have : RationallyAcyclicSpace WedgeTwoIcosahedral.Space :=
    acyclic_rationallyAcyclic (h := WedgeTwoIcosahedral.acyclic)
  rationallyAcyclic_not_eulerCharacteristicZero

/-! ### The stick on `K` -/

/-- `K` with an arc attached at a vertex of its triangulation. -/
abbrev KStick := CWStick PoincareMinusBall.Space
  (@Vertex.vertex _ (specializationOrder _) (Fintype.ofFinite _) _)

namespace KStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KStick :=
  @Vertex.stick_cw _ (specializationOrder _) (Fintype.ofFinite _) _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of a vertex has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KStick :=
  @Vertex.stick_orbits _ (specializationOrder _) (Fintype.ofFinite _) _

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KStick := cwStick_not_homogeneous_of_preconnected _

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KStick PoincareMinusBall.Space := cwStickHomotopyEquiv

/-- The homology is that of `K`. -/
theorem acyclic : AcyclicSpace KStick := cwStick_acyclic_iff.mpr PoincareMinusBall.acyclic

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty KStick := by
  have := cw
  have := compact
  have : RationallyAcyclicSpace KStick := acyclic_rationallyAcyclic (h := acyclic)
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- A homeomorphism is a self-map. -/
theorem hfpp : HomeomorphismFixedPointProperty KStick :=
  have := fpp
  HomeoGroups.fixedPointProperty_hfpp

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KStick :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group is that of `K`, which is not trivial. -/
theorem simply : ¬SimplyConnectedSpace KStick := by
  rw [e.simplyConnectedSpace_iff]
  exact PoincareMinusBall.not_simplyConnected

/-- The fundamental group is that of `K`, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KStick := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact K.not_abelian

/-- The fundamental group is that of `K`, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KStick := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact K.not_torsionFree

/-- The homotopy groups are those of `K`. -/
theorem asph : ¬AsphericalSpace KStick := by
  rw [asphericalSpace_iff_of_homotopyEquiv e]
  exact K.not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- A rationally acyclic space has Euler characteristic one. -/
theorem euler : ¬EulerCharacteristicZeroSpace KStick :=
  have : RationallyAcyclicSpace KStick := acyclic_rationallyAcyclic (h := acyclic)
  rationallyAcyclic_not_eulerCharacteristicZero

end KStick

/-! ### The stick on `K ∨ K` -/

/-- `K ∨ K` with an arc attached at a vertex of its triangulation. -/
abbrev WedgeStick := CWStick WedgeTwoIcosahedral.Space
  (@Vertex.vertex _ (specializationOrder _) (Fintype.ofFinite _) _)

namespace WedgeStick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace WedgeStick :=
  @Vertex.stick_cw _ (specializationOrder _) (Fintype.ofFinite _) _

/-- Both pieces are compact. -/
theorem compact : CompactSpace WedgeStick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace WedgeStick := cwStick_connectedSpace.toPreconnectedSpace

/-- The stabilizer of a vertex has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace WedgeStick :=
  @Vertex.stick_orbits _ (specializationOrder _) (Fintype.ofFinite _) _

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace WedgeStick := cwStick_not_homogeneous_of_preconnected _

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv WedgeStick WedgeTwoIcosahedral.Space := cwStickHomotopyEquiv

/-- The homology is that of `K ∨ K`. -/
theorem acyclic : AcyclicSpace WedgeStick := cwStick_acyclic_iff.mpr WedgeTwoIcosahedral.acyclic

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty WedgeStick := by
  have := cw
  have := compact
  have : RationallyAcyclicSpace WedgeStick := acyclic_rationallyAcyclic (h := acyclic)
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- A homeomorphism is a self-map. -/
theorem hfpp : HomeomorphismFixedPointProperty WedgeStick :=
  have := fpp
  HomeoGroups.fixedPointProperty_hfpp

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WedgeStick := by
  rw [FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group is that of `K ∨ K`, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WedgeStick := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact Wedge.not_abelian

/-- The fundamental group is that of `K ∨ K`, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WedgeStick := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact Wedge.not_torsionFree

/-- The homotopy groups are those of `K ∨ K`. -/
theorem asph : ¬AsphericalSpace WedgeStick := by
  rw [asphericalSpace_iff_of_homotopyEquiv e]
  exact Wedge.not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WedgeStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WedgeStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- A rationally acyclic space has Euler characteristic one. -/
theorem euler : ¬EulerCharacteristicZeroSpace WedgeStick :=
  have : RationallyAcyclicSpace WedgeStick := acyclic_rationallyAcyclic (h := acyclic)
  rationallyAcyclic_not_eulerCharacteristicZero

end WedgeStick

/-! ### Gadgets on `K × S²` -/

/-- The product `K × S²`. -/
abbrev KS2 := PoincareMinusBall.Space × EuclSphere 2

/-- `K × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev KS2Paired := Paired (point KS2)

namespace KS2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace KS2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace KS2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace KS2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KS2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KS2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point KS2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KS2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv KS2Paired KS2 := pairedEquiv _

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS2Paired :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS2Paired := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS2Paired :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS2Paired := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS2Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KS2Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS2Paired :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS2Paired :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS2Paired :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace KS2Paired :=
  not_eulerCharacteristicZero e k_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end KS2Paired

/-- `K × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KS2Osc := Attach (point KS2)

namespace KS2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KS2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KS2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KS2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KS2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KS2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KS2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv KS2Osc KS2 := attachEquiv _

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS2Osc :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS2Osc := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS2Osc :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS2Osc := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS2Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KS2Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS2Osc :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS2Osc :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS2Osc :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace KS2Osc :=
  not_eulerCharacteristicZero e k_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end KS2Osc

/-- The cylinder over `K × S²`. -/
abbrev KS2Cyl := KS2 × I

namespace KS2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty KS2Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace KS2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace KS2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace KS2Cyl := inferInstance

/-- The first factor has finitely many isotopy representatives, and the sphere and the interval
have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KS2Cyl :=
  have := k_hasFiniteIsotopyReps.finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := EuclSphere 2)
  have : FinitelyManyOrbitsSpace KS2 := HomeoGroups.prod_finitelyManyOrbits
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace KS2Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KS2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KS2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv KS2Cyl KS2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS2Cyl :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS2Cyl := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS2Cyl :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS2Cyl := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS2Cyl :=
  have := cw
  have : PathPreconnectedSpace KS2Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS2Cyl :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS2Cyl :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS2Cyl :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace KS2Cyl :=
  not_eulerCharacteristicZero e k_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end KS2Cyl

/-- `K × S²` with an arc attached at a vertex. -/
abbrev KS2Stick := CWStick KS2 (point _)

namespace KS2Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KS2Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KS2Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KS2Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- Finitely many isotopy representatives for the first factor and a free motion of the sphere
factor. -/
theorem orbits : FinitelyManyOrbitsSpace KS2Stick :=
  (prod_finiteStabilizerOrbits k_hasFiniteIsotopyReps exists_isFreeMotion_sphere _).stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KS2Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KS2Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KS2Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KS2Stick KS2 := cwStickHomotopyEquiv

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS2Stick :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS2Stick := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS2Stick :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS2Stick := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS2Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KS2Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS2Stick :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS2Stick :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS2Stick :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace KS2Stick :=
  not_eulerCharacteristicZero e k_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end KS2Stick

/-! ### Gadgets on `K × S³` -/

/-- The product `K × S³`. -/
abbrev KS3 := PoincareMinusBall.Space × ThreeSphere

/-- `K × S³` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev KS3Paired := Paired (point KS3)

namespace KS3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace KS3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace KS3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace KS3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KS3Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KS3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group (point KS3).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KS3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv KS3Paired KS3 := pairedEquiv _

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS3Paired :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS3Paired := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS3Paired :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS3Paired := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS3Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KS3Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS3Paired :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS3Paired :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS3Paired :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KS3Paired :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end KS3Paired

/-- `K × S³` with an oscillating mapping cylinder attached at a vertex. -/
abbrev KS3Osc := Attach (point KS3)

namespace KS3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KS3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KS3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KS3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KS3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KS3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KS3Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv KS3Osc KS3 := attachEquiv _

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS3Osc :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS3Osc := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS3Osc :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS3Osc := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS3Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KS3Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS3Osc :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS3Osc :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS3Osc :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KS3Osc :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end KS3Osc

/-- The cylinder over `K × S³`. -/
abbrev KS3Cyl := KS3 × I

namespace KS3Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty KS3Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace KS3Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace KS3Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace KS3Cyl := inferInstance

/-- The first factor has finitely many isotopy representatives, and the sphere and the interval
have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace KS3Cyl :=
  have := k_hasFiniteIsotopyReps.finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := ThreeSphere)
  have : FinitelyManyOrbitsSpace KS3 := HomeoGroups.prod_finitelyManyOrbits
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace KS3Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KS3Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_group

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KS3Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv KS3Cyl KS3 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS3Cyl :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS3Cyl := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS3Cyl :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS3Cyl := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS3Cyl :=
  have := cw
  have : PathPreconnectedSpace KS3Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS3Cyl :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS3Cyl :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS3Cyl :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KS3Cyl :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end KS3Cyl

/-- `K × S³` with an arc attached at a vertex. -/
abbrev KS3Stick := CWStick KS3 (point _)

namespace KS3Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace KS3Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace KS3Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace KS3Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- Finitely many isotopy representatives for the first factor and a free motion of the sphere
factor. -/
theorem orbits : FinitelyManyOrbitsSpace KS3Stick :=
  (prod_finiteStabilizerOrbits k_hasFiniteIsotopyReps exists_isFreeMotion_group _).stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace KS3Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KS3Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty KS3Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv KS3Stick KS3 := cwStickHomotopyEquiv

/-- The fundamental group is that of `K`, which is finite. -/
theorem finite : FiniteFundamentalGroupSpace KS3Stick :=
  finite_of_left e PoincareMinusBall.finiteFundamentalGroup

/-- The fundamental group of `K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KS3Stick := not_abelian_of_left e K.not_abelian

/-- The fundamental group of `K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace KS3Stick :=
  not_torsionFree_of_left e K.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace KS3Stick := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure KS3Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace KS3Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace KS3Stick :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace KS3Stick :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace KS3Stick :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KS3Stick :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end KS3Stick

/-! ### Gadgets on `K ∨ K × S²` -/

/-- The product `K ∨ K × S²`. -/
abbrev WS2 := WedgeTwoIcosahedral.Space × EuclSphere 2

/-- `K ∨ K × S²` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev WS2Paired := Paired (point WS2)

namespace WS2Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace WS2Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace WS2Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace WS2Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WS2Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty WS2Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point WS2).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty WS2Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv WS2Paired WS2 := pairedEquiv _

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS2Paired :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS2Paired :=
  not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS2Paired :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS2Paired := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS2Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WS2Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS2Paired :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS2Paired :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS2Paired :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace WS2Paired :=
  not_eulerCharacteristicZero e wedge_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end WS2Paired

/-- `K ∨ K × S²` with an oscillating mapping cylinder attached at a vertex. -/
abbrev WS2Osc := Attach (point WS2)

namespace WS2Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WS2Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WS2Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WS2Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WS2Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WS2Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty WS2Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv WS2Osc WS2 := attachEquiv _

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS2Osc :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS2Osc := not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS2Osc :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS2Osc := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS2Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WS2Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS2Osc :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS2Osc :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS2Osc :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace WS2Osc :=
  not_eulerCharacteristicZero e wedge_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end WS2Osc

/-- The cylinder over `K ∨ K × S²`. -/
abbrev WS2Cyl := WS2 × I

namespace WS2Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty WS2Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace WS2Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace WS2Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace WS2Cyl := inferInstance

/-- The first factor has finitely many isotopy representatives, and the sphere and the interval
have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace WS2Cyl :=
  have := wedge_hasFiniteIsotopyReps.finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := EuclSphere 2)
  have : FinitelyManyOrbitsSpace WS2 := HomeoGroups.prod_finitelyManyOrbits
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace WS2Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty WS2Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_sphere

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty WS2Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv WS2Cyl WS2 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS2Cyl :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS2Cyl := not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS2Cyl :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS2Cyl := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS2Cyl :=
  have := cw
  have : PathPreconnectedSpace WS2Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS2Cyl :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS2Cyl :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS2Cyl :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace WS2Cyl :=
  not_eulerCharacteristicZero e wedge_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end WS2Cyl

/-- `K ∨ K × S²` with an arc attached at a vertex. -/
abbrev WS2Stick := CWStick WS2 (point _)

namespace WS2Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace WS2Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace WS2Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace WS2Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- Finitely many isotopy representatives for the first factor and a free motion of the sphere
factor. -/
theorem orbits : FinitelyManyOrbitsSpace WS2Stick :=
  (prod_finiteStabilizerOrbits wedge_hasFiniteIsotopyReps exists_isFreeMotion_sphere _).stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace WS2Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WS2Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty WS2Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_sphere)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv WS2Stick WS2 := cwStickHomotopyEquiv

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS2Stick :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS2Stick :=
  not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS2Stick :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS2Stick := not_aspherical_of_right e sphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS2Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WS2Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS2Stick :=
  not_rationallyAcyclic_of_right e sphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS2Stick :=
  trivialFirstHomology_of_sphere e (j := 0) (Homeomorph.refl _)

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS2Stick :=
  torsionFreeHomology_of_sphere e (Homeomorph.refl _)

/-- Both factors have Euler characteristic two or one. -/
theorem euler : ¬EulerCharacteristicZeroSpace WS2Stick :=
  not_eulerCharacteristicZero e wedge_not_eulerCharacteristicZeroSpace
    sphere_not_eulerCharacteristicZero
end WS2Stick

/-! ### Gadgets on `K ∨ K × S³` -/

/-- The product `K ∨ K × S³`. -/
abbrev WS3 := WedgeTwoIcosahedral.Space × ThreeSphere

/-- `K ∨ K × S³` with oscillating mapping cylinders at the two ends of a prism. -/
abbrev WS3Paired := Paired (point WS3)

namespace WS3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace WS3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace WS3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace WS3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WS3Paired := paired_infinite

/-- A free motion of the sphere factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty WS3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group (point WS3).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty WS3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Collapsing the cylinders and the prism. -/
def e : ContinuousMap.HomotopyEquiv WS3Paired WS3 := pairedEquiv _

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS3Paired :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS3Paired :=
  not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS3Paired :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS3Paired := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS3Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WS3Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS3Paired :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS3Paired :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS3Paired :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace WS3Paired :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end WS3Paired

/-- `K ∨ K × S³` with an oscillating mapping cylinder attached at a vertex. -/
abbrev WS3Osc := Attach (point WS3)

namespace WS3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WS3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WS3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WS3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WS3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WS3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty WS3Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv WS3Osc WS3 := attachEquiv _

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS3Osc :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS3Osc := not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS3Osc :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS3Osc := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS3Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WS3Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS3Osc :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS3Osc :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS3Osc :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace WS3Osc :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end WS3Osc

/-- The cylinder over `K ∨ K × S³`. -/
abbrev WS3Cyl := WS3 × I

namespace WS3Cyl

/-- A product of nonempty spaces. -/
theorem nonempty : Nonempty WS3Cyl := inferInstance

/-- A product of compact CW-complexes. -/
theorem cw : CWComplexSpace WS3Cyl := inferInstance

/-- A product of compact spaces. -/
theorem compact : CompactSpace WS3Cyl := inferInstance

/-- A product of connected spaces. -/
theorem connected : PreconnectedSpace WS3Cyl := inferInstance

/-- The first factor has finitely many isotopy representatives, and the sphere and the interval
have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace WS3Cyl :=
  have := wedge_hasFiniteIsotopyReps.finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := ThreeSphere)
  have : FinitelyManyOrbitsSpace WS3 := HomeoGroups.prod_finitelyManyOrbits
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- The two boundary components are not interior points. -/
theorem nonhomogeneous : ¬HomogeneousSpace WS3Cyl := cylinder_not_homogeneous

/-- A free motion of the sphere factor ends in a fixed-point-free homeomorphism. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty WS3Cyl :=
  prod_cylinder_not_hfpp exists_isFreeMotion_group

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty WS3Cyl :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- Contracting the interval. -/
def e : ContinuousMap.HomotopyEquiv WS3Cyl WS3 :=
  have := PolishSpaces.unitInterval_contractible
  prodHomotopyEquivOfContractibleRight

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS3Cyl :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS3Cyl := not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS3Cyl :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS3Cyl := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS3Cyl :=
  have := cw
  have : PathPreconnectedSpace WS3Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS3Cyl :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS3Cyl :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS3Cyl :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace WS3Cyl :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end WS3Cyl

/-- `K ∨ K × S³` with an arc attached at a vertex. -/
abbrev WS3Stick := CWStick WS3 (point _)

namespace WS3Stick

/-- The arc is attached at a `0`-cell. -/
theorem cw : CWComplexSpace WS3Stick := point_cw _

/-- Both pieces are compact. -/
theorem compact : CompactSpace WS3Stick := cwStick_compactSpace

/-- Both pieces are connected and meet. -/
theorem connected : PreconnectedSpace WS3Stick := cwStick_connectedSpace.toPreconnectedSpace

/-- Finitely many isotopy representatives for the first factor and a free motion of the sphere
factor. -/
theorem orbits : FinitelyManyOrbitsSpace WS3Stick :=
  (prod_finiteStabilizerOrbits wedge_hasFiniteIsotopyReps exists_isFreeMotion_group _).stick

/-- The endpoint of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace WS3Stick := cwStick_not_homogeneous_of_preconnected _

/-- No point disconnects the product, so every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WS3Stick :=
  cwStick_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2) _

/-- The sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty WS3Stick :=
  cwStick_not_fixedPointProperty (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv WS3Stick WS3 := cwStickHomotopyEquiv

/-- The fundamental group is that of `K ∨ K`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace WS3Stick :=
  not_finite_of_left e WedgeTwoIcosahedral.not_finiteFundamentalGroup

/-- The fundamental group of `K ∨ K` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace WS3Stick :=
  not_abelian_of_left e Wedge.not_abelian

/-- The fundamental group of `K ∨ K` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WS3Stick :=
  not_torsionFree_of_left e Wedge.not_torsionFree

/-- The sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace WS3Stick := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure WS3Stick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace WS3Stick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace WS3Stick :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- `H₁(B × Sᵏ) ≅ H₁(B) = 0` for `k ≥ 2`. -/
theorem first : TrivialFirstHomologySpace WS3Stick :=
  trivialFirstHomology_of_sphere e (j := 1) threeSphereHomeomorphEuclSphere3

/-- Both summands of the sphere-product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace WS3Stick :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of `S³` vanishes. -/
theorem euler : EulerCharacteristicZeroSpace WS3Stick :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero
end WS3Stick

end TopologyByExample.IcosahedralSpheres

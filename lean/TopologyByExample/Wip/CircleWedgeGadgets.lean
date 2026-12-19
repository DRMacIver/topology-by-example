/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.WedgeHomology

/-!
# Gadgets on the wedge `S¹ ∨ K`

Let `B = S¹ ∨ K`, where `K` is the acyclic binary icosahedral 2-complex, joined at a point of the
circle and a vertex of the triangulation of `K`. It is a compact connected CW-complex. Its
fundamental group is infinite (the circle is a retract), nonabelian and has torsion (`K` is a
retract), its first homology is nonzero (the circle is a retract), and its homology is
torsion-free: Mayer–Vietoris for neighbourhoods of the summands that contract onto them, with
contractible intersection, makes the homology in positive degrees the sum of that of the circle
and of `K`.

On `B × S³`: the paired construction, the oscillating attachment and the cylinder. The Euler
characteristic of the three-sphere vanishes, so every one of them has Euler characteristic zero.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.CircleWedgeGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres SuspensionSpheres OpenProblems.Solutions.Sweep30GDoubleStick

attribute [local instance] PoincareMinusBall.cw PoincareMinusBall.compact
  unitInterval_cwComplexSpace threeSphere_cwComplexSpace threeSphere_pathConnectedSpace
  threeSphere_homogeneous threeSphere_nontrivial threeSphere_compactSpace
  threeSphere_simplyConnected circle_cwComplexSpace

local instance : T2Space PoincareMinusBall.Space := PoincareMinusBall.cw.t2
local instance : AcyclicSpace PoincareMinusBall.Space := PoincareMinusBall.acyclic
local instance : PathConnectedSpace PoincareMinusBall.Space :=
  PoincareMinusBall.acyclic.pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
local instance : Nontrivial Circle := ⟨⟨1, -1, fun h ↦ by
  have := congrArg Subtype.val h; norm_num at this⟩⟩
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-! ### The base `B = S¹ ∨ K` -/

namespace Base

/-- The vertex of `K` at which the wedge is formed, a `0`-cell of its triangulation. -/
abbrev vertex : PoincareMinusBall.Space :=
  @Vertex.vertex _ (specializationOrder _) (Fintype.ofFinite _) _

/-- The wedge `S¹ ∨ K`. -/
abbrev Space := WedgeAt Circle PoincareMinusBall.Space 1 vertex

/-- Join at `0`-cells, then move the circle's `0`-cell to `1` by a rotation. -/
theorem cw : CWComplexSpace Space := by
  obtain ⟨c⟩ := circle_cwComplexSpace.cw
  have := circle_cwComplexSpace.t2
  let i := Classical.choice (cwComplex_exists_zeroCell c (1 : Circle))
  obtain ⟨f, hf⟩ := (topologicalGroup_homogeneous Circle).out (c.map 0 i 0) 1
  have : CWComplexSpace (WedgeAt Circle PoincareMinusBall.Space (c.map 0 i 0) vertex) :=
    WedgeAt.cwComplexSpace_of_zeroCells c
      (@McCord.Realization.cwComplex _ (specializationOrder _) (Fintype.ofFinite _)) i
      (@Vertex.cell _ (specializationOrder _) (Fintype.ofFinite _) _)
  exact cwComplexSpace_of_homeomorph (hX := this)
    (WedgeAt.congrHomeomorph (x := c.map 0 i 0) (y := vertex) f (Homeomorph.refl _) hf rfl)

/-- Both summands are compact. -/
theorem compact : CompactSpace Space := WedgeAt.compactSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Both summands are path-connected. -/
theorem pathConnected : PathConnectedSpace Space := WedgeAt.pathConnectedSpace_of_summands

attribute [local instance] cw compact pathConnected

local instance : T2Space Space := cw.t2

/-- The circle has two distinct points. -/
theorem nontrivial : Nontrivial Space := WedgeAt.nontrivial_of_left

attribute [local instance] nontrivial

/-- The inclusion of the circle. -/
def inclLeft : C(Circle, Space) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩

/-- The retraction onto the circle. -/
def retrLeft : C(Space, Circle) := ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩

/-- The inclusion of `K`. -/
def inclRight : C(PoincareMinusBall.Space, Space) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩

/-- The retraction onto `K`. -/
def retrRight : C(Space, PoincareMinusBall.Space) :=
  ⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩

theorem retrLeft_inclLeft : LeftInverse retrLeft inclLeft := WedgeAt.retractLeft_inl

theorem retrRight_inclRight : LeftInverse retrRight inclRight := WedgeAt.retractRight_inr

/-- The circle is a retract, with infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := fun h ↦
  circle_not_finiteFundamentalGroup
    (finiteFundamentalGroupSpace_of_retract inclLeft retrLeft retrLeft_inclLeft h)

/-- `K` is a retract, with nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := fun h ↦
  K.not_abelian (abelianFundamentalGroupSpace_of_retract inclRight retrRight retrRight_inclRight
    (h := h))

/-- `K` is a retract, and its fundamental group has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Space := fun h ↦
  K.not_torsionFree
    (torsionFreeFundamentalGroupSpace_of_retract inclRight retrRight retrRight_inclRight (hY := h))

/-- Mayer–Vietoris for the chart domain of the circle at `1` and the open star of the vertex. -/
theorem homology : TorsionFreeHomologySpace Space :=
  WedgeAt.torsionFreeHomologySpace_of_contractions circle_torsionFreeHomology
    acyclic_torsionFreeHomology (circleChart 1).open_source
    (@McCord.Realization.isOpen_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (mem_chart_source _ 1)
    (@Vertex.vertex_mem_openStar _ (specializationOrder _) (Fintype.ofFinite _) _)
    (circleContraction 1) (@Vertex.contraction _ (specializationOrder _) (Fintype.ofFinite _) _)

/-- The homeomorphisms fixing the joining point have finitely many orbits: wedge homeomorphisms
of the circle fixing `1` with homeomorphisms of `K` fixing the vertex. -/
theorem stab : FiniteStabilizerOrbits (WedgeAt.inl 1 : Space) :=
  WedgeAt.finiteStabilizerOrbits_inl (finiteStabilizerOrbits_of_homogeneous _)
    (@McCord.Realization.finiteStabilizerOrbits_of_card_support _ (specializationOrder _)
      (Fintype.ofFinite _) vertex
      (@Vertex.vertex_card _ (specializationOrder _) (Fintype.ofFinite _) _))

/-- Finitely many stabilizer orbits give finitely many orbits. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := stab.finitelyManyOrbits

/-- The circle is a retract of `B × M`, so the first homology of the product is nonzero. -/
theorem prod_not_trivialFirstHomology (M : Type) [TopologicalSpace M] (m : M) :
    ¬TrivialFirstHomologySpace (Space × M) := fun h ↦
  circle_not_trivialFirstHomology (trivialFirstHomology_of_retract
    ⟨fun z ↦ (inclLeft z, m), by fun_prop⟩ ⟨fun q ↦ retrLeft q.1, by fun_prop⟩
    (fun z ↦ retrLeft_inclLeft z) h)

end Base

open Base

attribute [local instance] Base.cw Base.compact Base.pathConnected Base.homology Base.nontrivial

local instance : T2Space Base.Space := Base.cw.t2

/-- The product `B × S³`. -/
abbrev BS3 := Base.Space × ThreeSphere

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

/-- A free motion of the three-sphere factor moves the marked vertex freely. -/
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
  not_finite_of_left e Base.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS3Paired :=
  not_abelian_of_left e Base.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS3Paired :=
  not_torsionFree_of_left e Base.torsion

/-- The three-sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS3Paired := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS3Paired :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS3Paired := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the three-sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS3Paired :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- The circle is a retract of `B × S³`. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace BS3Paired := fun h ↦
  Base.prod_not_trivialFirstHomology ThreeSphere (Classical.arbitrary _)
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- `B × S³` has torsion-free homology since `B` has. -/
theorem homology : TorsionFreeHomologySpace BS3Paired :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of the three-sphere vanishes. -/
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

/-- The three-sphere factor has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty BS3Osc :=
  attach_noFpp (prod_not_fixedPointProperty exists_isFreeMotion_group)

/-- Collapsing the cylinder. -/
def e : ContinuousMap.HomotopyEquiv BS3Osc BS3 := attachEquiv _

/-- The fundamental group is that of `B`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace BS3Osc :=
  not_finite_of_left e Base.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS3Osc :=
  not_abelian_of_left e Base.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS3Osc :=
  not_torsionFree_of_left e Base.torsion

/-- The three-sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS3Osc := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS3Osc :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS3Osc := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the three-sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS3Osc :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- The circle is a retract of `B × S³`. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace BS3Osc := fun h ↦
  Base.prod_not_trivialFirstHomology ThreeSphere (Classical.arbitrary _)
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- `B × S³` has torsion-free homology since `B` has. -/
theorem homology : TorsionFreeHomologySpace BS3Osc :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of the three-sphere vanishes. -/
theorem euler : EulerCharacteristicZeroSpace BS3Osc :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero

end BS3Osc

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

/-- Products of homeomorphisms of the factors: `B` has finitely many orbits, the three-sphere is
homogeneous and the interval has two orbits. -/
theorem orbits : FinitelyManyOrbitsSpace BS3Cyl :=
  have := Base.finitelyManyOrbits
  have := HomeoGroups.homogeneous_finitelyManyOrbits (X := ThreeSphere)
  have : FinitelyManyOrbitsSpace BS3 := HomeoGroups.prod_finitelyManyOrbits
  have := unitInterval_finitelyManyOrbits
  HomeoGroups.prod_finitelyManyOrbits

/-- A cylinder on a compact CW-complex is not homogeneous. -/
theorem nonhomogeneous : ¬HomogeneousSpace BS3Cyl := cylinder_not_homogeneous

/-- A fixed-point-free homeomorphism of the three-sphere factor. -/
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
  not_finite_of_left e Base.infinite

/-- The fundamental group of `B` is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace BS3Cyl :=
  not_abelian_of_left e Base.nonabelian

/-- The fundamental group of `B` has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace BS3Cyl :=
  not_torsionFree_of_left e Base.torsion

/-- The three-sphere has a nonvanishing higher homotopy group. -/
theorem asph : ¬AsphericalSpace BS3Cyl := not_aspherical_of_right e threeSphere_not_aspherical

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure BS3Cyl :=
  have := cw
  have := connected
  have : PathPreconnectedSpace BS3Cyl := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

/-- The rational homology of the three-sphere is a retract of that of the product. -/
theorem qac : ¬RationallyAcyclicSpace BS3Cyl :=
  not_rationallyAcyclic_of_right e threeSphere_not_rationallyAcyclic

/-- The circle is a retract of `B × S³`. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace BS3Cyl := fun h ↦
  Base.prod_not_trivialFirstHomology ThreeSphere (Classical.arbitrary _)
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- `B × S³` has torsion-free homology since `B` has. -/
theorem homology : TorsionFreeHomologySpace BS3Cyl :=
  torsionFreeHomology_of_sphere e threeSphereHomeomorphEuclSphere3

/-- The Euler characteristic of the three-sphere vanishes. -/
theorem euler : EulerCharacteristicZeroSpace BS3Cyl :=
  eulerCharacteristicZero_of_right e threeSphere_eulerCharacteristicZero

end BS3Cyl

end TopologyByExample.CircleWedgeGadgets

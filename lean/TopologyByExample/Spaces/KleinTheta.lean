/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KleinCircleOrder
public import TopologyByExample.Spaces.ThetaTwins

/-!
# Aspherical complexes with integral torsion and nonzero Euler characteristic

Multiply the nineteen-point order complex by the theta graph. The latter has an
infinite nonabelian free group and a symmetry which exchanges the two branch points
without fixing any other point. The product has no cut point. An arc or a single
oscillating cylinder marks a vertex. On the prism, the theta symmetry combined with
reflection in the interval exchanges two marked vertices and extends over a pair
of oscillating cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.KleinTheta

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets
  IcosahedralSpheres CWProducts

local notation "K" => KleinCircleOrder.Space
local notation "Y" => K × ThetaGraph

attribute [local instance] KleinCircleOrder.cw KleinCircleOrder.compact
  KleinCircleOrder.pathConnected KleinCircleOrder.nontrivial
  ThetaGraph.cwComplexSpace ThetaGraph.preconnectedSpace ThetaGraph.dimAtMostOneSpace
  unitInterval_cwComplexSpace PolishSpaces.unitInterval_contractible

local instance : T2Space K := KleinCircleOrder.cw.t2
local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : CWComplexSpace Y := prod_cwComplex_of_locallyCompact_left
local instance : CWComplexSpace (Y × I) := prod_cwComplex_of_locallyCompact_left

/-- Choose a vertex of the order complex and a branch vertex of the graph. -/
def mark : Y :=
  (@Vertex.vertex _ (specializationOrder _) (Fintype.ofFinite _) _, .vtx false)

/-- Each factor stabilizer has finitely many orbits. -/
theorem stabilizer : FiniteStabilizerOrbits mark :=
  (@McCord.Realization.finiteStabilizerOrbits_of_card_support _ (specializationOrder _)
    (Fintype.ofFinite _) mark.1
    (@Vertex.vertex_card _ (specializationOrder _) (Fintype.ofFinite _) _)).prod
    (finiteStabilizerOrbits_of_dimAtMostOne mark.2)

/-- The product structure has the chosen vertex as a zero-cell. -/
theorem stick_cw : CWComplexSpace (CWStick Y mark) := by
  obtain ⟨a, ha⟩ := theta.markedVertices
  obtain ⟨u, hu⟩ := ha false
  let b := @McCord.Realization.cwComplex _ (specializationOrder KleinCircleOrder.code.Space)
    (Fintype.ofFinite _)
  obtain ⟨c, hc⟩ := prod_cwComplex_marked b a
  obtain ⟨i, hi⟩ := hc (@Vertex.cell _ (specializationOrder _) (Fintype.ofFinite _) _) u
  have h := cwStick_cwComplexSpace_of_zeroCell c i
  rw [hi, hu] at h
  exact h

/-- A modification of the product, with the indicated orbit and fixed-point behaviour. -/
structure Modification (o a : Bool) where
  /-- The modified space. -/
  X : Type
  /-- The topology after gluing. -/
  [top : TopologicalSpace X]
  cw : CWComplexSpace X
  compact : CompactSpace X
  connected : PreconnectedSpace X
  /-- Retraction to the original product up to homotopy. -/
  equiv : ContinuousMap.HomotopyEquiv X Y
  notHomogeneous : ¬HomogeneousSpace X
  fixed : ¬FixedPointProperty X
  orbits : FinitelyManyOrbitsSpace X ↔ o
  hfpp : HomeomorphismFixedPointProperty X ↔ a

/-- The theta graph has a fixed-point-free symmetry. -/
theorem noFixed : ¬FixedPointProperty Y :=
  fun _ ↦ ThetaTwins.product_hfpp K HomeoGroups.fixedPointProperty_hfpp

/-- Removing a point leaves a connected product complement. -/
theorem uncut (p : Y) : IsPreconnected ({p}ᶜ : Set Y) :=
  prod_compl_singleton_isPreconnected p.1 p.2

/-- A single attachment marks the product. In the paired case reflect the prism and
interchange the two marked branch points. -/
def modify (o a : Bool) : Modification o a := by
  cases o <;> cases a
  · exact
      { X := ThetaTwins.Space K
        cw := ThetaTwins.cw K
        compact := ThetaTwins.compact K
        connected := ThetaTwins.connected K
        equiv := ThetaTwins.equiv K
        notHomogeneous := fun _ ↦ ThetaTwins.orbits K HomeoGroups.homogeneous_finitelyManyOrbits
        fixed := fun _ ↦ ThetaTwins.hfpp K HomeoGroups.fixedPointProperty_hfpp
        orbits := no (ThetaTwins.orbits K)
        hfpp := no (ThetaTwins.hfpp K) }
  · exact
      { X := Attach (point Y)
        cw := attach_cw
        compact := attach_compact
        connected := attach_connected
        equiv := attachEquiv _
        notHomogeneous := fun _ ↦ attach_infinite (x := point Y) uncut
          (HomeoGroups.homogeneous_finitelyManyOrbits (X := Attach (point Y)))
        fixed := fun h ↦ noFixed (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp h).1
        orbits := no (attach_infinite uncut)
        hfpp := yes (attach_hfpp uncut) }
  · have := unitInterval_finitelyManyOrbits
    have := stabilizer.finitelyManyOrbits
    exact
      { X := Y × I
        cw := inferInstance
        compact := inferInstance
        connected := inferInstance
        equiv := prodHomotopyEquivOfContractibleRight
        notHomogeneous := cylinder_not_homogeneous
        fixed := fun _ ↦ ThetaTwins.prism_hfpp K HomeoGroups.fixedPointProperty_hfpp
        orbits := yes HomeoGroups.prod_finitelyManyOrbits
        hfpp := no (ThetaTwins.prism_hfpp K) }
  · exact
      { X := CWStick Y mark
        cw := stick_cw
        compact := cwStick_compactSpace
        connected := cwStick_connectedSpace.toPreconnectedSpace
        equiv := cwStickHomotopyEquiv
        notHomogeneous := cwStick_not_homogeneous_of_preconnected _
        fixed := fun h ↦ noFixed (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp h).1
        orbits := yes stabilizer.stick
        hfpp := yes (cwStick_hfpp uncut _) }

variable (o a : Bool)

/-- Choose finite or infinite orbit count, and a single attachment or a prism. -/
def Space := (modify o a).X

instance : TopologicalSpace (Space o a) := (modify o a).top

attribute [local instance] Modification.top

/-- The product, prism and attachments are CW-complexes. -/
theorem cw : CWComplexSpace (Space o a) := (modify o a).cw

/-- The pieces are compact. -/
theorem compact : CompactSpace (Space o a) := (modify o a).compact

/-- The pieces are connected and meet at vertices. -/
theorem connected : PreconnectedSpace (Space o a) := (modify o a).connected

/-- Each modification breaks homogeneity. -/
theorem nonhomogeneous : ¬HomogeneousSpace (Space o a) := (modify o a).notHomogeneous

/-- Both factors are aspherical. -/
theorem asph : AsphericalSpace (Space o a) :=
  (asphericalSpace_iff_of_homotopyEquiv (modify o a).equiv).mpr
    (prod_aspherical_iff.mpr ⟨KleinCircleOrder.asph, cw_compact_connected_dimAtMostOne_aspherical⟩)

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space o a) := by
  apply mt (abelianFundamentalGroupSpace_iff_of_homotopyEquiv (modify o a).equiv).mp
  exact fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp h).2

/-- The graph contributes a cycle. -/
theorem first : ¬TrivialFirstHomologySpace (Space o a) := by
  apply mt (trivialFirstHomologySpace_iff_of_homotopyEquiv (modify o a).equiv).mp
  intro h
  have := prod_trivialFirstHomology_reflect.2 h
  have : ContractibleSpace ThetaGraph :=
    cw_compact_connected_dimAtMostOne_trivialH1_contractible (not_subsingleton ThetaGraph)
  have := contractible_simplyConnected (X := ThetaGraph)
  exact ThetaGraph.not_abelianFundamentalGroupSpace simplyConnected_abelianFundamentalGroup

/-- Torsion in the order complex survives in the product. -/
theorem homology : ¬TorsionFreeHomologySpace (Space o a) := by
  apply mt (torsionFreeHomologySpace_iff_of_homotopyEquiv (modify o a).equiv).mp
  exact fun h ↦ KleinCircleOrder.homology (prod_torsionFreeHomology_reflect.1 h)

/-- Both factors have nonzero Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace (Space o a) := by
  apply mt (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (modify o a).equiv).mp
  intro h
  have := ((prod_euler_iff K ThetaGraph).mp h).resolve_left KleinCircleOrder.euler
  exact ThetaGraph.not_abelianFundamentalGroupSpace
    cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1

/-- The graph is a retract and admits a fixed-point-free symmetry. -/
theorem fpp : ¬FixedPointProperty (Space o a) := (modify o a).fixed

/-- Orbit finiteness is lost exactly when using oscillating cylinders. -/
theorem orbits : FinitelyManyOrbitsSpace (Space o a) ↔ o := (modify o a).orbits

/-- Every homeomorphism has a fixed point exactly in the single-attachment cases. -/
theorem hfpp : HomeomorphismFixedPointProperty (Space o a) ↔ a := (modify o a).hfpp

end TopologyByExample.KleinTheta

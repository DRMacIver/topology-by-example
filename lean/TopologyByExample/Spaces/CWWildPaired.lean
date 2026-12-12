/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildMotion
public import TopologyByExample.Spaces.CWThetaProductsTubes

/-!
# Prisms with paired oscillating cylinders

Two copies attached at opposite ends are exchanged by a homeomorphism
acting freely on the middle slice. Each copy contributes infinitely many
orbits, and the union retracts by deformation to the original base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open CWComplexes CWManifolds GraphStick

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_cwComplexSpace sphere_cwComplexSpace circle_cwComplexSpace
  threeSphere_cwComplexSpace threeSphere_pathConnectedSpace threeSphere_homogeneous
  threeSphere_nontrivial realProjectiveThreeSpace_cwComplexSpace
  realProjectiveThreeSpace_pathConnectedSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_nontrivial Circle.nontrivial ThetaGraph.cwComplexSpace
  sphere_simplyConnected threeSphere_simplyConnected
  ThetaGraph.preconnectedSpace TailedFigureEight.cwComplexSpace
  TailedFigureEight.preconnectedSpace unitInterval_cwComplexSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace TailedFigureEight := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : Nontrivial TailedFigureEight := ⟨.vtx false, .vtx true, by simp⟩

section
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

local instance [CWComplexSpace X] [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] [HomogeneousSpace Y] :
    HomogeneousSpace (X × Y) := PolishSpaces.prod_homogeneous

private theorem circle_hSpace : AdmitsHSpaceStructure Circle := by
  have := topologicalGroup_admitsTopologicalGroupStructure Circle
  exact admitsTopologicalGroupStructure_admitsHSpaceStructure


private theorem finite_iff (e : ContinuousMap.HomotopyEquiv X Y) :
    FiniteFundamentalGroupSpace X ↔ FiniteFundamentalGroupSpace Y := by
  constructor
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out (e.symm z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv e.symm z).injective⟩
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out (e z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv e z).injective⟩

/-- Paired cylinders over the sphere. -/
abbrev PSphere := Paired (point (EuclSphere 2))

namespace PSphere

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PSphere :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PSphere :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PSphere :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PSphere :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PSphere :=
  paired_sphere

/-- Collapse the attached cylinders. -/
theorem simply : SimplyConnectedSpace PSphere := by
  rw [(pairedEquiv _).simplyConnectedSpace_iff]
  exact sphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PSphere := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact sphere_torsionFreeHomology

/-- The rational homology is unchanged. -/
theorem rat : ¬RationallyAcyclicSpace PSphere := by
  rw [(rationallyAcyclicSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact sphere_not_rationallyAcyclic

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace PSphere := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact sphere_not_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure PSphere :=
  paired_noHSpace sphere_not_hSpace

end PSphere

/-- Paired cylinders over the three-sphere. -/
abbrev PThree := Paired (point (ThreeSphere))

namespace PThree

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PThree :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PThree :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PThree :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PThree :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PThree :=
  paired_group

/-- Collapse the attached cylinders. -/
theorem simply : SimplyConnectedSpace PThree := by
  rw [(pairedEquiv _).simplyConnectedSpace_iff]
  exact threeSphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PThree := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact threeSphere_torsionFreeHomology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PThree := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact threeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PThree :=
  paired_hSpace threeSphere_admitsHSpaceStructure

end PThree

/-- Paired cylinders over the real projective three-space. -/
abbrev PRP3 := Paired (point (RealProjectiveThreeSpace))

namespace PRP3

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PRP3 :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PRP3 :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PRP3 :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PRP3 :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PRP3 :=
  paired_group

/-- Collapse the attached cylinders. -/
theorem simply : ¬SimplyConnectedSpace PRP3 := by
  rw [(pairedEquiv _).simplyConnectedSpace_iff]
  exact realProjectiveThreeSpace_not_simplyConnected

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace PRP3 := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact realProjectiveThreeSpace_abelianFundamentalGroup

/-- The fundamental group is unchanged. -/
theorem finite : FiniteFundamentalGroupSpace PRP3 := by
  rw [finite_iff (pairedEquiv _)]
  exact realProjectiveThreeSpace_finiteFundamentalGroup

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PRP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact realProjectiveThreeSpace_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PRP3 :=
  paired_hSpace realProjectiveThreeSpace_admitsHSpaceStructure

end PRP3

/-- Paired cylinders over the torus. -/
abbrev PTorus := Paired (point (Circle × Circle))

namespace PTorus

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTorus :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTorus :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTorus :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTorus :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTorus :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTorus := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTorus := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact torus_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PTorus :=
  paired_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, circle_hSpace⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace PTorus := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_aspherical_iff.mpr ⟨circle_aspherical, circle_aspherical⟩

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTorus := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact torus_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTorus := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, circle_torsionFreeFundamentalGroup⟩

end PTorus

/-- Paired cylinders over the product of the circle and the sphere. -/
abbrev PTube := Paired (point (Circle × EuclSphere 2))

namespace PTube

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTube :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTube :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTube :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTube :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTube :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTube := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure PTube :=
  paired_noHSpace (fun h ↦ sphere_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTube := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact CircleSphereStick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTube := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTube := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact CircleSphereStick.torsionFreeProduct

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTube := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace PTube := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩

end PTube

/-- Paired cylinders over the product of the circle and the real projective plane. -/
abbrev PTubeP := Paired (point (Circle × RealProjectivePlane))

namespace PTubeP

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTubeP :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTubeP :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTubeP :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTubeP :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTubeP :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTubeP := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure PTubeP :=
  paired_noHSpace (fun h ↦ realProjectivePlane_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTubeP := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact CircleRP2Stick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTubeP := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectivePlane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PTubeP := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace PTubeP := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩

end PTubeP

/-- Paired cylinders over the product of the circle and the three-sphere. -/
abbrev PTube3 := Paired (point (Circle × ThreeSphere))

namespace PTube3

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTube3 :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTube3 :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTube3 :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTube3 :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTube3 :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTube3 := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTube3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact circleCrossThreeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PTube3 :=
  paired_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, threeSphere_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTube3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTube3 := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact circleCrossThreeSphere_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTube3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

end PTube3

/-- Paired cylinders over the product of the circle and real projective three-space. -/
abbrev PTubeP3 := Paired (point (Circle × RealProjectiveThreeSpace))

namespace PTubeP3

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTubeP3 :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTubeP3 :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTubeP3 :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTubeP3 :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTubeP3 :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTubeP3 := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTubeP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact circleCrossRP3_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PTubeP3 :=
  paired_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, realProjectiveThreeSpace_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTubeP3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PTubeP3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

end PTubeP3

/-- Paired oscillating cylinders on opposite vertices of the prism over the theta graph. -/
abbrev PTheta := Twins ((.vtx false : ThetaGraph), (0 : I)) ((.vtx true : ThetaGraph), (1 : I))

private def equivTheta : ContinuousMap.HomotopyEquiv PTheta (ThetaGraph × I) := by
  have : T2Space (Attach ((.vtx false : ThetaGraph), (0 : I))) :=
    (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  exact (attachEquiv _).trans (attachEquiv _)

namespace PTheta

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTheta := by
  obtain ⟨a,h⟩ := theta.markedVertices
  obtain ⟨u,hu⟩ := h false
  obtain ⟨v,hv⟩ := h true
  obtain ⟨b,i,j,hi,hj⟩ := Prism.markedPair a u v
  have hc := twins_cw b i j
  rw [hi,hj,hu,hv] at hc
  exact hc

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTheta := by
  have : CompactSpace (Attach ((.vtx false : ThetaGraph), (0 : I))) := attach_compact
  exact attach_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTheta := by
  have : PreconnectedSpace (Attach ((.vtx false : ThetaGraph), (0 : I))) := attach_connected
  exact attach_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTheta := by
  exact twins_infinite (fun p ↦ prod_compl_singleton_isPreconnected p.1 p.2)

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTheta := by
  obtain ⟨e, h₀, h₁, hf⟩ := ThetaGraph.exists_swapping
  refine twins_noHfpp (e.prodCongr unitInterval.symmHomeomorph)
    (Prod.ext h₀ unitInterval.symm_zero) (Prod.ext h₁ unitInterval.symm_one) ?_
  exact fun z hz ↦ hf z.1 (congrArg Prod.fst hz)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace PTheta := by
  rw [(asphericalSpace_iff_of_homotopyEquiv equivTheta)]
  exact cwStick_aspherical_iff.mp GraphStick.Cylinder.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace PTheta := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv equivTheta)]
  exact fun h ↦ GraphStick.Cylinder.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTheta := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equivTheta)]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Cylinder.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace PTheta := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv equivTheta)]
  exact fun h ↦ GraphStick.Cylinder.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTheta := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv equivTheta)]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Cylinder.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace PTheta := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv equivTheta)]
  exact fun h ↦ GraphStick.Cylinder.euler (cwStick_eulerCharacteristicZero_iff.mpr h)

end PTheta

/-- Paired cylinders over the product of the circle and the tailed figure-eight. -/
abbrev PLoops := Paired (point (Circle × TailedFigureEight))

namespace PLoops

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PLoops :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PLoops :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PLoops :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PLoops :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PLoops :=
  paired_group_prod

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace PLoops := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_aspherical_iff.mp GraphStick.Loops.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace PLoops := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ GraphStick.Loops.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PLoops := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Loops.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace PLoops := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ GraphStick.Loops.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PLoops := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Loops.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PLoops := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_eulerCharacteristicZero_iff.mp GraphStick.Loops.euler

end PLoops

end

end TopologyByExample.Wild

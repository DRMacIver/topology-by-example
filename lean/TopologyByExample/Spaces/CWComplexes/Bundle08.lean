/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Spaces.CWComplexes.Bundle01
public import TopologyByExample.Spaces.CWComplexes.Bundle04
public import TopologyByExample.Spaces.CWComplexes.Bundle07
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Spaces.General.Bundle32
import all TopologyByExample.Spaces.General.Bundle32
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Polish.Bundle13
public import TopologyByExample.Spaces.Presentation.Bundle01
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle03
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.CWComplexes.Bundle04
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle12
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Spaces.CWComplexes.Bundle08`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CWWildPaired
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CountableWedgeMooreSpacesZ2
section _Consolidated_002

/-!
# Countable CW wedge of Moore spaces `M(ℤ/2, 2)`

The unreduced suspension `SuspendedPlane` of the real projective plane is a model of the Moore
space `M(ℤ/2, 2) = S² ∪_2 e³`. We form its countable CW wedge `CountableWedgeMooreZ2` at the
bottom pole and establish that it is simply connected (hence has trivial first homology) and
rationally acyclic, yet neither aspherical nor of finitely generated total homology.

## Main results

* `TopologyByExample.CountableWedgeMooreZ2.nonempty`
* `TopologyByExample.CountableWedgeMooreZ2.simplyConnectedSpace`
* `TopologyByExample.CountableWedgeMooreZ2.rationallyAcyclicSpace`
* `TopologyByExample.CountableWedgeMooreZ2.not_asphericalSpace`
* `TopologyByExample.CountableWedgeMooreZ2.not_finitelyGeneratedHomologySpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- The bottom pole of the Moore space `M(ℤ/2, 2) = Σ ℝP²`. -/
def mooreZ2Basepoint : SuspendedPlane :=
  CWSuspension.q (rp2Basepoint, 0)

/-- The countable CW wedge of Moore spaces `⋁_{n ∈ ℕ} M(ℤ/2, 2)`. -/
abbrev CountableWedgeMooreZ2 : Type :=
  CountableWedge SuspendedPlane mooreZ2Basepoint

namespace CountableWedgeMooreZ2

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  SuspendedPlane.compact SuspendedPlane.cwComplexSpace SuspendedPlane.simply
  SuspendedPlane.rational

local instance : PathConnectedSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_rationallyAcyclic.pathConnected

local instance : T2Space SuspendedPlane := inferInstance

lemma unitMulNeOne (s t : I) (h : t ≠ 1) : s * t ≠ 1 := by
  intro he
  exact h (le_antisymm t.prop.2 (he ▸ unitInterval.mul_le_right (x := s) (y := t)))

/-- Strong deformation retraction of the lower cone `away 1` of `SuspendedPlane` onto the bottom
pole `mooreZ2Basepoint`. -/
def goodBasepointMooreZ2 : CountableWedge.GoodBasepoint SuspendedPlane mooreZ2Basepoint where
  nbhd := CWSuspension.away 1
  isOpen := CWSuspension.open_away 1
  mem := zero_ne_one
  homotopy := fun p ↦
    ⟨CWSuspension.q (CWSuspension.base p.2.val, unitInterval.symm p.1 * CWSuspension.ht p.2.val),
      unitMulNeOne _ _ p.2.property⟩
  continuous_homotopy := by
    let F : I × (CWSuspension.away (X := RealProjectivePlane) 1) →
        (CWSuspension.away (X := RealProjectivePlane) 1) :=
      fun p ↦
        ⟨CWSuspension.q (CWSuspension.base p.2.val,
          unitInterval.symm p.1 * CWSuspension.ht p.2.val),
          unitMulNeOne _ _ p.2.property⟩
    have hq_open : IsQuotientMap
        (fun p : (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
          (⟨CWSuspension.q p.val, p.property⟩ :
            CWSuspension.away (X := RealProjectivePlane) 1)) :=
      CWSuspension.quotient.restrictPreimage_isOpen (CWSuspension.open_away 1)
    have hF_lift : Continuous (fun p :
        I × (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
        F (p.1, ⟨CWSuspension.q p.2.val, p.2.property⟩)) := by
      have heq : (fun p :
          I × (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
          F (p.1, ⟨CWSuspension.q p.2.val, p.2.property⟩)) =
          fun p ↦ ⟨CWSuspension.q (p.2.val.1, unitInterval.symm p.1 * p.2.val.2),
            unitMulNeOne _ _ p.2.property⟩ := by
        funext ⟨t, ⟨⟨x, s⟩, hs⟩⟩
        apply Subtype.ext
        change CWSuspension.q (CWSuspension.base (CWSuspension.q (x, s)),
          unitInterval.symm t * s) = CWSuspension.q (x, unitInterval.symm t * s)
        by_cases hs0 : s = 0
        · subst hs0
          simp only [mul_zero]
          exact CWSuspension.bottom _ _
        · rw [CWSuspension.base_q hs0 hs]
      rw [heq]
      refine Continuous.subtype_mk ?_ _
      exact CWSuspension.continuous_q.comp
        ((continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)).prodMk
          ((unitInterval.continuous_symm.comp continuous_fst).mul
            (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))
    -- Descend along the quotient map `q` using compactness of `I`
    have hcurry : ∀ z : CWSuspension.away (X := RealProjectivePlane) 1,
        Continuous (fun t : I ↦ F (t, z)) := by
      intro z
      obtain ⟨p, hp⟩ := hq_open.surjective z
      rw [← hp]
      exact hF_lift.comp (continuous_id.prodMk continuous_const)
    let g : CWSuspension.away (X := RealProjectivePlane) 1 →
        C(I, CWSuspension.away (X := RealProjectivePlane) 1) :=
      fun z ↦ ⟨fun t ↦ F (t, z), hcurry z⟩
    have hg : Continuous g := by
      rw [hq_open.continuous_iff]
      refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
      exact hF_lift.comp continuous_swap
    exact (ContinuousMap.continuous_uncurry_of_continuous
      (ContinuousMap.mk g hg)).comp continuous_swap
  map_zero := fun ⟨z, hz⟩ ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base z, unitInterval.symm 0 * CWSuspension.ht z) = z
    simp only [unitInterval.symm_zero, one_mul]
    exact CWSuspension.base_spec z
  map_one := fun ⟨z, hz⟩ ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base z, unitInterval.symm 1 * CWSuspension.ht z) =
      mooreZ2Basepoint
    simp only [unitInterval.symm_one, zero_mul]
    exact CWSuspension.bottom _ _
  fixes_base := fun t ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base mooreZ2Basepoint,
      unitInterval.symm t * CWSuspension.ht mooreZ2Basepoint) = mooreZ2Basepoint
    change CWSuspension.q (CWSuspension.base mooreZ2Basepoint, unitInterval.symm t * 0) =
      mooreZ2Basepoint
    simp only [mul_zero]
    exact CWSuspension.bottom _ _

theorem nonempty : Nonempty CountableWedgeMooreZ2 := inferInstance

theorem simplyConnectedSpace : SimplyConnectedSpace CountableWedgeMooreZ2 :=
  CountableWedge.simplyConnectedSpace goodBasepointMooreZ2

theorem rationallyAcyclicSpace : RationallyAcyclicSpace CountableWedgeMooreZ2 :=
  CountableWedge.rationallyAcyclicSpace goodBasepointMooreZ2

/-- The suspension `M(ℤ/2, 2) = Σ ℝP²` is not aspherical. -/
private theorem suspendedPlane_not_aspherical : ¬ AsphericalSpace SuspendedPlane := by
  intro hasph
  have : ContractibleSpace SuspendedPlane :=
    CWComplexes.cw_simplyConnected_aspherical_contractible
  have : TorsionFreeHomologySpace SuspendedPlane := by
    refine ⟨fun n x k hk hkx ↦ ?_⟩
    cases n with
    | zero =>
      let e : SingularHomology ℤ SuspendedPlane 0 ≃ₗ[ℤ] ℤ :=
        pathConnectedSingularHomologyZeroEquiv ℤ
      have hs := congrArg e hkx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
      apply e.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
    | succ m =>
      have : Subsingleton (SingularHomology ℤ SuspendedPlane (m + 1)) :=
        contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
      exact Subsingleton.elim x 0
  exact SuspendedPlane.torsion this

theorem not_asphericalSpace : ¬ AsphericalSpace CountableWedgeMooreZ2 :=
  CountableWedge.not_asphericalSpace suspendedPlane_not_aspherical

theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace CountableWedgeMooreZ2 := by
  have hnt : ∃ m : ℕ, Nontrivial (SingularHomology ℤ SuspendedPlane (m + 1)) := by
    by_contra h
    push Not at h
    apply SuspendedPlane.torsion
    refine ⟨fun n x k hk hkx ↦ ?_⟩
    cases n with
    | zero =>
      let e : SingularHomology ℤ SuspendedPlane 0 ≃ₗ[ℤ] ℤ :=
        pathConnectedSingularHomologyZeroEquiv ℤ
      have hs := congrArg e hkx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
      apply e.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
    | succ m =>
      have : Subsingleton (SingularHomology ℤ SuspendedPlane (m + 1)) := h m
      exact Subsingleton.elim x 0
  obtain ⟨m, hm⟩ := hnt
  exact CountableWedge.not_finitelyGeneratedHomologySpace hm

end CountableWedgeMooreZ2

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CountableWedgeOmegaOnePlusOne
section _Consolidated_003

/-!
# Countable wedge of `[0, ω₁]` at `ω₁`

`TopologyByExample.CountableWedgeOmegaOne` is the countable wedge of copies of `[0, ω₁]` glued at
their top points `ω₁`. Equivalently, it is the quotient of `ℕ × [0, ω₁]` obtained by collapsing
`ℕ × {ω₁}` to a single point `apex`.

A set `s` is open if and only if its trace on each copy of `ω₁` is open and, whenever `apex ∈ s`,
there is a countable ordinal `α < ω₁` such that every copy contains `(α, ω₁)` inside `s`. (Since a
countable family of countable ordinals is bounded above, requiring a single bound `α` across all
copies is equivalent to requiring a bound in each copy.)

## Main results

* `CountableWedgeOmegaOne.t2Space`
* `CountableWedgeOmegaOne.kOmegaThree`
* `CountableWedgeOmegaOne.wellBased`
* `CountableWedgeOmegaOne.zeroDimensionalSpace`
* `CountableWedgeOmegaOne.scatteredSpace`
* `CountableWedgeOmegaOne.not_weaklyLocallyCompactSpace`
* `CountableWedgeOmegaOne.not_stronglyKCSpace`
* `CountableWedgeOmegaOne.not_pseudocompactSpace`
* `CountableWedgeOmegaOne.not_countablyTightSpace`
* `CountableWedgeOmegaOne.not_separableSpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The countable wedge of copies of `[0, ω₁]` glued at `ω₁`. -/
inductive CountableWedgeOmegaOne : Type
  /-- The ordinal `a < ω₁` in the `n`-th copy. -/
  | pt : ℕ → OmegaOne → CountableWedgeOmegaOne
  /-- The common top point `ω₁`. -/
  | apex : CountableWedgeOmegaOne

namespace CountableWedgeOmegaOne

instance instTopologicalSpace : TopologicalSpace CountableWedgeOmegaOne where
  IsOpen s :=
    (∀ n : ℕ, IsOpen {a : OmegaOne | pt n a ∈ s}) ∧
    (apex ∈ s → ∃ α : OmegaOne, ∀ n : ℕ, ∀ β : OmegaOne, α < β → pt n β ∈ s)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨⊥, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun n ↦ (hs.1 n).inter (ht.1 n), fun h ↦ ?_⟩
    obtain ⟨α₁, h₁⟩ := hs.2 h.1
    obtain ⟨α₂, h₂⟩ := ht.2 h.2
    exact ⟨max α₁ α₂, fun n β hβ ↦
      ⟨h₁ n β ((le_max_left _ _).trans_lt hβ), h₂ n β ((le_max_right _ _).trans_lt hβ)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun h ↦ ?_⟩
    · have : {a : OmegaOne | pt n a ∈ ⋃₀ S} = ⋃ s ∈ S, {a : OmegaOne | pt n a ∈ s} := by
        ext a; simp
      rw [this]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1 n
    · obtain ⟨s, hs, hmem⟩ := mem_sUnion.1 h
      obtain ⟨α, hα⟩ := (hS s hs).2 hmem
      exact ⟨α, fun n β hβ ↦ mem_sUnion.2 ⟨s, hs, hα n β hβ⟩⟩

theorem isOpen_iff {s : Set CountableWedgeOmegaOne} :
    IsOpen s ↔ (∀ n : ℕ, IsOpen {a : OmegaOne | pt n a ∈ s}) ∧
      (apex ∈ s → ∃ α : OmegaOne, ∀ n : ℕ, ∀ β : OmegaOne, α < β → pt n β ∈ s) :=
  Iff.rfl

instance : Nonempty CountableWedgeOmegaOne := ⟨apex⟩

instance : Nontrivial CountableWedgeOmegaOne :=
  ⟨⟨apex, pt 0 ⊥, by simp⟩⟩

/-! ### Basic open sets and open embeddings -/

/-- The basic clopen neighbourhood `{apex} ∪ ⋃ n, (α, ω₁)_n` of `apex`. -/
def apexNbhd (α : OmegaOne) : Set CountableWedgeOmegaOne :=
  {x | match x with
    | pt _ β => α < β
    | apex => True}

@[simp]
theorem apex_mem_apexNbhd (α : OmegaOne) : apex ∈ apexNbhd α := trivial

@[simp]
theorem pt_mem_apexNbhd (α : OmegaOne) (n : ℕ) (β : OmegaOne) :
    pt n β ∈ apexNbhd α ↔ α < β := Iff.rfl

theorem apexNbhd_antitone : Antitone apexNbhd := by
  intro α β h x hx
  cases x with
  | apex => trivial
  | pt n γ => exact lt_of_le_of_lt h hx

theorem isOpen_apexNbhd (α : OmegaOne) : IsOpen (apexNbhd α) :=
  ⟨fun _ ↦ isOpen_Ioi, fun _ ↦ ⟨α, fun _ _ h ↦ h⟩⟩

theorem isClosed_apexNbhd (α : OmegaOne) : IsClosed (apexNbhd α) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun n ↦ ?_, fun h ↦ absurd trivial h⟩
  have : {a : OmegaOne | pt n a ∈ (apexNbhd α)ᶜ} = Iic α := by
    ext a; simp [not_lt]
  rw [this]
  exact OmegaOne.isOpen_Iic α

theorem isClopen_apexNbhd (α : OmegaOne) : IsClopen (apexNbhd α) :=
  ⟨isClosed_apexNbhd α, isOpen_apexNbhd α⟩

theorem hasAntitoneBasis_nhds_apex : (𝓝 apex).HasAntitoneBasis apexNbhd where
  antitone := apexNbhd_antitone
  mem_iff' s := by
    constructor
    · intro hs
      obtain ⟨U, hUs, hUo, hapex⟩ := mem_nhds_iff.1 hs
      obtain ⟨α, hα⟩ := hUo.2 hapex
      refine ⟨α, trivial, fun x hx ↦ hUs ?_⟩
      cases x with
      | apex => exact hapex
      | pt n β => exact hα n β hx
    · rintro ⟨α, -, hα⟩
      exact mem_of_superset ((isOpen_apexNbhd α).mem_nhds trivial) hα

theorem continuous_pt (n : ℕ) : Continuous (pt n) :=
  continuous_def.2 fun _ hs ↦ hs.1 n

theorem isOpen_image_pt (n : ℕ) {V : Set OmegaOne} (hV : IsOpen V) : IsOpen (pt n '' V) := by
  refine ⟨fun m ↦ ?_, fun h ↦ by rcases h with ⟨_, -, h⟩; simp at h⟩
  by_cases hmn : m = n
  · subst hmn
    have : {a : OmegaOne | pt m a ∈ pt m '' V} = V := by ext a; simp
    rw [this]; exact hV
  · have : {a : OmegaOne | pt m a ∈ pt n '' V} = ∅ := by ext a; simp [Ne.symm hmn]
    rw [this]; exact isOpen_empty

theorem isOpenEmbedding_pt (n : ℕ) : IsOpenEmbedding (pt n) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_pt n)
    (fun _ _ h ↦ by injection h) (fun _ hV ↦ isOpen_image_pt n hV)

theorem isOpen_range_pt (n : ℕ) : IsOpen (range (pt n)) :=
  (isOpenEmbedding_pt n).isOpen_range

theorem isClopen_image_pt_of_subset_Iic (n : ℕ) (a : OmegaOne) {C : Set OmegaOne}
    (hC : IsClopen C) (hCa : C ⊆ Iic a) : IsClopen (pt n '' C) := by
  refine ⟨?_, isOpen_image_pt n hC.isOpen⟩
  rw [← isOpen_compl_iff]
  refine ⟨fun m ↦ ?_, fun _ ↦ ⟨a, fun m β hβ hmem ↦ ?_⟩⟩
  · by_cases hmn : m = n
    · subst hmn
      have : {b : OmegaOne | pt m b ∈ (pt m '' C)ᶜ} = Cᶜ := by ext b; simp
      rw [this]; exact hC.isClosed.isOpen_compl
    · have : {b : OmegaOne | pt m b ∈ (pt n '' C)ᶜ} = univ := by ext b; simp [Ne.symm hmn]
      rw [this]; exact isOpen_univ
  · rcases hmem with ⟨c, hc, hEq⟩
    injection hEq with _ hcb
    subst hcb
    exact not_le.2 hβ (hCa hc)

/-! ### Separation and zero-dimensionality -/

instance t2Space : T2Space CountableWedgeOmegaOne := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | apex =>
    cases y with
    | apex => exact absurd rfl hxy
    | pt n a =>
      refine ⟨apexNbhd a, pt n '' Iic a, isOpen_apexNbhd a,
        isOpen_image_pt n (OmegaOne.isOpen_Iic a), trivial, ⟨a, mem_Iic.2 le_rfl, rfl⟩, ?_⟩
      rw [disjoint_left]
      rintro _ h1 ⟨b, hb, rfl⟩
      exact not_le.2 h1 (mem_Iic.1 hb)
  | pt n a =>
    cases y with
    | apex =>
      refine ⟨pt n '' Iic a, apexNbhd a, isOpen_image_pt n (OmegaOne.isOpen_Iic a),
        isOpen_apexNbhd a, ⟨a, mem_Iic.2 le_rfl, rfl⟩, trivial, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨b, hb, rfl⟩ h2
      exact not_le.2 h2 (mem_Iic.1 hb)
    | pt m b =>
      by_cases hnm : n = m
      · subst hnm
        have hab : a ≠ b := fun h ↦ hxy (congrArg (pt n) h)
        obtain ⟨U, V, hUo, hVo, haU, hbV, hd⟩ := t2_separation hab
        refine ⟨pt n '' U, pt n '' V, isOpen_image_pt n hUo, isOpen_image_pt n hVo,
          ⟨a, haU, rfl⟩, ⟨b, hbV, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨c, hcU, rfl⟩ ⟨d, hdV, hEq⟩
        injection hEq with _ hcd
        subst hcd
        exact disjoint_left.1 hd hcU hdV
      · refine ⟨range (pt n), range (pt m), isOpen_range_pt n, isOpen_range_pt m,
          ⟨a, rfl⟩, ⟨b, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨_, rfl⟩ ⟨_, h⟩
        injection h with hEq
        exact hnm hEq.symm

instance zeroDimensionalSpace : ZeroDimensionalSpace CountableWedgeOmegaOne := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  cases x with
  | apex =>
    obtain ⟨α, hα⟩ := hUo.2 hxU
    refine ⟨apexNbhd α, isClopen_apexNbhd α, trivial, fun y hy ↦ ?_⟩
    cases y with
    | apex => exact hxU
    | pt n β => exact hα n β hy
  | pt n a =>
    have hbasis := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
      OmegaOne.instZeroDimensionalSpace
    have hopen : IsOpen ({b : OmegaOne | pt n b ∈ U} ∩ Iic a) :=
      (hUo.1 n).inter (OmegaOne.isOpen_Iic a)
    obtain ⟨C, hCcl, haC, hCsub⟩ := hbasis.exists_subset_of_mem_open
      (show a ∈ {b : OmegaOne | pt n b ∈ U} ∩ Iic a from ⟨hxU, mem_Iic.2 le_rfl⟩) hopen
    refine ⟨pt n '' C, isClopen_image_pt_of_subset_Iic n a hCcl (hCsub.trans inter_subset_right),
      ⟨a, haC, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    exact (hCsub hb).1

/-! ### `k_{ω,3}`-space -/

/-- The `n`-th compact cone `{apex} ∪ range (pt n)`. -/
def cone (n : ℕ) : Set CountableWedgeOmegaOne :=
  insert apex (range (pt n))

theorem isCompact_cone (n : ℕ) : IsCompact (cone n) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_
  have hapex : apex ∈ ⋃ i, U i := hU (mem_insert _ _)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hapex
  obtain ⟨α, hα⟩ := (hUo i₀).2 hi₀
  have hcomp : IsCompact (pt n '' Iic α) :=
    (OmegaOne.isCompact_Iic α).image (continuous_pt n)
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover U hUo fun x hx ↦
    hU (mem_insert_of_mem _ (by rcases hx with ⟨a, -, rfl⟩; exact ⟨a, rfl⟩))
  classical
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨a, rfl⟩
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases ha : a ≤ α
    · have := ht ⟨a, ha, rfl⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 this
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hα n a (not_le.1 ha)⟩

/-- The `N`-th compact stage `{apex} ∪ ⋃ n < N, range (pt n)`. -/
def stage (N : ℕ) : Set CountableWedgeOmegaOne :=
  insert apex (⋃ n ∈ Finset.range N, cone n)

theorem stage_monotone : Monotone stage := by
  intro N M hNM x hx
  rcases hx with rfl | hx
  · exact mem_insert _ _
  · obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.1 hx
    exact mem_insert_of_mem _ (mem_iUnion₂.2 ⟨n, Finset.mem_range.2
      (lt_of_lt_of_le (Finset.mem_range.1 hn) hNM), hxn⟩)

theorem isCompact_stage (N : ℕ) : IsCompact (stage N) :=
  isCompact_singleton.union ((Finset.range N).isCompact_biUnion fun n _ ↦ isCompact_cone n)

theorem iUnion_stage : (⋃ N, stage N) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  cases x with
  | apex => exact mem_iUnion.2 ⟨0, mem_insert _ _⟩
  | pt n a =>
    refine mem_iUnion.2 ⟨n + 1, mem_insert_of_mem _ (mem_iUnion₂.2
      ⟨n, Finset.mem_range.2 (Nat.lt_succ_self n), mem_insert_of_mem _ ⟨a, rfl⟩⟩)⟩

/-- The space is a `k_{ω,3}`-space. -/
theorem kOmegaThree : CompactTests.KOmega true CountableWedgeOmegaOne := by
  refine ⟨stage, stage_monotone, isCompact_stage, fun _ _ ↦ inferInstance, iUnion_stage, ?_⟩
  intro A hA
  rw [← isOpen_compl_iff]
  refine ⟨fun n ↦ ?_, fun hapex ↦ ?_⟩
  · have hmem : ∀ a : OmegaOne, pt n a ∈ stage (n + 1) := fun a ↦
      mem_insert_of_mem _ (mem_iUnion₂.2
        ⟨n, Finset.mem_range.2 (Nat.lt_succ_self n), mem_insert_of_mem _ ⟨a, rfl⟩⟩)
    let f : OmegaOne → stage (n + 1) := fun a ↦ ⟨pt n a, hmem a⟩
    have hf : Continuous f := (continuous_pt n).subtype_mk hmem
    have hcl : IsClosed (f ⁻¹' ((Subtype.val : stage (n + 1) → _) ⁻¹' A)) :=
      (hA (n + 1)).preimage hf
    exact hcl.isOpen_compl
  · have hstep : ∀ n : ℕ, ∃ α : OmegaOne, ∀ β : OmegaOne, α < β → pt n β ∉ A := by
      intro n
      have hopen : IsOpen ((Subtype.val : stage (n + 1) → _) ⁻¹' Aᶜ) :=
        (hA (n + 1)).isOpen_compl
      rw [isOpen_induced_iff] at hopen
      obtain ⟨W, hWo, hW⟩ := hopen
      have hapexW : apex ∈ W := by
        have h1 : (⟨apex, mem_insert _ _⟩ : stage (n + 1)) ∈
            (Subtype.val : stage (n + 1) → _) ⁻¹' Aᶜ := hapex
        rw [← hW] at h1
        exact h1
      obtain ⟨α, hα⟩ := hWo.2 hapexW
      refine ⟨α, fun β hβ hmemA ↦ ?_⟩
      have hst : pt n β ∈ stage (n + 1) :=
        mem_insert_of_mem _ (mem_iUnion₂.2
          ⟨n, Finset.mem_range.2 (Nat.lt_succ_self n), mem_insert_of_mem _ ⟨β, rfl⟩⟩)
      have hWmem : (⟨pt n β, hst⟩ : stage (n + 1)) ∈
          (Subtype.val : stage (n + 1) → _) ⁻¹' W := hα n β hβ
      rw [hW] at hWmem
      exact hWmem hmemA
    choose α hα using hstep
    obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    refine ⟨α₀, fun n β hβ ↦ hα n β (lt_of_le_of_lt (hα₀ ⟨n, rfl⟩) hβ)⟩

/-! ### Well-based and scattered -/

/-- Every point has a well-ordered decreasing neighbourhood base. -/
theorem wellBased : RadialMore.WellBased CountableWedgeOmegaOne := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | apex =>
    exact ⟨OmegaOne, inferInstance, inferInstance, inferInstance, apexNbhd,
      hasAntitoneBasis_nhds_apex⟩
  | pt n a =>
    obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 a)
    refine ⟨ℕ, inferInstance, inferInstance, inferInstance, fun k ↦ pt n '' B k, ?_⟩
    refine ⟨⟨fun s ↦ ?_⟩, fun k l hkl ↦ image_mono (hB.antitone hkl)⟩
    rw [← (isOpenEmbedding_pt n).map_nhds_eq, mem_map]
    constructor
    · intro hs
      obtain ⟨k, hkt⟩ := hB.mem_iff.1 hs
      exact ⟨k, trivial, image_subset_iff.2 hkt⟩
    · rintro ⟨k, -, hks⟩
      exact mem_of_superset (hB.mem k) (image_subset_iff.1 hks)

/-- The space is scattered. -/
theorem scatteredSpace : ScatteredSpace CountableWedgeOmegaOne := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  replace hne : s.Nonempty := Set.ne_empty_iff_nonempty.1 hne
  by_cases hpt : ∃ n a, pt n a ∈ s
  · obtain ⟨n, a, ha⟩ := hpt
    let T : Set OmegaOne := {b | pt n b ∈ s}
    have hTne : T.Nonempty := ⟨a, ha⟩
    let a₀ : OmegaOne := WellFounded.min wellFounded_lt T hTne
    have ha₀_mem : pt n a₀ ∈ s := WellFounded.min_mem wellFounded_lt T hTne
    have hcl := hs (pt n a₀) ha₀_mem
    rw [accPt_iff_nhds] at hcl
    obtain ⟨y, ⟨hyU, hyS⟩, hne_y⟩ := hcl (pt n '' Iic a₀)
      ((isOpen_image_pt n (OmegaOne.isOpen_Iic a₀)).mem_nhds ⟨a₀, mem_Iic.2 le_rfl, rfl⟩)
    rcases hyU with ⟨b, hb, rfl⟩
    have hlt : b < a₀ := lt_of_le_of_ne (mem_Iic.1 hb) fun h ↦ hne_y (congrArg (pt n) h)
    exact WellFounded.not_lt_min wellFounded_lt T hyS hlt
  · push Not at hpt
    have hs_eq : s = {apex} := by
      ext x
      constructor
      · intro hx
        cases x with
        | apex => rfl
        | pt n a => exact absurd hx (hpt n a)
      · rintro rfl
        obtain ⟨y, hy⟩ := hne
        cases y with
        | apex => exact hy
        | pt n a => exact absurd hy (hpt n a)
    have hcl := hs apex (by simp [hs_eq])
    rw [hs_eq, accPt_iff_nhds] at hcl
    obtain ⟨y, ⟨-, hy⟩, hne_y⟩ := hcl univ univ_mem
    exact hne_y hy

/-! ### Negative properties -/

/-- The space is not weakly locally compact: `apex` has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace CountableWedgeOmegaOne := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds apex
  obtain ⟨α, hα⟩ := hasAntitoneBasis_nhds_apex.mem_iff.1 hKnhds
  obtain ⟨β, hαβ⟩ := exists_gt α
  let D : Set CountableWedgeOmegaOne := {x | ∃ n : ℕ, x = pt n β}
  have hDclosed : IsClosed D := by
    rw [← isOpen_compl_iff]
    refine ⟨fun n ↦ ?_, fun _ ↦ ⟨β, fun n γ hγ hmem ↦ ?_⟩⟩
    · have : {a : OmegaOne | pt n a ∈ Dᶜ} = ({β} : Set OmegaOne)ᶜ := by
        ext a; simp [D]
      rw [this]; exact isClosed_singleton.isOpen_compl
    · rcases hmem with ⟨m, hEq⟩
      injection hEq with _ hγβ
      exact (ne_of_gt hγ) hγβ
  let U : Option ℕ → Set CountableWedgeOmegaOne
    | none => Dᶜ
    | some n => range (pt n)
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | n)
    · exact hDclosed.isOpen_compl
    · exact isOpen_range_pt n
  have hUcov : K ⊆ ⋃ i, U i := by
    intro x _
    cases x with
    | apex =>
      refine mem_iUnion.2 ⟨none, ?_⟩
      rintro ⟨n, hEq⟩; simp at hEq
    | pt n a =>
      exact mem_iUnion.2 ⟨some n, ⟨a, rfl⟩⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover U hUo hUcov
  let F : Finset ℕ := t.filterMap id (by intro a b c h1 h2; simp_all)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset F
  have hptK : pt m β ∈ K := hα hαβ
  obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.1 (ht hptK)
  cases i with
  | none => exact hmem ⟨m, rfl⟩
  | some n =>
    rcases hmem with ⟨a, hEq⟩
    injection hEq with hnm _
    subst hnm
    exact hm (by rw [Finset.mem_filterMap]; exact ⟨some n, hi, rfl⟩)

/-- The space is not strongly KC: the `0`-th copy of `ω₁` is countably compact but not closed. -/
theorem not_stronglyKCSpace : ¬ StronglyKCSpace CountableWedgeOmegaOne := by
  intro h
  have hcc : IsCountablyCompact (range (pt 0)) := by
    have h0 : IsCountablyCompact (univ : Set OmegaOne) :=
      OmegaOne.instCountablyCompactSpace.isCountablyCompact_univ
    rw [isCountablyCompact_iff_countable_open_cover] at h0 ⊢
    intro U hUo hU
    obtain ⟨t, ht⟩ := h0 (fun n ↦ pt 0 ⁻¹' U n) (fun n ↦ (hUo n).preimage (continuous_pt 0))
      (fun a _ ↦ by
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hU ⟨a, rfl⟩)
        exact mem_iUnion.2 ⟨n, hn⟩)
    refine ⟨t, ?_⟩
    rintro _ ⟨a, rfl⟩
    obtain ⟨n, hn, hna⟩ := mem_iUnion₂.1 (ht (mem_univ a))
    exact mem_iUnion₂.2 ⟨n, hn, hna⟩
  have hcl : IsClosed (range (pt 0)) := h.out _ hcc
  have ho : IsOpen (range (pt 0))ᶜ := hcl.isOpen_compl
  have hapex : apex ∈ (range (pt 0))ᶜ := by rintro ⟨a, hEq⟩; simp at hEq
  obtain ⟨α, hα⟩ := ho.2 hapex
  obtain ⟨β, hαβ⟩ := exists_gt α
  exact hα 0 β hαβ ⟨β, rfl⟩

/-- The space is not pseudocompact: sending the bottom point of copy `n` to `n` and all other
points to `0` defines an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace CountableWedgeOmegaOne := by
  intro h
  let f : CountableWedgeOmegaOne → ℝ := fun x ↦
    match x with
    | pt n a => if a = ⊥ then (n : ℝ) else 0
    | apex => 0
  have hf : Continuous f := by
    refine continuous_def.2 fun V hV ↦ ⟨fun n ↦ ?_, fun hapex ↦ ⟨⊥, fun n β hβ ↦ ?_⟩⟩
    · change IsOpen {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V}
      have hbot : IsOpen ({⊥} : Set OmegaOne) := by
        have hEq : ({⊥} : Set OmegaOne) = Iic ⊥ := by ext a; simp
        rw [hEq]; exact OmegaOne.isOpen_Iic ⊥
      have hnbot : IsOpen ({⊥}ᶜ : Set OmegaOne) := isClosed_singleton.isOpen_compl
      by_cases h1 : (n : ℝ) ∈ V <;> by_cases h2 : (0 : ℝ) ∈ V
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = univ := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact isOpen_univ
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = {⊥} := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact hbot
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = {⊥}ᶜ := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact hnbot
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = ∅ := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact isOpen_empty
    · have hne : β ≠ ⊥ := ne_of_gt hβ
      simpa [f, hne] using hapex
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range ⟨f, hf⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : (n : ℝ) ≤ M := hM ⟨pt n ⊥, by simp [f]⟩
  linarith

/-- The space does not have countable tightness: `apex` lies in the closure of `{apex}ᶜ` but not
in the closure of any countable subset of `{apex}ᶜ`. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace CountableWedgeOmegaOne := by
  intro h
  have hcl : apex ∈ closure ({apex}ᶜ : Set CountableWedgeOmegaOne) := by
    rw [mem_closure_iff]
    intro W hWo hapex
    obtain ⟨α, hα⟩ := hWo.2 hapex
    obtain ⟨β, hαβ⟩ := exists_gt α
    exact ⟨pt 0 β, hα 0 β hαβ, by simp⟩
  obtain ⟨C, hCsub, hCcnt, hapexC⟩ := h.out _ apex hcl
  let proj : CountableWedgeOmegaOne → OmegaOne
    | pt _ a => a
    | apex => ⊥
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hCcnt.image proj)
  rw [mem_closure_iff] at hapexC
  obtain ⟨y, hyU, hyC⟩ := hapexC (apexNbhd α) (isOpen_apexNbhd α) trivial
  cases y with
  | apex => exact hCsub hyC rfl
  | pt n β =>
    have hle : β ≤ α := hα ⟨pt n β, hyC, rfl⟩
    exact not_le.2 hyU hle

/-- The space is not separable: any countable set is bounded in copy `0`. -/
theorem not_separableSpace : ¬ SeparableSpace CountableWedgeOmegaOne := by
  intro h
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense CountableWedgeOmegaOne
  let S : Set OmegaOne := pt 0 ⁻¹' D
  have hScnt : S.Countable := hDcnt.preimage (fun _ _ hEq ↦ by injection hEq)
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hScnt
  obtain ⟨β, hαβ⟩ := exists_gt α
  obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty (pt 0 '' Ioi α)
    (isOpen_image_pt 0 isOpen_Ioi) ⟨pt 0 β, ⟨β, hαβ, rfl⟩⟩
  rcases hxU with ⟨γ, hαγ, rfl⟩
  exact not_le.2 hαγ (hα hxD)

end CountableWedgeOmegaOne

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.FivePresentation
section _Consolidated_004

/-!
# Torsion in an acyclic presentation complex

We use Lucas Wiman's five-sheeted covering of his compact acyclic
presentation complex. The attaching relations themselves yield torsion
in the fundamental group. We also use the star of pointed copies to
produce an acyclic space with infinitely generated fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample
namespace FivePresentation

open Presentation Presentation.Five Presentation.MapCone

/-- The relations imply a tenth power relation in any group. -/
theorem tenth {G : Type*} [Group G] (x t : G) (h : t ^ 5 = x ^ 2)
    (hc : (t⁻¹ * x) ^ 3 = x ^ 2) : t ^ 10 = 1 := by
  have hx : Commute (t ^ 5) x := h.symm ▸ (Commute.refl x).pow_left 2
  have ht : Commute (t ^ 5) t := (Commute.refl t).pow_left 5
  have h1 : t * x * t = x * t⁻¹ * x := by
    calc
      _ = t * x ^ 2 * x⁻¹ * t := by group
      _ = t * (t⁻¹ * x) ^ 3 * x⁻¹ * t := by rw [hc]
      _ = _ := by rw [pow_succ _ 2, pow_two]; group
  have h2 : t * x * t ^ 2 * x * t = x * t ^ 3 * x := by
    calc
      _ = (t * x * t) ^ 2 := by simp only [pow_two, mul_assoc]
      _ = x * t⁻¹ * x ^ 2 * t⁻¹ * x := by rw [h1]; simp only [pow_two, mul_assoc]
      _ = _ := by rw [← h]; group
  let w := x * t ^ 2 * x * (t⁻¹) ^ 2 * x
  have hw : t * w * t = w := by
    calc
      _ = (t * x * t ^ 2 * x * t) * (t⁻¹) ^ 3 * x * t := by unfold w; group
      _ = x * (t⁻¹) ^ 2 * (t ^ 5 * x) * (t⁻¹) ^ 3 * x * t := by rw [h2]; group
      _ = x * (t⁻¹) ^ 3 * (t * x * t ^ 2 * x * t) := by rw [hx.eq]; group
      _ = x * (t⁻¹) ^ 3 * (x * t ^ 5) * (t⁻¹) ^ 2 * x := by rw [h2]; group
      _ = w := by rw [← hx.eq]; unfold w; group
  have he (n : ℕ) : t ^ n * w * t ^ n = w := by
    induction n with
    | zero => simp
    | succ n ih =>
      calc
        _ = (t * t ^ n) * w * (t ^ n * t) := by rw [← pow_succ', ← pow_succ]
        _ = t * (t ^ n * w * t ^ n) * t := by simp only [mul_assoc]
        _ = w := by rw [ih, hw]
  have hw' : Commute (t ^ 5) w :=
    (((hx.mul_right (ht.pow_right 2)).mul_right hx).mul_right
      (ht.inv_right.pow_right 2)).mul_right hx
  apply mul_left_cancel (a := w)
  rw [mul_one, show t ^ 10 = t ^ 5 * t ^ 5 from pow_add t 5 5, ← mul_assoc, ← hw'.eq]
  exact he 5

private abbrev loop (p : Path o o) : FundamentalGroup Space (incl attaching o) :=
  FundamentalGroup.fromPath (.mk (p.map (continuous_incl attaching)))

private theorem loop_trans (p q : Path o o) : loop (p.trans q) = loop q * loop p := by
  unfold loop
  rw [Path.map_trans, Path.Homotopic.Quotient.mk_trans]
  rfl

private theorem loop_symm (p : Path o o) : loop p.symm = (loop p)⁻¹ := by
  unfold loop
  rw [← Path.map_symm, Path.Homotopic.Quotient.mk_symm]
  rfl

private theorem word_null (j : Bool) : loop (word j) = 1 := by
  let H : C(I × I, Space) :=
    ⟨fun z ↦ cyl attaching (petalLoop j z.1, z.2), by fun_prop⟩
  have hp : ((word j).map (continuous_incl attaching)).Homotopic (Path.refl _) := by
    apply Detection.null_of_square H
    · intro s
      simp [H]
    · intro t
      change cyl attaching (petalLoop j 0, t) = cyl attaching (petalLoop j 1, t)
      rw [(petalLoop j).source, (petalLoop j).target]
    · intro s
      change incl attaching (word j s) = cyl attaching (petalLoop j s, 0)
      rw [cyl_zero]
      simp [attaching]
  exact congrArg CategoryTheory.End.of (Quotient.sound hp)

/-- The two generator classes satisfy the attaching relations. -/
theorem relations : gen false ^ 2 = gen true ^ 3 ∧
    gen false ^ 2 = (gen false * (gen true)⁻¹) ^ 5 := by
  have h := word_null false
  have h' := word_null true
  simp only [word, loop_trans, loop_symm] at h h'
  simp only [pow_succ', pow_zero, mul_one]
  exact ⟨(inv_mul_eq_one.mp h).symm, (inv_mul_eq_one.mp h').symm⟩

/-- The two generator classes are different, as detected on the five-sheeted cover. -/
theorem generators_ne : gen false ≠ gen true := by
  obtain ⟨E⟩ := marking.exists_extension
  intro h
  have he := E.monodromy_gen false 0
  rw [h, E.monodromy_gen] at he
  have hz := congrArg (fun z ↦ z.val.val.2.1.1) he
  change ((0 : Fin 5).val : ℝ) = ((1 : Fin 5).val : ℝ) at hz
  norm_num at hz

/-- This acyclic complex has a nontrivial finite-order loop. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space := by
  intro h
  let x := gen false
  let t := x * (gen true)⁻¹
  have he : t⁻¹ * x = gen true := by unfold t; group
  have ht := tenth x t relations.2.symm (by rw [he]; exact relations.1.symm)
  exact generators_ne (mul_inv_eq_one.mp (h.out _ t 10 (by decide) ht))



/-- The cocountable copies of the complex contain a central vertex. -/
theorem copies_nonempty : Nonempty (CocountableCopies Space) :=
  ⟨CocountableCopies.centre (incl attaching o)⟩

/-- The presentation complex contains the common vertex. -/
theorem nonempty : Nonempty Space := ⟨incl attaching o⟩

/-- The common vertex and the cone apex are distinct. -/
theorem nontrivial : Nontrivial Space :=
  ⟨incl attaching o, apex attaching, incl_ne_apex attaching o⟩

end FivePresentation

namespace PointStar

variable {X : Type*} [TopologicalSpace X]

private theorem project_loop (i : ℕ × X) (p : Path i.2 i.2) :
    ∃ q : Path hub (hub : PointStar X),
      (q.map (retract i).continuous).Homotopic p := by
  classical
  let s : Path hub (inc i i.2) := {
    toFun := ({1} : Set I).piecewise (fun _ ↦ branch i i.2) (fun _ ↦ hub)
    continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
      continuous_const continuous_const fun _ ↦ jump i
    source' := by simp
    target' := by simp [inc] }
  let q := (s.trans (p.map (inc i).continuous)).trans s.symm
  refine ⟨q, ?_⟩
  let f := retract i
  let g : Path (f hub) (f (inc i i.2)) := s.map f.continuous
  have h : f (branch i i.2) = i.2 := leftInverse i i.2
  let a : Path (f hub) (f hub) := (g.trans ((p.map (inc i).continuous).map f.continuous)).trans
    g.symm
  have he : a = ((Path.refl i.2).trans p).trans (Path.refl i.2) := by
    apply Path.ext
    funext t
    change (g.trans ((p.map (inc i).continuous).map f.continuous)).trans g.symm t =
      ((Path.refl i.2).trans p).trans (Path.refl i.2) t
    have hg (u : I) : g u = i.2 := by
      change project i (if u ∈ ({1} : Set I) then branch i i.2 else hub) = i.2
      split
      · exact h
      rfl
    simp only [Path.trans_apply, Path.symm_apply, Path.refl_apply, hg]
    split
    · split
      · rfl
      exact leftInverse i _
    exact hg _
  unfold q
  rw [Path.map_trans, Path.map_trans, ← Path.map_symm]
  change a.Homotopic p
  rw [he]
  exact (Path.Homotopic.trans_refl _).trans (.refl_trans _)

/-- If the fundamental group at the hub is finitely generated,
every branch has trivial fundamental group at every point. -/
theorem subsingleton_of_fg_hub (h : Group.FG (FundamentalGroup (PointStar X) hub)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  let G := FundamentalGroup (PointStar X) hub
  have : Nonempty X := ⟨x⟩
  obtain ⟨S, hs, hf⟩ := Group.fg_iff.mp h
  have rep (g : G) : ∃ p : Path hub (hub : PointStar X), FundamentalGroup.fromPath ⟦p⟧ = g := by
    obtain ⟨q⟩ := g
    exact Quotient.inductionOn q fun p ↦ ⟨p, rfl⟩
  choose p hp using rep
  obtain ⟨F, hF⟩ := compact_region (⋃ g ∈ S, range (p g))
    (hf.isCompact_biUnion fun g _ ↦ isCompact_range (p g).continuous)
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F.image Prod.fst)
  let i : ℕ × X := (n, x)
  let f := retract i
  let φ := FundamentalGroup.map f hub
  have hk : (⊤ : Subgroup G) ≤ φ.ker := by
    rw [← hs]
    apply (Subgroup.closure_le _).mpr
    intro g hg
    have he : (p g).map f.continuous = Path.refl (f hub) := by
      apply Path.ext
      funext t
      change project i (p g t) = i.2
      have hv := hF (mem_iUnion₂.mpr ⟨g, hg, mem_range_self t⟩)
      cases hw : p g t with
      | hub => rfl
      | branch j y =>
        rw [hw] at hv
        have hj : j ≠ i := by
          rintro rfl
          exact hn (Finset.mem_image_of_mem _ ((mem_region F _ y).mp hv))
        simp [project, hj]
    change φ g = 1
    rw [← hp g]
    change FundamentalGroup.fromPath ⟦(p g).map f.continuous⟧ = _
    rw [he]
    rfl
  apply LocalHomotopy.subsingleton_of_loops
  intro r
  obtain ⟨q, hq⟩ := project_loop i r
  have hv : φ (FundamentalGroup.fromPath ⟦q⟧) = 1 := hk (Subgroup.mem_top _)
  have hn : (q.map f.continuous).Homotopic (Path.refl (f hub)) :=
    Quotient.exact (congrArg CategoryTheory.End.asHom hv)
  exact hq.symm.trans hn

/-- Finite generation on the star forces abelian fundamental groups on the input. -/
theorem abelian_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (subsingleton_of_fg_hub (h.out hub) x).elim _ _⟩

/-- Finite generation on the star rules out torsion in the input fundamental groups. -/
theorem torsionFree_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_of_fg_hub (h.out hub) x).elim _ _⟩

/-- Finite generation on the star forces finite fundamental groups on the input. -/
theorem finite_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := subsingleton_of_fg_hub (h.out hub) x
  infer_instance

/-- The star detects trivial groups on all branches by finite generation. -/
theorem trivial_groups_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X ∧
      AbelianFundamentalGroupSpace X :=
  ⟨finite_of_fg h, torsionFree_of_fg h, abelian_of_fg h⟩

end PointStar

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.InfiniteRealProjectiveSpace
section _Consolidated_005

/-!
# Infinite real projective space `ℝP^∞`

We construct the infinite sphere `S^∞` as the unit sphere in the finitely supported sequences
`ℕ →₀ ℝ` equipped with the weak (inductive limit) topology from the finite-dimensional unit spheres
`S^n`, and define `InfiniteRealProjectiveSpace` (`ℝP^∞`) as its quotient by the antipodal action of
`Multiplicative (ZMod 2)`.

## Main results

* `TopologyByExample.InfiniteRealProjectiveSpace.nonempty`
* `TopologyByExample.InfiniteRealProjectiveSpace.asphericalSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.not_finitelyGeneratedHomologySpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.not_acyclicSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.rationallyAcyclicSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.cardinalityContinuum`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric Function
open Convexity
open scoped unitInterval Cardinal

namespace TopologyByExample

private lemma zmod2_eq_zero_or_one (x : ZMod 2) : x = 0 ∨ x = 1 := by
  fin_cases x
  · exact Or.inl rfl
  · exact Or.inr rfl

/-! ### The infinite sphere `S^∞` with the weak topology -/

/-- Sum of squares of a finitely supported real sequence. -/
def infSphereNormSq (x : ℕ →₀ ℝ) : ℝ :=
  x.sum (fun _ r ↦ r ^ 2)

/-- The infinite sphere `S^∞`: finitely supported real sequences of Euclidean norm `1`, equipped
with the weak (colimit) topology induced by the finite-dimensional unit spheres `S^n`. -/
def InfiniteSphere : Type :=
  {x : ℕ →₀ ℝ // infSphereNormSq x = 1}

namespace InfiniteSphere

lemma normSq_nonneg (x : ℕ →₀ ℝ) : 0 ≤ infSphereNormSq x :=
  Finsupp.sum_nonneg fun _ _ ↦ sq_nonneg _

lemma normSq_eq_zero_iff (x : ℕ →₀ ℝ) : infSphereNormSq x = 0 ↔ x = 0 := by
  constructor
  · intro h
    ext n
    have h0 : ∀ i ∈ x.support, (x i) ^ 2 = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg fun i _ ↦ sq_nonneg (x i)).mp h
    by_cases hn : n ∈ x.support
    · exact sq_eq_zero_iff.mp (h0 n hn)
    · exact Finsupp.notMem_support_iff.mp hn
  · rintro rfl
    simp [infSphereNormSq]

lemma normSq_pos_of_ne_zero {x : ℕ →₀ ℝ} (hx : x ≠ 0) : 0 < infSphereNormSq x :=
  lt_of_le_of_ne (normSq_nonneg x) (Ne.symm (mt (normSq_eq_zero_iff x).mp hx))

lemma normSq_smul (c : ℝ) (x : ℕ →₀ ℝ) : infSphereNormSq (c • x) = c ^ 2 * infSphereNormSq x := by
  rw [infSphereNormSq, infSphereNormSq,
    Finsupp.sum_of_support_subset (c • x) Finsupp.support_smul _ (by simp),
    Finsupp.sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp [mul_pow]

lemma normSq_neg (x : ℕ →₀ ℝ) : infSphereNormSq (-x) = infSphereNormSq x := by
  have := normSq_smul (-1) x
  simpa using this

/-- Normalize a nonzero finitely supported sequence to lie on `S^∞`. -/
def normalize (x : ℕ →₀ ℝ) (hx : x ≠ 0) : InfiniteSphere :=
  ⟨(Real.sqrt (infSphereNormSq x))⁻¹ • x, by
    rw [normSq_smul, inv_pow, Real.sq_sqrt (normSq_nonneg x)]
    exact inv_mul_cancel₀ (ne_of_gt (normSq_pos_of_ne_zero hx))⟩

/-- Inclusion of `ℝ^{n+1}` into `ℕ →₀ ℝ` on the first `n + 1` coordinates. -/
def embVec (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) : ℕ →₀ ℝ :=
  Finsupp.equivFunOnFinite.symm v |>.mapDomain Fin.val

@[simp] lemma embVec_apply (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) (k : ℕ) :
    embVec n v k = if h : k < n + 1 then v ⟨k, h⟩ else 0 := by
  unfold embVec
  by_cases h : k < n + 1
  · simp only [h, ↓reduceDIte]
    rw [Finsupp.mapDomain_apply, Finsupp.sum_fintype _ _ (by simp)]
    simp only [Finsupp.single_apply]
    rw [Finset.sum_eq_single (⟨k, h⟩ : Fin (n + 1))]
    · simp
    · intro b _ hb
      have hne : b.val ≠ k := fun heq ↦ hb (Fin.ext heq)
      simp [hne]
    · simp
  · simp only [h, ↓reduceDIte]
    refine Finsupp.mapDomain_of_notMem_range _ _ ?_
    rintro ⟨i, rfl⟩
    exact h i.isLt

lemma normSq_embVec (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) :
    infSphereNormSq (embVec n v) = ‖v‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, infSphereNormSq]
  rw [Finsupp.sum_of_support_subset (embVec n v) (s := Finset.range (n + 1)) ?_ _ (by simp)]
  · rw [Finset.sum_range]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp [embVec_apply, i.isLt, Real.norm_eq_abs, sq_abs]
  · intro k hk
    rw [Finsupp.mem_support_iff, embVec_apply] at hk
    by_contra h
    rw [Finset.mem_range] at h
    simp [h] at hk

/-- Inclusion of the `n`-sphere `EuclSphere n` into `InfiniteSphere`. -/
def incl (n : ℕ) (v : EuclSphere n) : InfiniteSphere :=
  ⟨embVec n v.val, by
    rw [normSq_embVec, mem_sphere_zero_iff_norm.mp v.property, one_pow]⟩

/-- The weak (inductive limit) topology on `InfiniteSphere`. -/
instance instTopologicalSpace : TopologicalSpace InfiniteSphere :=
  ⨆ n : ℕ, TopologicalSpace.coinduced (incl n) inferInstance

lemma isOpen_iff {U : Set InfiniteSphere} :
    IsOpen U ↔ ∀ n : ℕ, IsOpen (incl n ⁻¹' U) := by
  rw [show IsOpen U ↔ @IsOpen _ (⨆ n : ℕ, TopologicalSpace.coinduced (incl n) inferInstance) U
    from Iff.rfl, isOpen_iSup_iff]
  simp [isOpen_coinduced]

lemma continuous_incl (n : ℕ) : Continuous (incl n) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff.mp hU) n

lemma continuous_iff {Y : Type*} [TopologicalSpace Y] {f : InfiniteSphere → Y} :
    Continuous f ↔ ∀ n : ℕ, Continuous (f ∘ incl n) := by
  simp only [continuous_def, isOpen_iff, preimage_comp]
  exact ⟨fun h n U hU ↦ h U hU n, fun h U hU n ↦ h n U hU⟩

/-- Continuity of a homotopy `I × InfiniteSphere → Y` checked on each finite sphere `S^n`. -/
lemma continuous_prod_of_incl {Y : Type*} [TopologicalSpace Y] (f : I × InfiniteSphere → Y)
    (hf : ∀ n : ℕ, Continuous (fun p : I × EuclSphere n ↦ f (p.1, incl n p.2))) :
    Continuous f := by
  have hcurry : ∀ x : InfiniteSphere, Continuous (fun t : I ↦ f (t, x)) := by
    intro x
    obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ k ∈ x.val.support, k < N + 1 := by
      refine ⟨x.val.support.sup id, fun k hk ↦ ?_⟩
      exact Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
    let v : EuclideanSpace ℝ (Fin (N + 1)) := WithLp.toLp 2 (fun i : Fin (N + 1) ↦ x.val i.val)
    have hv_emb : embVec N v = x.val := by
      ext k
      rw [embVec_apply]
      by_cases hk : k < N + 1
      · simp [hk, v]
      · simp only [hk, ↓reduceDIte]
        by_contra hne
        exact hk (hN k (Finsupp.mem_support_iff.mpr (Ne.symm hne)))
    have hv_mem : v ∈ sphere (0 : EuclideanSpace ℝ (Fin (N + 1))) 1 := by
      rw [mem_sphere_zero_iff_norm]
      have hsq : ‖v‖ ^ 2 = 1 := by rw [← normSq_embVec, hv_emb, x.property]
      nlinarith [norm_nonneg v]
    have hxeq : incl N ⟨v, hv_mem⟩ = x := Subtype.ext hv_emb
    rw [← hxeq]
    exact (hf N).comp (continuous_id.prodMk continuous_const)
  let g : InfiniteSphere → C(I, Y) := fun x ↦ ⟨fun t ↦ f (t, x), hcurry x⟩
  have hg : Continuous g := by
    rw [continuous_iff]
    intro n
    refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact (hf n).comp continuous_swap
  have hunc : Continuous (fun p : InfiniteSphere × I ↦ g p.1 p.2) :=
    ContinuousMap.continuous_uncurry_of_continuous (ContinuousMap.mk g hg)
  exact hunc.comp continuous_swap

/-- Coordinate projection on `InfiniteSphere` is continuous. -/
lemma continuous_coord (k : ℕ) : Continuous (fun x : InfiniteSphere ↦ x.val k) := by
  rw [continuous_iff]
  intro n
  change Continuous (fun v : EuclSphere n ↦ embVec n v.val k)
  by_cases h : k < n + 1
  · have hfun : (fun v : EuclSphere n ↦ embVec n v.val k) = fun v ↦ v.val ⟨k, h⟩ := by
      funext v; simp [embVec_apply, h]
    rw [hfun]
    exact (EuclideanSpace.proj (⟨k, h⟩ : Fin (n + 1))).continuous.comp continuous_subtypeVal
  · have hfun : (fun v : EuclSphere n ↦ embVec n v.val k) = fun _ ↦ 0 := by
      funext v; simp [embVec_apply, h]
    rw [hfun]
    exact continuous_const

/-- The basepoint `e₀ ∈ S^∞`. -/
def basepoint : InfiniteSphere :=
  ⟨Finsupp.single 0 1, by simp [infSphereNormSq]⟩

instance : Nonempty InfiniteSphere := ⟨basepoint⟩

/-- Right shift on `ℕ →₀ ℝ`: `(shift x) 0 = 0`, `(shift x) (n + 1) = x n`. -/
def shiftVec (x : ℕ →₀ ℝ) : ℕ →₀ ℝ :=
  x.mapDomain Nat.succ

@[simp] lemma shiftVec_zero (x : ℕ →₀ ℝ) : shiftVec x 0 = 0 :=
  Finsupp.mapDomain_of_notMem_range _ _ (by simp)

@[simp] lemma shiftVec_succ (x : ℕ →₀ ℝ) (n : ℕ) : shiftVec x (n + 1) = x n := by
  rw [shiftVec, Finsupp.mapDomain_apply, Finsupp.sum]
  by_cases hn : n ∈ x.support
  · rw [Finset.sum_eq_single n]
    · simp
    · intro b _ hb
      exact Finsupp.single_eq_of_ne (by omega)
    · intro hnot; exact absurd hn hnot
  · rw [Finsupp.notMem_support_iff.mp hn]
    refine Finset.sum_eq_zero fun b hb ↦ ?_
    have hne : b ≠ n := fun heq ↦ hn (heq ▸ hb)
    exact Finsupp.single_eq_of_ne (by omega)

lemma normSq_shiftVec (x : ℕ →₀ ℝ) : infSphereNormSq (shiftVec x) = infSphereNormSq x := by
  simp [infSphereNormSq, shiftVec, Finsupp.sum_mapDomain_index_inj Nat.succ_injective]

/-- Convex combination of `x` and `shiftVec x` is never zero for `x ≠ 0`. -/
lemma shift_comb_ne_zero (t : I) (x : InfiniteSphere) :
    (1 - (t : ℝ)) • x.val + (t : ℝ) • shiftVec x.val ≠ 0 := by
  have hx0 : x.val ≠ 0 := by
    intro h
    have := x.property
    simp [h, infSphereNormSq] at this
  by_cases ht0 : (t : ℝ) = 0
  · simpa [ht0] using hx0
  by_cases ht1 : (t : ℝ) = 1
  · intro h
    simp only [ht1, sub_self, zero_smul, zero_add, one_smul] at h
    have := normSq_shiftVec x.val
    rw [h, x.property] at this
    simp [infSphereNormSq] at this
  have h1t : (1 - (t : ℝ)) ≠ 0 := sub_ne_zero.mpr (Ne.symm ht1)
  have hsupp : x.val.support.Nonempty := Finsupp.support_nonempty_iff.mpr hx0
  let k := x.val.support.min' hsupp
  have hk_mem : k ∈ x.val.support := Finset.min'_mem _ hsupp
  have hk_ne : x.val k ≠ 0 := Finsupp.mem_support_iff.mp hk_mem
  have hshift_k : shiftVec x.val k = 0 := by
    rcases hk_eq : k with _ | m
    · exact shiftVec_zero x.val
    · rw [shiftVec_succ]
      by_contra hm
      have hm_mem : m ∈ x.val.support := Finsupp.mem_support_iff.mpr hm
      have hle : k ≤ m := Finset.min'_le _ m hm_mem
      omega
  intro hzero
  have hval := DFunLike.congr_fun hzero k
  simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    hshift_k, mul_zero, add_zero, Finsupp.coe_zero, Pi.zero_apply] at hval
  exact mul_ne_zero h1t hk_ne hval

/-- Convex combination of `shiftVec x` and `e₀` is never zero. -/
lemma push_comb_ne_zero (t : I) (x : InfiniteSphere) :
    (1 - (t : ℝ)) • shiftVec x.val + (t : ℝ) • Finsupp.single 0 (1 : ℝ) ≠ 0 := by
  intro hzero
  by_cases ht0 : t = 0
  · simp only [ht0, Set.Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero] at hzero
    have := normSq_shiftVec x.val
    rw [hzero, x.property] at this
    simp [infSphereNormSq] at this
  · have hval := DFunLike.congr_fun hzero 0
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      shiftVec_zero, mul_zero, zero_add, Finsupp.single_eq_same, mul_one, Finsupp.coe_zero,
      Pi.zero_apply] at hval
    exact ht0 (Subtype.ext hval)

/-- Step 1 of the contraction: homotopy from `id` to the right shift. -/
def shiftHomotopyFun (p : I × InfiniteSphere) : InfiniteSphere :=
  normalize ((1 - (p.1 : ℝ)) • p.2.val + (p.1 : ℝ) • shiftVec p.2.val)
    (shift_comb_ne_zero p.1 p.2)

/-- Step 2 of the contraction: homotopy from the right shift to `basepoint`. -/
def pushHomotopyFun (p : I × InfiniteSphere) : InfiniteSphere :=
  normalize ((1 - (p.1 : ℝ)) • shiftVec p.2.val + (p.1 : ℝ) • Finsupp.single 0 (1 : ℝ))
    (push_comb_ne_zero p.1 p.2)

lemma continuous_shiftHomotopyFun : Continuous shiftHomotopyFun := by
  refine continuous_prod_of_incl shiftHomotopyFun fun n ↦ ?_
  let f : I × EuclSphere n → EuclideanSpace ℝ (Fin (n + 2)) := fun p ↦
    WithLp.toLp 2 fun i : Fin (n + 2) ↦
      (1 - (p.1 : ℝ)) * (if h : i.val < n + 1 then p.2.val ⟨i.val, h⟩ else 0) +
      (p.1 : ℝ) * (if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0)
  have hf_emb (p : I × EuclSphere n) :
      embVec (n + 1) (f p) = (1 - (p.1 : ℝ)) • (incl n p.2).val +
        (p.1 : ℝ) • shiftVec (incl n p.2).val := by
    ext k
    rw [embVec_apply]
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, incl]
    by_cases hk2 : k < n + 2
    · simp only [hk2, ↓reduceDIte, f]
      congr 1
      · rw [embVec_apply]
      · cases k with
        | zero => simp [shiftVec_zero]
        | succ m =>
          have hm : m < n + 1 := by omega
          simp [shiftVec_succ, embVec_apply, hm]
    · simp only [hk2, ↓reduceDIte]
      have hk1 : ¬(k < n + 1) := by omega
      have hshift : shiftVec (embVec n p.2.val) k = 0 := by
        cases k with
        | zero => exact shiftVec_zero _
        | succ m =>
          have hm : ¬(m < n + 1) := by omega
          simp [shiftVec_succ, embVec_apply, hm]
      simp [embVec_apply, hk1, hshift]
  have hf_ne (p : I × EuclSphere n) : f p ≠ 0 := by
    intro h0
    have h1 := hf_emb p
    rw [h0] at h1
    have hem0 : embVec (n + 1) 0 = 0 := by ext k; simp [embVec_apply]
    rw [hem0] at h1
    exact shift_comb_ne_zero p.1 (incl n p.2) h1.symm
  have hf_cont : Continuous f := by
    refine (EuclideanSpace.equiv (Fin (n + 2)) ℝ).symm.continuous.comp (continuous_pi fun i ↦ ?_)
    have h1 : Continuous (fun p : I × EuclSphere n ↦
        if h : i.val < n + 1 then p.2.val ⟨i.val, h⟩ else 0) := by
      by_cases h : i.val < n + 1
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val, h⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    have h2 : Continuous (fun p : I × EuclSphere n ↦
        if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) := by
      by_cases h : 0 < i.val
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val - 1, by omega⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul h1).add
      ((continuous_subtypeVal.comp continuous_fst).mul h2)
  let g : I × EuclSphere n → EuclSphere (n + 1) := fun p ↦
    ⟨‖f p‖⁻¹ • f p, by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hf_ne p))]⟩
  have hg_cont : Continuous g :=
    ((hf_cont.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hf_ne p)).smul hf_cont).subtype_mk _
  have heq : (fun p : I × EuclSphere n ↦ shiftHomotopyFun (p.1, incl n p.2)) =
      incl (n + 1) ∘ g := by
    funext p
    apply Subtype.ext
    change ((Real.sqrt (infSphereNormSq _))⁻¹ • _) = embVec (n + 1) (‖f p‖⁻¹ • f p)
    rw [← hf_emb p, normSq_embVec, Real.sqrt_sq (norm_nonneg (f p))]
    ext k
    simp only [Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, embVec_apply]
    by_cases hk : k < n + 2 <;> simp [hk]
  rw [heq]
  exact (continuous_incl (n + 1)).comp hg_cont

lemma continuous_pushHomotopyFun : Continuous pushHomotopyFun := by
  refine continuous_prod_of_incl pushHomotopyFun fun n ↦ ?_
  let f : I × EuclSphere n → EuclideanSpace ℝ (Fin (n + 2)) := fun p ↦
    WithLp.toLp 2 fun i : Fin (n + 2) ↦
      (1 - (p.1 : ℝ)) * (if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) +
      (p.1 : ℝ) * (if i.val = 0 then 1 else 0)
  have hf_emb (p : I × EuclSphere n) :
      embVec (n + 1) (f p) = (1 - (p.1 : ℝ)) • shiftVec (incl n p.2).val +
        (p.1 : ℝ) • Finsupp.single 0 (1 : ℝ) := by
    ext k
    rw [embVec_apply]
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, incl]
    by_cases hk2 : k < n + 2
    · simp only [hk2, ↓reduceDIte, f]
      cases k with
      | zero => simp [shiftVec_zero]
      | succ m =>
        have hm : m < n + 1 := by omega
        simp [shiftVec_succ, embVec_apply, hm]
    · simp only [hk2, ↓reduceDIte]
      cases k with
      | zero => omega
      | succ m =>
        have hm : ¬(m < n + 1) := by omega
        simp [shiftVec_succ, embVec_apply, hm]
  have hf_ne (p : I × EuclSphere n) : f p ≠ 0 := by
    intro h0
    have h1 := hf_emb p
    rw [h0] at h1
    have hem0 : embVec (n + 1) 0 = 0 := by ext k; simp [embVec_apply]
    rw [hem0] at h1
    exact push_comb_ne_zero p.1 (incl n p.2) h1.symm
  have hf_cont : Continuous f := by
    refine (EuclideanSpace.equiv (Fin (n + 2)) ℝ).symm.continuous.comp (continuous_pi fun i ↦ ?_)
    have h1 : Continuous (fun p : I × EuclSphere n ↦
        if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) := by
      by_cases h : 0 < i.val
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val - 1, by omega⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul h1).add
      ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
  let g : I × EuclSphere n → EuclSphere (n + 1) := fun p ↦
    ⟨‖f p‖⁻¹ • f p, by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hf_ne p))]⟩
  have hg_cont : Continuous g :=
    ((hf_cont.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hf_ne p)).smul hf_cont).subtype_mk _
  have heq : (fun p : I × EuclSphere n ↦ pushHomotopyFun (p.1, incl n p.2)) =
      incl (n + 1) ∘ g := by
    funext p
    apply Subtype.ext
    change ((Real.sqrt (infSphereNormSq _))⁻¹ • _) = embVec (n + 1) (‖f p‖⁻¹ • f p)
    rw [← hf_emb p, normSq_embVec, Real.sqrt_sq (norm_nonneg (f p))]
    ext k
    simp only [Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, embVec_apply]
    by_cases hk : k < n + 2 <;> simp [hk]
  rw [heq]
  exact (continuous_incl (n + 1)).comp hg_cont

/-- The right-shift self-map on `S^∞`. -/
def shiftMap : C(InfiniteSphere, InfiniteSphere) where
  toFun x := ⟨shiftVec x.val, (normSq_shiftVec x.val).trans x.property⟩
  continuous_toFun := by
    have heq : (fun x : InfiniteSphere ↦
        (⟨shiftVec x.val, (normSq_shiftVec x.val).trans x.property⟩ : InfiniteSphere)) =
        fun x ↦ shiftHomotopyFun (1, x) := by
      funext x
      apply Subtype.ext
      simp [shiftHomotopyFun, normalize, normSq_shiftVec, x.property]
    rw [heq]
    exact continuous_shiftHomotopyFun.comp (continuous_const.prodMk continuous_id)

/-- `S^∞` with the weak topology is contractible. -/
instance contractibleSpace : ContractibleSpace InfiniteSphere := by
  have h1 : (ContinuousMap.id InfiniteSphere).Homotopic shiftMap := by
    refine ⟨{
      toFun := shiftHomotopyFun
      continuous_toFun := continuous_shiftHomotopyFun
      map_zero_left := fun x ↦ by
        apply Subtype.ext
        simp [shiftHomotopyFun, normalize, x.property]
      map_one_left := fun x ↦ by
        apply Subtype.ext
        simp [shiftHomotopyFun, normalize, normSq_shiftVec, x.property]
        rfl
    }⟩
  have h2 : shiftMap.Homotopic (ContinuousMap.const InfiniteSphere basepoint) := by
    refine ⟨{
      toFun := pushHomotopyFun
      continuous_toFun := continuous_pushHomotopyFun
      map_zero_left := fun x ↦ by
        apply Subtype.ext
        simp [pushHomotopyFun, normalize, normSq_shiftVec, x.property]
        rfl
      map_one_left := fun x ↦ by
        apply Subtype.ext
        simp [pushHomotopyFun, normalize, infSphereNormSq]
        rfl
    }⟩
  exact ⟨⟨{
    toFun := ContinuousMap.const InfiniteSphere ()
    invFun := ContinuousMap.const Unit basepoint
    left_inv := (h1.trans h2).symm
    right_inv := ContinuousMap.Homotopic.refl _
  }⟩⟩

/-! ### The antipodal action on `S^∞` -/

/-- Antipodal scalar action of `Multiplicative (ZMod 2)` on `S^∞`. -/
def antipodalSMul (g : Multiplicative (ZMod 2)) (x : InfiniteSphere) : InfiniteSphere :=
  if Multiplicative.toAdd g = 0 then x
  else ⟨-x.val, (normSq_neg x.val).trans x.property⟩

/-- The antipodal `MulAction` of `Multiplicative (ZMod 2)` on `S^∞`. -/
instance antipodalAction : MulAction (Multiplicative (ZMod 2)) InfiniteSphere where
  smul := antipodalSMul
  one_smul x := by
    change antipodalSMul 1 x = x
    simp [antipodalSMul]
  mul_smul g₁ g₂ x := by
    change antipodalSMul (g₁ * g₂) x = antipodalSMul g₁ (antipodalSMul g₂ x)
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g₁) with h1 | h1 <;>
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g₂) with h2 | h2
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 0 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 0; rw [h1, h2]; decide
      simp [antipodalSMul, h1, h2, h12]
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 1 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 1; rw [h1, h2]; decide
      simp [antipodalSMul, h1, h2, h12]
      rfl
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 1 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 1; rw [h1, h2]; decide
      simp [antipodalSMul, h1, h2, h12]
      rfl
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 0 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 0; rw [h1, h2]; decide
      apply Subtype.ext
      simp [antipodalSMul, h1, h2, h12]

/-- The antipodal involution `x ↦ -x` on `S^∞`. -/
def negMap (x : InfiniteSphere) : InfiniteSphere :=
  ⟨-x.val, (normSq_neg x.val).trans x.property⟩

lemma continuous_negMap : Continuous negMap := by
  rw [continuous_iff]
  intro n
  let negSn : EuclSphere n → EuclSphere n := fun v ↦
    ⟨-v.val, by simp [mem_sphere_zero_iff_norm.mp v.property]⟩
  have hneg : Continuous negSn := (continuous_subtypeVal.neg).subtype_mk _
  have heq : negMap ∘ incl n = incl n ∘ negSn := by
    funext v
    apply Subtype.ext
    ext k
    simp only [Function.comp_apply, negMap, incl, negSn, Finsupp.coe_neg, Pi.neg_apply,
      embVec_apply]
    by_cases hk : k < n + 1 <;> simp [hk]
  rw [heq]
  exact (continuous_incl n).comp hneg

/-- Setoid of the antipodal equivalence relation on `S^∞`. -/
def antipodalSetoid : Setoid InfiniteSphere :=
  MulAction.orbitRel (Multiplicative (ZMod 2)) InfiniteSphere

end InfiniteSphere

/-! ### Infinite real projective space `ℝP^∞` -/

/-- Infinite real projective space `ℝP^∞`: the quotient of `S^∞` (with the weak topology) by the
antipodal action `x ~ -x`. -/
def InfiniteRealProjectiveSpace : Type :=
  Quotient InfiniteSphere.antipodalSetoid

namespace InfiniteRealProjectiveSpace

instance instTopologicalSpace : TopologicalSpace InfiniteRealProjectiveSpace :=
  instTopologicalSpaceQuotient

/-- The quotient projection `S^∞ → ℝP^∞`. -/
def mk : InfiniteSphere → InfiniteRealProjectiveSpace :=
  Quotient.mk InfiniteSphere.antipodalSetoid

theorem nonempty : Nonempty InfiniteRealProjectiveSpace :=
  ⟨mk InfiniteSphere.basepoint⟩

/-- The projection `S^∞ → ℝP^∞` is a 2-sheeted quotient covering map. -/
theorem isQuotientCoveringMap_mk :
    IsQuotientCoveringMap mk (Multiplicative (ZMod 2)) where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with hg | hg
    · have hfun : (fun x : InfiniteSphere ↦ g • x) = id := by
        funext x
        change InfiniteSphere.antipodalSMul g x = x
        simp [InfiniteSphere.antipodalSMul, hg]
      rw [hfun]; exact continuous_id
    · have hfun : (fun x : InfiniteSphere ↦ g • x) = InfiniteSphere.negMap := by
        funext x
        change InfiniteSphere.antipodalSMul g x = _
        simp [InfiniteSphere.antipodalSMul, hg, InfiniteSphere.negMap]
        rfl
      rw [hfun]; exact InfiniteSphere.continuous_negMap
  apply_eq_iff_mem_orbit := fun {e₁ e₂} ↦ by
    change Quotient.mk InfiniteSphere.antipodalSetoid e₁ =
      Quotient.mk InfiniteSphere.antipodalSetoid e₂ ↔ _
    rw [Quotient.eq]
    rfl
  disjoint e := by
    have he0 : e.val ≠ 0 := by
      intro h
      have := e.property
      simp [h, infSphereNormSq] at this
    obtain ⟨k, hk⟩ : ∃ k : ℕ, e.val k ≠ 0 := by
      by_contra! H
      exact he0 (Finsupp.ext H)
    let U : Set InfiniteSphere := {x | 0 < e.val k * x.val k}
    have hU_open : IsOpen U :=
      isOpen_lt continuous_const (continuous_const.mul (InfiniteSphere.continuous_coord k))
    have heU : e ∈ U := mul_self_pos.mpr hk
    refine ⟨U, hU_open.mem_nhds heU, fun g ⟨y, ⟨x, hx, hgx⟩, hy⟩ ↦ ?_⟩
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with h0 | h1
    · exact Multiplicative.toAdd.injective h0
    · exfalso
      have hsmul : (g • x).val = -x.val := by
        change (InfiniteSphere.antipodalSMul g x).val = -x.val
        simp [InfiniteSphere.antipodalSMul, h1]
      have hyx : y.val k = -x.val k := by
        have := congrArg (fun z : InfiniteSphere ↦ z.val k) hgx
        rw [hsmul] at this
        simpa using this.symm
      have hx' : 0 < e.val k * x.val k := hx
      have hy' : 0 < e.val k * y.val k := hy
      rw [hyx, mul_neg] at hy'
      linarith

/-- `ℝP^∞` is aspherical, being covered by the contractible space `S^∞`. -/
theorem asphericalSpace : AsphericalSpace InfiniteRealProjectiveSpace := by
  have : AsphericalSpace InfiniteSphere := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    isQuotientCoveringMap_mk.isCoveringMap isQuotientCoveringMap_mk.surjective

/-- `ℝP^∞` does not have finitely generated total homology: its integral homology is nonzero in
arbitrarily high degrees. -/
theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace InfiniteRealProjectiveSpace := by
  intro hfg
  obtain ⟨N, hN⟩ := hfg.bounded
  obtain ⟨n, hn, hnt⟩ := CWComplexes.cyclic_quotient_unbounded isQuotientCoveringMap_mk N
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((hN n hn.le).elim a b)

/-- `ℝP^∞` is not acyclic. -/
theorem not_acyclicSpace : ¬ AcyclicSpace InfiniteRealProjectiveSpace := by
  intro h
  obtain ⟨n, hn, hnt⟩ := CWComplexes.cyclic_quotient_unbounded isQuotientCoveringMap_mk 0
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((h.vanish n hn).elim a b)

/-! ### Rational acyclicity via transfer -/

section RationalTransfer

private abbrev Simp (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

private theorem liftSimplex {E B G : Type} [TopologicalSpace E] [TopologicalSpace B]
    [Group G] [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G) (n : ℕ)
    (s : Simp B n) : ∃ l : Simp E n, (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)).comp l = s := by
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (StdSimplex ℝ (Fin (n + 1)))
  obtain ⟨y, hy⟩ := hq.surjective (s x)
  let F := s.comp H.symm.toContinuousMap
  let g := ContinuousMap.const (StdSimplex ℝ (Fin (n + 1))) y
  have h0 (a) : F (0, a) = q (g a) := (congrArg s (H.symm.map_zero_left a)).trans hy.symm
  let L := hq.isCoveringMap.liftHomotopy F g h0
  refine ⟨⟨fun a ↦ L (1, a), by fun_prop⟩, ContinuousMap.ext fun a ↦ ?_⟩
  exact (congrFun (hq.isCoveringMap.liftHomotopy_lifts F g h0) (1, a)).trans
    (congrArg s (H.symm.map_one_left a))

/-- A finite-group quotient covering of a contractible space is rationally acyclic. -/
theorem rationallyAcyclic_of_finite_quotientCovering {E B G : Type} [TopologicalSpace E]
    [TopologicalSpace B] [ContractibleSpace E] [Group G] [Finite G] [MulAction G E]
    {q : E → B} (hq : IsQuotientCoveringMap q G) : RationallyAcyclicSpace B := by
  let := Fintype.ofFinite G
  have : ContinuousConstSMul G E := hq.toContinuousConstSMul
  have hpc : PathConnectedSpace B :=
    hq.surjective.pathConnectedSpace hq.isCoveringMap.continuous
  refine ⟨hpc, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.mp hn)
  suffices hsub : Subsingleton (CWComplexes.ConcreteHSucc ℚ B m) from
    (CWComplexes.singularHomologySuccEquivConcrete ℚ B m).toEquiv.subsingleton
  let qC : C(E, B) := ⟨q, hq.isCoveringMap.continuous⟩
  have liftOrbit (k : ℕ) (l₁ l₂ : Simp E k) (h : qC.comp l₁ = qC.comp l₂) :
      ∃ g : G, (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l₂ = l₁ := by
    let x₀ : StdSimplex ℝ (Fin (k + 1)) := .single 0
    obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp (DFunLike.congr_fun h x₀)
    refine ⟨g, DFunLike.coe_injective (hq.isCoveringMap.eq_of_comp_eq
      ((continuous_const_smul g).comp l₂.continuous) l₁.continuous (funext fun z ↦ ?_) x₀ hg)⟩
    exact (hq.map_smul g).trans (DFunLike.congr_fun h.symm z)
  let trSimp (k : ℕ) (l : Simp E k) : ConcreteChain ℚ E k :=
    ((Fintype.card G : ℚ)⁻¹) • ∑ g : G,
      Finsupp.single ((⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l) (1 : ℚ)
  have trSimp_eq (k : ℕ) (l₁ l₂ : Simp E k) (h : qC.comp l₁ = qC.comp l₂) :
      trSimp k l₁ = trSimp k l₂ := by
    obtain ⟨h₀, hh₀⟩ := liftOrbit k l₁ l₂ h
    simp only [trSimp]
    congr 1
    rw [← hh₀]
    refine Fintype.sum_equiv (Equiv.mulRight h₀) _ _ fun g ↦ ?_
    congr 1
    ext z
    simp [mul_smul]
  let transfer (k : ℕ) : ConcreteChain ℚ B k →ₗ[ℚ] ConcreteChain ℚ E k :=
    Finsupp.lsum ℚ fun s ↦ LinearMap.smulRight LinearMap.id (trSimp k (liftSimplex hq k s).choose)
  have transfer_single (k : ℕ) (l : Simp E k) :
      transfer k (Finsupp.single (qC.comp l) (1 : ℚ)) = trSimp k l := by
    simp only [transfer, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
      one_smul]
    exact trSimp_eq k _ l (liftSimplex hq k (qC.comp l)).choose_spec
  have hcard_ne : (Fintype.card G : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have map_transfer (k : ℕ) (c : ConcreteChain ℚ B k) :
      concreteMapChain ℚ qC k (transfer k c) = c := by
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, ha, hb]
    | single s r =>
      have hsr : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by simp
      rw [hsr, map_smul, map_smul]
      congr 1
      obtain ⟨l, rfl⟩ := liftSimplex hq k s
      rw [transfer_single]
      simp only [trSimp, map_smul, map_sum]
      have hterm (g : G) :
          concreteMapChain ℚ qC k
            (Finsupp.single ((⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l) (1 : ℚ)) =
          Finsupp.single (qC.comp l) (1 : ℚ) := by
        simp only [concreteMapChain, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
        congr 1
        ext z
        exact hq.map_smul g
      simp only [hterm, Finset.sum_const, Finset.card_univ]
      rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ hcard_ne, one_smul]
  have d_transfer (k : ℕ) (c : ConcreteChain ℚ B (k + 1)) :
      concreteBoundary ℚ E k (transfer (k + 1) c) = transfer k (concreteBoundary ℚ B k c) := by
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, map_add, map_add, ha, hb]
    | single s r =>
      have hsr : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by simp
      rw [hsr, map_smul, map_smul, map_smul, map_smul]
      congr 1
      obtain ⟨l, rfl⟩ := liftSimplex hq (k + 1) s
      rw [transfer_single]
      simp only [trSimp, map_smul, map_sum, concreteBoundary_single]
      rw [Finset.sum_comm, Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [← Finset.smul_sum, smul_comm ((Fintype.card G : ℚ)⁻¹) ((-1 : ℚ) ^ (i : ℕ))]
      have hface : (qC.comp l).comp (stdFaceMap i) = qC.comp (l.comp (stdFaceMap i)) := rfl
      rw [hface, transfer_single]
      simp only [trSimp]
      rfl
  refine ⟨fun x y ↦ ?_⟩
  suffices h0 : ∀ z : CWComplexes.ConcreteHSucc ℚ B m, z = 0 by
    rw [h0 x, h0 y]
  intro z
  induction z using Quotient.inductionOn with
  | h z =>
    change Submodule.Quotient.mk z = 0
    rw [Submodule.Quotient.mk_eq_zero]
    have hz_ker : concreteBoundary ℚ E m (transfer (m + 1) z.val) = 0 := by
      rw [d_transfer, LinearMap.mem_ker.mp z.property, map_zero]
    have : Subsingleton (SingularHomology ℚ E (m + 1)) :=
      contractible_singularHomology_subsingleton ℚ (Nat.succ_pos m)
    obtain ⟨b, hb⟩ := CWComplexes.concrete_boundary_exists (R := ℚ) (transfer (m + 1) z.val) hz_ker
    refine ⟨concreteMapChain ℚ qC (m + 2) b, Subtype.ext ?_⟩
    change concreteBoundary ℚ B (m + 1) (concreteMapChain ℚ qC (m + 1 + 1) b) = z.val
    have hcomp := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ qC (m + 1)) b
    simp only [LinearMap.comp_apply] at hcomp
    rw [hcomp, hb, map_transfer]

end RationalTransfer

/-- `ℝP^∞` is rationally acyclic. -/
theorem rationallyAcyclicSpace : RationallyAcyclicSpace InfiniteRealProjectiveSpace :=
  rationallyAcyclic_of_finite_quotientCovering isQuotientCoveringMap_mk

/-! ### Cardinality equal to `𝔠` -/

/-- `ℝP^∞` has cardinality equal to the continuum `𝔠`. -/
theorem cardinalityContinuum : Cardinal.mk InfiniteRealProjectiveSpace = 𝔠 := by
  apply le_antisymm
  · have hq : #InfiniteRealProjectiveSpace ≤ #InfiniteSphere :=
      Cardinal.mk_le_of_surjective Quotient.exists_rep
    have hs : #InfiniteSphere ≤ #(ℕ →₀ ℝ) :=
      Cardinal.mk_subtype_le _
    have hf : #(ℕ →₀ ℝ) ≤ 𝔠 := by
      have hle : #(ℕ →₀ ℝ) ≤ #(ℕ → ℝ) :=
        Cardinal.mk_le_of_injective DFunLike.coe_injective
      simpa [Cardinal.mk_pi, Cardinal.mk_real, Cardinal.mk_nat,
        Cardinal.power_def, Cardinal.continuum_power_aleph0] using hle
    exact hq.trans (hs.trans hf)
  · let p : Ioo (0 : ℝ) 1 → InfiniteSphere := fun t ↦
      ⟨Finsupp.single 0 (t.val) + Finsupp.single 1 (Real.sqrt (1 - t.val ^ 2)), by
        have hdisj : Disjoint (Finsupp.single 0 t.val).support
            (Finsupp.single 1 (Real.sqrt (1 - t.val ^ 2))).support := by
          refine Finset.disjoint_left.mpr fun k hk0 hk1 ↦ ?_
          have h0 : k = 0 := Finset.mem_singleton.mp (Finsupp.support_single_subset hk0)
          have h1 : k = 1 := Finset.mem_singleton.mp (Finsupp.support_single_subset hk1)
          omega
        rw [infSphereNormSq, Finsupp.sum_add_index_of_disjoint hdisj]
        simp only [Finsupp.sum_single_index, zero_pow two_ne_zero]
        have hnonneg : 0 ≤ 1 - t.val ^ 2 := by nlinarith [t.property.1, t.property.2]
        rw [Real.sq_sqrt hnonneg]
        ring⟩
    let f : Ioo (0 : ℝ) 1 → InfiniteRealProjectiveSpace := fun t ↦ mk (p t)
    have hinj : Function.Injective f := by
      intro a b hab
      obtain ⟨g, hg⟩ := isQuotientCoveringMap_mk.apply_eq_iff_mem_orbit.mp hab
      rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with h0 | h1
      · have hsmul : (g • p b).val 0 = b.val := by
          change (InfiniteSphere.antipodalSMul g (p b)).val 0 = b.val
          simp [InfiniteSphere.antipodalSMul, h0, p, Finsupp.single_eq_of_ne Nat.zero_ne_one]
        have hval := congrArg (fun z : InfiniteSphere ↦ z.val 0) hg
        rw [hsmul] at hval
        simp only [p, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
          Finsupp.single_eq_of_ne Nat.zero_ne_one, add_zero] at hval
        exact Subtype.ext hval.symm
      · exfalso
        have hsmul : (g • p b).val 0 = -b.val := by
          change (InfiniteSphere.antipodalSMul g (p b)).val 0 = -b.val
          simp [InfiniteSphere.antipodalSMul, h1, p, Finsupp.single_eq_of_ne Nat.zero_ne_one]
        have hval := congrArg (fun z : InfiniteSphere ↦ z.val 0) hg
        rw [hsmul] at hval
        simp only [p, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
          Finsupp.single_eq_of_ne Nat.zero_ne_one, add_zero] at hval
        linarith [a.property.1, b.property.1]
    have hIoo : #(Ioo (0 : ℝ) 1) = 𝔠 := Cardinal.mk_Ioo_real zero_lt_one
    exact hIoo ▸ Cardinal.mk_le_of_injective hinj

end InfiniteRealProjectiveSpace

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.ListWedge
section _Consolidated_006

/-!
# Wedges of the list space with Knaster–Kuratowski bouquets

Attach a bouquet at the dispersion point of the countable list space. The list space is
a retract of the wedge, so its fixed-point-free map gives one on the wedge. The bouquet
is also a retract, and its indexing space embeds as a closed subspace. Varying the index
space gives examples containing `βℕ`, failing countable metacompactness, or having
cardinality greater than `2 ^ 𝔠`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.ListWedge

/-- Attaching any pointed space at the empty list preserves failure of the fixed-point
property. A fixed point would project to a fixed point of deletion. -/
theorem not_fixedPointProperty {Y : Type*} [TopologicalSpace Y] (a : Y) :
    ¬FixedPointProperty (WedgeAt ListDispersion.Space Y ListDispersion.p a) := by
  intro h
  let f : WedgeAt ListDispersion.Space Y ListDispersion.p a → _ :=
    WedgeAt.inl (x₀ := ListDispersion.p) (y₀ := a) ∘ ListDispersion.shift ∘ WedgeAt.retractLeft
  have hf : Continuous f := WedgeAt.continuous_inl.comp
    (ListDispersion.continuous_shift.comp WedgeAt.continuous_retractLeft)
  obtain ⟨x, hx⟩ := h.out f hf
  apply ListDispersion.shift_ne (WedgeAt.retractLeft x)
  simpa [f] using congrArg WedgeAt.retractLeft hx

/-- The wedge with the bouquet indexed by `D`. -/
abbrev Space (D : Type) :=
  WedgeAt ListDispersion.Space (KnasterDowkerBouquet D) ListDispersion.p KnasterDowkerBouquet.apex

variable {D : Type} [TopologicalSpace D]

instance [T2Space D] : T1Space (Space D) :=
  (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩

instance [T2Space D] [TotallyDisconnectedSpace D] : HasDispersionPoint (Space D) :=
  WedgeAt.hasDispersionPoint_of_dispersion isClosed_singleton isClosed_singleton
    ListDispersion.isTotallyDisconnected_compl_p
    KnasterDowkerBouquet.isTotallyDisconnected_compl_apex

/-- The base points of the bouquet remain a closed copy of the indexing space. -/
theorem isClosedEmbedding_base :
    IsClosedEmbedding (WedgeAt.inr ∘ KnasterDowkerBouquet.base : D → Space D) :=
  (WedgeAt.isClosedEmbedding_inr isClosed_singleton).comp
    KnasterDowkerBouquet.isClosedEmbedding_base

/-- The bouquet over the ultrafilters contains a copy of `βℕ` even before attaching
the countable list space. -/
abbrev BetaBouquet := KnasterDowkerBouquet (Ultrafilter ℕ)

instance : ContainsBetaNat BetaBouquet :=
  ⟨KnasterDowkerBouquet.base, KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding⟩

/-- Compactness of the indexing space implies paracompactness of this bouquet. -/
theorem BetaBouquet.paracompactSpace : ParacompactSpace BetaBouquet :=
  CompactParacompactProfiles.knasterDowkerBouquet_paracompactSpace_of_compactSpace

/-- The bouquet over the ultrafilters is fully normal. -/
theorem BetaBouquet.fullyT4Space : FullyT4Space BetaBouquet := by
  have := BetaBouquet.paracompactSpace
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

/-- The wedge containing the ultrafilters. -/
abbrev Beta := Space (Ultrafilter ℕ)

instance : ContainsBetaNat Beta :=
  ⟨_, isClosedEmbedding_base.isEmbedding⟩

/-- The wedge with the bouquet indexed by Solomon's scattered space. -/
abbrev Solomon := Space SolomonScattered

/-- Countable metacompactness would pass to the closed copy of Solomon's space. -/
theorem Solomon.not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Solomon :=
  fun _ ↦ SolomonScattered.not_countablyMetacompactSpace
    (isClosedEmbedding_base (D := SolomonScattered)).countablyMetacompactSpace

/-- The discrete double power set of the reals. -/
def Index := Set (Set ℝ)

instance : TopologicalSpace Index := ⊥

instance : DiscreteTopology Index := ⟨rfl⟩

/-- Cantor's theorem applied to the power set of the real line. -/
theorem Index.large : 2 ^ 𝔠 < #Index := by
  change 2 ^ 𝔠 < #(Set (Set ℝ))
  rw [mk_set, mk_set, mk_real]
  exact Cardinal.cantor _

instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff]
  exact (aleph0_le_continuum.trans (Cardinal.cantor _).le).trans_lt Index.large

/-- A wedge with more than `2 ^ 𝔠` base points. -/
abbrev Large := Space Index

/-- The closed copy of the indexing space gives a lower cardinality bound. -/
theorem Large.not_cardinalityAtMostTwoToContinuum : ¬#Large ≤ 2 ^ 𝔠 :=
  fun h ↦ Index.large.not_ge
    ((mk_le_of_injective (isClosedEmbedding_base (D := Index)).injective).trans h)

/-- A closed discrete uncountable subspace precludes Lindelöfness. -/
theorem Large.not_lindelofSpace : ¬LindelofSpace Large := by
  intro h
  have : LindelofSpace Index := (isClosedEmbedding_base (D := Index)).LindelofSpace
  exact not_countable (countable_of_Lindelof_of_discrete (X := Index))

/-- The wedge with the bouquet indexed by the deleted Tychonoff plank. -/
abbrev Plank := Space DeletedTychonoffPlank

/-- The deleted plank is totally separated, so the glued point is a dispersion point. -/
theorem Plank.hasDispersionPoint : HasDispersionPoint Plank := by
  have := DeletedTychonoffPlank.totallySeparatedSpace
  infer_instance

/-- The continuous retraction onto the bouquet preserves its obstruction to the
countable chain condition. -/
theorem Plank.not_ccc :
    ¬∀ S : Set (Set Plank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  not_countableChainCondition_of_surjective WedgeAt.continuous_retractRight
    (fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩)
    MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_ccc

/-- An unbounded real-valued function on the bouquet pulls back along the retraction. -/
theorem Plank.not_pseudocompactSpace : ¬PseudocompactSpace Plank := by
  intro h
  apply MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_pseudocompactSpace
  constructor
  intro g
  let f : C(Plank, ℝ) := ⟨g ∘ WedgeAt.retractRight, g.continuous.comp
    WedgeAt.continuous_retractRight⟩
  have he : range f = range g := by
    refine Subset.antisymm (by rintro _ ⟨x, rfl⟩; exact ⟨_, rfl⟩) ?_
    rintro _ ⟨y, rfl⟩
    exact ⟨WedgeAt.inr y, congrArg g (WedgeAt.retractRight_inr y)⟩
  rw [← he]
  exact h.bddAbove_and_bddBelow_range f

/-- Attaching a countable space to a bouquet of cardinality continuum preserves
that cardinality. -/
theorem Plank.cardinal_eq_continuum : #Plank = 𝔠 := by
  have hc := MediumCluster8MainClosures.KnasterDeletedPlankBouquet.cardinal_eq_continuum
  have hs : Function.Surjective (Sum.elim WedgeAt.inl WedgeAt.inr :
      ListDispersion.Space ⊕ KnasterDeletedPlankBouquet → Plank) := by
    intro z
    have hz : z ∈ range WedgeAt.inl ∪ range WedgeAt.inr :=
      WedgeAt.range_inl_union_range_inr.symm ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr y, rfl⟩
  apply le_antisymm
  · refine (mk_le_of_surjective hs).trans ?_
    rw [mk_sum, lift_id, lift_id, hc,
      Cardinal.add_eq_right aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum)]
  · rw [← hc]
    exact mk_le_of_injective (f := (WedgeAt.inr : KnasterDeletedPlankBouquet → Plank))
      WedgeAt.inr_injective

/-- The wedge over the beta compactification of the naturals fails the fixed-point property. -/
theorem Beta.not_fixedPointProperty : ¬FixedPointProperty Beta :=
  ListWedge.not_fixedPointProperty _

/-- The wedge over Solomon’s space fails the fixed-point property. -/
theorem Solomon.not_fixedPointProperty : ¬FixedPointProperty Solomon :=
  ListWedge.not_fixedPointProperty _

/-- The wedge over the discrete double power set of the reals fails the fixed-point property. -/
theorem Large.not_fixedPointProperty : ¬FixedPointProperty Large :=
  ListWedge.not_fixedPointProperty _

/-- The wedge over the deleted plank fails the fixed-point property. -/
theorem Plank.not_fixedPointProperty : ¬FixedPointProperty Plank :=
  ListWedge.not_fixedPointProperty _

end TopologyByExample.ListWedge

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.McCordSixPointTwoSphere
section _Consolidated_007

/-!
# McCord's six-point two-sphere

McCord's six-point finite model of the two-sphere is the six-element poset
`{a₀±, a₁±, a₂±}` ordered by `aᵢ± < aⱼ±` whenever `i < j`, endowed with the Alexandroff upper-set
topology (equivalently, the iterated non-Hausdorff suspension of the two-point discrete space `S⁰`).

Covering the space by the two principal upper sets `U₀ = ↑(0, false)` and `U₁ = ↑(0, true)`
gives a contractible open cover whose intersection is the four-point finite circle `S¹`, which in
turn is covered by two contractible principal upper sets intersecting in the two-point discrete
space `S⁰`. Mayer–Vietoris yields `H₀ ≅ ℤ`, `H₁ = 0`, `H₂ ≅ ℤ`, and `Hₙ = 0` for `n ≥ 3`. The
open-cover induction on the fundamental groupoid gives simple connectedness, and together with
`H₂ ≠ 0` this shows the space is not aspherical.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.McCordSixPointTwoSphere

/-- A point of McCord's six-point model of `S²`: a level `0, 1, 2` and a side `false, true`. -/
@[ext]
structure Space where
  /-- Level in `{0, 1, 2}`. -/
  level : Fin 3
  /-- Side in `{false, true}`. -/
  side : Bool
  deriving DecidableEq

/-- Equivalence between `Space` and `Fin 3 × Bool`. -/
def equivProd : Space ≃ Fin 3 × Bool where
  toFun p := (p.level, p.side)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : Fintype Space := Fintype.ofEquiv _ equivProd.symm

instance : Nonempty Space := ⟨⟨0, false⟩⟩

instance : Nontrivial Space := ⟨⟨⟨0, false⟩, ⟨0, true⟩, by decide⟩⟩

/-- The strict-level partial order on `Space`: `x ≤ y` iff `x = y` or `x.level < y.level`. -/
instance : PartialOrder Space where
  le x y := x = y ∨ x.level < y.level
  le_refl x := Or.inl rfl
  le_trans x y z hxy hyz := by
    rcases hxy with rfl | hxy
    · exact hyz
    · rcases hyz with rfl | hyz
      · exact Or.inr hxy
      · exact Or.inr (lt_trans hxy hyz)
  le_antisymm x y hxy hyx := by
    rcases hxy with rfl | hxy
    · rfl
    · rcases hyx with rfl | hyx
      · rfl
      · exact absurd (lt_trans hxy hyx) (lt_irrefl _)

/-- The upper-set (Alexandroff) topology on `Space`. -/
instance : TopologicalSpace Space := Topology.upperSet Space

instance : Topology.IsUpperSet Space := ⟨rfl⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ IsUpperSet U :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet

/-! ### Contractibility of subspaces with a least element -/

/-- Any subspace of `Space` that has a least element is contractible. -/
theorem contractibleSpace_of_exists_bot {A : Set Space} (b : A) (hb : ∀ x : A, b.val ≤ x.val) :
    ContractibleSpace A := by
  let H : ContinuousMap.Homotopy (ContinuousMap.id A) (ContinuousMap.const A b) :=
    { toFun := fun p ↦ if p.1 = 1 then b else p.2
      continuous_toFun := by
        rw [continuous_def]
        intro V hVo
        obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
        have hWup : IsUpperSet W := isOpen_iff.mp hWo
        by_cases hbW : b.val ∈ W
        · have hpre : (fun p : I × A ↦ if p.1 = 1 then b else p.2) ⁻¹'
              (Subtype.val ⁻¹' W) = univ := by
            ext ⟨t, x⟩
            simp only [mem_preimage, mem_univ, iff_true]
            by_cases ht : t = 1
            · simp [ht, hbW]
            · simp only [ht, ↓reduceIte]
              exact hWup (hb x) hbW
          rw [hpre]
          exact isOpen_univ
        · have hpre : (fun p : I × A ↦ if p.1 = 1 then b else p.2) ⁻¹'
              (Subtype.val ⁻¹' W) = Iio (1 : I) ×ˢ (Subtype.val ⁻¹' W) := by
            ext ⟨t, x⟩
            simp only [mem_preimage, mem_prod, mem_Iio]
            by_cases ht : t = 1
            · simp [ht, hbW]
            · have hlt : t < 1 := lt_of_le_of_ne t.property.2 ht
              simp [ht, hlt]
          rw [hpre]
          exact isOpen_Iio.prod (hWo.preimage continuous_subtypeVal)
      map_zero_left := fun x ↦ by
        have : (0 : I) ≠ 1 := zero_ne_one
        simp [this]
      map_one_left := fun x ↦ by simp }
  exact ⟨⟨ContinuousMap.const A (), ContinuousMap.const Unit b, ⟨H.symm⟩,
    ContinuousMap.Homotopic.refl _⟩⟩

/-- A comparable pair `x ≤ y` in any subspace of `Space` is joined by a path inside that
subspace. -/
theorem joined_of_le {A : Set Space} {x y : A} (hxy : x.val ≤ y.val) : Joined x y := by
  refine ⟨{ toFun := fun t ↦ if t = 0 then x else y
            continuous_toFun := ?_
            source' := by simp
            target' := by
              have : (1 : I) ≠ 0 := one_ne_zero
              simp [this] }⟩
  rw [continuous_def]
  intro V hVo
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  have hWup : IsUpperSet W := isOpen_iff.mp hWo
  by_cases hxW : x.val ∈ W
  · have hyW : y.val ∈ W := hWup hxy hxW
    have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = univ := by
      ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
    rw [hpre]; exact isOpen_univ
  · by_cases hyW : y.val ∈ W
    · have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = Ioi (0 : I) := by
        ext t
        simp only [mem_preimage, mem_Ioi]
        by_cases ht : t = 0
        · simp [ht, hxW]
        · have hgt : 0 < t := lt_of_le_of_ne t.property.1 (Ne.symm ht)
          simp [ht, hyW, hgt]
      rw [hpre]; exact isOpen_Ioi
    · have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = ∅ := by
        ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
      rw [hpre]; exact isOpen_empty

/-! ### Open cover of `Space` and its four-point circle equator `S1` -/

/-- The lower-left contractible cone `U₀ = ↑(0, false)`. -/
def coneFalse : Set Space := {x | (⟨0, false⟩ : Space) ≤ x}

/-- The lower-right contractible cone `U₁ = ↑(0, true)`. -/
def coneTrue : Set Space := {x | (⟨0, true⟩ : Space) ≤ x}

theorem isOpen_coneFalse : IsOpen coneFalse :=
  isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy

theorem isOpen_coneTrue : IsOpen coneTrue :=
  isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy

theorem coneFalse_union_coneTrue : coneFalse ∪ coneTrue = univ := by
  ext ⟨l, s⟩
  simp only [mem_union, coneFalse, coneTrue, mem_ofPred_eq, mem_univ, iff_true]
  fin_cases l
  · cases s
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
  · exact Or.inl (Or.inr (show (0 : Fin 3) < 1 by decide))
  · exact Or.inl (Or.inr (show (0 : Fin 3) < 2 by decide))

instance : ContractibleSpace (coneFalse : Set Space) :=
  contractibleSpace_of_exists_bot ⟨⟨0, false⟩, Or.inl rfl⟩ fun x ↦ x.property

instance : ContractibleSpace (coneTrue : Set Space) :=
  contractibleSpace_of_exists_bot ⟨⟨0, true⟩, Or.inl rfl⟩ fun x ↦ x.property

/-- The equator `coneFalse ∩ coneTrue` is the four-point finite circle (levels 1 and 2). -/
abbrev Equator : Type := (coneFalse ∩ coneTrue : Set Space)

theorem mem_equator_iff (x : Space) : x ∈ coneFalse ∩ coneTrue ↔ x.level ≠ 0 := by
  rcases x with ⟨l, s⟩
  fin_cases l <;> cases s <;> simp [coneFalse, coneTrue, LE.le]

/-- The equator is path-connected. -/
instance : PathConnectedSpace Equator := by
  let p1 : Equator := ⟨⟨1, false⟩, (mem_equator_iff _).mpr (by decide)⟩
  let p2f : Equator := ⟨⟨2, false⟩, (mem_equator_iff _).mpr (by decide)⟩
  let p2t : Equator := ⟨⟨2, true⟩, (mem_equator_iff _).mpr (by decide)⟩
  have hbase (x : Equator) : Joined p2f x := by
    rcases x with ⟨⟨l, s⟩, hx⟩
    have hl : l ≠ 0 := (mem_equator_iff _).mp hx
    have h12f : Joined p1 p2f :=
      joined_of_le (A := coneFalse ∩ coneTrue) (x := p1) (y := p2f) (Or.inr (by decide))
    have h12t : Joined p1 p2t :=
      joined_of_le (A := coneFalse ∩ coneTrue) (x := p1) (y := p2t) (Or.inr (by decide))
    fin_cases l
    · exact absurd rfl hl
    · exact (joined_of_le (A := coneFalse ∩ coneTrue) (x := ⟨⟨1, s⟩, hx⟩) (y := p2f)
        (Or.inr (show (1 : Fin 3) < 2 by decide))).symm
    · cases s
      · exact Joined.refl _
      · exact h12f.symm.trans h12t
  exact ⟨⟨p2f⟩, fun x y ↦ (hbase x).symm.trans (hbase y)⟩

/-- `Space` itself is path-connected. -/
instance : PathConnectedSpace Space := by
  let p0 : Space := ⟨0, false⟩
  let p2f : Space := ⟨2, false⟩
  let p2t : Space := ⟨2, true⟩
  have hbase (x : Space) : Joined p2f x := by
    rcases x with ⟨l, s⟩
    have h02f : Joined p0 p2f :=
      (joined_of_le (A := univ) (x := ⟨p0, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (by decide))).map continuous_subtypeVal
    fin_cases l
    · exact ((joined_of_le (A := univ) (x := ⟨⟨0, s⟩, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (show (0 : Fin 3) < 2 by decide))).map continuous_subtypeVal).symm
    · exact ((joined_of_le (A := univ) (x := ⟨⟨1, s⟩, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (show (1 : Fin 3) < 2 by decide))).map continuous_subtypeVal).symm
    · cases s
      · exact Joined.refl _
      · have h02t : Joined p0 p2t :=
          (joined_of_le (A := univ) (x := ⟨p0, trivial⟩) (y := ⟨p2t, trivial⟩)
            (Or.inr (by decide))).map continuous_subtypeVal
        exact h02f.symm.trans h02t
  exact ⟨⟨p2f⟩, fun x y ↦ (hbase x).symm.trans (hbase y)⟩

/-! ### Singular homology of the equator `S¹` and `Space` -/

/-- The left contractible half of the equator: `↑(1, false)`. -/
def eqConeFalse : Set Equator := {x | (⟨1, false⟩ : Space) ≤ x.val}

/-- The right contractible half of the equator: `↑(1, true)`. -/
def eqConeTrue : Set Equator := {x | (⟨1, true⟩ : Space) ≤ x.val}

theorem isOpen_eqConeFalse : IsOpen eqConeFalse := by
  have h : IsOpen {x : Space | (⟨1, false⟩ : Space) ≤ x} :=
    isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy
  exact h.preimage continuous_subtypeVal

theorem isOpen_eqConeTrue : IsOpen eqConeTrue := by
  have h : IsOpen {x : Space | (⟨1, true⟩ : Space) ≤ x} :=
    isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy
  exact h.preimage continuous_subtypeVal

theorem eqConeFalse_union_eqConeTrue : eqConeFalse ∪ eqConeTrue = univ := by
  ext ⟨⟨l, s⟩, hx⟩
  simp only [mem_union, eqConeFalse, eqConeTrue, mem_ofPred_eq, mem_univ, iff_true]
  have hl : l ≠ 0 := (mem_equator_iff _).mp hx
  fin_cases l
  · exact absurd rfl hl
  · cases s
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
  · exact Or.inl (Or.inr (show (1 : Fin 3) < 2 by decide))

/-- Homeomorphism between `eqConeFalse` and `{x : Space | (1, false) ≤ x}`. -/
def eqConeFalseHomeomorph :
    (eqConeFalse : Set Equator) ≃ₜ {x : Space | (⟨1, false⟩ : Space) ≤ x} where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, (mem_equator_iff x.val).mpr (by
    rcases x with ⟨⟨l, s⟩, hx⟩
    fin_cases l
    · rcases hx with h | h <;> cases h
    · exact show (1 : Fin 3) ≠ 0 by decide
    · exact show (2 : Fin 3) ≠ 0 by decide)⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- Homeomorphism between `eqConeTrue` and the subspace `{x : Space | (1, true) ≤ x}`. -/
def eqConeTrueHomeomorph : (eqConeTrue : Set Equator) ≃ₜ {x : Space | (⟨1, true⟩ : Space) ≤ x} where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, (mem_equator_iff x.val).mpr (by
    rcases x with ⟨⟨l, s⟩, hx⟩
    fin_cases l
    · rcases hx with h | h <;> cases h
    · exact show (1 : Fin 3) ≠ 0 by decide
    · exact show (2 : Fin 3) ≠ 0 by decide)⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

instance : ContractibleSpace (eqConeFalse : Set Equator) := by
  have : ContractibleSpace {x : Space | (⟨1, false⟩ : Space) ≤ x} :=
    contractibleSpace_of_exists_bot ⟨⟨1, false⟩, Or.inl rfl⟩ fun x ↦ x.property
  exact eqConeFalseHomeomorph.toHomotopyEquiv.contractibleSpace

instance : ContractibleSpace (eqConeTrue : Set Equator) := by
  have : ContractibleSpace {x : Space | (⟨1, true⟩ : Space) ≤ x} :=
    contractibleSpace_of_exists_bot ⟨⟨1, true⟩, Or.inl rfl⟩ fun x ↦ x.property
  exact eqConeTrueHomeomorph.toHomotopyEquiv.contractibleSpace

/-- The intersection `eqConeFalse ∩ eqConeTrue` consists of `(2, false)` and `(2, true)` with the
discrete topology, so it is homeomorphic to `Bool`. -/
def eqInterHomeomorphBool : (eqConeFalse ∩ eqConeTrue : Set Equator) ≃ₜ Bool where
  toFun x := x.val.val.side
  invFun b :=
    ⟨⟨⟨2, b⟩, (mem_equator_iff _).mpr (show (2 : Fin 3) ≠ 0 by decide)⟩,
      Or.inr (show (1 : Fin 3) < 2 by decide), Or.inr (show (1 : Fin 3) < 2 by decide)⟩
  left_inv x := by
    rcases x with ⟨⟨⟨l, s⟩, hx⟩, h1, h2⟩
    apply Subtype.ext
    apply Subtype.ext
    fin_cases l
    · rcases h1 with h | h <;> cases h
    · cases s
      · rcases h2 with h | h
        · cases h
        · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
      · rcases h1 with h | h
        · cases h
        · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
    · rfl
  right_inv _ := rfl
  continuous_toFun := by
    rw [continuous_def]
    intro U _
    have hopen (b : Bool) : IsOpen {x : Space | x = ⟨2, b⟩} := by
      rw [isOpen_iff]
      rintro x y hxy rfl
      rcases hxy with rfl | hlt
      · rfl
      · rcases y with ⟨l, s⟩
        fin_cases l
        · exact absurd hlt (show ¬ (2 : Fin 3) < 0 by decide)
        · exact absurd hlt (show ¬ (2 : Fin 3) < 1 by decide)
        · exact absurd hlt (show ¬ (2 : Fin 3) < 2 by decide)
    have hpre : (fun x : (eqConeFalse ∩ eqConeTrue : Set Equator) ↦ x.val.val.side) ⁻¹' U =
        (Subtype.val ∘ Subtype.val) ⁻¹' (⋃ b ∈ U, {x : Space | x = ⟨2, b⟩}) := by
      ext ⟨⟨⟨l, s⟩, hx⟩, h1, h2⟩
      have hl2 : l = 2 := by
        fin_cases l
        · rcases h1 with h | h <;> cases h
        · cases s
          · rcases h2 with h | h
            · cases h
            · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
          · rcases h1 with h | h
            · cases h
            · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
        · rfl
      subst hl2
      simp
    rw [hpre]
    exact (isOpen_biUnion fun b _ ↦ hopen b).preimage
      (continuous_subtypeVal.comp continuous_subtypeVal)
  continuous_invFun := continuous_of_discreteTopology

/-- `H₁(Equator; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def equatorH1Equiv : SingularHomology ℤ Equator 1 ≃ₗ[ℤ] ℤ :=
  mayerVietorisH1OfBoolInter ℤ isOpen_eqConeFalse isOpen_eqConeTrue
    eqConeFalse_union_eqConeTrue eqInterHomeomorphBool.toHomotopyEquiv

/-- `Hₙ(Equator; ℤ) = 0` for all `n ≥ 2`. -/
theorem equatorHigherHomology_subsingleton {n : ℕ} (hn : 2 ≤ n) :
    Subsingleton (SingularHomology ℤ Equator n) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hk : 1 ≤ k := by omega
  let e1 := mayerVietorisIsoOfContractibleCover ℤ isOpen_eqConeFalse isOpen_eqConeTrue
    eqConeFalse_union_eqConeTrue hk
  let e2 := homotopyEquivSingularHomologyEquiv ℤ eqInterHomeomorphBool.toHomotopyEquiv k
  have : Subsingleton (SingularHomology ℤ Bool k) :=
    totallyDisconnected_singularHomology_subsingleton ℤ hk
  exact (e1.trans e2).toEquiv.subsingleton

/-- `H₀(Space; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def h0Equiv : SingularHomology ℤ Space 0 ≃ₗ[ℤ] ℤ :=
  pathConnectedSingularHomologyZeroEquiv ℤ

/-- `H₁(Space; ℤ) = 0`. -/
theorem h1_subsingleton : Subsingleton (SingularHomology ℤ Space 1) :=
  mayerVietoris_trivial_H1_of_pathConnected_inter ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue

/-- `H₂(Space; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def h2Equiv : SingularHomology ℤ Space 2 ≃ₗ[ℤ] ℤ :=
  (mayerVietorisIsoOfContractibleCover ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue (n := 1) le_rfl).trans equatorH1Equiv

/-- `Hₙ(Space; ℤ) = 0` for all `n ≥ 3`. -/
theorem hGe3_subsingleton {n : ℕ} (hn : 3 ≤ n) : Subsingleton (SingularHomology ℤ Space n) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hk : 2 ≤ k := by omega
  let e := mayerVietorisIsoOfContractibleCover ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue (by omega : 1 ≤ k)
  have : Subsingleton (SingularHomology ℤ Equator k) := equatorHigherHomology_subsingleton hk
  exact e.toEquiv.subsingleton

/-- McCord's six-point two-sphere is not acyclic (`H₂ ≅ ℤ ≠ 0`). -/
theorem not_acyclicSpace : ¬ AcyclicSpace Space := by
  intro h
  have : Subsingleton (SingularHomology ℤ Space 2) := h.vanish 2 (by omega)
  have h01 : (0 : ℤ) = 1 := by
    have := Subsingleton.elim (h2Equiv.symm 0) (h2Equiv.symm 1)
    exact h2Equiv.symm.injective this
  exact zero_ne_one h01

/-- McCord's six-point two-sphere has finitely generated total singular homology. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace Space where
  bounded := ⟨3, fun _ hn ↦ hGe3_subsingleton hn⟩
  fg n := by
    match n with
    | 0 => exact Module.Finite.equiv h0Equiv.symm
    | 1 =>
      have : Subsingleton (SingularHomology ℤ Space 1) := h1_subsingleton
      infer_instance
    | 2 => exact Module.Finite.equiv h2Equiv.symm
    | k + 3 =>
      have : Subsingleton (SingularHomology ℤ Space (k + 3)) := hGe3_subsingleton (by omega)
      infer_instance

/-- McCord's six-point two-sphere has torsion-free singular homology. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace Space where
  out n x k hk hkx := by
    match n with
    | 0 =>
      apply h0Equiv.injective
      have h : (k : ℤ) * h0Equiv x = 0 := by
        have := congrArg h0Equiv hkx
        simpa [map_nsmul, map_zero] using this
      rcases mul_eq_zero.mp h with hk0 | hx0
      · exact absurd (Nat.cast_eq_zero.mp hk0) hk
      · simpa [map_zero] using hx0
    | 1 =>
      have : Subsingleton (SingularHomology ℤ Space 1) := h1_subsingleton
      exact Subsingleton.elim x 0
    | 2 =>
      apply h2Equiv.injective
      have h : (k : ℤ) * h2Equiv x = 0 := by
        have := congrArg h2Equiv hkx
        simpa [map_nsmul, map_zero] using this
      rcases mul_eq_zero.mp h with hk0 | hx0
      · exact absurd (Nat.cast_eq_zero.mp hk0) hk
      · simpa [map_zero] using hx0
    | m + 3 =>
      have : Subsingleton (SingularHomology ℤ Space (m + 3)) := hGe3_subsingleton (by omega)
      exact Subsingleton.elim x 0

/-! ### Simple connectedness and non-asphericity -/

/-- Van Kampen for a cover by two contractible open sets with path-connected intersection. -/
theorem simplyConnectedSpace_of_contractible_open_cover {X : Type*} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)]
    [hUV_pc : PathConnectedSpace (U ∩ V : Set X)] :
    SimplyConnectedSpace X := by
  classical
  obtain ⟨⟨x₀, hx₀U, hx₀V⟩⟩ := hUV_pc.nonempty
  have hchoose (x : X) : ∃ γ : Path x₀ x,
      (x ∈ U → range γ ⊆ U) ∧ (x ∈ V → range γ ⊆ V) := by
    by_cases hxu : x ∈ U
    · by_cases hxv : x ∈ V
      · obtain ⟨p⟩ := hUV_pc.joined ⟨x₀, hx₀U, hx₀V⟩ ⟨x, hxu, hxv⟩
        refine ⟨p.map continuous_subtypeVal, ?_, ?_⟩
        · rintro _ _ ⟨t, rfl⟩; exact (p t).property.1
        · rintro _ _ ⟨t, rfl⟩; exact (p t).property.2
      · obtain ⟨p⟩ := (inferInstance : PathConnectedSpace (U : Set X)).joined
          ⟨x₀, hx₀U⟩ ⟨x, hxu⟩
        refine ⟨p.map continuous_subtypeVal, ?_, fun h ↦ absurd h hxv⟩
        rintro _ _ ⟨t, rfl⟩; exact (p t).property
    · have hxv : x ∈ V := by
        have : x ∈ U ∪ V := hUV ▸ mem_univ x
        exact this.resolve_left hxu
      obtain ⟨p⟩ := (inferInstance : PathConnectedSpace (V : Set X)).joined
        ⟨x₀, hx₀V⟩ ⟨x, hxv⟩
      refine ⟨p.map continuous_subtypeVal, fun h ↦ absurd h hxu, ?_⟩
      rintro _ _ ⟨t, rfl⟩; exact (p t).property
  choose p hpU hpV using hchoose
  let arrow {a b : X} (γ : Path a b) :
      FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b :=
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)
  have hbase {W : Set X} [ContractibleSpace (W : Set X)] {a b : X}
      (γ : Path a b) (haW : a ∈ W) (hbW : b ∈ W) (hγW : range γ ⊆ W)
      (hpaW : range (p a) ⊆ W) (hpbW : range (p b) ⊆ W) :
      arrow γ = arrow (p a).symm ≫ arrow (p b) := by
    have : SimplyConnectedSpace (W : Set X) := inferInstance
    let paW : Path (⟨x₀, hpaW ⟨0, (p a).source⟩⟩ : W) ⟨a, haW⟩ :=
      { toFun := fun t ↦ ⟨p a t, hpaW ⟨t, rfl⟩⟩
        continuous_toFun := (p a).continuous.subtype_mk _
        source' := Subtype.ext (p a).source
        target' := Subtype.ext (p a).target }
    let pbW : Path (⟨x₀, hpaW ⟨0, (p a).source⟩⟩ : W) ⟨b, hbW⟩ :=
      { toFun := fun t ↦ ⟨p b t, hpbW ⟨t, rfl⟩⟩
        continuous_toFun := (p b).continuous.subtype_mk _
        source' := Subtype.ext (p b).source
        target' := Subtype.ext (p b).target }
    let γW : Path (⟨a, haW⟩ : W) ⟨b, hbW⟩ :=
      { toFun := fun t ↦ ⟨γ t, hγW ⟨t, rfl⟩⟩
        continuous_toFun := γ.continuous.subtype_mk _
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    have hhomW : (paW.trans γW).Homotopic pbW := SimplyConnectedSpace.paths_homotopic _ _
    have hhomX : ((p a).trans γ).Homotopic (p b) := by
      have h1 := hhomW.map ⟨Subtype.val, continuous_subtypeVal⟩
      have hmap_pa : paW.map continuous_subtypeVal = p a := by ext t; rfl
      have hmap_pb : pbW.map continuous_subtypeVal = p b := by ext t; rfl
      have hmap_γ : γW.map continuous_subtypeVal = γ := by ext t; rfl
      simpa [Path.map_trans, hmap_pa, hmap_pb, hmap_γ] using h1
    have hcomp : arrow (p a) ≫ arrow γ = arrow (p b) :=
      Quotient.sound hhomX
    have hcancel : arrow (p a).symm ≫ arrow (p a) = 𝟙 (FundamentalGroupoid.mk a) :=
      Quotient.sound (Path.Homotopic.symm_trans (p a))
    calc
      arrow γ = 𝟙 (FundamentalGroupoid.mk a) ≫ arrow γ := (Category.id_comp _).symm
      _ = (arrow (p a).symm ≫ arrow (p a)) ≫ arrow γ := by rw [hcancel]
      _ = arrow (p a).symm ≫ (arrow (p a) ≫ arrow γ) := Category.assoc _ _ _
      _ = arrow (p a).symm ≫ arrow (p b) := by rw [hcomp]
  have hall : ∀ {x y : FundamentalGroupoid X} (f : x ⟶ y),
      f = arrow (p x.as).symm ≫ arrow (p y.as) := by
    let cov : Bool → Set X := fun b ↦ if b then V else U
    have hcov_open : ∀ b, IsOpen (cov b) := fun b ↦ by cases b <;> simpa [cov] using ‹_›
    have hcov_univ : (⋃ b, cov b) = univ := by
      ext z
      simp only [mem_iUnion, cov, mem_univ, iff_true]
      have hz : z ∈ U ∪ V := hUV ▸ mem_univ z
      rcases hz with hzU | hzV
      · exact ⟨false, hzU⟩
      · exact ⟨true, hzV⟩
    intro x y f
    refine FinitePoset.fundamentalGroupoid_openCover_induction cov hcov_open hcov_univ
      (fun {x y} f ↦ f = arrow (p x.as).symm ≫ arrow (p y.as)) ?_ ?_ ?_ f
    · intro x
      exact (Quotient.sound (Path.Homotopic.symm_trans (p x.as))).symm
    · intro x y z f g hf hg
      have hcancel : arrow (p y.as) ≫ arrow (p y.as).symm = 𝟙 (FundamentalGroupoid.mk x₀) :=
        Quotient.sound (Path.Homotopic.trans_symm (p y.as))
      rw [hf, hg, Category.assoc, ← Category.assoc (arrow (p y.as)), hcancel, Category.id_comp]
    · intro b a c γ hγ
      cases b
      · have hγU : range γ ⊆ U := hγ
        have haU : a ∈ U := hγU ⟨0, γ.source⟩
        have hcU : c ∈ U := hγU ⟨1, γ.target⟩
        exact hbase γ haU hcU hγU (hpU a haU) (hpU c hcU)
      · have hγV : range γ ⊆ V := hγ
        have haV : a ∈ V := hγV ⟨0, γ.source⟩
        have hcV : c ∈ V := hγV ⟨1, γ.target⟩
        exact hbase γ haV hcV hγV (hpV a haV) (hpV c hcV)
  have hpc : PathConnectedSpace X := ⟨⟨x₀⟩, fun x y ↦ ⟨(p x).symm.trans (p y)⟩⟩
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨hpc, fun a b ↦ ⟨fun q₁ q₂ ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ q₁ q₂ fun γ₁ γ₂ ↦ ?_
  have h1 : arrow γ₁ = arrow γ₂ := by
    rw [hall (arrow γ₁), hall (arrow γ₂)]
  exact h1

/-- McCord's six-point two-sphere is simply connected. -/
theorem simplyConnectedSpace : SimplyConnectedSpace Space :=
  simplyConnectedSpace_of_contractible_open_cover isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue

/-- McCord's six-point two-sphere is not aspherical (it is simply connected but not acyclic). -/
theorem not_asphericalSpace : ¬ AsphericalSpace Space := by
  intro hA
  have : SimplyConnectedSpace Space := simplyConnectedSpace
  exact not_acyclicSpace (TopologyByExample.acyclic_of_simplyConnected_aspherical hA)

/-! ### General-topology properties -/

/-- McCord's six-point two-sphere has cardinality `6 < 𝔠`. -/
theorem cardinality_lt_continuum : Cardinal.mk Space < Cardinal.continuum := by
  calc
    Cardinal.mk Space < Cardinal.aleph0 := Cardinal.lt_aleph0_of_finite Space
    _ < Cardinal.continuum := Cardinal.aleph0_lt_continuum

/-- McCord's six-point two-sphere has an isolated point, namely `(2, false)`. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨⟨2, false⟩, isOpen_iff.mpr ?_⟩
  rintro x y hxy rfl
  rcases hxy with rfl | hlt
  · rfl
  · rcases y with ⟨l, s⟩
    fin_cases l
    · exact absurd hlt (show ¬ (2 : Fin 3) < 0 by decide)
    · exact absurd hlt (show ¬ (2 : Fin 3) < 1 by decide)
    · exact absurd hlt (show ¬ (2 : Fin 3) < 2 by decide)

/-- McCord's six-point two-sphere is not `T₁`. -/
theorem not_t1Space : ¬ T1Space Space := by
  intro h
  have hopen2 : IsOpen ({(⟨2, false⟩ : Space)}ᶜ : Set Space) :=
    (isClosed_singleton).isOpen_compl
  have hmem2 : (⟨0, false⟩ : Space) ∈ ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := by
    simp
  exact isOpen_iff.mp hopen2 (Or.inr (by decide) : (⟨0, false⟩ : Space) ≤ ⟨2, false⟩) hmem2 rfl

/-- McCord's six-point two-sphere is a `k₂`-space (compactly generated), being finite and hence
first countable. -/
theorem compactlyGeneratedSpace : CompactlyGeneratedSpace Space := by
  have : FirstCountableTopology Space := by
    constructor
    intro x
    refine ⟨{Ici x}, Set.countable_singleton _, ?_⟩
    apply Filter.ext
    intro s
    rw [Filter.generate_singleton, Filter.mem_principal, mem_nhds_iff]
    constructor
    · rintro ⟨U, hUs, hUo, hxU⟩ y hy
      exact hUs (isOpen_iff.mp hUo hy hxU)
    · intro hsub
      exact ⟨Ici x, hsub, isOpen_iff.mpr (IsUpperSet.Ici x), self_mem_Ici⟩
  infer_instance

/-- McCord's six-point two-sphere is not a `k₃`-space: every Hausdorff subspace of a finite space
is discrete, so every subset passes the `k₃` closedness test, yet `Space` is not discrete. -/
theorem not_k3Space : ¬ CompactTests.KThree Space := by
  intro hk3
  have hclosed : IsClosed ({(⟨2, false⟩ : Space)} : Set Space) := by
    apply hk3.out
    intro K _ hK
    have : Finite K := Subtype.finite
    have : DiscreteTopology K := Finite.instDiscreteTopology
    exact isClosed_discrete _
  have hopen : IsOpen ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := hclosed.isOpen_compl
  have hmem : (⟨0, false⟩ : Space) ∈ ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := by simp
  exact isOpen_iff.mp hopen (Or.inr (by decide) : (⟨0, false⟩ : Space) ≤ ⟨2, false⟩) hmem rfl

end TopologyByExample.McCordSixPointTwoSphere

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.RudinManifoldTopology
section _Consolidated_008

/-!
# The topology of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel

/-- Two disjoint squares. A lower point has negative ordinate in the planar
description and is recorded here with its absolute ordinate. -/
@[ext]
structure Space where
  /-- True on the lower square. -/
  below : Bool
  /-- Coordinates in the square. -/
  pos : D

/-- Inclusion of either square. -/
def incl (b : Bool) (d : D) : Space := ⟨b, d⟩

/-- Collapse the lower square onto the horizontal axis. -/
def flat (z : Space) := place z.below z.pos

/-- Parametrisation associated to a family of fibres. -/
def run (p : Panel) (d : D) : Space := incl (p d.1).1 (d.1, (p d.1).2 d.2)

/-- The upper chart or a chart centred at a lower abscissa. -/
def sheet : Option I → Panel
  | none => fun _ ↦ (false, id)
  | some a => (chart a).p

/-- Every chart has a regular parametrisation. -/
theorem sheet_good (i : Option I) : Good (sheet i) := by
  cases i with
  | some a => exact (chart a).good
  | none =>
    refine ⟨fun _ ↦ strictMono_id, ?_, ?_, ?_⟩
    · simp [supp, sheet]
    · exact continuous_subtypeVal.comp continuous_snd
    · simp [supp, sheet]

/-- Any chart meeting a lower fibre inherits its central parametrisation. -/
theorem sheet_inherits {i : Option I} {x : I} (h : x ∈ supp (sheet i)) :
    Inherits (sheet i) (chart x).p x := by
  cases i with
  | some a => exact inherits a x h
  | none => simp [supp, sheet] at h

/-- Distinct chart parameters give distinct points. -/
theorem run_inj {p : Panel} (hp : Good p) : Function.Injective (run p) := by
  rintro ⟨x, y⟩ ⟨z, w⟩ h
  have he : x = z := congrArg (fun u ↦ u.pos.1) h
  subst z
  exact Prod.ext rfl ((hp.mono _).injective (congrArg (fun u ↦ u.pos.2) h))

/-- The centred chart covers its whole lower fibre. -/
theorem run_anchor (a y : I) : run (sheet (some a)) (a, y) = incl true (a, y) := by
  simp [run, sheet, (chart a).anchor]

/-- The charts cover the two squares. -/
theorem run_cover (z : Space) : ∃ i d, run (sheet i) d = z := by
  rcases z with ⟨_ | _, x, y⟩
  · exact ⟨none, (x, y), rfl⟩
  · exact ⟨some x, (x, y), run_anchor _ _⟩

instance : Nontrivial Space :=
  ⟨incl false (mid, mid), incl true (mid, mid), fun h ↦ Bool.false_ne_true
    (congrArg Space.below h)⟩

instance : TopologicalSpace Space :=
  ⨆ i, TopologicalSpace.coinduced (run (sheet i)) inferInstance


/-- Continuity of each chart follows from the final topology. -/
theorem continuous_run (i : Option I) : Continuous (run (sheet i)) :=
  continuous_iSup_rng (i := i) continuous_coinduced_rng

/-- The collapsed coordinates are continuous. -/
theorem continuous_flat : Continuous flat := by
  apply continuous_iSup_dom.mpr
  intro i
  exact continuous_coinduced_dom.mpr (continuous_fst.prodMk (sheet_good i).cont)

private theorem vertical_ivt {l u : I} (hl : l ≤ u) {f : I → ℝ} (hf : Continuous f)
    {z : ℝ} (hz : z ∈ Icc (f l) (f u)) : ∃ t ∈ Icc l u, f t = z := by
  let g : Icc l.val u.val → I := fun t ↦ ⟨t, l.property.1.trans_le t.property.1,
    t.property.2.trans_lt u.property.2⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have h : PreconnectedSpace (Icc l.val u.val) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  let a : Icc l.val u.val := ⟨_, le_rfl, hl⟩
  let b : Icc l.val u.val := ⟨_, hl, le_rfl⟩
  obtain ⟨t, -, ht⟩ := isPreconnected_univ.intermediate_value
    (mem_univ a) (mem_univ b) (hf.comp hg).continuousOn hz
  exact ⟨g t, t.property, ht⟩

private theorem upper_overlap {p q : Panel} (hp : Good p) (hq : Good q)
    {x y z : I} (hb : (p x).1 = false) (he : run p (x, y) = run q (x, z))
    {s : Set D} (hs : s ∈ 𝓝 (x, y)) : run q ⁻¹' (run p '' s) ∈ 𝓝 (x, z) := by
  obtain ⟨U, hU, V, hV, hs'⟩ := mem_nhds_prod_iff.mp hs
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV
  obtain ⟨v, hlv, hv⟩ := exists_between hl
  obtain ⟨w, hw, hwu⟩ := exists_between hu
  have hlvl : level p x y = level q x z := congrArg (fun a ↦ (flat a).2) he
  have hm : StrictMono (level p x) := by
    intro a b h
    simp only [level, hb, Bool.false_eq_true, ↓reduceIte]
    exact hp.mono _ h
  have hc (t : I) : Continuous (fun d : D ↦ level p d.1 t) :=
    hp.cont.comp (continuous_fst.prodMk continuous_const)
  have h₁ := (hc v).continuousAt.eventually_lt (hq.cont.continuousAt (x := (x, z)))
    ((hm hv).trans_eq hlvl)
  have h₂ := (hq.cont.continuousAt (x := (x, z))).eventually_lt (hc w).continuousAt
    (hlvl.symm.trans_lt (hm hw))
  filter_upwards [(continuous_fst.tendsto (x, z)) hU, h₁, h₂] with d hd hv' hw'
  have h₃ : 0 < level q d.1 d.2 := (level_nonneg _ _ _).trans_lt hv'
  have h₄ : (p d.1).1 = false := by
    by_contra! hn
    simp [level, Bool.eq_true_of_not_eq_false hn] at hw'
    exact h₃.not_ge hw'.le
  have h₅ : (q d.1).1 = false := by
    by_contra! hn
    simp [level, Bool.eq_true_of_not_eq_false hn] at h₃
  have ht : Continuous (level p d.1) := hp.cont.comp (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht', he'⟩ := vertical_ivt (hv.trans hw).le ht ⟨le_of_lt hv', le_of_lt hw'⟩
  refine ⟨(d.1, t), hs' ⟨hd, hsub ⟨hlv.trans_le ht'.1, ht'.2.trans_lt hwu⟩⟩, ?_⟩
  change level p d.1 t = level q d.1 d.2 at he'
  simp [level, h₄, h₅] at he'
  simp [run, h₄, h₅, Subtype.ext he']

private theorem lower_overlap {i j : Option I} {x y z : I} (hb : (sheet i x).1 = true)
    (he : run (sheet i) (x, y) = run (sheet j) (x, z))
    {s : Set D} (hs : s ∈ 𝓝 (x, y)) : run (sheet j) ⁻¹' (run (sheet i) '' s) ∈ 𝓝 (x, z) := by
  have hb' : (sheet j x).1 = true := (congrArg Space.below he).symm.trans hb
  obtain ⟨e, he'⟩ := sheet_inherits (i := i) (x := x) hb
  obtain ⟨f, hf'⟩ := sheet_inherits (i := j) (x := x) hb'
  have heq : (sheet i x).2 y = (sheet j x).2 z := congrArg (fun a ↦ a.pos.2) he
  simp only [he'.eq_of_nhds, hf'.eq_of_nhds, reparam, (chart x).anchor,
    Function.comp_apply, id_eq] at heq
  let g : D → D := fun d ↦ (d.1, e.symm (f d.2))
  have hg : Continuous g := continuous_fst.prodMk
    (e.symm.continuous.comp (f.continuous.comp continuous_snd))
  have hg' : g (x, z) = (x, y) := by simp [g, ← heq]
  have ht : Tendsto g (𝓝 (x, z)) (𝓝 (x, y)) := hg' ▸ hg.tendsto _
  filter_upwards [ht hs, (continuous_fst.tendsto (x, z)).eventually he',
    (continuous_fst.tendsto (x, z)).eventually hf'] with d hd h₁ h₂
  refine ⟨g d, hd, ?_⟩
  simp [g, run, h₁, h₂, reparam]

/-- The overlap conditions make each chart an open map. -/
theorem open_run (i : Option I) : IsOpenMap (run (sheet i)) := by
  intro s hs
  apply isOpen_iSup_iff.mpr
  intro j
  apply isOpen_coinduced.mpr
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, z⟩ ⟨⟨u, y⟩, hy, he⟩
  have h : u = x := congrArg (fun t ↦ t.pos.1) he
  subst u
  cases hb : (sheet i x).1 with
  | false => exact upper_overlap (sheet_good i) (sheet_good j) hb he (hs.mem_nhds hy)
  | true => exact lower_overlap hb he (hs.mem_nhds hy)

/-- Each parametrisation identifies a square with an open subspace. -/
theorem embedding_run (i : Option I) : IsOpenEmbedding (run (sheet i)) :=
  .of_continuous_injective_isOpenMap (continuous_run i) (run_inj (sheet_good i)) (open_run i)


instance : T2Space Space where
  t2 := by
    intro x y hxy
    by_cases h : flat x = flat y
    · have hfst : x.pos.1 = y.pos.1 := congrArg (fun d : I × ℝ ↦ d.1) h
      have hsnd : (flat x).2 = (flat y).2 := congrArg Prod.snd h
      rcases x with ⟨_ | _, a, b⟩ <;> rcases y with ⟨_ | _, c, d⟩ <;>
        change a = c at hfst <;> subst c <;> simp only [flat, place, Bool.false_eq_true,
          ↓reduceIte] at hsnd
      · exact (hxy (by rw [show b = d from Subtype.ext hsnd])).elim
      · exact (b.property.1.ne hsnd.symm).elim
      · exact (d.property.1.ne hsnd).elim
      · have hn : (a, b) ≠ (a, d) := fun h ↦ hxy (congrArg (incl true) h)
        obtain ⟨U, V, hu, hv, hb, hd, hdis⟩ := t2_separation hn
        have ho := open_run (some a)
        exact ⟨_, _, ho _ hu, ho _ hv, ⟨_, hb, run_anchor _ _⟩,
          ⟨_, hd, run_anchor _ _⟩, disjoint_image_of_injective (run_inj (sheet_good _)) hdis⟩
    · obtain ⟨U, V, hu, hv, hx, hy, hdis⟩ := t2_separation h
      exact ⟨_, _, hu.preimage continuous_flat, hv.preimage continuous_flat,
        hx, hy, hdis.preimage flat⟩

instance : WeaklyLocallyCompactSpace Space where
  exists_compact_mem_nhds z := by
    have : LocallyCompactSpace I := isOpen_Ioo.locallyCompactSpace
    obtain ⟨i, d, rfl⟩ := run_cover z
    obtain ⟨K, hk, hd⟩ := exists_compact_mem_nhds d
    exact ⟨_, hk.image (continuous_run i), (open_run i).image_mem_nhds hd⟩

/-- A square chart has the whole plane as its model. -/
def plane : D ≃ₜ ℝ × ℝ :=
  (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).prodCongr
    (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one)

/-- Every point has an open chart of dimension two. -/
theorem locally_euclidean : LocalModels.Fixed false Space := by
  refine ⟨2, fun z ↦ ?_⟩
  obtain ⟨i, d, rfl⟩ := run_cover z
  exact (((LocalModels.self d).change plane).change
    _root_.Homeomorph.finTwoArrow.symm).push (embedding_run i)

/-- The upper plane rules out local orderability. -/
theorem not_locally_orderable : ¬LocallyOrderableSpace Space :=
  LocallyOrderableSpace.not_of_plane ((continuous_run none).comp plane.symm.continuous)
    ((run_inj (sheet_good none)).comp plane.symm.injective)

/-- Upper fibres are dense since each chart meets only countably many lower fibres. -/
theorem dense_upper : DenseRange (incl false) := by
  intro z
  obtain ⟨i, ⟨a, b⟩, rfl⟩ := run_cover z
  rw [mem_closure_iff]
  intro s hs h
  obtain ⟨U, hU, V, hV, hs'⟩ := mem_nhds_prod_iff.mp
    ((hs.preimage (continuous_run i)).mem_nhds h)
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  obtain ⟨x, hx, he⟩ := (sheet_good i).gap (hl.trans hu)
  refine ⟨run (sheet i) (x, b), hs' ⟨hsub hx, mem_of_mem_nhds hV⟩,
    (x, (sheet i x).2 b), ?_⟩
  simp [run, he]

/-- A countable dense subset of the ordinary square suffices. -/
theorem separable : SeparableSpace Space := dense_upper.separableSpace (continuous_run none)

/-- The chart cover has no countable subcover. -/
theorem not_lindelof : ¬LindelofSpace Space := by
  intro h
  obtain ⟨J, hJ, hcover⟩ := isLindelof_univ.elim_countable_subcover
    (fun i ↦ range (run (sheet i))) (fun i ↦ (embedding_run i).isOpen_range)
    (fun x _ ↦ by obtain ⟨i, d, rfl⟩ := run_cover x; exact mem_iUnion.mpr ⟨i, d, rfl⟩)
  have hc : (univ : Set I).Countable := by
    refine (hJ.biUnion (fun i _ ↦ (sheet_good i).small)).mono ?_
    intro x _
    obtain ⟨i, hi, d, he⟩ := mem_iUnion₂.mp (hcover (mem_univ (incl true (x, mid))))
    have h₁ : d.1 = x := congrArg (fun t ↦ t.pos.1) he
    exact mem_iUnion₂.mpr ⟨i, hi, h₁ ▸ (show d.1 ∈ supp (sheet i) from
      congrArg Space.below he)⟩
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ,
    Cardinal.mk_Ioo_real zero_lt_one] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- Metrizability would give a countable base and hence a countable subcover. -/
theorem not_metrizable : ¬MetrizableSpace Space := by
  intro h
  have := separable
  let := pseudoMetrizableSpaceUniformity Space
  have := pseudoMetrizableSpaceUniformity_countably_generated Space
  have := UniformSpace.secondCountable_of_separable Space
  exact not_lindelof inferInstance

end TopologyByExample.RudinManifold

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.RudinManifold
section _Consolidated_009

/-!
# Normality of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Req

/-- View the portion of a set in one square in its usual planar coordinates. -/
def part (b : Bool) (S : Set Space) := incl b ⁻¹' S

/-- The two closed traces of a set on the collapsed axis. -/
def edge (b : Bool) (S : Set Space) := trace b (part b S)

private theorem limit_hits (r : Req) {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T)
    (hl : range r.left ⊆ part r.kind S) (hr : range r.right ⊆ part r.kind T) :
    incl true (r.tag, mid) ∈ S ∩ T := by
  obtain ⟨w, hw⟩ := hits r
  let f (n : ℕ) := run (sheet (some r.tag)) ((w.d n).1, mid)
  have h : Tendsto f atTop (𝓝 (incl true (r.tag, mid))) := by
    rw [← run_anchor]
    exact ((continuous_run _).tendsto _).comp (w.lim.prodMk_nhds tendsto_const_nhds)
  have hf (n : ℕ) : f n = incl r.kind (w.d n) := by
    simp [f, run, sheet, (hw n).1, (hw n).2]
  constructor
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine hs.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    rw [Function.comp_apply, hf]
    exact hl (by simpa [side] using w.mem (2 * n))
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine ht.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    rw [Function.comp_apply, hf]
    exact hr (by simpa [side, show (2 * n + 1) % 2 ≠ 0 by omega] using w.mem (2 * n + 1))


private theorem trace_sequence {b : Bool} {s : Set D} (h : ¬(trace b s).Countable) :
    ∃ u : ℕ → D, range u ⊆ s ∧ trace b s ⊆ trace b (range u) := by
  obtain ⟨t, hc, ht, hd⟩ := exists_countable_dense_subset s
  have hn : t.Nonempty := by
    by_contra! hn
    have hs : s = ∅ := by simpa [hn] using hd
    simp [trace, hs] at h
  obtain ⟨u, rfl⟩ := hc.exists_eq_range hn
  have hp : Continuous (place b) := by
    cases b
    · exact continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
    · exact continuous_fst.prodMk continuous_const
  refine ⟨u, ht, preimage_mono ?_⟩
  exact (closure_mono (image_mono hd)).trans_eq (closure_image_closure hp)

/-- Two disjoint closed sets have overlapping lower traces at only countably many points. -/
theorem lower_inter {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T) (hd : Disjoint S T) :
    (edge true S ∩ edge true T).Countable := by
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (s := part true S) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_left))
  obtain ⟨v, hv, h₂⟩ := trace_sequence (s := part true T) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_right))
  let r : Req := ⟨(true, u, v), by simp, fun hc ↦ h (hc.mono (inter_subset_inter h₁ h₂))⟩
  exact disjoint_left.mp hd (limit_hits r hs ht hu hv).1 (limit_hits r hs ht hu hv).2

private theorem cover_away {X : Type} [TopologicalSpace X] [RegularSpace X]
    {S T : Set X} (hs : IsLindelof S) (ht : IsClosed T) (hd : Disjoint S T) :
    HasSeparatingCover S T := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact Set.hasSeparatingCover_empty_left _
  have : Nonempty S := hn.to_subtype
  have ex (x : S) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ Disjoint (closure U) T := by
    obtain ⟨V, hv, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (ht.compl_mem_nhds (disjoint_left.mp hd x.property))
    exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv,
      disjoint_left.mpr fun _ hx ↦ hsub (closure_minimal interior_subset hc hx)⟩
  choose U ho hm hd' using ex
  obtain ⟨f, hf⟩ := hs.indexed_countable_subcover U ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩)
  exact ⟨U ∘ f, hf, fun n ↦ ⟨ho _, hd' _⟩⟩

private theorem upper_local {S : Set Space} (hs : IsClosed S) {U : Set I} (ho : IsOpen U)
    (hd : Disjoint (closure U) (edge true S)) : (U ∩ edge false S).Countable := by
  let G := Prod.fst ⁻¹' U ∩ part false S
  have hsub : U ∩ edge false S ⊆ trace false G := by
    intro x hx
    apply closure_mono _ ((ho.preimage (continuous_fst (Y := ℝ))).inter_closure
      (show axis x ∈ Prod.fst ⁻¹' U ∩ closure (place false '' part false S) from hx))
    rintro _ ⟨hu, d, hd, rfl⟩
    exact ⟨d, ⟨hu, hd⟩, rfl⟩
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (b := false) (s := G) fun hc ↦ h (hc.mono hsub)
  let r : Req := ⟨(false, u, u), fun _ ↦ rfl, fun hc ↦
    h (hc.mono (subset_inter (hsub.trans h₁) (hsub.trans h₁)))⟩
  have hl : range r.left ⊆ part r.kind S := fun _ h ↦ (hu h).2
  have he : incl true (r.tag, mid) ∈ S := (limit_hits r hs hs hl hl).1
  have hmem : r.tag ∈ edge true S :=
    subset_closure (show axis r.tag ∈ place true '' part true S from ⟨_, he, rfl⟩)
  apply disjoint_left.mp hd _ hmem
  obtain ⟨w⟩ := witness_exists r
  refine isClosed_closure.mem_of_tendsto w.lim (Eventually.of_forall fun n ↦ subset_closure ?_)
  have hmem' : w.d n ∈ range u := by
    have hl' : r.left = u := rfl
    have hr' : r.right = u := rfl
    simpa [side, hl', hr'] using w.mem n
  exact (hu hmem').1

/-- Apart from countably many abscissae, every approach to the axis by upper
points of a closed set is also seen from its lower part. -/
theorem upper_diff {S : Set Space} (hs : IsClosed S) :
    (edge false S \ edge true S).Countable := by
  obtain ⟨U, hcov, hu⟩ := cover_away (S := (edge true S)ᶜ)
    IsLindelof.of_coe (trace_closed true (part true S)) disjoint_compl_left
  refine (countable_iUnion fun n ↦ upper_local hs (hu n).1 (hu n).2).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hx.2)
  exact mem_iUnion.mpr ⟨n, hn, hx.1⟩


private theorem axis_mem {S : Set Space} {x : I} (hx : axis x ∈ closure (flat '' S)) :
    x ∈ edge false S ∪ edge true S := by
  have h : flat '' S ⊆ place false '' part false S ∪ place true '' part true S := by
    rintro _ ⟨⟨_ | _, d⟩, hd, rfl⟩
    · exact .inl ⟨d, hd, rfl⟩
    · exact .inr ⟨d, hd, rfl⟩
  have he := closure_mono h hx
  rw [closure_union] at he
  exact he

private theorem chart_lindelof (i : Option I) : IsLindelof (range (run (sheet i))) := by
  rw [← image_univ]
  exact isLindelof_univ.image (continuous_run i)

private theorem separating {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T)
    (hd : Disjoint S T) : HasSeparatingCover S T := by
  let E := (edge true S ∩ edge true T) ∪ (edge false T \ edge true T)
  have hc : E.Countable := (lower_inter hs ht hd).union (upper_diff ht)
  have : Countable E := hc.to_subtype
  let L := range (run (sheet none)) ∪ ⋃ x : E, range (run (sheet (some x.val)))
  have hl : IsLindelof L :=
    (chart_lindelof _).union (isLindelof_iUnion fun _ ↦ chart_lindelof _)
  obtain ⟨V, hv, hv'⟩ := cover_away (hl.inter_right hs) ht (hd.mono_left inter_subset_right)
  obtain ⟨U, hu, hu'⟩ := cover_away (S := (closure (flat '' T))ᶜ)
    IsLindelof.of_coe isClosed_closure disjoint_compl_left
  refine ⟨fun n ↦ V n ∪ flat ⁻¹' U n, ?_, fun n ↦ ⟨(hv' n).1.union
    ((hu' n).1.preimage continuous_flat), ?_⟩⟩
  · intro z hz
    by_cases h : flat z ∈ closure (flat '' T)
    · have hm : z ∈ L := by
        rcases z with ⟨_ | _, x, y⟩
        · exact .inl ⟨(x, y), rfl⟩
        have hx : x ∈ edge true S :=
          subset_closure (show axis x ∈ place true '' part true S from ⟨(x, y), hz, rfl⟩)
        have he : x ∈ E := by
          by_cases h' : x ∈ edge true T
          · exact .inl ⟨hx, h'⟩
          · exact .inr ⟨(axis_mem (x := x) h).resolve_right h', h'⟩
        exact .inr (mem_iUnion.mpr ⟨⟨x, he⟩, (x, y), run_anchor x y⟩)
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hv ⟨hm, hz⟩)
      exact mem_iUnion.mpr ⟨n, .inl hn⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hu h)
      exact mem_iUnion.mpr ⟨n, .inr hn⟩
  · rw [closure_union, disjoint_union_left]
    refine ⟨(hv' n).2, disjoint_left.mpr ?_⟩
    intro z hz ht'
    exact disjoint_left.mp (hu' n).2 (continuous_flat.closure_preimage_subset _ hz)
      (subset_closure (mem_image_of_mem flat ht'))

/-- The first manifold is normal Hausdorff. -/
theorem normal_hausdorff : NormalSpace Space ∧ T2Space Space :=
  ⟨⟨fun _ _ hs ht hd ↦ hasSeparatingCovers_iff_separatedNhds.mp
    ⟨separating hs ht hd, separating ht hs hd.symm⟩⟩, inferInstance⟩

end TopologyByExample.RudinManifold

end

end _Consolidated_009

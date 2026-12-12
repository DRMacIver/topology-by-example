/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildAttach
public import TopologyByExample.Spaces.CWThetaProductsTubes

/-!
# Manifolds and graph products with infinitely many orbits

Attach the oscillating cylinder at a vertex. The original space is a strong
deformation retract. As neither summand has cut points, the common vertex
is fixed by all homeomorphisms.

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

private theorem move_puncture [HomogeneousSpace X] {z : X}
    (h : IsPreconnected ({z}ᶜ : Set X)) (x : X) : IsPreconnected ({x}ᶜ : Set X) := by
  obtain ⟨φ, rfl⟩ := HomogeneousSpace.out z x
  have hi := h.image φ φ.continuous.continuousOn
  change IsPreconnected (φ.toEquiv '' _) at hi
  rw [Equiv.image_compl, image_singleton] at hi
  exact hi

private theorem punctured_prod [PathConnectedSpace X] [PathConnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] (z : X × Y) :
    IsPreconnected ({z}ᶜ : Set (X × Y)) :=
  prod_compl_singleton_isPreconnected z.1 z.2

private theorem circle_noFpp : ¬FixedPointProperty Circle := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : Circle)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ a * x) (continuous_const.mul continuous_id)
  exact ha (mul_right_cancel (hx.trans (one_mul x).symm))

private theorem circle_hSpace : AdmitsHSpaceStructure Circle := by
  have := topologicalGroup_admitsTopologicalGroupStructure Circle
  exact admitsTopologicalGroupStructure_admitsHSpaceStructure


open RealProjectivePlane

private theorem punctured (x : RealProjectivePlane) :
    IsPreconnected ({x}ᶜ : Set RealProjectivePlane) := by
  obtain ⟨p, rfl⟩ := surjective_ofSphere x
  let q : EuclSphere 2 := ⟨-p.val, by simp⟩
  have h : ofSphere ⁻¹' ({ofSphere p}ᶜ : Set RealProjectivePlane) = {p, q}ᶜ := by
    ext z
    simp [ofSphere_eq_iff, q, Subtype.ext_iff]
  rw [← Set.image_preimage_eq ({ofSphere p}ᶜ : Set RealProjectivePlane) surjective_ofSphere, h]
  exact (Sphere.isPreconnected_compl_pair p q).image _ continuous_ofSphere.continuousOn

private theorem puncturedSphere (x : EuclSphere 2) :
    IsPreconnected ({x}ᶜ : Set (EuclSphere 2)) := by
  simpa using Sphere.isPreconnected_compl_pair x x

/-- The sphere with an oscillating cylinder. -/
abbrev WSphere := Attach (point (EuclSphere 2))

namespace WSphere

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WSphere :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WSphere :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WSphere :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WSphere :=
  attach_infinite puncturedSphere

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WSphere :=
  attach_hfpp puncturedSphere

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WSphere :=
  attach_noFpp sphere_not_fixedPointProperty

/-- Collapse the attached cylinder. -/
theorem simply : SimplyConnectedSpace WSphere := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact sphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WSphere := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact sphere_torsionFreeHomology

/-- The rational homology is unchanged. -/
theorem rat : ¬RationallyAcyclicSpace WSphere := by
  rw [(rationallyAcyclicSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact sphere_not_rationallyAcyclic

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace WSphere := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact sphere_not_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WSphere :=
  attach_noHSpace sphere_not_hSpace

end WSphere

/-- The real projective plane with an oscillating cylinder. -/
abbrev WRP2 := Attach (point (RealProjectivePlane))

namespace WRP2

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WRP2 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WRP2 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WRP2 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WRP2 :=
  attach_infinite punctured

/-- Collapse the attached cylinder. -/
theorem simply : ¬SimplyConnectedSpace WRP2 := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact realProjectivePlane_not_simplyConnected

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WRP2 := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectivePlane_abelianFundamentalGroup

/-- The fundamental group is unchanged. -/
theorem finite : FiniteFundamentalGroupSpace WRP2 := by
  rw [attach_finite_iff]
  exact realProjectivePlane_finiteFundamentalGroup

/-- The rational homology is unchanged. -/
theorem rat : RationallyAcyclicSpace WRP2 := by
  rw [(rationallyAcyclicSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectivePlane_rationallyAcyclic

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WRP2 :=
  attach_noHSpace realProjectivePlane_not_hSpace

end WRP2

/-- The three-sphere with an oscillating cylinder. -/
abbrev WThree := Attach (point (ThreeSphere))

namespace WThree

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WThree :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WThree :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WThree :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WThree :=
  attach_infinite (move_puncture threeSphere_compl_singleton_isPreconnected)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WThree :=
  attach_hfpp (move_puncture threeSphere_compl_singleton_isPreconnected)

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WThree :=
  attach_noFpp threeSphere_not_fixedPointProperty

/-- Collapse the attached cylinder. -/
theorem simply : SimplyConnectedSpace WThree := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact threeSphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WThree := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact threeSphere_torsionFreeHomology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WThree := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact threeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WThree :=
  attach_hSpace threeSphere_admitsHSpaceStructure

end WThree

/-- The real projective three-space with an oscillating cylinder. -/
abbrev WRP3 := Attach (point (RealProjectiveThreeSpace))

namespace WRP3

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WRP3 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WRP3 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WRP3 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WRP3 :=
  attach_infinite (move_puncture realProjectiveThreeSpace_compl_singleton_isPreconnected)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WRP3 :=
  attach_hfpp (move_puncture realProjectiveThreeSpace_compl_singleton_isPreconnected)

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WRP3 :=
  attach_noFpp realProjectiveThreeSpace_not_fixedPointProperty

/-- Collapse the attached cylinder. -/
theorem simply : ¬SimplyConnectedSpace WRP3 := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact realProjectiveThreeSpace_not_simplyConnected

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WRP3 := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectiveThreeSpace_abelianFundamentalGroup

/-- The fundamental group is unchanged. -/
theorem finite : FiniteFundamentalGroupSpace WRP3 := by
  rw [attach_finite_iff]
  exact realProjectiveThreeSpace_finiteFundamentalGroup

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WRP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectiveThreeSpace_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WRP3 :=
  attach_hSpace realProjectiveThreeSpace_admitsHSpaceStructure

end WRP3

/-- The torus with an oscillating cylinder. -/
abbrev WTorus := Attach (point (Circle × Circle))

namespace WTorus

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTorus :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTorus :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTorus :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTorus :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTorus :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTorus :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTorus := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTorus := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact torus_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WTorus :=
  attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, circle_hSpace⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace WTorus := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_aspherical_iff.mpr ⟨circle_aspherical, circle_aspherical⟩

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTorus := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact torus_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTorus := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, circle_torsionFreeFundamentalGroup⟩

end WTorus

/-- The product of the circle and the sphere with an oscillating cylinder. -/
abbrev WTube := Attach (point (Circle × EuclSphere 2))

namespace WTube

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTube :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTube :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTube :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTube :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTube :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTube :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTube := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WTube :=
  attach_noHSpace (fun h ↦ sphere_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTube := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact CircleSphereStick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTube := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTube := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact CircleSphereStick.torsionFreeProduct

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTube := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WTube := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩

end WTube

/-- The product of the circle and the real projective plane with an oscillating cylinder. -/
abbrev WTubeP := Attach (point (Circle × RealProjectivePlane))

namespace WTubeP

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTubeP :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTubeP :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTubeP :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTubeP :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTubeP :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTubeP :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTubeP := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WTubeP :=
  attach_noHSpace (fun h ↦ realProjectivePlane_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTubeP := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact CircleRP2Stick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTubeP := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectivePlane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WTubeP := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WTubeP := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩

end WTubeP

/-- The product of the circle and the three-sphere with an oscillating cylinder. -/
abbrev WTube3 := Attach (point (Circle × ThreeSphere))

namespace WTube3

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTube3 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTube3 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTube3 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTube3 :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTube3 :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTube3 :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTube3 := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTube3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact circleCrossThreeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WTube3 :=
  attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, threeSphere_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTube3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTube3 := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact circleCrossThreeSphere_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTube3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

end WTube3

/-- The product of the circle and real projective three-space with an oscillating cylinder. -/
abbrev WTubeP3 := Attach (point (Circle × RealProjectiveThreeSpace))

namespace WTubeP3

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTubeP3 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTubeP3 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTubeP3 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTubeP3 :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTubeP3 :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTubeP3 :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTubeP3 := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTubeP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact circleCrossRP3_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WTubeP3 :=
  attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, realProjectiveThreeSpace_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTubeP3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WTubeP3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

end WTubeP3

/-- The cylinder on the theta graph with an oscillating cylinder. -/
abbrev WTheta := Attach (point (ThetaGraph × I))

namespace WTheta

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTheta :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTheta :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTheta :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTheta :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTheta :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTheta :=
  attach_noFpp (fun h ↦ GraphStick.Cylinder.noFpp
    (PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
      ⟨h, PolishSpaces.unitInterval_fixedPointProperty⟩))

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace WTheta := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_aspherical_iff.mp GraphStick.Cylinder.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace WTheta := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Cylinder.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTheta := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Cylinder.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace WTheta := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Cylinder.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTheta := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Cylinder.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace WTheta := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Cylinder.euler (cwStick_eulerCharacteristicZero_iff.mpr h)

end WTheta

/-- The product of the circle and the tailed figure-eight with an oscillating cylinder. -/
abbrev WLoops := Attach (point (Circle × TailedFigureEight))

namespace WLoops

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WLoops :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WLoops :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WLoops :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WLoops :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WLoops :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WLoops :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace WLoops := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_aspherical_iff.mp GraphStick.Loops.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace WLoops := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Loops.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WLoops := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Loops.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace WLoops := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Loops.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WLoops := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Loops.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WLoops := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_eulerCharacteristicZero_iff.mp GraphStick.Loops.euler

end WLoops

end

end TopologyByExample.Wild

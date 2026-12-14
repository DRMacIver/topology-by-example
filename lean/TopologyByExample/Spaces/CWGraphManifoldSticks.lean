/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Theorems.CWProductStabilizer

/-!
# Products of graphs and manifolds with an attached interval

The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphManifoldSticks

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  threeSphere_nontrivial threeSphere_simplyConnected threeSphere_compactSpace
  threeSphere_homogeneous threeSphere_cwComplexSpace threeSphere_torsionFreeHomology
  realProjectiveThreeSpace_nontrivial realProjectiveThreeSpace_pathConnectedSpace
  realProjectiveThreeSpace_compactSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

attribute [local instance] FigureEight.compactSpace FigureEight.cwComplexSpace
  FigureEight.dimAtMostOneSpace ThetaGraph.preconnectedSpace ThetaGraph.cwComplexSpace
  ThetaGraph.dimAtMostOneSpace unitInterval_cwComplexSpace unitInterval_dimAtMostOne

local instance : Nontrivial FigureEight := Bouquet.nontrivial
local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : CWComplexSpace (ThetaGraph × I) := prod_cwComplex_of_locallyCompact_left

local instance [CWComplexSpace X] : CWComplexSpace (FigureEight × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance : CWComplexSpace ((ThetaGraph × I) × RealProjectivePlane) :=
  prod_cwComplex_of_locallyCompact_left

namespace Sphere

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick (FigureEight × EuclSphere 2) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (FigureEight × EuclSphere 2))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.Sphere.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : TorsionFreeHomologySpace Stick :=
  cwStick_torsionFreeHomology_iff.mpr GraphProducts.Sphere.homology

/-- The retraction preserves Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace Stick :=
  fun h ↦ GraphProducts.Sphere.euler (cwStick_eulerCharacteristicZero_iff.mp h)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point (FigureEight × EuclSphere 2)
  have h : FiniteStabilizerOrbits p.1 :=
    finiteStabilizerOrbits_of_dimAtMostOne p.1
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : TorsionFreeFundamentalGroupSpace Stick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩)

end Sphere

namespace ThreeSphere

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick (FigureEight × ThreeSphere) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (FigureEight × ThreeSphere))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ threeSphere_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.ThreeSphere.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : TorsionFreeHomologySpace Stick :=
  cwStick_torsionFreeHomology_iff.mpr GraphProducts.ThreeSphere.homology

/-- The retraction preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr GraphProducts.ThreeSphere.euler

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point (FigureEight × ThreeSphere)
  have h : FiniteStabilizerOrbits p.1 :=
    finiteStabilizerOrbits_of_dimAtMostOne p.1
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : TorsionFreeFundamentalGroupSpace Stick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩)

end ThreeSphere

namespace RealProjectivePlane

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick ((ThetaGraph × I) × RealProjectivePlane) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point ((ThetaGraph × I) × RealProjectivePlane))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ realProjectivePlane_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectivePlane.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectivePlane.homology (cwStick_torsionFreeHomology_iff.mp h)

/-- The retraction preserves Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace Stick :=
  fun h ↦ GraphProducts.RealProjectivePlane.euler (cwStick_eulerCharacteristicZero_iff.mp h)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point ((ThetaGraph × I) × RealProjectivePlane)
  have h : FiniteStabilizerOrbits p.1 :=
    (finiteStabilizerOrbits_of_dimAtMostOne p.1.1).prod
      (finiteStabilizerOrbits_of_dimAtMostOne p.1.2)
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    (PolishSpaces.prod_not_fixedPointProperty_of_left
      (cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
        (fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace (by
          have := contractible_simplyConnected (X := ThetaGraph)
          exact simplyConnected_abelianFundamentalGroup)) (not_subsingleton ThetaGraph))))

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

/-- The graph contributes an infinite subgroup. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace Stick := by
  intro h
  have : FiniteFundamentalGroupSpace ThetaGraph :=
    (prod_finiteFundamentalGroup_iff.mp
      (prod_finiteFundamentalGroup_iff.mp (cwStick_finiteFundamentalGroup_iff.mp h)).1).1
  have : TorsionFreeFundamentalGroupSpace ThetaGraph :=
    cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup
  have : SimplyConnectedSpace ThetaGraph := pathConnected_finite_torsionFree_simplyConnected
  exact ThetaGraph.not_abelianFundamentalGroupSpace simplyConnected_abelianFundamentalGroup

end RealProjectivePlane

namespace RealProjectiveThreeSpace

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick (FigureEight × RealProjectiveThreeSpace) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (FigureEight × RealProjectiveThreeSpace))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ realProjectiveThreeSpace_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectiveThreeSpace.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectiveThreeSpace.homology (cwStick_torsionFreeHomology_iff.mp h)

/-- The retraction preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr GraphProducts.RealProjectiveThreeSpace.euler

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point (FigureEight × RealProjectiveThreeSpace)
  have h : FiniteStabilizerOrbits p.1 :=
    finiteStabilizerOrbits_of_dimAtMostOne p.1
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

/-- The graph contributes an infinite subgroup. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_finiteFundamentalGroupSpace
    (prod_finiteFundamentalGroup_iff.mp (cwStick_finiteFundamentalGroup_iff.mp h)).1

end RealProjectiveThreeSpace

end TopologyByExample.GraphManifoldSticks

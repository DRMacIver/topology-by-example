/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStabilizer
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Stick attachments to products of graphs

The product of two nontrivial connected finite graphs has no cut points, so
every homeomorphism of a stick attachment fixes the point of attachment.
Product stabilizers give a finite set of orbit representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphStick

open CWComplexes CWManifolds

section General

variable (X : Type) [TopologicalSpace X] [h : CWComplexSpace X] [Nonempty X]

/-- Choose a vertex of a CW structure for the attachment. -/
def point : X :=
  let cw := Classical.choice h.cw
  cw.map 0 (Classical.choice (cwComplex_exists_zeroCell cw (Classical.arbitrary X))) 0

/-- A stick attached at a chosen vertex is a CW-complex. -/
theorem point_cw : CWComplexSpace (CWStick X (point X)) := by
  have := h.t2
  exact cwStick_cwComplexSpace_of_zeroCell (Classical.choice h.cw)
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X)))

end General

section Product

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] [T2Space Y] [PathConnectedSpace X] [PathConnectedSpace Y]
  [Nontrivial X] [Nontrivial Y] {p : X × Y}

/-- All homeomorphisms of a stick attached to a nontrivial product fix its gluing point. -/
theorem fixes (h : CWStick (X × Y) p ≃ₜ CWStick (X × Y) p) : h WedgeAt.glue = WedgeAt.glue :=
  cwStick_homeo_fixes_glue_of_noCutPoints (fun q ↦ prod_compl_singleton_isPreconnected q.1 q.2) h

/-- The gluing point cannot be taken to the tip. -/
theorem not_homogeneous : ¬HomogeneousSpace (CWStick (X × Y) p) := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out WedgeAt.glue cwStickTip
  rw [fixes h] at hh
  exact zero_ne_one (WedgeAt.inr_injective (WedgeAt.inr_base.trans hh))

omit [T2Space X] [T2Space Y] [PathConnectedSpace X] [PathConnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] in
/-- The point stabilizer of a pair contains both factor stabilizers. -/
theorem orbits [CWComplexSpace X] [CWComplexSpace Y] [CompactSpace X] [CompactSpace Y]
    [DimAtMostOneSpace X] [DimAtMostOneSpace Y] :
    FinitelyManyOrbitsSpace (CWStick (X × Y) p) :=
  ((finiteStabilizerOrbits_of_dimAtMostOne p.1).prod
    (finiteStabilizerOrbits_of_dimAtMostOne p.2)).stick

end Product

attribute [local instance] ThetaGraph.cwComplexSpace ThetaGraph.dimAtMostOneSpace
  ThetaGraph.preconnectedSpace TailedFigureEight.cwComplexSpace
  TailedFigureEight.dimAtMostOneSpace TailedFigureEight.preconnectedSpace
  unitInterval_cwComplexSpace unitInterval_dimAtMostOne circle_cwComplexSpace
  circle_dimAtMostOne PolishSpaces.unitInterval_contractible Circle.nontrivial

local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace TailedFigureEight := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected

local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : Nontrivial TailedFigureEight := ⟨.vtx false, .vtx true, by simp⟩
local instance : CWComplexSpace (ThetaGraph × I) := prod_cwComplex_of_locallyCompact_left
local instance : CWComplexSpace (Circle × TailedFigureEight) :=
  prod_cwComplex_of_locallyCompact_left

/-- Cylinder on the theta graph with an interval attached at a vertex. -/
abbrev Cylinder := CWStick (ThetaGraph × I) (point (ThetaGraph × I))

/-- Product of the circle and the tailed figure-eight with an interval attached at a vertex. -/
abbrev Loops := CWStick (Circle × TailedFigureEight) (point (Circle × TailedFigureEight))

private theorem theta_not_contractible : ¬ContractibleSpace ThetaGraph := by
  intro h
  have := contractible_simplyConnected (X := ThetaGraph)
  exact ThetaGraph.not_abelianFundamentalGroupSpace simplyConnected_abelianFundamentalGroup

namespace Cylinder

/-- The new interval contributes a vertex and an edge. -/
theorem cw : CWComplexSpace Cylinder := point_cw (ThetaGraph × I)

/-- The product and the attached interval are compact. -/
theorem compact : CompactSpace Cylinder := cwStick_compactSpace

/-- The interval meets the connected product. -/
theorem connected : PreconnectedSpace Cylinder :=
  (cwStick_connectedSpace (x₀ := point (ThetaGraph × I))).toPreconnectedSpace

/-- The fundamental group has a nonabelian factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Cylinder :=
  fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace (prod_abelianFundamentalGroup_iff.mp
    (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- Both graphs have torsion-free fundamental groups. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Cylinder :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup,
      cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup⟩)

/-- The product is aspherical, and the stick retracts. -/
theorem aspherical : AsphericalSpace Cylinder :=
  cwStick_aspherical_iff.mpr (prod_aspherical_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_aspherical, cw_compact_connected_dimAtMostOne_aspherical⟩)

/-- First homology detects a cycle in the product. -/
theorem first : ¬TrivialFirstHomologySpace Cylinder := by
  intro h
  have : TrivialFirstHomologySpace ThetaGraph :=
    prod_trivialFirstHomology_iff_of_contractible_right.mp (cwStick_trivialFirstHomology_iff.mp h)
  exact theta_not_contractible
    (cw_compact_connected_dimAtMostOne_trivialH1_contractible (not_subsingleton ThetaGraph))

/-- Attaching the stick preserves torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace Cylinder := by
  exact cwStick_torsionFreeHomology_iff.mpr
    (prod_torsionFreeHomology_iff_of_contractible_right.mpr
      cw_compact_dimAtMostOne_torsionFreeHomology)

/-- The Euler characteristic is inherited from the product. -/
theorem euler : ¬EulerCharacteristicZeroSpace Cylinder := by
  intro h
  have : EulerCharacteristicZeroSpace ThetaGraph :=
    prod_eulerCharacteristicZero_iff_of_contractible_right.mp
      (cwStick_eulerCharacteristicZero_iff.mp h)
  exact ThetaGraph.not_abelianFundamentalGroupSpace
    cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1

/-- A fixed-point-free map extends via the retraction. -/
theorem noFpp : ¬FixedPointProperty Cylinder :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    (cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
      theta_not_contractible (not_subsingleton ThetaGraph)))

/-- The product contains a closed square. -/
theorem dimension : ¬DimAtMostOneSpace Cylinder :=
  cwStick_not_dimAtMostOne CWComplexes.theta_interval_not_dimAtMostOne

/-- The attachment point is fixed by all homeomorphisms. -/
theorem hfpp : HomeomorphismFixedPointProperty Cylinder := ⟨fun h ↦ ⟨_, fixes h⟩⟩

/-- Attachment point and tip are in different orbits. -/
theorem nonhomogeneous : ¬HomogeneousSpace Cylinder := not_homogeneous

/-- A finite subdivision provides orbit representatives. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Cylinder := orbits

end Cylinder

namespace Loops

/-- The new interval contributes a vertex and an edge. -/
theorem cw : CWComplexSpace Loops := point_cw (Circle × TailedFigureEight)

/-- The product and the attached interval are compact. -/
theorem compact : CompactSpace Loops := cwStick_compactSpace

/-- The interval meets the connected product. -/
theorem connected : PreconnectedSpace Loops :=
  (cwStick_connectedSpace (x₀ := point (Circle × TailedFigureEight))).toPreconnectedSpace

/-- The fundamental group has a nonabelian factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Loops :=
  fun h ↦ TailedFigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).2

/-- Both graphs have torsion-free fundamental groups. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Loops :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup,
      cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup⟩)

/-- The product is aspherical, and the stick retracts. -/
theorem aspherical : AsphericalSpace Loops :=
  cwStick_aspherical_iff.mpr (prod_aspherical_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_aspherical, cw_compact_connected_dimAtMostOne_aspherical⟩)

/-- First homology detects a cycle in the product. -/
theorem first : ¬TrivialFirstHomologySpace Loops := by
  exact fun h ↦ TailedFigureEight.circle_not_trivialFirstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- Attaching the stick preserves torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace Loops := by
  exact cwStick_torsionFreeHomology_iff.mpr TailedFigureEight.circle_torsionFreeHomology

/-- The Euler characteristic is inherited from the product. -/
theorem euler : EulerCharacteristicZeroSpace Loops := by
  exact cwStick_eulerCharacteristicZero_iff.mpr TailedFigureEight.circle_eulerCharacteristicZero

/-- A fixed-point-free map extends via the retraction. -/
theorem noFpp : ¬FixedPointProperty Loops :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    (cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
      circle_not_contractible (not_subsingleton Circle)))

/-- The product contains a closed square. -/
theorem dimension : ¬DimAtMostOneSpace Loops :=
  cwStick_not_dimAtMostOne TailedFigureEight.circle_not_dimAtMostOne

/-- The attachment point is fixed by all homeomorphisms. -/
theorem hfpp : HomeomorphismFixedPointProperty Loops := ⟨fun h ↦ ⟨_, fixes h⟩⟩

/-- Attachment point and tip are in different orbits. -/
theorem nonhomogeneous : ¬HomogeneousSpace Loops := not_homogeneous

/-- A finite subdivision provides orbit representatives. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Loops := orbits

end Loops

end TopologyByExample.GraphStick

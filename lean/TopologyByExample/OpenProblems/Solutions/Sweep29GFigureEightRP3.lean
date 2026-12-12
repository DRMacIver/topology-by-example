/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# The product of the figure eight and real projective three-space

The product `FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex. Its
fundamental group is the product of a free group of rank two with a group of order two, so it is
neither abelian, finite nor torsion-free; it has a nontrivial third homotopy group, so it is not
aspherical; it has dimension three; a fixed-point-free homeomorphism of the second factor gives
one of the product; and since the figure eight is not an H-space, neither is the product, so the
product admits no topological group structure. Every fact is assembled from the library's
product lemmas.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample TopologyByExample.CWManifolds

/-- The witness space `FigureEight × RealProjectiveThreeSpace`. -/
abbrev W : Type := FigureEight × RealProjectiveThreeSpace

private instance : Nonempty RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_nontrivial.to_nonempty

/-- The product is compact. -/
theorem compactSpace : CompactSpace W := by
  have := FigureEight.compactSpace
  infer_instance

/-- The product is connected. -/
theorem preconnectedSpace : PreconnectedSpace W := by
  have := realProjectiveThreeSpace_preconnectedSpace
  infer_instance

/-- The product is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace W := by
  have := FigureEight.cwComplexSpace
  have := realProjectiveThreeSpace_cwComplexSpace
  have := FigureEight.locallyCompactSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left

/-- The product does not have dimension at most one. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace W :=
  PolishSpaces.prod_not_dimAtMostOne_of_right realProjectiveThreeSpace_not_dimAtMostOne

/-- The product does not admit an H-space structure. -/
theorem not_admitsHSpaceStructure : ¬AdmitsHSpaceStructure W := fun h ↦
  FigureEight.not_admitsHSpaceStructure (CWComplexes.prod_admitsHSpaceStructure_iff.1 h).1

/-- The product does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure W := fun _ ↦
  not_admitsHSpaceStructure (CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure)

/-- The product does not have abelian fundamental group. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace W := fun h ↦
  FigureEight.not_abelianFundamentalGroupSpace (CWComplexes.prod_abelianFundamentalGroup_iff.1 h).1

/-- The product does not have finite fundamental group. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace W := fun h ↦
  FigureEight.not_finiteFundamentalGroupSpace (CWComplexes.prod_finiteFundamentalGroup_iff.1 h).1

/-- The product does not have torsion-free fundamental group. -/
theorem not_torsionFreeFundamentalGroupSpace : ¬TorsionFreeFundamentalGroupSpace W := fun h ↦
  realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (CWComplexes.prod_torsionFreeFundamentalGroup_iff.1 h).2

/-- The product is not aspherical. -/
theorem not_asphericalSpace : ¬AsphericalSpace W := fun h ↦
  realProjectiveThreeSpace_not_aspherical (CWComplexes.prod_aspherical_iff.1 h).2

/-- The product does not have the homeomorphism fixed-point property. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty W := fun _ ↦
  realProjectiveThreeSpace_not_homeomorphismFixedPointProperty
    (HomeoGroups.prod_hfpp_reflects (X := FigureEight) (Y := RealProjectiveThreeSpace)).2

end TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

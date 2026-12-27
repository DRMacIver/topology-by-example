/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointMapping
public import TopologyByExample.Spaces.CWCircleBase
public import TopologyByExample.Theorems.SparseCubeProject
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# The circle as a target for pointwise function spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- Write the circle group additively. -/
abbrev Round := Additive Circle

/-- The additive copy of the circle has two distinct points. -/
instance round_nontrivial : Nontrivial Round := Circle.nontrivial

theorem round_path : PathConnectedSpace Round := by
  change PathConnectedSpace Circle
  infer_instance

theorem round_local : LocallyPathConnectedSpace Round := Circle.locallyPathConnectedSpace

theorem round_no_semi : ¬LocalHomotopy.SemiSimple (Cp Round) := by
  have := round_path
  exact not_semi Round CWManifolds.circle_not_simplyConnected

theorem homogeneous (G : Type) [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G] :
    HomogeneousSpace (Cp G) := by
  have : AdmitsTopologicalGroupStructure (Cp G) := family.function_group
  have : BihomogeneousSpace (Cp G) := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

theorem round_aspherical : AsphericalSpace (Cp Round) := by
  have := homogeneous Round
  have : AsphericalSpace Round := CWManifolds.circle_aspherical
  exact (family.functionModel Round).aspherical

theorem round_torsion_free : TorsionFreeFundamentalGroupSpace (Cp Round) := by
  have := homogeneous Round
  have : TorsionFreeFundamentalGroupSpace Round := CWManifolds.circle_torsionFreeFundamentalGroup
  exact (family.functionModel Round).torsion_free

end Ranked

end TopologyByExample.IdealPoint

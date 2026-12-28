/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.DeltaSetSpace
public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.StarCoverImages
import Mathlib.Tactic.TypeStar

/-!
# Diagonals and discrete decompositions after countable deletions

The identity into the original topology is a continuous injection.
Singletons, diagonal tests and countable decompositions pull back
along it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CocountableRefinement

variable {X : Type*} [TopologicalSpace X]

/-- Closures of open neighbourhoods can only shrink. -/
theorem closedPseudocharacter (h : CountableClosedPseudocharacter X) :
    CountableClosedPseudocharacter (CocountableRefinement X) :=
  h.of_injective continuous_toOrig toOrig_injective

/-- The old open sets around the diagonal retain the closure condition. -/
theorem regularDiagonal (h : RegularGDeltaDiagonal X) :
    RegularGDeltaDiagonal (CocountableRefinement X) :=
  h.of_injective continuous_toOrig toOrig_injective

/-- A witness avoiding the diagonal still works in the refinement. -/
theorem smallDiagonal (h : SmallDiagonal X) : SmallDiagonal (CocountableRefinement X) :=
  SmallDiagonal.of_injective continuous_toOrig toOrig_injective h

/-- Open expansions of decreasing sets are retained. -/
theorem delta (h : DeltaSetSpace X) : DeltaSetSpace (CocountableRefinement X) :=
  DeltaSetSpace.of_injective continuous_toOrig toOrig_injective h

/-- A countable intersection of old open sets is still Gδ. -/
theorem everySubsetGDelta (h : EverySubsetGDelta X) :
    EverySubsetGDelta (CocountableRefinement X) :=
  EverySubsetGDelta.of_injective continuous_toOrig toOrig_injective h

/-- Discrete layers remain discrete. -/
theorem sigmaDiscrete [SigmaDiscreteSpace X] : SigmaDiscreteSpace (CocountableRefinement X) :=
  SigmaDiscreteSpace.of_injective continuous_toOrig toOrig_injective

/-- Discrete layers and closed initial unions are retained. -/
theorem weaklySigmaDiscrete [WeaklySigmaDiscreteSpace X] :
    WeaklySigmaDiscreteSpace (CocountableRefinement X) :=
  WeaklySigmaDiscreteSpace.of_injective continuous_toOrig toOrig_injective

/-- Closed discrete layers remain closed and discrete. -/
theorem sigmaClosedDiscrete [SigmaClosedDiscreteSpace X] :
    SigmaClosedDiscreteSpace (CocountableRefinement X) :=
  SigmaClosedDiscreteSpace.of_injective continuous_toOrig toOrig_injective

open StarCover

/-- A selection of cover members in the refinement works for the original cover. -/
theorem of_familyStar {b : ClosureCoverSize} (h : FamilyStar b (CocountableRefinement X)) :
    FamilyStar b X :=
  h.image continuous_toOrig toOrig_surjective

/-- Point selections also descend to the original space. -/
theorem of_pointStar {b : ClosureCoverSize} (h : PointStar b (CocountableRefinement X)) :
    PointStar b X :=
  h.image continuous_toOrig toOrig_surjective

end TopologyByExample.CocountableRefinement

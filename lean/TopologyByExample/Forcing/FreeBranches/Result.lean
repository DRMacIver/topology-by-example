/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Result
public import TopologyByExample.Forcing.FreeBranches.Iteration
public import TopologyByExample.Forcing.FreeQSet.Result
public import TopologyByExample.Forcing.Orbit.Result
public import TopologyByExample.Forcing.ThinSets.Joint.Iteration
public import TopologyByExample.Forcing.ThinSets.Joint.Omitted
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeBranches.Step
import TopologyByExample.Forcing.FreeBranches.SmallBounding

/-!
# Free or bounded sets with the four joint principles

Interleave the simultaneous orders for thin relations with the
four-principle iterand and orders adding reals. Each of the three
models has a strict power gap at the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open UniverseProfile

/-- Joint model with large splitting, bounding and covering numbers,
no Souslin tree, continuum `ℵ₂` and larger power of `ℵ₁`. -/
theorem exists_joint :
    ∃ N : CTM.{u}, (withoutTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      ThinSetPrincipleIn N.carrier ∧ PointFamiliesFreeIn N.carrier :=
  exists_mathias_cohen_free step
    (ThinSets.Joint.hasJointIterands_choice FarRelationRows.Joint.omitted_hasStage)

assert_standard_axioms exists_joint

/-- Joint model with large splitting number, small bounding number and a strict power gap. -/
theorem exists_filterMiller_joint :
    ∃ N : CTM.{u}, (withoutTree true false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      ThinSetPrincipleIn N.carrier ∧ PointFamiliesFreeIn N.carrier :=
  exists_filterMiller_free step
    (ThinSets.Joint.hasJointIterands_choice FarRelationRows.Joint.omitted_hasStage)

assert_standard_axioms exists_filterMiller_joint

/-- Joint model with small splitting and bounding numbers and a strict power gap. -/
theorem exists_narrow_joint :
    ∃ N : CTM.{u}, (withoutTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
      ThinSetPrincipleIn N.carrier ∧ PointFamiliesFreeIn N.carrier :=
  exists_narrow_free step
    (ThinSets.Joint.hasJointIterands_choice FarRelationRows.Joint.omitted_hasStage)

assert_standard_axioms exists_narrow_joint

end TopologyByExample.Forcing.FreeBranches

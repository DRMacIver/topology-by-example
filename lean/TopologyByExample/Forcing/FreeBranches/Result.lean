/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Iteration
public import TopologyByExample.Forcing.ThinSets.Joint.Iteration
public import TopologyByExample.Forcing.ThinSets.Joint.Omitted
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeBranches.Step

/-!
# Free or bounded sets with the four joint principles

Interleave the simultaneous orders for thin relations with the
four-principle iterand, Mathias reals and Cohen reals. The model
has a strict power gap at the first uncountable cardinal.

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

end TopologyByExample.Forcing.FreeBranches

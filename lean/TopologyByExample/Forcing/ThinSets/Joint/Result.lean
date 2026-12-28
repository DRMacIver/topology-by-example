/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Joint.Iteration
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointPoints.Stage

/-!
# Joint iterands for the point and thin set principles

The forcing for all omitted points supplies the remaining factor of the
joint iterand. In a model without Souslin trees the four conclusions hold
simultaneously for every partner of this iteration and both choices of the
power of `ℵ₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open FarRelationRows

/-- One forcing adds free sequences for all relations admitting an omitted point. -/
theorem FarRelationRows.Joint.omitted_hasStage : Joint.omitted.{u}.HasStage := by
  intro N _
  obtain ⟨Q, ho, hp, ht, hf⟩ := CompactPoints.Joint.exists_stagePoset N
  refine ⟨Q, ho, hp, ht, fun R _ hs h ↦ ?_⟩
  obtain ⟨F, z, h⟩ := h
  exact hf R F z hs h

/-- Simultaneously obtain free sequences for splitting relations, the sequential
compact point principle, thin sets, and free sets of points. -/
theorem ThinSets.Joint.hasJointIterands_points :
    HasJointIterands fun N : CTM.{u} ↦ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      PointFamiliesFreeIn N.carrier :=
  ThinSets.Joint.hasJointIterands Joint.omitted_hasStage

assert_standard_axioms ThinSets.Joint.hasJointIterands_points
assert_standard_axioms ThinSets.Joint.keptByLastStep

end TopologyByExample.Forcing

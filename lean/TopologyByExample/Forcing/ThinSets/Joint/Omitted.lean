/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Joint.Tests
import TopologyByExample.Forcing.JointPoints.Stage

/-!
# The omitted point stage for joint iterations

A single forcing for omitted points works for each of the joint
iterations with the thin set and point family principles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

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

end TopologyByExample.Forcing

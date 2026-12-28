/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Poset
public import TopologyByExample.Forcing.PointKept.LaverSteps
import TopologyByExample.Forcing.MeasuredTrees.Rates.Points

/-!
# Point tests at the stages between splitting tasks

Silver forcing, Laver forcing and totally proper stages preserve points by the
Laver property. For measured trees the estimate uses the probability of a list
of strings under a continuous reading of its name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPoint

open ProperIteration MeasuredTrees

/-- Each measured tree stage keeps the point tests at arbitrary lengths. -/
theorem supplies_measured_stageSteps {M : CTM.{u}} : Supplies (measuredSpec M) StageSteps :=
  supplies_measured.mono fun _ _ ⟨h, he⟩ ↦ he ▸ stageSteps_measured h

end TopologyByExample.Forcing.RandomPoint

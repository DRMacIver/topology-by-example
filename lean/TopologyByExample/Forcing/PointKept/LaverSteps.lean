/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Stage
public import TopologyByExample.Forcing.ProperIteration.Iterands
public import TopologyByExample.Forcing.ProperPreservation.TotallyProper
public import TopologyByExample.Forcing.SilverModels.Spec
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.ProperPreservation.Model

/-!
# Point tests from the Laver property

The one-step property for lists of strings follows uniformly from the Laver property
and properness. Hence it applies to Silver and Laver forcing as well as to the totally
proper stages of a mixed iteration.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPoint

open TransitiveModel PartitionForcing ProperIteration MeasuredModel Silver ProperPreservation

/-- Proper posets with the Laver property have the one-step property for all points. -/
theorem stageSteps_of_hasLaverProperty {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : HasLaverProperty Q) (hQ : IsProperIn N.carrier Q) : StageSteps N Q :=
  fun _ _ hl hr h1 _ hy ↦ oneStepR_point_pair h hQ hy hl hr h1

/-- Totally proper posets preserve the point tests at every sequence of lengths. -/
theorem stageSteps_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : RowHitting.TotallyProper N.carrier Q) : StageSteps N Q :=
  stageSteps_of_hasLaverProperty (hasLaverProperty_of_totallyProper h) h.isProperIn

variable {M : CTM.{u}}

/-- Laver forcing has the one-step property for all points. -/
theorem supplies_laver_stageSteps : Supplies (laverIterSpec M) StageSteps :=
  supplies_laver.mono fun _ _ h ↦
    h ▸ stageSteps_of_hasLaverProperty hasLaverProperty_laver laverPoset_isProper

/-- Silver forcing has the one-step property for all points. -/
theorem supplies_silver_stageSteps : Supplies (silverSpec M) StageSteps :=
  (supplies_silver_hasLaverProperty.and supplies_silver_isPicIn).mono fun _ _ h ↦
    stageSteps_of_hasLaverProperty h.1 h.2.proper

end TopologyByExample.Forcing.RandomPoint

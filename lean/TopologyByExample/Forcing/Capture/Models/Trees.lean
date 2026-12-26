/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Capture.Models.Ready
import TopologyByExample.Forcing.Capture.Signs.Small.Model

/-!
# Small category covering and failure of Borel's conjecture with a Souslin tree

The pure prediction iteration yields large power. A closed collapse
gives small power without an uncountable Q-set. Combining prediction
with coding yields an uncountable Q-set, and adding a single random
real in that model gives the smaller splitting number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open CaptureIteration.Plan

/-- Large splitting and bounding numbers, with large power at ℵ₁. -/
theorem realised_capture_power :
    (withTree true false true true false true false false).Realised.{u} :=
  (Source.realised_power CaptureModels.idle_runs).1

/-- The same characteristics with small power and no uncountable Q-set. -/
theorem realised_capture_plain :
    (withTree false false true true false true false false).Realised.{u} :=
  (Source.realised_power CaptureModels.idle_runs).2

/-- Large splitting and bounding numbers with an uncountable Q-set. -/
theorem realised_capture_qset :
    (withQSet false true true false true false false false).Realised.{u} :=
  Source.realised_graphs CaptureModels.graph_runs

/-- An uncountable Q-set with small splitting number and large bounding number. -/
theorem realised_capture_random_qset :
    (withQSet true true true false true false false false).Realised.{u} :=
  CaptureSmall.transfer_souslin realised_capture_qset

end TopologyByExample.Forcing.UniverseProfile

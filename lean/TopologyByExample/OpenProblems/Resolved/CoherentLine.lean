/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.CoherentLine.Space
import TopologyByExample.Theorems.HomeomorphismGroupBoost

/-!
# A homogeneous ordered continuum without reversals

The space is `TopologyByExample.CoherentContinuum`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.CoherentLine

open CoherentContinuum

/-- **A connected ordered space which is strongly locally homogeneous and has a homeomorphism
without fixed points, but is not strongly 2-homogeneous.** -/
public theorem op11567 : FrontierMined.HomeomorphismObstructionRowMUA11567 :=
  ⟨CoherentContinuum, inferInstance, inferInstance,
    fun _ ↦ not_bihomogeneousSpace HomeoGroups.stronglyTwoHomogeneous_bihomogeneous,
    not_homeomorphismFixedPointProperty, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CoherentLine

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.TightnessKept.InseparableSteps

/-!
# Inseparable steps and countable tightness: the rule

If every increasing `ω₁`-tower has inseparable steps, then every separable completely normal compact
Hausdorff space is countably tight.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule: inseparable steps of increasing `ω₁`-towers imply `J`. -/
theorem inseparableSteps_imp_J (h : InseparableSteps) : J :=
  J_iff_library.mpr h.separableCompletelyNormalTightness

assert_standard_axioms inseparableSteps_imp_J

end TopologyByExample.UniversePrinciple

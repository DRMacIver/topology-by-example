/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Theorems.UniverseProperties.TowerApproximation

/-!
# Miller approximation implies countable tightness when the continuum is ℵ₂

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

/-- Rule `C2, MB ⇒ J`. -/
theorem C2_and_MB_imp_J (hc : C2) (hb : MB) : UniverseProperty.J :=
  SelectionPrinciples.MillerApproximation.separableCompletelyNormalTightness hb hc

end TopologyByExample.UniversePrinciple

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.ForbiddenTriples.SeparationTransitive

/-!
# Homogeneous spaces with the fixed-point property are T₁

The fixed-point property gives a closed singleton. Homogeneity carries it to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousFixedPoint

open FrontierMined

/-- This excludes the requested non-T₁ example. -/
theorem op9615 : ¬Curated100Frontier9615 := by
  rintro ⟨X, t, hf, hh, hn⟩
  exact ForbiddenTriples.s7_1 X hh FixedPointProperty.hasClosedPoint hn

end TopologyByExample.OpenProblems.Solutions.HomogeneousFixedPoint

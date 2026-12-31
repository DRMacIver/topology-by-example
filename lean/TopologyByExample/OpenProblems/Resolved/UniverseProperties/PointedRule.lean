/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Principle
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions

/-!
# Filling pointed families implies the universe property N

For a countably compact perfectly normal space, filling pointed families
rules out a decreasing sequence of `ω₁` nonempty closed sets with empty
intersection in a separable closed subspace. This implies compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

/-- The filling principle for pointed families implies `N`. -/
theorem N_of_pointedFilled (h : Forcing.MergeTree.PointedFilled) : N :=
  fun _ _ _ _ ↦ h.compactSpace

end TopologyByExample.UniverseProperty

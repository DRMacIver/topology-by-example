/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.SequentialFamilies.Principle

/-!
# The filling principle implies the universe property `N`

If every sequential family of `ℵ₁` sets of natural numbers has an infinite pseudo-intersection,
then every perfectly normal countably compact space is compact. This is the property `N` of
`UniverseProperty`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

/-- The filling principle for sequential families implies `N`. -/
theorem N_of_sequentialFamiliesFilled (h : SequentialFamiliesFilled) : N :=
  fun _ _ _ _ ↦ h.compactSpace

end TopologyByExample.UniverseProperty

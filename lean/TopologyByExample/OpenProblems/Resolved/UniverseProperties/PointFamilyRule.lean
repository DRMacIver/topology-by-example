/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointFamilies.Principle
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions

/-!
# Free sets in point families imply the universe property `N`

If every point family has an uncountable free set of points, then every perfectly normal countably
compact space is compact. This is the property `N` of `UniverseProperty`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

/-- If every point family has an uncountable free set of points, then `N` holds. -/
theorem N_of_pointFamiliesFree (h : PointFamiliesFree) : N :=
  fun _ _ _ _ ↦ h.compactSpace

end TopologyByExample.UniverseProperty

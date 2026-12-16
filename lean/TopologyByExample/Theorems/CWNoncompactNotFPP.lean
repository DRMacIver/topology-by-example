/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# Non-compact locally compact connected CW-complexes fail the fixed-point property

Separated from `CWComplexExclusions` so the CW-complex base does not transitively depend on
`PolishSpacesExclusionsV3`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CWComplexes

universe u

/-- Every non-compact locally compact connected CW-complex fails the fixed-point property. -/
theorem cw_connected_locallyCompact_noncompact_not_fixedPointProperty
    {X : Type u} [TopologicalSpace X] [CWComplexSpace X]
    [PreconnectedSpace X] [LocallyCompactSpace X] (hnc : ¬CompactSpace X) :
    ¬FixedPointProperty X := by
  obtain ⟨hcm, hsep⟩ := cw_connected_locallyCompact_polish (X := X)
  have : LocallyConnectedSpace X := cw_locallyConnected
  exact PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact hnc

end TopologyByExample.CWComplexes

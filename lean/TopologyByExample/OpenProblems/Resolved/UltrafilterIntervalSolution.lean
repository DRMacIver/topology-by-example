/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.UltrafilterIntervalRegions

/-!
# A prespectral space with unique sequential limits and a nonconstant path

Use the interval between zero and one with inward endpoint fibres of free
ultrafilters. Overlapping intervals provide compact open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open Set UltrafilterIntervals

/-- TBE-OP-11324, witnessed by the region over the open unit interval. -/
theorem ultrafilterInterval11324 : FrontierMined.RankedTriple0293 := by
  let D : Domain := ⟨Ioo 0 1, isOpen_Ioo, nonempty_Ioo.mpr zero_lt_one⟩
  exact ⟨D.Region, inferInstance, D.prespectralSpace, D.not_totallyPathDisconnectedSpace,
    D.uniqueSequentialLimitsSpace⟩

end TopologyByExample.OpenProblems.Solutions

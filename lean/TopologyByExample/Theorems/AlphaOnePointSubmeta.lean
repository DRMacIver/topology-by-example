/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOnePointFilters
public import TopologyByExample.Theorems.SubmetaUltrafilter
public import TopologyByExample.Theorems.CountablyParacompactRelative

/-!
# The third α-property at infinity via covering properties

Countably supported ultrafilters give a test which does not require any
restriction on the cardinality of closed discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Countable paracompactness and submetacompactness suffice for
preservation of the third α-property under one-point compactification
of a weakly locally compact space. -/
theorem three_onePoint_submeta [WeaklyLocallyCompactSpace X]
    [CountablyParacompactSpace X] [SubmetacompactSpace X] [Space .three X] :
    Space .three (OnePoint X) := by
  have := CountablyParacompactSpace.locallyRelativelyCompact_of_weak_submeta (X := X)
  apply three_onePoint_of_open_covers
  intro p hn C hc hct
  have := hct.to_subtype
  exact SubmetaCover.of_nonlimit hn (.inl ⟨C, hc, BelowMeasurable.of_countable⟩)

end TopologyByExample.Alpha

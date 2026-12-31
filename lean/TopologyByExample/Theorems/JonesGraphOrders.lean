/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphLocalNature
public import TopologyByExample.Spaces.JonesGraphCompact
public import TopologyByExample.Spaces.JonesOpenInversion
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.CountableCompactSubsets

/-!
# Countable compact sets and local orderability of Jones graphs

A vertical translate of a compact piece misses the graph, so the first
projection of that piece is countable. Local orderability would force
local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph.Example

variable (A : Example)

/-- Countable compact subsets, uniformly over the Jones family. -/
theorem compactSetsCountable : CompactSetsCountable A.graph := A.compact_countable

/-- No Jones graph is locally orderable. -/
theorem not_locallyOrderable : ¬LocallyOrderableSpace A.graph := by
  intro h
  exact A.not_locally_connected LocallyOrderableSpace.connectedLocal

end TopologyByExample.JonesGraph.Example

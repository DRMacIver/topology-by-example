/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.DendroidHulls

/-!
# Dendroid hulls in catalogue statements

The general theory of hulls by Deklan Webster is in the main library.
Its dendroid predicate agrees definitionally with the catalogue one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.Dendroids

export TopologyByExample.Dendroids (hull IsEnd left_mem right_mem hull_comm isClosed_hull
  hull_subset hull_self hull_eq_range isPreconnected_hull hull_sub triangle eq_of_mem exists_median
  antisymm trans total notMem_of_lt mem_of_le exists_upper exists_isEnd)

end TopologyByExample.OpenProblems.Resolved.Dendroids

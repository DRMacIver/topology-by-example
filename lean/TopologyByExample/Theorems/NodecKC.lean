/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCompact
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Countably compact subsets of a nodec space

Countable compactness gives compactness inside every subspace, so
the KC condition handles countably compact sets as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

/-- A KC nodec space is strongly KC. -/
theorem stronglyKC {X : Type*} [TopologicalSpace X] [KCSpace X] (h : NodecSpace X) :
    StronglyKCSpace X := by
  constructor
  intro A ha
  have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.mp ha
  have hn : NodecSpace A := h.of_isEmbedding .subtypeVal
  exact KCSpace.isClosed_of_isCompact _ (isCompact_iff_compactSpace.mpr hn.compact)

end TopologyByExample.NodecSpace

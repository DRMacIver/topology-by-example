/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.IndiscreteDenseSets
import TopologyByExample.Theorems.CountableKernels
import TopologyByExample.Theorems.NodecOrder

/-!
# Countably compact nodec spaces

Use a discrete kernel on the Kolmogorov quotient to reduce every open
cover of a countably compact nodec space to a finite cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- Countable compactness suffices for compactness in a nodec space. -/
theorem compact [CountablyCompactSpace X] (h : NodecSpace X) : CompactSpace X := by
  have : CountablyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.countablyCompactSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.compactSpace_iff.mp
    (h.kolmogorov.vanDouwenD_of_t0.compact_of_limitPointCompact
      limitPointCompact_of_countablyCompactSpace)

end TopologyByExample.NodecSpace

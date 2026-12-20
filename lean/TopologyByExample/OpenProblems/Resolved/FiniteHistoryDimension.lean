/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay
import TopologyByExample.Theorems.BouquetClassical

/-!
# Countable dimension of the finitely supported tree

Singletons give a countable zero-dimensional cover. Comparable distinct nodes
show that the specialization relation is asymmetric.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay

/-- The tree from TBE-OP-11560 also witnesses TBE-OP-11478. -/
theorem dimension : FrontierMined.RankedTriple0891 :=
  ⟨Space ℚ, inferInstance, countableDimensionalSpace_of_countable,
    fun h ↦ not_t1 (t1Space_iff_t0Space_and_r0Space.mpr ⟨inferInstance, h⟩),
    slh fun _ _ ↦ Set.to_countable _⟩

end TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay

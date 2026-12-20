/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay

/-!
# Semiregularity of the rational history tree

A strict cone is regular open because branching below its root gives an open
subcone disjoint from it.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay

private theorem regular (a : Space ℚ) : interior (closure (Ioi a)) = Ioi a := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_cone a))
  intro x hx
  obtain ⟨b, hb, hs⟩ := basis isOpen_interior hx
  obtain ⟨y, hy, he⟩ := fork b (a.hist b.ht + 1)
  obtain ⟨z, hz, -⟩ := fork y 0
  obtain ⟨w, hw, ha⟩ := mem_closure_iff.mp (interior_subset (hs (hy.trans hz)))
    (Ioi y) (open_cone y) hz
  have hyw : y < w := hw
  have haw : a < w := ha
  apply lt_of_le_of_lt _ hb
  apply chain haw.le (hy.trans hyw).le
  by_contra! h
  have e := (hyw.le.2 _ (lt_iff.mp hy).1).trans (haw.le.2 _ h).symm
  exact one_ne_zero (add_eq_left.mp (he.symm.trans e))

/-- Strict upper cones form a base of regular open sets. -/
private theorem semiregular : SemiregularSpace (Space ℚ) := by
  constructor
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro u hu
    exact (show interior (closure u) = u from hu) ▸ isOpen_interior
  intro x U hx hu
  obtain ⟨a, ha, hs⟩ := basis hu hx
  exact ⟨Ioi a, regular a, ha, hs⟩

/-- The finitely supported tree realizes TBE-OP-11356. -/
theorem cones : FrontierMined.RankedTriple0472 :=
  ⟨Space ℚ, inferInstance, fun _ ↦ not_t1 (L := ℚ) inferInstance,
    semiregular, slh fun _ _ ↦ Set.to_countable _⟩

end TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay

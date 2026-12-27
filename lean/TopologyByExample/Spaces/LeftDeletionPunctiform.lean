/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionCompactTests
public import Mathlib.Analysis.Real.Cardinality

/-!
# Compact connected subsets of left deletion lines

An interval of positive length cannot be contained in the countable
projection of a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

theorem Line.punctiform (I : Rule) : PunctiformSpace (Line I) := by
  refine ⟨fun K hk hc ↦ ?_⟩
  have bound (x y : Line I) (hx : x ∈ K) (hy : y ∈ K) : y.val ≤ x.val := by
    apply Cardinal.Real.Ioo_countable_iff.mp
    apply ((compact_countable hk).image val).mono
    intro t ht
    exact hc.intermediate_value hx hy continuous_val.continuousOn (Ioo_subset_Icc_self ht)
  exact fun x hx y hy ↦ Line.ext ((bound y x hy hx).antisymm (bound x y hx hy))

end TopologyByExample.LeftDeletion

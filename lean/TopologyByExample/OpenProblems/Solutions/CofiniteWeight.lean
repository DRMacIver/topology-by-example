/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CofinitePairs
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A separable homogeneous space of large weight

The double power set of the reals exceeds the size bound for a T₀ space of
weight at most continuum. Give it the cofinite topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CofiniteWeight

open FrontierMined

/-- The cofinite topology is homogeneous and separable. -/
theorem op10854 : Curated100Frontier10854 :=
  (by
    let X := _root_.CofiniteTopology (Set (Set ℝ))
    have : HasCofiniteTopology X := HasCofiniteTopology.canonical
    exact ⟨X, inferInstance, HasCofiniteTopology.homogeneous, CofiniteTopology.separableSpace,
      fun hw ↦ HasCofiniteTopology.doublePower_card
        (CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum (X := X))⟩)

end TopologyByExample.OpenProblems.Solutions.CofiniteWeight

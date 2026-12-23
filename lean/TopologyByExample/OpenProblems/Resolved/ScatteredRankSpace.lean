/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.ScatterRealcompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.UltranormalAndRealcompact

/-!
# A perfectly normal scattered space that is not submetrizable (TBE-OP-11125)

A submetrizable completely regular space with at most `2 ^ 𝔠` points is hereditarily
realcompact. The scattered rank space is completely regular, has `𝔠` points and is
not realcompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.ScatteredRankSpace

/-- TBE-OP-11125: some perfectly normal scattered space is not submetrizable. -/
theorem curated100Frontier11125 : FrontierMined.Curated100Frontier11125 := by
  refine ⟨Scatter.Space, inferInstance, inferInstance, inferInstance, fun _ ↦ ?_⟩
  have := SatV3.hereditarilyRealcompactSpace_of_submetrizable (X := Scatter.Space)
    (cardinalityContinuum_atMost Scatter.cardinality)
  exact Scatter.not_realcompact realcompact_of_hereditary

end TopologyByExample.OpenProblems.Solutions.ScatteredRankSpace

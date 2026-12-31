/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWCountHulls
public import TopologyByExample.Theorems.AlphaWCountPartition
import TopologyByExample.Theorems.LocalCompactStars

/-!
# The W-game at infinity over a locally separable space

The partition into clopen Lindelöf subspaces gives locally countable
refinements and hence strong paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X] [LocallyRelativelyCompactSpace X]
  [WSpace (OnePoint X)] [LocallySeparableSpace X]

/-- A locally separable, locally relatively compact space whose one-point
compactification is a W-space is strongly paracompact. -/
theorem strong_of_local : StronglyParacompactSpace X := by
  obtain ⟨T, hm, hi, hc, hl, hf⟩ := clopen_hulls (X := X)
  obtain ⟨P, hp, hd, hs⟩ := partition_of_hulls T hm hi hc hl hf
  have := (LocallyLindelofSpace.of_clopen_partition hp hd hs).2
  exact LocalCompactStars.stronglyParacompactSpace

end TopologyByExample.WSpace

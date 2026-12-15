/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.OrderTopologyZeroDimensional

/-!
# TBE-OP-10443

No linearly orderable, totally disconnected space fails to be
zero-dimensional.

The lemmas are in `TopologyByExample.OrderTopologyZeroDimensional`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OrderDual TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OrderTopologyZeroDimensional

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10443

/-- `TBE-OP-10443`: no linearly orderable, totally disconnected space fails to be
zero-dimensional. -/
theorem not_curated100Frontier10443 : ¬Curated100Frontier10443 := by
  rintro ⟨X, t, ⟨o, ho⟩, htd, hz⟩
  exact hz (@zeroDimensionalSpace X t o ho htd)

end TopologyByExample.OpenProblems.Solutions.TbeOp10443

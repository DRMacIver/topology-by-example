/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.OrderTopologyTotallySeparated

/-!
# Totally separated linearly orderable spaces are zero-dimensional (TBE-OP-11001)

Every totally separated space with the order topology of a linear order is zero-dimensional
(`TopologyByExample.zeroDimensionalSpace_of_orderTopology_of_totallySeparated`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11001

/-- TBE-OP-11001 has a negative answer: every totally separated linearly orderable space is
zero-dimensional. -/
theorem not_curated100Frontier11001 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11001 := by
  rintro ⟨X, _, ⟨o, ho⟩, hT, hZ⟩
  let := o
  exact hZ zeroDimensionalSpace_of_orderTopology_of_totallySeparated


end TopologyByExample.OpenProblems.Solutions.TbeOp11001

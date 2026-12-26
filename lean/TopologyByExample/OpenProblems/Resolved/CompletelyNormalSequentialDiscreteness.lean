/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Spaces.ScatteredRankCountableSets
import TopologyByExample.Theorems.CountableClosed
import Mathlib.Topology.Separation.GDelta

/-!
# Sequentially discrete completely normal spaces

The perfectly normal example for TBE-OP-9191 and TBE-OP-8964 also answers
TBE-OP-7853 and TBE-OP-7879. Every countable set is closed and the two
distinguished points cannot be separated by a clopen set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

private theorem double_discrete : SequentiallyDiscreteSpace Scatter.Double :=
  CountableClosed.sequentiallyDiscrete Scatter.Double.countableSetsClosed.out

/-- A sequentially discrete completely normal space need not be zero-dimensional. -/
public theorem completelyNormalSequentiallyDiscrete_not_zeroDimensional :
    Curated100Frontier7853 := by
  refine ⟨Scatter.Double, inferInstance, inferInstance, double_discrete, ?_⟩
  intro _
  exact Scatter.Double.not_totallySeparatedSpace inferInstance

/-- A sequentially discrete completely normal space need not be totally separated. -/
public theorem completelyNormalSequentiallyDiscrete_not_totallySeparated :
    Curated100Frontier7879 :=
  ⟨Scatter.Double, inferInstance, inferInstance, double_discrete,
    Scatter.Double.not_totallySeparatedSpace⟩

end TopologyByExample.OpenProblems.Resolved

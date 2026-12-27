/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.Theorems.EverySubsetGDeltaMetric
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The dimension and order questions for metrizable Q-spaces

The two problems quantify over precisely the same class of spaces. The
equivalence holds pointwise, using the two descriptions of the covering
dimension bound by finite refinements and by shrinkings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MetricQSpaces
open PearlTopologyProceedings1

/-- TBE-OP-0993 and TBE-OP-0716 are equivalent. -/
theorem op0993_iff_op0716 :
    PearlS08QSetLinearlyOrderable ↔ PearlR01MetricEverySubsetFsigmaDimZero := by
  constructor
  · intro h X _ hm hq
    exact DimBasic.coveringDimLe_iff.mpr ((EverySubsetGDelta.orderable_iff hq).mp (h X hm hq))
  intro h X _ hm hq
  exact (EverySubsetGDelta.orderable_iff hq).mpr (DimBasic.coveringDimLe_iff.mp (h X hm hq))

assert_standard_axioms op0993_iff_op0716

end TopologyByExample.OpenProblems.Resolved.MetricQSpaces

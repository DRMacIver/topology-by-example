/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.FoldedFan

/-!
# Disjoint closed shore sets in a dendroid

Every spoke of the folded fan has an unaffected marked height. These
heights prevent the union of the two shore sets from being shore.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved

open FoldedFan ShoreSets

/-- Negative answer to TBE-OP-3336. -/
theorem illanes_shore : ¬ Opit2Ch18To37.IllanesUnionTwoDisjointClosedShoreSetsIsShore := by
  let := metrizableSpaceMetric Space
  intro h
  apply union_not_shore
  exact (metric_iff _).mpr (h Space dendroid _ _ (closed_layer false) (closed_layer true)
    disjoint_layers ((metric_iff _).mp (shore_layer false)) ((metric_iff _).mp (shore_layer true)))

end TopologyByExample.OpenProblems.Resolved

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSecond
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A real-factorizable group that is not weakly Lindelöf

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open PearlTopologyProceedings1 OrdinalTail PLotsSpace

/-- TBE-OP-1156. The ordinal-tail group at ω₂ is a counterexample. -/
theorem ordinalTail1156 : ¬ PearlL24RFactorizableGroupIsWeaklyLindelof := by
  intro h
  have hw := h (OrdinalTail.Space OmegaTwo) inferInstance inferInstance second_counterexample.1
  exact second_counterexample.2 ⟨hw⟩

end TopologyByExample.OpenProblems.Solutions
